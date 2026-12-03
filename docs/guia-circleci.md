# Guía de CircleCI y GHCR

## Objetivo

Ejecutar el pipeline de CircleCI del repositorio y publicar las imágenes de WordPress y MySQL en GitHub Container Registry (GHCR).

## Requisitos

- Cuenta de CircleCI vinculada a GitHub.
- Acceso de administrador al repositorio `Santiago1507/docker-project-CI`.
- Token de GitHub con permiso `write:packages`.
- El archivo `.circleci/config.yml` en la raíz del repositorio.

## 1. Crear el token de GHCR

1. Abrir GitHub → Settings → Developer settings → Personal access tokens → Tokens (classic).
2. Generar un token con el permiso `write:packages`.
3. Copiar el token en un lugar seguro; no se vuelve a mostrar.

También se puede usar un fine-grained token con permiso de escritura sobre paquetes del repositorio.

## 2. Conectar CircleCI

1. Ingresar a https://circleci.com con la cuenta de GitHub.
2. Autorizar la GitHub App de CircleCI.
3. En Projects, seleccionar `docker-project-CI` y pulsar Set Up Project.
4. Elegir la configuración existente en el repositorio.
5. Confirmar la rama `main`.

## 3. Configurar las variables

En Project Settings → Environment Variables, crear:

| Variable | Contenido |
|---|---|
| `GHCR_USER` | Usuario de GitHub (`Santiago1507`) |
| `GHCR_TOKEN` | Token con `write:packages` |
| `GHCR_OWNER` | Propietario de las imágenes (`Santiago1507`) |

No escribir estos valores en `.circleci/config.yml`, en el README ni en capturas.

## 4. Ejecutar y verificar

1. Hacer push a `main` o usar Trigger Pipeline.
2. Verificar que `build-and-test` quede en verde.
3. Verificar que `publish-image` quede en verde.
4. Revisar GitHub → Packages y confirmar:
   - `docker-project-ci-wordpress:latest`
   - `docker-project-ci-wordpress:<sha>`
   - `docker-project-ci-db:latest`
   - `docker-project-ci-db:<sha>`

## 5. Capturas

Guardar en la carpeta de evidencias de la entrega:

| Captura | Contenido |
|---|---|
| Pipeline general | Workflow con los dos jobs |
| Job build-and-test | Steps y resultado verde |
| Job publish-image | Push a GHCR |
| GHCR | Paquetes publicados |
| Configuración | `.circleci/config.yml` visible en GitHub |

Mostrar la URL de CircleCI, el repositorio y el SHA del commit. No mostrar tokens.

## Problemas frecuentes

| Síntoma | Acción |
|---|---|
| CircleCI no detecta el proyecto | Reautorizar la GitHub App y refrescar Projects |
| Falla el login a GHCR | Verificar `GHCR_TOKEN` y el permiso `write:packages` |
| Falla `publish-image` en una rama | El job solo corre en `main` |
| No aparecen los paquetes | Revisar `GHCR_OWNER` y la configuración del paquete |
