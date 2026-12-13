# ==========================================
# POWERSHELL PROFILE
# ==========================================

# ------------------------------------------
# TERMINAL ICONS
# ------------------------------------------

Import-Module Terminal-Icons -ErrorAction SilentlyContinue

# ------------------------------------------
# PSREADLINE
# ------------------------------------------

if (-not (Get-Module -Name PSReadLine)) {
    Import-Module PSReadLine -ErrorAction SilentlyContinue
}

Set-PSReadLineOption -EditMode Windows
Set-PSReadLineOption -PredictionSource History
Set-PSReadLineOption -PredictionViewStyle ListView
Set-PSReadLineOption -HistoryNoDuplicates

Set-PSReadLineKeyHandler -Key Tab -Function MenuComplete
Set-PSReadLineKeyHandler -Key UpArrow -Function HistorySearchBackward
Set-PSReadLineKeyHandler -Key DownArrow -Function HistorySearchForward

# PSReadLine colors
Set-PSReadLineOption -Colors @{
    Command                 = '#8BE9FD'
    Parameter               = '#FFB86C'
    String                  = '#F1FA8C'
    Number                  = '#BD93F9'
    Operator                = '#FF79C6'
    Variable                = '#50FA7B'
    Type                    = '#8BE9FD'
    Comment                 = '#6272A4'
    Keyword                 = '#FF79C6'
    InlinePrediction        = '#6272A4'
    ListPrediction          = '#F8F8F2'
    Selection               = '#44475A'
}

# Selected prediction background (foreground #8BE9FD over #0A0E19)
Set-PSReadLineOption -Colors @{
    ListPredictionSelected = "`e[38;2;10;14;25;48;2;139;233;253m"
}

# ------------------------------------------
# EZA
# ------------------------------------------

if (Get-Command eza -ErrorAction SilentlyContinue) {
    $env:EZA_COLORS = "hd=0"

    # Remove conflicting aliases (functions override aliases only if the alias is gone)
    Remove-Item -Path Alias:ls -Force -ErrorAction SilentlyContinue

    function ls {
        eza --icons @args
    }

    function ll {
        eza -lah --icons --git @args
    }

    function la {
        eza -a --icons @args
    }

    function lt {
        eza --tree --level=2 --icons @args
    }
}

# ------------------------------------------
# BAT
# ------------------------------------------

Remove-Item -Path Alias:cat -Force -ErrorAction SilentlyContinue

if (Get-Command bat -ErrorAction SilentlyContinue) {
    function cat {
        bat --paging=never @args
    }
}
else {
    function cat {
        Get-Content @args
    }
}

# ------------------------------------------
# ZOXIDE
# ------------------------------------------

if (Get-Command zoxide -ErrorAction SilentlyContinue) {
    Invoke-Expression (& zoxide init powershell | Out-String)
}

# ------------------------------------------
# NAVIGATION
# ------------------------------------------

function .. {
    Set-Location ..
}

function ... {
    Set-Location ../..
}

function .... {
    Set-Location ../../..
}

# ------------------------------------------
# GIT
# ------------------------------------------

# Remove conflicting aliases first (gc/gl/gp are ReadOnly, so -Force is required)
Remove-Item -Path Alias:gc, Alias:gl, Alias:gp -Force -ErrorAction SilentlyContinue

function gs {
    git status @args
}

function ga {
    git add @args
}

function gaa {
    git add .
}

function gc {
    git commit @args
}

function gp {
    git push @args
}

function gl {
    git log --oneline --graph --decorate --all @args
}

function gb {
    git branch @args
}

function gco {
    git checkout @args
}

# ------------------------------------------
# OH MY POSH - RUTAS Y HERRAMIENTAS
# ------------------------------------------

# Carpeta de temas: vive dentro del repo terminal-setup (única fuente de verdad).
# Se prueban varias rutas para sobrevivir a un cambio de nombre de la carpeta.
$global:OmpThemesDir = @(
    (Join-Path $HOME 'Documents\terminal-setup\oh-my-posh\themes'),
    (Join-Path $HOME 'Documents\terminal-septup\oh-my-posh\themes'),
    (Join-Path $HOME 'terminal-setup\oh-my-posh\themes')
) | Where-Object { Test-Path -LiteralPath $_ } | Select-Object -First 1

$OmpToolkit = Join-Path $HOME '.config\ohmyposh\Set-PoshTheme.ps1'
if (Test-Path -LiteralPath $OmpToolkit) {
    . $OmpToolkit
}

# ------------------------------------------
# OH MY POSH - THEME GALLERY
# ------------------------------------------

function Show-PoshThemes {

    $Path = $global:OmpThemesDir
    if (-not $Path) {
        Write-Host 'No encontré la carpeta de temas. Revisa $global:OmpThemesDir en el perfil.' -ForegroundColor Red
        return
    }

    $themes = Get-ChildItem -LiteralPath $Path -Filter '*.omp.json' -File -Recurse |
        Sort-Object FullName

    Clear-Host

    Write-Host "`n  OH MY POSH THEME GALLERY" -ForegroundColor Cyan
    Write-Host "  $($themes.Count) themes`n" -ForegroundColor DarkGray

    foreach ($theme in $themes) {

        $relative = $theme.FullName.Substring($Path.Length + 1)

        Write-Host "`n  ━━━ $relative ━━━" -ForegroundColor Magenta

        & oh-my-posh print preview --force --config $theme.FullName

        Write-Host "`n"
    }

    Write-Host "`n  END OF GALLERY" -ForegroundColor Cyan
}

# ------------------------------------------
# OH MY POSH - INITIALIZATION
# ------------------------------------------

$ompConfig = if ($global:OmpThemesDir) { Join-Path $global:OmpThemesDir 'eclipse\eclipse-monokai.omp.json' }

if ($ompConfig -and (Test-Path -LiteralPath $ompConfig)) {
    $env:POSH_THEME = $ompConfig
    oh-my-posh init pwsh --config $ompConfig | Invoke-Expression
}

# >>> intelligent-terminal shell-integration >>>
# Auto-generated by Intelligent Terminal. Do not edit between markers.
# Documents is resolved at runtime so this survives OneDrive Known
# Folder Move and is a silent no-op on machines without IT installed.
$__it_si = Join-Path ([Environment]::GetFolderPath('MyDocuments')) 'PowerShell\shell-integration_v15.ps1'
if (Test-Path -LiteralPath $__it_si) { . $__it_si }
Remove-Variable __it_si -ErrorAction SilentlyContinue
# <<< intelligent-terminal shell-integration <<<
