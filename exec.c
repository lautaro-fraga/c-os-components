#include "exec.h"

// sets "key" with the key part of "arg"
// and null-terminates it
//
// Example:
//  - KEY=value
//  arg = ['K', 'E', 'Y', '=', 'v', 'a', 'l', 'u', 'e', '\0']
//  key = "KEY"
//
static void
get_environ_key(char *arg, char *key)
{
	int i;
	for (i = 0; arg[i] != '='; i++)
		key[i] = arg[i];

	key[i] = END_STRING;
}

// sets "value" with the value part of "arg"
// and null-terminates it
// "idx" should be the index in "arg" where "=" char
// resides
//
// Example:
//  - KEY=value
//  arg = ['K', 'E', 'Y', '=', 'v', 'a', 'l', 'u', 'e', '\0']
//  value = "value"
//
static void
get_environ_value(char *arg, char *value, int idx)
{
	size_t i, j;
	for (i = (idx + 1), j = 0; i < strlen(arg); i++, j++)
		value[j] = arg[i];

	value[j] = END_STRING;
}

// sets the environment variables received
// in the command line
//
// Hints:
// - use 'block_contains()' to
// 	get the index where the '=' is
// - 'get_environ_*()' can be useful here
static void
set_environ_vars(char **eargv, int eargc)
{
	for (int indx = 0; indx < eargc; indx++) {
		char *env_var = eargv[indx];
		int equal_sign_index = block_contains(env_var, '=');
		if (equal_sign_index == -1) {
			break;
		}
		char *key = malloc(equal_sign_index + 1);
		size_t value_len = strlen(env_var) - equal_sign_index;
		char *value = malloc(value_len + 1);
		get_environ_key(env_var, key);
		get_environ_value(env_var, value, equal_sign_index);
		setenv(key, value, 1);
		free(key);
		free(value);
	}
}

// opens the file in which the stdin/stdout/stderr
// flow will be redirected, and returns
// the file descriptor
//
// Find out what permissions it needs.
// Does it have to be closed after the execve(2) call?
//
// Hints:
// - if O_CREAT is used, add S_IWUSR and S_IRUSR
// 	to make it a readable normal file
static int
open_redir_fd(char *file, int flags)
{
	int fd;
	if (flags & O_CREAT) {
		fd = open(file, flags, S_IWUSR | S_IRUSR);
	} else {
		fd = open(file, flags);
	}
	return fd;
}

void redir(int std_fd, char *file, int flags);

void
redir(int std_fd, char *file, int flags)
{
	int fd = open_redir_fd(file, flags);
	if (fd < 0) {
		perror("open redirection file");
		_exit(-1);
	}
	if (dup2(fd, std_fd) < 0) {
		perror("dup2 redirection");
		close(fd);
		_exit(-1);
	}
	close(fd);
}

void execvp_cmd(struct execcmd *cmd);

void
execvp_cmd(struct execcmd *cmd)
{
	if (cmd->eargc > 0) {
		set_environ_vars(cmd->eargv, cmd->eargc);
	}
	if (execvp(cmd->argv[0], cmd->argv) < 0){
		printf("exec failed : No such file or directory\n");
		fflush(stdout);
	}
	_exit(-1);
}


// executes a command - does not return
//
// Hint:
// - check how the 'cmd' structs are defined
// 	in types.h
// - casting could be a good option
void
exec_cmd(struct cmd *cmd)
{
	// To be used in the different cases
	struct execcmd *e;
	struct backcmd *b;
	struct execcmd *r;
	struct pipecmd *p;

	switch (cmd->type) {
	case EXEC:
		// spawns a command
		//
		e = (struct execcmd *) cmd;
		execvp_cmd(e);
		break;

	case BACK: {
		// runs a command in background
		//
		// Your code here
		b = (struct backcmd *) cmd;
		exec_cmd(b->c);
		break;
	}

	case REDIR: {
		// changes the input/output/stderr flow
		//
		// To check if a redirection has to be performed
		// verify if file name's length (in the execcmd struct)
		// is greater than zero
		//
		r = (struct execcmd *) cmd;

		if (r->in_file[0] != '\0') {
			redir(STDIN_FILENO, r->in_file, O_RDONLY);
		}

		if (r->out_file[0] != '\0') {
			redir(STDOUT_FILENO,
			      r->out_file,
			      O_WRONLY | O_CREAT | O_TRUNC);
		}

		if (r->err_file[0] != '\0') {
			if (r->err_file[0] == '&' && r->err_file[1] == '1') {
				if (dup2(STDOUT_FILENO, STDERR_FILENO) < 0) {
					perror("dup2 stderr to stdout");
					_exit(-1);
				}
			} else {
				redir(STDERR_FILENO,
				      r->err_file,
				      O_WRONLY | O_CREAT | O_TRUNC);
			}
		}

		execvp_cmd(r);

		break;
	}

	case PIPE: {
		// pipes two commands
		//
		p = (struct pipecmd *) cmd;
		int fds[2];

		if (pipe(fds) < 0) {
			perror("pipe");
			_exit(-1);
		}

		pid_t pid_left = fork();
		if (pid_left < 0) {
			perror("fork left");
			close(fds[0]);
			close(fds[1]);
			_exit(-1);
		}

		if (pid_left == 0) {
			close(fds[0]);

			if (dup2(fds[1], STDOUT_FILENO) < 0) {
				perror("dup2 left stdout");
				close(fds[1]);
				_exit(-1);
			}
			close(fds[1]);
			setpgid(0, 0);
			exec_cmd(p->leftcmd);
			_exit(-1);
		}

		pid_t pid_right = fork();
		if (pid_right < 0) {
			perror("fork right");
			close(fds[0]);
			close(fds[1]);
			_exit(-1);
		}

		if (pid_right == 0) {
			close(fds[1]);

			if (dup2(fds[0], STDIN_FILENO) < 0) {
				perror("dup2 right stdin");
				close(fds[0]);
				_exit(-1);
			}
			close(fds[0]);
			setpgid(0, 0);
			exec_cmd(p->rightcmd);
			_exit(-1);
		}

		close(fds[0]);
		close(fds[1]);

		waitpid(pid_left, NULL, 0);
		waitpid(pid_right, NULL, 0);

		// free the memory allocated
		// for the pipe tree structure
		free_command(parsed_pipe);
		_exit(0);

		break;
	}
	}
}
