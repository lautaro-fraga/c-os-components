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
		sys_env_set_priority(envchild_id,
		                     sys_env_get_priority(envchild_id) + 1000);
		for (int i = 500; i < 1000; i++) {
			cprintf("child printing:%d\n", i);
			sys_yield();
		}
	} else {
		envid_t env_id = sys_getenvid();
		for (int i = 0; i < 500; i++) {
			cprintf("father printing:%d\n", i);
			sys_yield();
		}
	}
}