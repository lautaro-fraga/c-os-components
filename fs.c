#define _XOPEN_SOURCE 700
#include "fs.h"
#include <sys/types.h>
#include <sys/errno.h>
#include <fcntl.h>
#include <unistd.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>
#include <sys/stat.h>

struct fisopfs_inode {
	char name[MAX_FILENAME];
	fisopfs_inode_t *parent;
	mode_t mode;
	uid_t uid;
	gid_t gid;
	time_t atime;
	time_t mtime;
	time_t ctime;
	size_t size;
	char content[MAX_CONTENT];
};

struct fisopfs_fs {
	fisopfs_inode_t root;
	int total_inodes;
	fisopfs_inode_t *inodes[MAX_INODES];
};

fisopfs_inode_t *
fs_create_inode(fisopfs_fs_t *fs, const char *name, mode_t mode, fisopfs_inode_t *parent)
{
	if (fs->total_inodes >= MAX_INODES) {
		return NULL;
	}
	fisopfs_inode_t *inode =
	        (fisopfs_inode_t *) malloc(sizeof(fisopfs_inode_t));
	if (!inode) {
		return NULL;
	}
	fs->inodes[fs->total_inodes++] = inode;
	strncpy(inode->name, name, MAX_FILENAME - 1);
	inode->name[MAX_FILENAME - 1] = '\0';
	inode->mode = mode;
	inode->uid = getuid();
	inode->gid = getgid();
	inode->atime = inode->mtime = inode->ctime = time(NULL);
	inode->size = 0;
	inode->parent = parent;
	;
	memset(inode->content, 0, MAX_CONTENT);

	return inode;
}

fisopfs_fs_t *
fs_create_instance()
{
	fisopfs_fs_t *fs = (fisopfs_fs_t *) malloc(sizeof(fisopfs_fs_t));
	if (!fs)
		return NULL;
	memset(fs, 0, sizeof(fisopfs_fs_t));
	fs->total_inodes = 0;
	fs_create_inode(fs, "/", S_IFDIR | 0755, NULL);

	return fs;
}

int
fs_dump(fisopfs_fs_t *fs, const char *filedisk_path)
{
	if (!fs || !filedisk_path)
		return -EINVAL;

	FILE *f = fopen(filedisk_path, "wb");
	if (!f)
		return -EIO;

	if (fwrite(&fs->total_inodes, sizeof(int), 1, f) != 1) {
		fclose(f);
		return -EIO;
	}

	for (int i = 0; i < fs->total_inodes; i++) {
		fisopfs_inode_t *inode = fs->inodes[i];

		int parent_idx = -1;
		if (inode->parent != NULL) {
			for (int j = 0; j < fs->total_inodes; j++) {
				if (fs->inodes[j] == inode->parent) {
					parent_idx = j;
					break;
				}
			}
		}

		fwrite(inode->name, sizeof(char), MAX_FILENAME, f);
		fwrite(&parent_idx, sizeof(int), 1, f);
		fwrite(&inode->mode, sizeof(mode_t), 1, f);
		fwrite(&inode->uid, sizeof(uid_t), 1, f);
		fwrite(&inode->gid, sizeof(gid_t), 1, f);
		fwrite(&inode->atime, sizeof(time_t), 1, f);
		fwrite(&inode->mtime, sizeof(time_t), 1, f);
		fwrite(&inode->ctime, sizeof(time_t), 1, f);
		fwrite(&inode->size, sizeof(size_t), 1, f);
		fwrite(inode->content, sizeof(char), MAX_CONTENT, f);
	}

	fclose(f);
	return 0;
}

int
fs_flush(fisopfs_fs_t *fs, const char *path, const char *filedisk_path)
{
	(void) path;
	return fs_dump(fs, filedisk_path);
}

