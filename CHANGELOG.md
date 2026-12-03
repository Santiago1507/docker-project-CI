# Changelog

Todos los cambios relevantes de este proyecto se documentan en este archivo.

El formato sigue [Keep a Changelog](https://keepachangelog.com/es-ES/1.1.0/) y el
versionado sigue [Semantic Versioning 2.0.0](https://semver.org/lang/es/).

## [Unreleased]

Sin cambios pendientes después de la entrega final.

## [2.0.0] - 2026-12-08

### Added

- Documento final consolidado de los escenarios 7 y 8.
- Segundo servicio de integración continua en la nube con CircleCI.
- Publicación de las imágenes de WordPress y MySQL en GitHub Container Registry
  desde CircleCI.
- Comparación de Jenkins, GitHub Actions y CircleCI con tiempos medidos.
- Registro de ocho problemas reales con causa, solución, prevención y evidencia.
- Guion de sustentación y checklist de evidencias.
- Etiquetas semánticas para las versiones históricas del repositorio.

### Changed

- Se consolidó la documentación de las entregas 1, 2 y 3 en un solo documento.
- Se documentó el flujo completo: GitHub, Jenkins, GitHub Actions, CircleCI y GHCR.
- Se actualizó el README con los enlaces a los servicios de CI y al video.

### Fixed

- Se dejó trazabilidad explícita entre cada versión y su commit.

## [1.1.0] - 2026-11-17

### Added

- Integración de Jenkins mediante `Jenkinsfile` con etapas Checkout, Build y Test.
- Job `entrega-semana3-ci` con disparo automático por Poll SCM.
- Credenciales de Jenkins para GitHub, MySQL y WordPress.
- Script `jenkins/scripts/verify-communication.sh` para la prueba de integración.

### Changed

- `docker-compose.yml` admite nombres de contenedor y puerto configurables para
  evitar colisiones entre la ejecución local, Jenkins y los servicios en la nube.

### Fixed

- Corrección del script de verificación de GitHub Actions que fallaba con
  `exit code 23` por el uso de `curl | grep -q` junto con `set -o pipefail`.

## [1.0.1] - 2026-11-17

### Fixed

- `fix: github fails`: el script `.github/scripts/verify-communication.sh` ahora
  captura el HTML y compara el texto sin cerrar la tubería de `curl`.
- Se agregaron mensajes de diagnóstico y `docker compose logs` cuando la página
  de prueba no está disponible.

## [1.0.0] - 2026-11-17

### Added

- Pipeline de Jenkins como código (`Jenkinsfile`).
- Imagen propia de Jenkins con plugins, Docker CLI y Docker Compose.
- Job de Jenkins con Poll SCM y bloque `post` de limpieza.

### Changed

- El proyecto pasa de validación manual a integración continua con Jenkins.

## [0.3.0] - 2026-11-09

### Added

- Merge del pull request #1 con la documentación y el Dockerfile de la entrega 1.
- Guía paso a paso y diagrama de arquitectura.

## [0.2.0] - 2026-11-09

### Added

- `Dockerfile` propio para WordPress con WP-CLI, cliente MySQL y mu-plugin.
- `db/Dockerfile` e `init.sql` para MySQL 8.0.
- `docker-compose.yml` con red interna, volúmenes y healthcheck.
- Documentación inicial y comandos de operación.

## [0.1.0] - 2026-11-05

### Added

- Estructura inicial del repositorio.
- Primer commit del proyecto de integración continua.

[Unreleased]: https://github.com/Santiago1507/docker-project-CI/compare/v2.0.0...HEAD
[2.0.0]: https://github.com/Santiago1507/docker-project-CI/releases/tag/v2.0.0
[1.1.0]: https://github.com/Santiago1507/docker-project-CI/compare/v1.0.1...v1.1.0
[1.0.1]: https://github.com/Santiago1507/docker-project-CI/compare/v1.0.0...v1.0.1
[1.0.0]: https://github.com/Santiago1507/docker-project-CI/compare/v0.3.0...v1.0.0
[0.3.0]: https://github.com/Santiago1507/docker-project-CI/compare/v0.2.0...v0.3.0
[0.2.0]: https://github.com/Santiago1507/docker-project-CI/compare/v0.1.0...v0.2.0
[0.1.0]: https://github.com/Santiago1507/docker-project-CI/releases/tag/v0.1.0
