#include <inc/assert.h>
#include <inc/x86.h>
#include <kern/spinlock.h>
#include <kern/env.h>
#include <kern/pmap.h>
#include <kern/monitor.h>

#define MAX_PRIO 10

void sched_halt(void);

uint32_t sched_calls = 0;
// Choose a user environment to run and run it.
void
sched_yield(void)
{
	sched_calls++;
#ifdef SCHED_ROUND_ROBIN
	// Implement simple round-robin scheduling.
	//
	// Search through 'envs' for an ENV_RUNNABLE environment in
	// circular fashion starting just after the env this CPU was
	// last running. Switch to the first such environment found.
	//
	// If no envs are runnable, but the environment previously
	// running on this CPU is still ENV_RUNNING, it's okay to
	// choose that environment.
	//
	// Never choose an environment that's currently running on
	// another CPU (env_status == ENV_RUNNING). If there are
	// no runnable environments, simply drop through to the code
	// below to halt the cpu.
	int inicio;
	if (curenv) {
		inicio = ENVX(curenv->env_id) + 1;
	} else {
		inicio = 0;
	};
	for (int i = 0; i < NENV; i++) {
		int indice = (inicio + i) % NENV;
		if (envs[indice].env_status == ENV_RUNNABLE) {
			env_run(&envs[indice]);
		};
	};
	if (curenv && curenv->env_status == ENV_RUNNING) {
		env_run(curenv);
	};
#endif

#ifdef SCHED_PRIORITIES
	// Implement simple priorities scheduling.

	struct Env *best = NULL;
	int curenv_id = 0;

	if (curenv)
		curenv_id = ENVX(curenv->env_id) + 1;

	// Search runnable proccess with the best priority
	// In case of a tie, use the circular order.
	for (int i = 0; i < NENV; i++) {
		int j = (curenv_id + i) % NENV;

		if (envs[j].env_status != ENV_RUNNABLE)
			continue;

		if (best == NULL || envs[j].env_prio < best->env_prio)
			best = &envs[j];
	}

	if (best) {
		// Aging
		for (int i = 0; i < NENV; i++) {
			if (envs[i].env_status != ENV_RUNNABLE && &envs[i] != best)
				continue;

			if (&envs[i] == best) {
				if (envs[i].env_prio < MAX_PRIO)
					envs[i].env_prio++;
			} else {
				if (envs[i].env_prio > 0)
					envs[i].env_prio--;
			}
		}

		env_run(best);
	}

	if (curenv && curenv->env_status == ENV_RUNNING) {
		if (curenv->env_prio < MAX_PRIO)
			curenv->env_prio++;

		env_run(curenv);
	}

#endif

	// sched_halt never returns
	sched_halt();
}

// Halt this CPU when there is nothing to do. Wait until the
// timer interrupt wakes it up. This function never returns.
//
void
sched_halt(void)
{
	int i;

	// For debugging and testing purposes, if there are no runnable
	// environments in the system, then drop into the kernel monitor.
	for (i = 0; i < NENV; i++) {
		if ((envs[i].env_status == ENV_RUNNABLE ||
		     envs[i].env_status == ENV_RUNNING ||
		     envs[i].env_status == ENV_DYING))
			break;
	}
	if (i == NENV) {
		cprintf("No runnable environments in the system!\n");

		// Once the scheduler has finishied it's work, print statistics
		// on performance. Your code here
		cprintf("Stats:\n");
		cprintf("Scheduler calls: %d\n", sched_calls);
		cprintf("Envs run:\n");
		for (int j = 0; j < NENV; j++) {
			if (envs[j].env_runs > 0) {
				cprintf("Env id: %d, runs: %d",
				        envs[j].env_id,
				        envs[j].env_runs);
#ifdef SCHED_PRIORITIES
				cprintf(", priority: %d", envs[j].env_prio);
#endif
				cprintf("\n");
			}
		}

		while (1)
			monitor(NULL);
	}

	// Mark that no environment is running on this CPU
	curenv = NULL;
	lcr3(PADDR(kern_pgdir));

	// Mark that this CPU is in the HALT state, so that when
	// timer interupts come in, we know we should re-acquire the
	// big kernel lock
	xchg(&thiscpu->cpu_status, CPU_HALTED);

	// Release the big kernel lock as if we were "leaving" the kernel
	unlock_kernel();

	// Reset stack pointer, enable interrupts and then halt.
	asm volatile("movl $0, %%ebp\n"
	             "movl %0, %%esp\n"
	             "pushl $0\n"
	             "pushl $0\n"
	             "sti\n"
	             "1:\n"
	             "hlt\n"
	             "jmp 1b\n"
	             :
	             : "a"(thiscpu->cpu_ts.ts_esp0));
}
