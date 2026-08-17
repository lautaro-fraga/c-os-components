<p align="right">
  <b>English</b> | <a href="README.es.md">Español</a>
</p>

# Shell in C

Implementation of a Unix shell developed in C as part of an Operating Systems practical assignment. The shell supports binary execution, redirections, pipes, variable expansion, temporary environment variables, background processes, and several built-in commands.

**Technologies used:** C, Unix, POSIX.

---

### Features

The shell implements the following features:

* Binary execution with `$PATH` lookup, with and without arguments.
* Input and output redirections:

  * `<` — standard input redirection.
  * `>` — standard output redirection.
  * `2>` — standard error redirection.
  * `2>&1` — standard error redirection to standard output.
* Pipes, including nested pipes.
* Variable expansion when executing commands. Undefined variables are replaced with an empty string.
* Temporary environment variables for command execution.
* `$?` pseudo-variable, providing access to the exit status of the previous command.
* Built-in commands:

  * `cd`
  * `exit`
  * `pwd`
* Background process execution.

---

### Operating Systems Concepts

The project covers several fundamental Operating Systems and Unix concepts, including:

* Processes
* Process creation and execution
* File descriptors
* Redirections
* Pipes
* Environment variables
* Signals
* Foreground and background processes
* Built-in commands

---

### Compilation and Execution

To compile the project:

```bash
make
```

To run the shell:

```bash
./sh
```

---

### Tests

The project includes a test suite to verify the correct behavior of the shell's different features.

To run all tests:

```bash
make test
```

To run a single test:

```bash
make test-TEST_NAME
```

For example:

```bash
make test-env_empty_variable
```

---

### Practical Assignment Repository

The project is based on the skeleton repository provided for the [Shell practical assignment](https://fisop.github.io/website/tps/shell) of the **Operating Systems - FIUBA** course.

---

### Academic Context

This project was developed as part of a practical assignment for the **Operating Systems** course at the **School of Engineering of the University of Buenos Aires (FIUBA)**.

---

### Acknowledgements

I would like to thank Professors Mariano Méndez, Emmanuel Espina and Patricio Iribarne Catella, Teaching Assistant Lihuén Carranza, who reviewed the assignments, and Luca Ezequiel Ranieli and Juan Ignacio Lomanto, my teammates for the assignments.

