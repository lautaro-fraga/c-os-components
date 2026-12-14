#ifndef __FS_H__
#define __FS_H__
#define MAX_DIRECTORY_FILES 40
#define MAX_DIRECTORY 30
#define MAX_TOTAL_FILES 1240
#define KB 1024
#define MAX_CONTENT KB * 128
#define MAX_NAME 128
#include <stdlib.h>
#include <time.h>
#include <sys/types.h>
#include <sys/stat.h>
#define MAX_FILENAME 256
#define MAX_DENTRIES 1024
#define MAX_INODES 1024

typedef struct fisopfs_inode fisopfs_inode_t;

typedef struct fisopfs_dentry fisopfs_dentry_t;

typedef struct fisopfs_fs fisopfs_fs_t;

fisopfs_fs_t *fs_create_instance();

void fs_free_instance(fisopfs_fs_t *fs);

int fs_init(fisopfs_fs_t *fs, const char *filedisk_path);

void fs_destroy(fisopfs_fs_t *fs, const char *filedisk_path);

int fs_read(fisopfs_fs_t *fs, const char *path, char *buffer, size_t size, off_t offset);

int fs_write(fisopfs_fs_t *fs,
             const char *path,
             const char *buf,
             size_t size,
             off_t offset);

int fs_mkdir(fisopfs_fs_t *fs, const char *path);

int fs_rmdir(fisopfs_fs_t *fs, const char *path);

int fs_create(fisopfs_fs_t *fs, const char *path);

int fs_getattr(fisopfs_fs_t *fs, const char *path, struct stat *st);

int fs_readdir(fisopfs_fs_t *fs, const char *path, char ***entries, int *count);

int fs_flush(fisopfs_fs_t *fs, const char *path, const char *filedisk_path);

int fs_open(fisopfs_fs_t *fs, const char *path);

int fs_truncate(fisopfs_fs_t *fs, const char *path, off_t size);

int fs_unlink(fisopfs_fs_t *fs, const char *path);

int fs_utimens(fisopfs_fs_t *fs, const char *path, const struct timespec tv[2]);

#endif  //  __FS_H__