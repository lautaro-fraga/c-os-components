<p align="right">
  <a href="README.md">English</a> | <b>Español</b>
</p>

# Shell en C

Implementación de una shell de Unix desarrollada en C como parte de un trabajo práctico de Sistemas Operativos. La shell soporta ejecución de binarios, redirecciones, pipes, expansión de variables, variables de entorno temporales, procesos en segundo plano y distintos comandos built-in.

**Tecnologías utilizadas:** C, Unix, POSIX.

---

### Funcionalidades

La shell implementa las siguientes funcionalidades:

* Ejecución de binarios con búsqueda en `$PATH`, con y sin argumentos.
* Redirecciones de entrada y salida:

  * `<` — redirección de entrada estándar.
  * `>` — redirección de salida estándar.
  * `2>` — redirección de error estándar.
  * `2>&1` — redirección de error estándar a la salida estándar.
* Pipes, incluyendo pipes anidados.
* Expansión de variables al ejecutar comandos. Las variables inexistentes se reemplazan por una cadena vacía.
* Variables de entorno temporales para la ejecución de comandos.
* Pseudo-variable `$?`, que permite acceder al código de salida del comando anterior.
* Comandos built-in:

  * `cd`
  * `exit`
  * `pwd`
* Ejecución de procesos en segundo plano.

---

### Conceptos de Sistemas Operativos

El proyecto trabaja con distintos conceptos fundamentales de Sistemas Operativos y Unix, incluyendo:

* Procesos
* Creación y ejecución de procesos
* File descriptors
* Redirecciones
* Pipes
* Variables de entorno
* Señales
* Procesos en primer y segundo plano
* Comandos built-in

---

### Compilación y Ejecución

Para compilar el proyecto:

```bash
make
```

Para correr la shell:

```bash
./sh
```

---

### Pruebas

El proyecto incluye una suite de pruebas para verificar el correcto funcionamiento de las distintas funcionalidades de la shell.

Para ejecutar todas las pruebas:

```bash
make test
```

Para ejecutar una única prueba:

```bash
make test-TEST_NAME
```

Por ejemplo:

```bash
make test-env_empty_variable
```

---

### Repositorio del Trabajo Práctico

El proyecto está basado en el esqueleto proporcionado para el [TP: Shell](https://fisop.github.io/website/tps/shell) de la materia **Sistemas Operativos - FIUBA**.

---

### Contexto Académico

Este proyecto fue desarrollado como parte de un trabajo práctico de la materia **Sistemas Operativos** de la **Facultad de Ingeniería de la Universidad de Buenos Aires (FIUBA)**.

---

### Agradecimientos

Agradezco a los profesores Mariano Méndez y Emmanuel Espina y Patricio Iribarne Catella, a la ayudante Lihuén Carranza, que fue la correctora de los trabajos prácticos, y a Luca Ezequiel Ranieli y Juan Ignacio Lomanto, quienes fueron mis compañeros en los trabajos prácticos.