int
fs_init(fisopfs_fs_t *fs, const char *filedisk_path)
{
	FILE *f = fopen(filedisk_path, "rb");
	if (!f) {
		return 0;
	}

	for (int i = 0; i < fs->total_inodes; i++) {
		free(fs->inodes[i]);
		fs->inodes[i] = NULL;
	}
	fs->total_inodes = 0;

	int total_inodes = 0;
	if (fread(&total_inodes, sizeof(int), 1, f) != 1) {
		fclose(f);
		return 0;
	}

	int parent_indices[MAX_INODES];

	for (int i = 0; i < total_inodes; i++) {
		fisopfs_inode_t *inode = malloc(sizeof(fisopfs_inode_t));
		if (!inode) {
			fclose(f);
			return -ENOMEM;
		}

		int parent_idx = -1;
		if (fread(inode->name, sizeof(char), MAX_FILENAME, f) !=
		    MAX_FILENAME) {
			fclose(f);
			return -EIO;
		}
		if (fread(&parent_idx, sizeof(int), 1, f) != 1) {
			fclose(f);
			return -EIO;
		}
		if (fread(&inode->mode, sizeof(mode_t), 1, f) != 1) {
			fclose(f);
			return -EIO;
		}
		if (fread(&inode->uid, sizeof(uid_t), 1, f) != 1) {
			fclose(f);
			return -EIO;
		}
		if (fread(&inode->gid, sizeof(gid_t), 1, f) != 1) {
			fclose(f);
			return -EIO;
		}
		if (fread(&inode->atime, sizeof(time_t), 1, f) != 1) {
			fclose(f);
			return -EIO;
		}
		if (fread(&inode->mtime, sizeof(time_t), 1, f) != 1) {
			fclose(f);
			return -EIO;
		}
		if (fread(&inode->ctime, sizeof(time_t), 1, f) != 1) {
			fclose(f);
			return -EIO;
		}
		if (fread(&inode->size, sizeof(size_t), 1, f) != 1) {
			fclose(f);
			return -EIO;
		}
		if (fread(inode->content, sizeof(char), MAX_CONTENT, f) !=
		    MAX_CONTENT) {
			fclose(f);
			return -EIO;
		}

		inode->parent = NULL;
		fs->inodes[i] = inode;
		parent_indices[i] = parent_idx;
	}
	fs->total_inodes = total_inodes;

	for (int i = 0; i < fs->total_inodes; i++) {
		int p_idx = parent_indices[i];
		if (p_idx >= 0 && p_idx < fs->total_inodes) {
			fs->inodes[i]->parent = fs->inodes[p_idx];
		}
	}

	fclose(f);
	return 0;
}

void
fs_destroy(fisopfs_fs_t *fs, const char *filedisk_path)
{
	fs_dump(fs, filedisk_path);
}

void
fs_free_instance(fisopfs_fs_t *fs)
{
	if (!fs)
		return;
	for (int i = 0; i < fs->total_inodes; i++) {
		if (fs->inodes[i]) {
			free(fs->inodes[i]);
		}
	}
	free(fs);
}

int
parse_path(const char *path, char *first, char *second)
{
	first[0] = '\0';
	second[0] = '\0';
	char extra[MAX_NAME];
	int n = sscanf(path, "/%[^/]/%[^/]/%[^/]", first, second, extra);
	if (n == EOF)
		return 0;
	if (n == 3)
		return -ENOENT;
	return n;
}

fisopfs_inode_t *
fs_get_inode(fisopfs_fs_t *fs, const char *path)
{
	if (!fs || !path)
		return NULL;

	char first[MAX_NAME];
	char second[MAX_NAME];
	int n = parse_path(path, first, second);

	if (n == -ENOENT) {
		return NULL;
	}

	if (n == 0) {
		for (int i = 0; i < fs->total_inodes; i++) {
			if (fs->inodes[i] && fs->inodes[i]->parent == NULL) {
				return fs->inodes[i];
			}
		}
		return NULL;
	}

	const char *name = strrchr(path, '/');
	if (name) {
		name++;
	} else {
		name = path;
	}

	for (int i = 0; i < fs->total_inodes; i++) {
		if (fs->inodes[i] && strcmp(fs->inodes[i]->name, name) == 0) {
			if (n == 1 && fs->inodes[i]->parent &&
			    fs->inodes[i]->parent->parent == NULL) {
				return fs->inodes[i];
			}
			if (n == 2 && fs->inodes[i]->parent &&
			    strcmp(fs->inodes[i]->parent->name, first) == 0) {
				return fs->inodes[i];
			}
		}
	}

	return NULL;
}

