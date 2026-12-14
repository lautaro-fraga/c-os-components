<p align="right">
  <b>English</b> | <a href="README.es.md">Español</a>
</p>

# Filesystem

Implementation of an in-memory filesystem with FUSE support, developed in C as part of an Operating Systems practical assignment.

**Technologies used:** C, FUSE, POSIX, Unix, Docker.

---

### Features

The filesystem implements the following features:

* File and directory operations:

  * Create and remove files.
  * Create and remove directories.
  * Read and write file contents.
  * Truncate files.
  * List directory entries.
* File metadata:

  * Access, modification and change timestamps.
  * Permissions, owner and group information.
  * File size and type.
* Path lookup for the root directory and one-level subdirectories.
* In-memory inode management with parent references.
* Disk persistence:

  * State serialization on `flush` and unmount.
  * State restoration when the filesystem starts.
  * Configurable persistence file through `--filedisk`.
* Execution through FUSE or Docker when FUSE is not installed on the host.

---

### Operating Systems Concepts

The project covers several fundamental Operating Systems concepts, including:

* Filesystems
* Inodes
* Directories and paths
* File descriptors
* Permissions and ownership
* Metadata and timestamps
* Read and write operations
* Persistence
* Serialization
* FUSE

---

### Compilation and Execution

To compile the project:

```bash
make
```

If FUSE is not available on the host, `make` builds the Docker image and compiles the binary inside the container.

Create a mount directory and start the filesystem:

```bash
mkdir prueba
./fisopfs prueba/
```

To use a custom persistence file:

```bash
./fisopfs prueba/ --filedisk nuevo_disco.fisopfs
```

To verify that the filesystem is mounted:

```bash
mount | grep fisopfs
```

To use the mounted directory from another terminal:

```bash
cd prueba
ls -al
```

To unmount it:

```bash
sudo umount prueba
```

---

### Tests

The project includes shell-based integration tests that verify attributes, read and write operations, unlink, directory creation and removal, nested paths and filesystem constraints.

To run all tests:

```bash
make test
```

The test target uses Docker and `/dev/fuse` automatically.

To format the source code:

```bash
make format
```

---

### Docker

The `Makefile` provides the following targets:

* `build`: creates the image with FUSE dependencies.
* `run`: creates a container and opens a shell.
* `exec`: connects to the existing container.

Inside the container, the project can be compiled and executed with:

```bash
make
./fisopfs -f ./prueba
```

---

### Practical Assignment Repository

The project is based on the skeleton repository provided for the [Filesystem practical assignment](https://fisop.github.io/website/tps/filesystem) of the **Operating Systems - FIUBA** course.

---

### Academic Context

This project was developed as part of a practical assignment for the **Operating Systems** course at the **School of Engineering of the University of Buenos Aires (FIUBA)**.

---

### Acknowledgements

I would like to thank Professors Mariano Méndez, Emmanuel Espina and Patricio Iribarne Catella, Teaching Assistant Lihuén Carranza, who reviewed the assignments, and Luca Ezequiel Ranieli and Juan Ignacio Lomanto, my teammates for the assignments.
