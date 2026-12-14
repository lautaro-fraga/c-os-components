<p align="right">
  <a href="README.md">English</a> | <b>Español</b>
</p>

# Filesystem

Implementación de un sistema de archivos en memoria con soporte FUSE, desarrollado en C como parte de un trabajo práctico de Sistemas Operativos.

**Tecnologías utilizadas:** C, FUSE, POSIX, Unix, Docker.

---

### Funcionalidades

El sistema de archivos implementa las siguientes funcionalidades:

* Operaciones sobre archivos y directorios:

  * Crear y eliminar archivos.
  * Crear y eliminar directorios.
  * Leer y escribir el contenido de archivos.
  * Truncar archivos.
  * Listar entradas de directorios.
* Metadatos de archivos:

  * Timestamps de acceso, modificación y cambio.
  * Permisos, propietario y grupo.
  * Tamaño y tipo de archivo.
* Resolución de rutas para el directorio raíz y subdirectorios de un nivel.
* Administración de inodos en memoria con referencias al directorio padre.
* Persistencia en disco:

  * Serialización del estado al ejecutar `flush` y al desmontar.
  * Restauración del estado al iniciar el sistema de archivos.
  * Archivo de persistencia configurable mediante `--filedisk`.
* Ejecución a través de FUSE o Docker cuando FUSE no está instalado en el host.

---

### Conceptos de Sistemas Operativos

El proyecto trabaja con distintos conceptos fundamentales de Sistemas Operativos, incluyendo:

* Sistemas de archivos
* Inodos
* Directorios y rutas
* Descriptores de archivo
* Permisos y propiedad
* Metadatos y timestamps
* Operaciones de lectura y escritura
* Persistencia
* Serialización
* FUSE

---

### Compilación y Ejecución

Para compilar el proyecto:

```bash
make
```

Si FUSE no está disponible en el host, `make` construye la imagen Docker y compila el binario dentro del contenedor.

Crear un directorio de montaje e iniciar el sistema de archivos:

```bash
mkdir prueba
./fisopfs prueba/
```

Para utilizar un archivo de persistencia personalizado:

```bash
./fisopfs prueba/ --filedisk nuevo_disco.fisopfs
```

Para verificar que el sistema de archivos está montado:

```bash
mount | grep fisopfs
```

Para utilizar el directorio montado desde otra terminal:

```bash
cd prueba
ls -al
```

Para desmontarlo:

```bash
sudo umount prueba
```

---

### Pruebas

El proyecto incluye pruebas de integración mediante shell para verificar atributos, operaciones de lectura y escritura, unlink, creación y eliminación de directorios, rutas anidadas y restricciones del sistema de archivos.

Para ejecutar todas las pruebas:

```bash
make test
```

El target de pruebas utiliza Docker y `/dev/fuse` automáticamente.

Para formatear el código fuente:

```bash
make format
```

---

### Docker

El `Makefile` provee los siguientes targets:

* `build`: crea la imagen con las dependencias de FUSE.
* `run`: crea un contenedor y abre una shell.
* `exec`: permite conectarse al contenedor existente.

Dentro del contenedor, el proyecto puede compilarse y ejecutarse con:

```bash
make
./fisopfs -f ./prueba
```

---

### Repositorio del Trabajo Práctico

El proyecto está basado en el esqueleto proporcionado para el [TP: filesystem](https://fisop.github.io/website/tps/filesystem) de la materia **Sistemas Operativos - FIUBA**.

---

### Contexto Académico

Este proyecto fue desarrollado como parte de un trabajo práctico de la materia **Sistemas Operativos** de la **Facultad de Ingeniería de la Universidad de Buenos Aires (FIUBA)**.

---

### Agradecimientos

Agradezco a los profesores Mariano Méndez y Emmanuel Espina y Patricio Iribarne Catella, a la ayudante Lihuén Carranza, que fue la correctora de los trabajos prácticos, y a Luca Ezequiel Ranieli y Juan Ignacio Lomanto, quienes fueron mis compañeros en los trabajos prácticos.
