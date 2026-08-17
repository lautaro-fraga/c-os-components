#include "defs.h"
#include "types.h"
#include "readline.h"
#include "runcmd.h"

#define MAX_FINISHED_CHILDREN 64

volatile sig_atomic_t finished_count = 0;
volatile sig_atomic_t finished_pids[MAX_FINISHED_CHILDREN];

char prompt[PRMTLEN] = { 0 };

void handler(int signum);

void
handler(int signum)
{
	if (signum != SIGCHLD)
		return;

	pid_t pid;
	int child_status;

	while ((pid = waitpid(-1, &child_status, WNOHANG)) > 0) {
		if (finished_count < MAX_FINISHED_CHILDREN)
			finished_pids[finished_count++] = pid;
	}
}

// runs a shell command
static void
run_shell()
{
	char *cmd;

	while (1) {
		while (finished_count > 0) {
			pid_t pid = finished_pids[--finished_count];
			printf("==> finished: PID=%d\n", pid);
		}

		cmd = read_line(prompt);

		if (cmd == NULL)
			return;

		if (run_cmd(cmd) == EXIT_SHELL)
			return;
	}
}

// initializes the shell
// with the "HOME" directory
static void
init_shell()
{
	char buf[BUFLEN] = { 0 };
	char *home = getenv("HOME");

	if (chdir(home) < 0) {
		snprintf(buf, sizeof buf, "cannot cd to %s ", home);
		perror(buf);
	} else {
		snprintf(prompt, sizeof prompt, "(%s)", home);
	}
}

int
main(void)
{
	init_shell();

	run_shell();

	return 0;
}
