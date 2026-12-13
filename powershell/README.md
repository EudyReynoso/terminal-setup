# PowerShell

`Microsoft.PowerShell_profile.ps1` es el perfil que uso. Configura Oh My Posh (con galería y cambio de temas), Terminal-Icons, PSReadLine, zoxide y funciones para eza, bat y Git.

## Requisitos

PowerShell 7 (`pwsh`), Oh My Posh, Terminal-Icons, PSReadLine, zoxide, eza, bat y Git. El perfil llama a esos programas; instálalos antes de iniciar una sesión.

## Instalar

Desde la raíz del repositorio, ejecuta:

```powershell
./scripts/install.ps1          # instala solo Set-PoshTheme.ps1
./scripts/install.ps1 -Full    # instala también este perfil (con backup fechado)
```

Los temas **no se copian**: el perfil resuelve `$global:OmpThemesDir` apuntando a `../oh-my-posh/themes/` del repositorio. Si mueves o renombras el repo, revisa las rutas candidatas al inicio de la sección «OH MY POSH - RUTAS Y HERRAMIENTAS».
