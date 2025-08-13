# Define los objetivos que no producen archivos para evitar conflictos con archivos del mismo nombre.
.PHONY: help up-all up-api up-db down down-api down-db logs clean up-prod down-prod logs-prod clean-prod

# --- Comandos para Levantar Servicios ---

up-all:
	@echo "Levantando todos los servicios (API y DB)..."
	docker-compose up --build -d

up-api:
	@echo "Levantando solo el servicio de la API..."
	docker-compose up --build -d api

up-db:
	@echo "Levantando solo la base de datos..."
	docker-compose up -d db

# --- Comandos para Detener Servicios ---

down:
	@echo "Deteniendo y limpiando todos los servicios (contenedores y volúmenes)..."
	docker-compose down -v --remove-orphans

down-prod:
	@echo "Deteniendo y limpiando todos los servicios de PRODUCCIÓN..."
	docker-compose -f docker-compose.prod.yml down -v --remove-orphans

down-api:
	@echo "Deteniendo solo el servicio de la API..."
	docker-compose stop api

down-db:
	@echo "Deteniendo solo la base de datos..."
	docker-compose stop db

# --- Comandos para Entorno de Producción (con volúmenes nombrados) ---

up-prod:
	@echo "Levantando todos los servicios para PRODUCCIÓN (API y DB)..."
	docker-compose -f docker-compose.prod.yml up --build -d

logs-prod:
	@echo "Mostrando logs de PRODUCCIÓN..."
	docker-compose -f docker-compose.prod.yml logs -f api db

# --- Comandos de Utilidad ---

logs:
	@echo "Mostrando logs..."
	docker-compose logs -f api db

clean-prod: down-prod
	@echo "Limpieza completa del entorno de PRODUCCIÓN (sinónimo de 'down-prod')."

clean:
	@echo "Limpiando entorno Docker (contenedores, redes y volúmenes)..."
	docker-compose down -v --remove-orphans

# --- Ayuda ---

# Ayuda: Muestra los comandos disponibles.
help:
	@echo "Comandos de Make disponibles:"
	@echo "\n--- Levantar Servicios ---"
	@echo "  up-all     -> Levanta y construye todos los servicios (API y DB)."
	@echo "  up-api     -> Levanta solo la API (asume que la DB ya corre)."
	@echo "  up-db      -> Levanta solo la base de datos."
	@echo "\n--- Detener Servicios ---"
	@echo "  down       -> Detiene y elimina TODOS los servicios y volúmenes."
	@echo "  down-api   -> Detiene solo la API."
	@echo "  down-db    -> Detiene solo la base de datos."
	@echo "\n--- Utilidades ---"
	@echo "  logs       -> Muestra los logs de los servicios de desarrollo en ejecución."
	@echo "  clean      -> Limpieza completa del entorno de desarrollo (sinónimo de 'down')."
	@echo "\n--- Entorno de Producción (Volúmenes Nombrados) ---"
	@echo "  up-prod    -> Levanta y construye todos los servicios para producción."
	@echo "  down-prod  -> Detiene y elimina TODOS los servicios y volúmenes de producción."
	@echo "  logs-prod  -> Muestra los logs de los servicios de producción en ejecución."

# Establece el comando por defecto para que sea 'help' si no se especifica ninguno.
.DEFAULT_GOAL := help
