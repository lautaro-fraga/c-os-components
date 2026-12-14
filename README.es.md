<p align="right">
  <a href="README.md">English</a> | <b>Español</b>
</p>

# Planificador de CPU para JOS

Implementación de mecanismos de planificación de procesos para JOS como parte de un trabajo práctico de Sistemas Operativos. El proyecto implementa las políticas round-robin y por prioridades, incluyendo cambio de contexto.

**Tecnologías utilizadas:** C, JOS, x86, QEMU, GDB, Unix.

---

### Funcionalidades

El proyecto implementa y evalúa las siguientes funcionalidades:

* Planificación round-robin:

  * Selección circular de procesos ejecutables.
  * Exclusión de entornos que ya se están ejecutando en otra CPU.
  * Detención de la CPU cuando no hay un entorno ejecutable disponible.
* Planificación por prioridades:

  * Selección del entorno ejecutable con la mejor prioridad.
  * Selección circular entre entornos con la misma prioridad.
  * Envejecimiento de prioridades en entornos ejecutables.
  * Herencia de prioridad en procesos hijos creados con `fork`.
* Cambio de contexto:

  * Restauración de registros de CPU desde un trap frame.
  * Transición del modo kernel al modo usuario mediante `iret`.
  * Administración de stacks de kernel y usuario.
* Compatibilidad con múltiples CPUs.
* Estadísticas de ejecución del planificador para cada entorno ejecutado.

---

### Conceptos de Sistemas Operativos

El proyecto trabaja con distintos conceptos fundamentales de Sistemas Operativos, incluyendo:

* Procesos y entornos
* Planificación de CPU
* Planificación round-robin
* Planificación por prioridades y envejecimiento
* Cambio de contexto
* Modos kernel y usuario
* Trap frames
* Interrupciones y excepciones
* Ejecución multiprocesador
* Fork y herencia de procesos

---

### Compilación y Ejecución

El planificador utiliza el modo round-robin por defecto.

Para compilar el proyecto:

```bash
make
```

Para compilar y ejecutar con una política específica:

```bash
# Round-robin
make <target> USE_RR=1

# Por prioridades
make <target> USE_PR=1
```

Para ejecutar JOS en el emulador:

```bash
make qemu-nox
```

---

### Pruebas

El proyecto incluye programas de usuario para JOS y una suite de calificación para verificar planificación, creación de procesos, multiprocesamiento, fallos de memoria, IPC y otros comportamientos del kernel.

Para ejecutar todas las pruebas:

```bash
make grade
```

Para utilizar Docker:

```bash
./dock build
./dock run
./dock exec
```

Para formatear el código fuente:

```bash
make format
```

---

### Repositorio del Trabajo Práctico

El proyecto está basado en el esqueleto proporcionado para el [TP de planificación](https://fisop.github.io/website/tps/sched) de la materia **Sistemas Operativos - FIUBA**.

---

### Contexto Académico

Este proyecto fue desarrollado como parte de un trabajo práctico de la materia **Sistemas Operativos** de la **Facultad de Ingeniería de la Universidad de Buenos Aires (FIUBA)**.

---

### Agradecimientos

Agradezco a los profesores Mariano Méndez y Emmanuel Espina y Patricio Iribarne Catella, a la ayudante Lihuén Carranza, que fue la correctora de los trabajos prácticos, y a Luca Ezequiel Ranieli y Juan Ignacio Lomanto, quienes fueron mis compañeros en los trabajos prácticos.
