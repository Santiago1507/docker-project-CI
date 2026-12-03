#!/usr/bin/env bash
# Etiqueta las versiones semánticas del proyecto sobre los commits existentes.
# Uso:
#   bash scripts/etiquetar-versiones.sh          # solo etiquetas locales
#   bash scripts/etiquetar-versiones.sh --push   # etiquetas + push a origin
#
# Antes de crear v2.0.0, confirme que el commit de cierre ya está en HEAD.

set -euo pipefail

PUSH=0
if [ "${1:-}" = "--push" ]; then
  PUSH=1
fi

if ! git rev-parse --show-toplevel >/dev/null 2>&1; then
  echo "Ejecute este script dentro del repositorio docker-project-CI." >&2
  exit 1
fi

crear_etiqueta() {
  local version="$1"
  local commit="$2"
  local mensaje="$3"

  if git rev-parse "$version" >/dev/null 2>&1; then
    echo "La etiqueta $version ya existe. Se omite."
    return
  fi

  if ! git cat-file -e "${commit}^{commit}" 2>/dev/null; then
    echo "No se encontró el commit $commit para $version. Se omite."
    return
  fi

  git tag -a "$version" "$commit" -m "$mensaje"
  echo "Etiqueta creada: $version -> $commit"
}

echo "Repositorio: $(git rev-parse --show-toplevel)"

crear_etiqueta "v0.1.0" "af44ae9" "Estructura inicial del proyecto"
crear_etiqueta "v0.2.0" "87713d7" "Dockerfile, Compose y documentacion de la entrega 1"
crear_etiqueta "v0.3.0" "1076aa1" "Merge del pull request #1"
crear_etiqueta "v1.0.0" "3224338" "Pipeline de Jenkins y job de integracion continua"
crear_etiqueta "v1.0.1" "eee2d6c" "Correccion del script de GitHub Actions (exit code 23)"
crear_etiqueta "v1.1.0" "a976a1a" "Merge del pull request #2 con la integracion de Jenkins"
crear_etiqueta "v2.0.0" "HEAD" "Entrega final: CI en la nube, publicacion de imagenes y documento consolidado"

echo
echo "Etiquetas locales:"
git tag -n

if [ "$PUSH" -eq 1 ]; then
  echo
  echo "Publicando etiquetas en origin..."
  git push origin --tags
  echo "Etiquetas publicadas. Verifique en GitHub > Code > Tags."
else
  echo
  echo "Para publicarlas ejecute:"
  echo "  git push origin --tags"
fi
