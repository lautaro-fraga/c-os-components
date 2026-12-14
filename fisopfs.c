#define FUSE_USE_VERSION 30

#include <fuse.h>
#include <stdio.h>
#include <unistd.h>
#include <limits.h>
#include <sys/types.h>
#include <sys/stat.h>
#include <sys/file.h>
#include <string.h>
#include <stdlib.h>
#include <errno.h>
#include <linux/limits.h>
#include "fs.h"

#define DEFAULT_FILE_DISK "persistence_file.fisopfs"

// absolute path for persistence file used in
// `.init` and `.destroy` FUSE operations
static char filedisk_path[2 * PATH_MAX];
fisopfs_fs_t *fs;

static int
fisopfs_getattr(const char *path, struct stat *st)
{
	printf("[debug] fisopfs_getattr - path: %s\n", path);

	return fs_getattr(fs, path, st);
}

static int
fisopfs_readdir(const char *path,
                void *buffer,
                fuse_fill_dir_t filler,
                off_t offset,
                struct fuse_file_info *fi)
{
	(void) offset;
	(void) fi;

	printf("[debug] fisopfs_readdir - path: %s\n", path);

	char **entries;
	int count;

	int ret = fs_readdir(fs, path, &entries, &count);

	if (ret < 0)
		return ret;

	filler(buffer, ".", NULL, 0);
	filler(buffer, "..", NULL, 0);

	for (int i = 0; i < count; i++) {
		filler(buffer, entries[i], NULL, 0);
		free(entries[i]);
	}

	free(entries);

	return 0;
}

static int
fisopfs_read(const char *path,
             char *buffer,
             size_t size,
             off_t offset,
             struct fuse_file_info *fi)
{
	printf("[debug] fisopfs_read - path: %s, offset: %lu, size: %lu\n",
	       path,
	       offset,
	       size);
	return fs_read(fs, path, buffer, size, offset);
}

static int
fisopfs_write(const char *path,
              const char *buf,
              size_t size,
              off_t offset,
              struct fuse_file_info *fi)
{
	printf("[debug] fisopfs_write - path: %s, offset: %lu, size: %lu\n",
	       path,
	       offset,
	       size);

	return fs_write(fs, path, buf, size, offset);
}

static int
fisopfs_rmdir(const char *path)
{
	printf("[debug] fisopfs_rmdir");
	return fs_rmdir(fs, path);
}

static int
fisopfs_utimens(const char *path, const struct timespec tv[2])
{
	printf("[debug] fisopfs_utimens - path: %s\n", path);

	return fs_utimens(fs, path, tv);
}

static int
fisopfs_create(const char *path, mode_t mode, struct fuse_file_info *fi)
{
	printf("[debug] fisopfs_create");
	(void) mode;
	(void) fi;

	return fs_create(fs, path);
}

static int
fisopfs_mkdir(const char *path, mode_t mode)
{
	printf("[debug] fisopfs_mkdir");
	(void) mode;

	return fs_mkdir(fs, path);
}

static int
fisopfs_unlink(const char *path)
{
	printf("[debug] fisopfs_unlink");
	return fs_unlink(fs, path);
}

static void *
fisopfs_init(struct fuse_conn_info *conn)
{
	printf("[debug] fisopfs_init");
	fs = fs_create_instance();
	fs_init(fs, filedisk_path);
	return NULL;
}

static void
fisopfs_destroy(void *private_data)
{
	(void) private_data;
	printf("[debug] fisopfs_destroy");
	fs_destroy(fs, filedisk_path);
	fs_free_instance(fs);
}

static int
fisopfs_flush(const char *path, struct fuse_file_info *fi)
{
	printf("[debug] fisopfs_flush - path: %s\n", path);
	return fs_flush(fs, path, filedisk_path);
}

static int
fisopfs_open(const char *path, struct fuse_file_info *fi)
{
	printf("[debug] fisopfs_open - path: %s\n", path);

	(void) fi;

	return fs_open(fs, path);
}

static int
fisopfs_truncate(const char *path, off_t size)
{
	printf("[debug] fisopfs_truncate - path: %s, size: %ld\n",
	       path,
	       (long) size);

	return fs_truncate(fs, path, size);
}

static struct fuse_operations operations = { .getattr = fisopfs_getattr,
	                                     .readdir = fisopfs_readdir,
	                                     .read = fisopfs_read,
	                                     .write = fisopfs_write,
	                                     .open = fisopfs_open,
	                                     .truncate = fisopfs_truncate,
	                                     .rmdir = fisopfs_rmdir,
	                                     .utimens = fisopfs_utimens,
	                                     .create = fisopfs_create,
	                                     .mkdir = fisopfs_mkdir,
	                                     .unlink = fisopfs_unlink,
	                                     .init = fisopfs_init,
	                                     .flush = fisopfs_flush,
	                                     .destroy = fisopfs_destroy };


int
main(int argc, char *argv[])
{
	char *filedisk_name = DEFAULT_FILE_DISK;

	// DO NOT modify the following code section
	for (int i = 1; i < argc - 1; i++) {
		if (strcmp(argv[i], "--filedisk") == 0) {
			filedisk_name = argv[i + 1];

			// we remove the argument so that FUSE doesn't use our
			// argument or name as folder.
			//
			// equivalent to a pop.
			for (int j = i; j < argc - 1; j++) {
				argv[j] = argv[j + 2];
			}

			argc = argc - 2;
			break;
		}
	}

	// handle absolute path for persistence file
	// so background executions can work properly
	//
	// Hint: use `getcwd(3)` before `fuse_main`
	//
	char *actual_directory = getcwd(NULL, 0);
	if (!actual_directory)
		return -ENOMEM;
	strcpy(filedisk_path, actual_directory);
	strcat(filedisk_path, "/");
	strcat(filedisk_path, filedisk_name);
	free(actual_directory);
	return fuse_main(argc, argv, &operations, NULL);
}