int
fs_read(fisopfs_fs_t *fs, const char *path, char *buffer, size_t size, off_t offset)
{
	fisopfs_inode_t *inode = fs_get_inode(fs, path);
	if (!inode) {
		return -ENOENT;
	}
	if (offset >= inode->size) {
		return EOF;
	}
	if (offset + size > inode->size) {
		size = inode->size - offset;
	}
	memcpy(buffer, (char *) inode->content + offset, size);
	inode->atime = time(NULL);

	return size;
}

int
fs_write(fisopfs_fs_t *fs, const char *path, const char *buf, size_t size, off_t offset)
{
	fisopfs_inode_t *inode = fs_get_inode(fs, path);
	if (!inode)
		return -ENOENT;

	if (offset + size > MAX_CONTENT)
		return -EFBIG;

	memcpy(inode->content + offset, buf, size);

	if (offset + size > inode->size) {
		inode->size = offset + size;
	}

	inode->mtime = inode->atime = inode->ctime = time(NULL);
	return size;
}

int
fs_mkdir(fisopfs_fs_t *fs, const char *path)
{
	char first[MAX_NAME];
	char second[MAX_NAME];
	int n = parse_path(path, first, second);

	if (n != 1) {
		return -EINVAL;
	}

	fisopfs_inode_t *parent_inode = fs_get_inode(fs, "/");
	if (!parent_inode) {
		return -ENOENT;
	}

	fisopfs_inode_t *inode =
	        fs_create_inode(fs, first, S_IFDIR | 0755, parent_inode);
	if (!inode) {
		return -ENOMEM;
	}

	return 0;
}

int
fs_rmdir(fisopfs_fs_t *fs, const char *path)
{
	fisopfs_inode_t *inode = fs_get_inode(fs, path);
	if (!inode) {
		return -ENOENT;
	}
	if (!S_ISDIR(inode->mode)) {
		return -ENOTDIR;
	}

	for (int i = 0; i < fs->total_inodes; i++) {
		if (fs->inodes[i] && fs->inodes[i]->parent == inode) {
			return -ENOTEMPTY;
		}
	}

	int inode_index = -1;
	for (int i = 0; i < fs->total_inodes; i++) {
		if (fs->inodes[i] == inode) {
			inode_index = i;
			break;
		}
	}
	if (inode_index == -1) {
		return -ENOENT;
	}

	free(fs->inodes[inode_index]);

	fs->inodes[inode_index] = fs->inodes[fs->total_inodes - 1];
	fs->inodes[fs->total_inodes - 1] = NULL;
	fs->total_inodes--;

	return 0;
}

int
fs_create(fisopfs_fs_t *fs, const char *path)
{
	char first[MAX_NAME];
	char second[MAX_NAME];
	int n = parse_path(path, first, second);

	if (n <= 0 || n > 2) {
		return -EINVAL;
	}

	fisopfs_inode_t *parent_inode = NULL;
	if (n == 1) {
		parent_inode = fs_get_inode(fs, "/");
	} else if (n == 2) {
		char parent_path[MAX_NAME + 2];
		snprintf(parent_path, sizeof(parent_path), "/%s", first);
		parent_inode = fs_get_inode(fs, parent_path);
	}

	if (!parent_inode) {
		return -ENOENT;
	}

	const char *filename = strrchr(path, '/');
	filename = (filename) ? filename + 1 : path;

	fisopfs_inode_t *inode =
	        fs_create_inode(fs, filename, S_IFREG | 0644, parent_inode);
	if (!inode) {
		return -ENOMEM;
	}

	return 0;
}

