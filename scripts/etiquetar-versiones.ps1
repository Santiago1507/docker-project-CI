# Etiqueta las versiones semánticas del proyecto sobre los commits existentes.
# Uso:
#   powershell -ExecutionPolicy Bypass -File scripts\etiquetar-versiones.ps1
#   powershell -ExecutionPolicy Bypass -File scripts\etiquetar-versiones.ps1 -Push
#
# Antes de crear v2.0.0, confirme que el commit de cierre de la entrega final
# ya está en HEAD. El script no modifica archivos: solo crea etiquetas locales.

param(
    [switch]$Push
)

$ErrorActionPreference = "Stop"

function Crear-Etiqueta {
    param(
        [string]$Version,
        [string]$Commit,
        [string]$Mensaje
    )

    $existente = git tag --list $Version
    if ($existente) {
        Write-Host "La etiqueta $Version ya existe. Se omite." -ForegroundColor Yellow
        return
    }

    git cat-file -e "$Commit^{commit}" 2>$null
    if ($LASTEXITCODE -ne 0) {
        Write-Host "No se encontró el commit $Commit para $Version. Se omite." -ForegroundColor Yellow
        return
    }

    git tag -a $Version $Commit -m $Mensaje
    if ($LASTEXITCODE -ne 0) {
        throw "No se pudo crear la etiqueta $Version."
    }
    Write-Host "Etiqueta creada: $Version -> $Commit" -ForegroundColor Green
}

$repo = git rev-parse --show-toplevel 2>$null
if ($LASTEXITCODE -ne 0) {
    throw "Ejecute este script dentro del repositorio docker-project-CI."
}

Write-Host "Repositorio: $repo" -ForegroundColor Cyan

Crear-Etiqueta "v0.1.0" "af44ae9" "Estructura inicial del proyecto"
Crear-Etiqueta "v0.2.0" "87713d7" "Dockerfile, Compose y documentacion de la entrega 1"
Crear-Etiqueta "v0.3.0" "1076aa1" "Merge del pull request #1"
Crear-Etiqueta "v1.0.0" "3224338" "Pipeline de Jenkins y job de integracion continua"
Crear-Etiqueta "v1.0.1" "eee2d6c" "Correccion del script de GitHub Actions (exit code 23)"
Crear-Etiqueta "v1.1.0" "a976a1a" "Merge del pull request #2 con la integracion de Jenkins"
Crear-Etiqueta "v2.0.0" "HEAD" "Entrega final: CI en la nube, publicacion de imagenes y documento consolidado"

Write-Host ""
Write-Host "Etiquetas locales:" -ForegroundColor Cyan
git tag -n

if ($Push) {
    Write-Host ""
    Write-Host "Publicando etiquetas en origin..." -ForegroundColor Cyan
    git push origin --tags
    if ($LASTEXITCODE -ne 0) {
        throw "No se pudieron publicar las etiquetas. Revise sus credenciales de GitHub."
    }
    Write-Host "Etiquetas publicadas. Verifique en GitHub > Code > Tags." -ForegroundColor Green
} else {
    Write-Host ""
    Write-Host "Para publicarlas ejecute:" -ForegroundColor Yellow
    Write-Host "  git push origin --tags" -ForegroundColor White
}
