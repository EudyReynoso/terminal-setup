[CmdletBinding()]
param(
    # Instala también el perfil de PowerShell (hace backup del existente).
    [switch]$Full
)

$ErrorActionPreference = 'Stop'

$repo = Split-Path -Parent $PSScriptRoot
$profileDir = Join-Path ([Environment]::GetFolderPath('MyDocuments')) 'PowerShell'
$profilePath = Join-Path $profileDir 'Microsoft.PowerShell_profile.ps1'
$toolkitDir = Join-Path $HOME '.config\ohmyposh'
$toolkitPath = Join-Path $toolkitDir 'Set-PoshTheme.ps1'
$themesDir = Join-Path $repo 'oh-my-posh\themes'
$stamp = Get-Date -Format 'yyyyMMdd-HHmmss'

# Los temas viven en el repo; solo se publica la herramienta de cambio de tema.
New-Item -ItemType Directory -Path $toolkitDir -Force | Out-Null
Copy-Item (Join-Path $repo 'oh-my-posh\Set-PoshTheme.ps1') $toolkitPath -Force
Write-Host "Herramienta instalada: $toolkitPath"

if ($Full) {
    New-Item -ItemType Directory -Path $profileDir -Force | Out-Null
    if (Test-Path $profilePath) {
        Copy-Item $profilePath "$profilePath.backup-$stamp"
        Write-Host "Backup del perfil:    $profilePath.backup-$stamp"
    }
    Copy-Item (Join-Path $repo 'powershell\Microsoft.PowerShell_profile.ps1') $profilePath -Force
    Write-Host "Perfil instalado:     $profilePath"
}
else {
    Write-Host 'Perfil no modificado (usa -Full para instalarlo).'
}

$legacy = Join-Path $toolkitDir 'mythemes'
if (Test-Path -LiteralPath $legacy) {
    Write-Host ''
    Write-Warning "Existe la carpeta legacy '$legacy'. Los temas ahora se cargan desde '$themesDir'. Elimínala cuando ningún proceso la esté usando."
}

$themes = @(Get-ChildItem -LiteralPath $themesDir -Filter '*.omp.json' -File -Recurse)
Write-Host ''
Write-Host "Temas disponibles en el repo: $($themes.Count) ($themesDir)"
Write-Host 'Abre una sesión nueva de PowerShell para aplicar los cambios.'
