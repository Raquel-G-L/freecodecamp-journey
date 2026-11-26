<#
.SYNOPSIS
    Sube a GitHub un ejercicio completado en freeCodeCamp.

.DESCRIPTION
    Crea un commit con el nombre del ejercicio y la fecha actual, y hace push.
    Funciona tanto con git en el PATH como con el Git incluido en GitHub Desktop.

.EXAMPLE
    .\scripts\sync.ps1 "formulario con validación"
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory = $true, Position = 0)]
    [ValidateNotNullOrEmpty()]
    [string]$Nombre
)

function Resolve-Git {
    $fromPath = Get-Command git -ErrorAction SilentlyContinue
    if ($fromPath) { return $fromPath.Source }

    $desktop = Get-ChildItem -Path (Join-Path $env:LOCALAPPDATA 'GitHubDesktop') `
        -Directory -Filter 'app-*' -ErrorAction SilentlyContinue |
        Sort-Object Name -Descending |
        ForEach-Object { Join-Path $_.FullName 'resources\app\git\cmd\git.exe' } |
        Where-Object { Test-Path $_ } |
        Select-Object -First 1

    if ($desktop) { return $desktop }

    throw 'No se encontró git.exe. Instala Git for Windows o GitHub Desktop.'
}

function Invoke-Git {
    param([Parameter(ValueFromRemainingArguments = $true)][string[]]$GitArgs)

    & $script:GitBin @GitArgs
    if ($LASTEXITCODE -ne 0) {
        throw "Git falló (código $LASTEXITCODE) al ejecutar: git $($GitArgs -join ' ')"
    }
}

$script:GitBin = Resolve-Git

# Trabajar siempre desde la raíz del repositorio.
$repoRoot = Split-Path -Parent $PSScriptRoot
Set-Location -Path $repoRoot -ErrorAction Stop

& $script:GitBin rev-parse --is-inside-work-tree | Out-Null
if ($LASTEXITCODE -ne 0) {
    throw "No hay repositorio Git en $repoRoot. Ejecuta 'git init' primero."
}

$fecha = Get-Date -Format 'yyyy-MM-dd'
$mensaje = "FCC: $Nombre ($fecha)"

Invoke-Git add -A

# git diff --cached --quiet: 0 = sin cambios, 1 = hay cambios
& $script:GitBin diff --cached --quiet
if ($LASTEXITCODE -eq 0) {
    Write-Host 'No hay cambios nuevos. ¿Pegaste el código en la carpeta del proyecto?' -ForegroundColor Yellow
    return
}

Invoke-Git commit -m $mensaje

$branch = (& $script:GitBin rev-parse --abbrev-ref HEAD).Trim()

# git config devuelve 1 en silencio si la clave no existe: sin stderr que moleste.
& $script:GitBin config "branch.$branch.remote" | Out-Null
$tieneRemote = ($LASTEXITCODE -eq 0)
& $script:GitBin config "branch.$branch.merge" | Out-Null
$tieneMerge = ($LASTEXITCODE -eq 0)

if (-not $tieneRemote -or -not $tieneMerge) {
    Write-Host "Sin upstream configurado: publicando la rama '$branch' en origin." -ForegroundColor Cyan
    Invoke-Git push -u origin $branch
} else {
    Invoke-Git push
}

Write-Host "OK -> $mensaje" -ForegroundColor Green
