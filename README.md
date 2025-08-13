<p align="center">
  <img src="https://nestjs.com/img/logo-small.svg" width="60" alt="NestJS logo" />
  <img src="https://www.docker.com/wp-content/uploads/2022/03/Moby-logo.png" width="70" alt="Docker logo" />
  <img src="https://upload.wikimedia.org/wikipedia/commons/2/29/Postgresql_elephant.svg" width="60" alt="PostgreSQL logo" />
</p>

<h1 align="center">Template Funcional de NestJS con Docker</h1>

<p align="center">
  ⚡️ Una plantilla robusta para iniciar proyectos con NestJS, TypeORM, PostgreSQL y Docker, con un flujo de trabajo de desarrollo flexible.
</p>

## 📋 Tabla de Contenidos

1.  [**🚀 Cómo Empezar**](#-cómo-empezar)
2.  [**⚙️ Configuración de Entorno**](#️-configuración-de-entorno)
3.  [**💻 Flujos de Desarrollo**](#-flujos-de-desarrollo)
    -   [Flujo de Producción (Todo en Docker con Volúmenes Nombrados)](#-flujo-de-producción-todo-en-docker-con-volúmenes-nombrados)
    -   [API Local + DB en Docker (Recomendado para desarrollo)](#api-local--db-en-docker-recomendado-para-desarrollo)
    -   [Todo en Docker (Para pruebas de producción)](#todo-en-docker-para-pruebas-de-producción)
4.  [**🛠️ Comandos Disponibles (Makefile)**](#️-comandos-disponibles-makefile)

---

## 🚀 Cómo Empezar

1.  **Clona o usa esta plantilla.**
2.  **Configura tu entorno**: Crea un archivo `.env` en la raíz del proyecto.
3.  **Instala dependencias**: Navega a la carpeta `back` y ejecuta `yarn` o `npm install`.
4.  **Elige un flujo de desarrollo** y sigue los pasos a continuación.

## ⚙️ Configuración de Entorno

Crea un archivo `.env` en la **raíz del proyecto** (al mismo nivel que `docker-compose.yml`). Este archivo centraliza toda la configuración. Las variables clave para Docker son:

-   `STACK_NAME`: Define un nombre único para tu proyecto en Docker. Esto es útil para evitar colisiones si tienes múltiples proyectos corriendo.
-   `DB_NAME`: Se utiliza para nombrar la base de datos PostgreSQL y también como **prefijo** para los nombres de los contenedores (ej. `Contador-api`, `Contador-db`).

```env
# /docker-nestjs/.env (Ejemplo de configuración)

# --- Configuración del Stack de Docker ---
# Nombre general para el proyecto en Docker (evita conflictos de nombres)
STACK_NAME=backend-contaduria

# --- Configuración de la Base de Datos ---
# Usado para el nombre de la BD y como prefijo para los contenedores (ej: Contador-api, Contador-db)
DB_NAME=Contador
DB_PASSWORD=tu-contraseña-segura
DB_PORT=5432
DB_USERNAME=postgres
# Para desarrollo local (API en tu máquina), el host es 'localhost'.
# Docker Compose lo sobrescribirá a 'db' para la comunicación entre contenedores.
DB_HOST=localhost

# --- Configuración de la Aplicación NestJS ---
PORT=3001
JWT_SECRET=cambia-esta-clave-por-una-tuya-muy-larga
EMAIL_SENDER=tu-email@gmail.com
EMAIL_SENDER_PASS=tu-app-password

# --- Opcional: Para producción o bases de datos en la nube ---
# Si tu proveedor de base de datos te da una URL de conexión, úsala aquí.
# La aplicación dará prioridad a DATABASE_URL si existe, ignorando las variables anteriores.
# DATABASE_URL=postgres://user:password@host:port/dbname
```

## 💻 Flujos de Desarrollo

### 📦 Flujo de Producción (Todo en Docker con Volúmenes Nombrados)

Este es el modo ideal para desplegar la aplicación en un servidor o en la máquina de un cliente. Utiliza volúmenes nombrados de Docker para la base de datos, asegurando que los datos persistan de forma segura y desacoplada del código fuente.

1.  Asegúrate de que tu archivo `.env` esté configurado para producción.
2.  Levanta todos los servicios con un solo comando: `make up-prod`.

La API estará disponible en `http://localhost:${PORT}`. Los datos de la base de datos se guardarán en un volumen gestionado por Docker, protegiéndolos contra borrados accidentales del código.

### API Local + DB en Docker (Recomendado para desarrollo)

1.  Levanta solo la base de datos: `make up-db`
2.  Navega a la carpeta del backend: `cd back`
3.  Inicia la API en modo de desarrollo con Hot Reload: `yarn start:dev`

La API se conectará a la base de datos a través de `localhost:${DB_PORT}`.

### Todo en Docker (Para pruebas de producción)

1.  Levanta todos los servicios (API y DB) en contenedores: `make up-all`.

La API estará disponible en `http://localhost:${PORT}`. Los contenedores se comunican entre sí a través de la red interna de Docker.

## 🛠️ Comandos Disponibles (Makefile)

| Comando       | Descripción                                                    |
| :------------ | :------------------------------------------------------------- |
| `make up-prod`  | **(Producción)** Construye y levanta todos los contenedores con volúmenes nombrados. |
| `make down-prod`| **(Producción)** Detiene y elimina contenedores y volúmenes de producción. |
| `make logs-prod`| **(Producción)** Muestra los logs de los contenedores de producción. |
| `make up-all`   | Construye y levanta todos los contenedores (API y DB).         |
| `make up-api`   | Levanta solo el contenedor de la API (la DB debe estar corriendo). |
| `make up-db`    | Levanta solo el contenedor de la base de datos.                |
| `make down`     | Detiene y elimina todos los contenedores y volúmenes.          |
| `make down-api` | Detiene solo el contenedor de la API.                          |
| `make down-db`  | Detiene solo el contenedor de la base de datos.                |
| `make logs`     | Muestra los logs de los contenedores en tiempo real.           |
| `make clean`    | Realiza una limpieza completa (sinónimo de `down`).            |

---

Creado con ❤️ por Héctor Balan — listo para ser reutilizado y adaptado a cualquier proyecto NestJS 2025.
