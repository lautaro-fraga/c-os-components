<p align="right">
  <b>English</b> | <a href="README.es.md">Español</a>
</p>

# JOS CPU Scheduler

Implementation of process scheduling mechanisms for JOS as part of an Operating Systems practical assignment. The project implements both round-robin and priority-based scheduling policies, including context switching.

**Technologies used:** C, JOS, x86, QEMU, GDB, Unix.

---

### Features

The project implements and evaluates the following features:

* Round-robin scheduling:

  * Circular selection of runnable processes.
  * Avoidance of environments currently running on another CPU.
  * CPU halting when no runnable environment is available.
* Priority-based scheduling:

  * Selection of the runnable environment with the highest priority.
  * Circular selection between environments with the same priority.
  * Priority aging for runnable environments.
  * Priority inheritance by child processes created with `fork`.
* Context switching:

  * Restoration of CPU registers from a trap frame.
  * Transition from kernel mode to user mode through `iret`.
  * User and kernel stack management.
* Support for multiple CPUs.
* Scheduler execution statistics for environments that have run.

---

### Operating Systems Concepts

The project covers several fundamental Operating Systems concepts, including:

* Processes and environments
* CPU scheduling
* Round-robin scheduling
* Priority scheduling and aging
* Context switching
* Kernel and user modes
* Trap frames
* Interrupts and exceptions
* Multiprocessor execution
* Fork and process inheritance

---

### Compilation and Execution

The scheduler uses round-robin mode by default.

To compile the project:

```bash
make
```

To compile and run with a specific scheduling policy:

```bash
# Round-robin
make <target> USE_RR=1

# Priority-based
make <target> USE_PR=1
```

To run JOS in the emulator:

```bash
make qemu-nox
```

---

### Tests

The project includes JOS user programs and a grading suite to verify scheduling, process creation, multiprocessing, memory faults, IPC and other kernel behaviors.

To run all tests:

```bash
make grade
```

To run with Docker:

```bash
./dock build
./dock run
./dock exec
```

To format the source code:

```bash
make format
```

---

### Practical Assignment Repository

The project is based on the skeleton repository provided for the [Scheduling practical assignment](https://fisop.github.io/website/tps/sched) of the **Operating Systems - FIUBA** course.

---

### Academic Context

This project was developed as part of a practical assignment for the **Operating Systems** course at the **School of Engineering of the University of Buenos Aires (FIUBA)**.

---

### Acknowledgements

I would like to thank Professors Mariano Méndez, Emmanuel Espina and Patricio Iribarne Catella, Teaching Assistant Lihuén Carranza, who reviewed the assignments, and Luca Ezequiel Ranieli and Juan Ignacio Lomanto, my teammates for the assignments.
