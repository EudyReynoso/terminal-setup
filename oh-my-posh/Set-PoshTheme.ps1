function Set-PoshTheme {
    param(
        [Parameter(Mandatory)]
        [string]$Name
    )

    # Carpeta de temas: la del repo terminal-setup (única fuente de verdad).
    $themesFolder = if ($global:OmpThemesDir) { $global:OmpThemesDir }
                    elseif ($env:OMP_THEMES_DIR) { $env:OMP_THEMES_DIR }
                    else {
                        @(
                            (Join-Path $HOME 'Documents\terminal-setup\oh-my-posh\themes'),
                            (Join-Path $HOME 'Documents\terminal-septup\oh-my-posh\themes')
                        ) | Where-Object { Test-Path -LiteralPath $_ } | Select-Object -First 1
                    }

    if (-not $themesFolder -or -not (Test-Path -LiteralPath $themesFolder)) {
        Write-Host "No encontré la carpeta de temas: $themesFolder" -ForegroundColor Red
        return
    }

    # Busca en todas las subcarpetas por nombre de tema o por nombre de archivo completo.
    $themeFile = Get-ChildItem -LiteralPath $themesFolder -Filter '*.omp.json' -File -Recurse -ErrorAction SilentlyContinue |
        Where-Object {
            $_.Name -eq $Name -or
            ($_.Name -replace '\.omp\.json$', '') -eq $Name -or
            $_.BaseName -eq $Name
        } |
        Select-Object -First 1

    if (-not $themeFile) {
        Write-Host "No encontré el tema '$Name' en $themesFolder" -ForegroundColor Red
        Write-Host 'Temas disponibles:' -ForegroundColor Yellow
        Get-ChildItem -LiteralPath $themesFolder -Filter '*.omp.json' -File -Recurse |
            Sort-Object Name |
            ForEach-Object { Write-Host "  $($_.Name -replace '\.omp\.json$', '')" }
        return
    }

    $env:POSH_THEME = $themeFile.FullName
    oh-my-posh init pwsh --config $themeFile.FullName | Invoke-Expression
    Write-Host "Tema cambiado a: $($themeFile.BaseName)" -ForegroundColor Green
}

function Get-PoshTheme {
    $themesFolder = if ($global:OmpThemesDir) { $global:OmpThemesDir }
                    elseif ($env:OMP_THEMES_DIR) { $env:OMP_THEMES_DIR }
                    else {
                        @(
                            (Join-Path $HOME 'Documents\terminal-setup\oh-my-posh\themes'),
                            (Join-Path $HOME 'Documents\terminal-septup\oh-my-posh\themes')
                        ) | Where-Object { Test-Path -LiteralPath $_ } | Select-Object -First 1
                    }

    if (-not $themesFolder -or -not (Test-Path -LiteralPath $themesFolder)) {
        Write-Host "No encontré la carpeta de temas: $themesFolder" -ForegroundColor Red
        return
    }

    Get-ChildItem -LiteralPath $themesFolder -Filter '*.omp.json' -File -Recurse |
        Sort-Object FullName |
        ForEach-Object { $_.FullName.Substring($themesFolder.Length + 1) }
}
