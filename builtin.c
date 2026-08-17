#include "builtin.h"

// returns true if the 'exit' call
// should be performed
//
// (It must not be called from here)
int
exit_shell(char *cmd)
{
	if (strcmp("exit", cmd) == 0)
		return 1;
	return 0;
}

// returns true if "chdir" was performed
//  this means that if 'cmd' contains:
// 	1. $ cd directory (change to 'directory')
// 	2. $ cd (change to $HOME)
//  it has to be executed and then return true
//
//  Remember to update the 'prompt' with the
//  	new directory.
//
// Examples:
//  1. cmd = ['c','d', ' ', '/', 'b', 'i', 'n', '\0']
//  2. cmd = ['c','d', '\0']

extern int status;

int
cd(char *cmd)
{
	char dir[BUFLEN] = "";
	char cd[BUFLEN] = "";
	char *dest;

	if (strcmp(cmd, "cd") == 0) {
		dest = getenv("HOME");
	} else {
		sscanf(cmd, "%s %s", cd, dir);

		if (strcmp(cd, "cd") != 0)
			return 0;

		dest = dir;
	}

	if (chdir(dest) < 0) {
		printf("cannot cd to %s : No such file or directory\n", dest);
		status = 1;
		return 1;
	}

	char *new_dir = getcwd(NULL, 0);
	snprintf(prompt, sizeof(prompt), "(%s)", new_dir);
	free(new_dir);

	status = 0;
	return 1;
}

// returns true if 'pwd' was invoked
// in the command line
//
// (It has to be executed here and then
// 	return true)
int
pwd(char *cmd)
{
	if (strcmp(cmd, "pwd") != 0)
		return 0;
	char *dir = getcwd(NULL, 0);
	if (dir == NULL)
		exit(-1);
	printf("%s\n", dir);
	free(dir);
	status = 0;
	return 1;
}

// returns true if `history` was invoked
// in the command line
//
// (It has to be executed here and then
// 	return true)
int
history(char *cmd)
{
	// Your code here

	return 0;
}
