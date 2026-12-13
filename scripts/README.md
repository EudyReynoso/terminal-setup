# Scripts

- `install.ps1`: publica `Set-PoshTheme.ps1` en `~/.config/ohmyposh/`. Con `-Full` instala además el perfil de PowerShell, respaldando el anterior con una marca de tiempo. No copia temas: el perfil los carga desde `oh-my-posh/themes/`.
- `validate-themes.ps1`: recorre todos los temas del repositorio y comprueba con `oh-my-posh print primary` que rendericen sin errores. Devuelve código de salida 1 si alguno falla, útil para CI.

Tabby y Windows Terminal se restauran manualmente para evitar reemplazar sus configuraciones sin que lo decidas.