int
fs_getattr(fisopfs_fs_t *fs, const char *path, struct stat *st)
{
	fisopfs_inode_t *inode = fs_get_inode(fs, path);
	if (!inode) {
		return -ENOENT;
	}

	memset(st, 0, sizeof(struct stat));

	st->st_mode = inode->mode;
	st->st_uid = inode->uid;
	st->st_gid = inode->gid;
	st->st_size = inode->size;
	st->st_atime = inode->atime;
	st->st_mtime = inode->mtime;
	st->st_ctime = inode->ctime;

	if (S_ISDIR(inode->mode)) {
		st->st_nlink = 2;
	} else {
		st->st_nlink = 1;
	}

	return 0;
}

int
fs_readdir(fisopfs_fs_t *fs, const char *path, char ***entries, int *count)
{
	fisopfs_inode_t *inode = fs_get_inode(fs, path);
	if (!inode) {
		return -ENOENT;
	}
	if (!S_ISDIR(inode->mode)) {
		return -ENOTDIR;
	}

	*count = 0;
	for (int i = 0; i < fs->total_inodes; i++) {
		if (fs->inodes[i] && fs->inodes[i]->parent == inode) {
			(*count)++;
		}
	}

	*entries = (char **) malloc(*count * sizeof(char *));
	if (!*entries) {
		return ENOMEM;
	}

	int j = 0;
	for (int i = 0; i < fs->total_inodes; i++) {
		if (fs->inodes[i] && fs->inodes[i]->parent == inode) {
			(*entries)[j] = (char *) malloc(MAX_FILENAME);
			if (!(*entries)[j]) {
				for (int k = 0; k < j; k++) {
					free((*entries)[k]);
				}
				free(*entries);
				return ENOMEM;
			}
			strncpy((*entries)[j], fs->inodes[i]->name, MAX_FILENAME);
			j++;
		}
	}
	if (j == 0) {
		free(*entries);
		*entries = NULL;
	}

	return 0;
}

int
fs_open(fisopfs_fs_t *fs, const char *path)
{
	fisopfs_inode_t *inode = fs_get_inode(fs, path);
	if (!inode) {
		return -ENOENT;
	}
	if (!S_ISREG(inode->mode)) {
		return -EISDIR;
	}
	inode->atime = time(NULL);

	return 0;
}

int
fs_truncate(fisopfs_fs_t *fs, const char *path, off_t size)
{
	fisopfs_inode_t *inode = fs_get_inode(fs, path);
	if (!inode) {
		return -ENOENT;
	}
	if (!S_ISREG(inode->mode)) {
		return -EISDIR;
	}
	if (size > MAX_CONTENT) {
		return -EFBIG;
	}
	inode->size = size;
	inode->mtime = time(NULL);
	inode->atime = time(NULL);
	inode->ctime = time(NULL);

	return 0;
}

int
fs_unlink(fisopfs_fs_t *fs, const char *path)
{
	fisopfs_inode_t *inode = fs_get_inode(fs, path);
	if (!inode)
		return -ENOENT;
	if (S_ISDIR(inode->mode))
		return -EISDIR;

	int inode_index = -1;
	for (int i = 0; i < fs->total_inodes; i++) {
		if (fs->inodes[i] == inode) {
			inode_index = i;
			break;
		}
	}
	if (inode_index == -1)
		return -ENOENT;

	free(fs->inodes[inode_index]);

	fs->inodes[inode_index] = fs->inodes[fs->total_inodes - 1];
	fs->inodes[fs->total_inodes - 1] = NULL;
	fs->total_inodes--;

	return 0;
}

int
fs_utimens(fisopfs_fs_t *fs, const char *path, const struct timespec tv[2])
{
	fisopfs_inode_t *inode = fs_get_inode(fs, path);
	if (!inode) {
		return -ENOENT;
	}
	inode->atime = tv[0].tv_sec;
	inode->mtime = tv[1].tv_sec;
	inode->ctime = time(NULL);

	return 0;
}