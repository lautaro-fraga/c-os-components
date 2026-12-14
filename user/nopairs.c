#include <inc/lib.h>

void
umain(int argc, char **argv)
{
	int pid = fork();
	if (pid < 0) {
		cprintf("fork error\n");
		return;
	} else if (pid == 0) {
		envid_t envchild_id = sys_getenvid();
		for (int i = 0; i < 500; i += 2) {
			cprintf("child printing:%d, prio:%d\n",
			        i,
			        sys_env_get_priority(envchild_id));
			sys_yield();
		}
	} else {
		envid_t env_id = sys_getenvid();
		for (int i = 1; i < 501; i += 2) {
			cprintf("father printing:%d, prio:%d\n",
			        i,
			        sys_env_get_priority(env_id));
			sys_yield();
		}
	}
}