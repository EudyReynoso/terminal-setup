$ErrorActionPreference = 'Stop'

$repo = Split-Path -Parent $PSScriptRoot
$themesDir = Join-Path $repo 'oh-my-posh\themes'

$themes = @(Get-ChildItem -LiteralPath $themesDir -Filter '*.omp.json' -File -Recurse | Sort-Object FullName)
$failed = @()

foreach ($theme in $themes) {
    $output = & oh-my-posh print primary --config $theme.FullName --shell pwsh --plain 2>&1
    if ($LASTEXITCODE -ne 0) {
        $failed += [pscustomobject]@{ Theme = $theme.FullName.Substring($themesDir.Length + 1); Error = ($output -join ' ') }
    }
}

Write-Host "Temas revisados: $($themes.Count)"

if ($failed.Count -gt 0) {
    Write-Host "Con errores: $($failed.Count)" -ForegroundColor Red
    $failed | Format-Table -AutoSize -Wrap
    exit 1
}

Write-Host 'Todos los temas renderizan correctamente.' -ForegroundColor Green
