# Oh My Posh

Todos mis temas viven aquí, dentro del repositorio, en [`themes/`](themes/). El perfil de PowerShell resuelve la carpeta en tiempo de ejecución (`$global:OmpThemesDir`) y carga el tema `eclipse/eclipse-monokai.omp.json` al iniciar.

Requisitos: Oh My Posh y una Nerd Font instalada (ver [`../fonts/README.md`](../fonts/README.md)).

## Uso

```powershell
# Cambiar de tema en la sesión actual
Set-PoshTheme eclipse-new

# Ver la galería completa con una vista previa de cada tema
Show-PoshThemes

# Listar los temas disponibles con su ruta relativa
Get-PoshTheme
```

`Set-PoshTheme` busca el tema por nombre en todas las subcarpetas, así que no hace falta escribir la ruta ni la extensión. Si el nombre no existe, muestra la lista de temas disponibles.

## Catálogo

### Eclipse (familia principal)

Todas son la misma plantilla de 8 segmentos, cambiando solo la paleta.

| Tema | Archivo | Notas |
| --- | --- | --- |
| `eclipse-monokai` | [`eclipse/eclipse-monokai.omp.json`](themes/eclipse/eclipse-monokai.omp.json) | Tema que cargo por defecto. |
| `eclipse-new` | [`eclipse/eclipse-new.omp.json`](themes/eclipse/eclipse-new.omp.json) | Plantilla de referencia de la familia. |
| `eclipse` | [`eclipse/eclipse.omp.json`](themes/eclipse/eclipse.omp.json) | Variante con paleta Catppuccin. |
| `eclipse-ayaka` | [`eclipse/eclipse-ayaka.omp.json`](themes/eclipse/eclipse-ayaka.omp.json) | |
| `eclipse-weimar` | [`eclipse/eclipse-weimar.omp.json`](themes/eclipse/eclipse-weimar.omp.json) | |
| `eclipse-clonewars` | [`eclipse/eclipse-clonewars.omp.json`](themes/eclipse/eclipse-clonewars.omp.json) | |
| `eclipse-forest-night` | [`eclipse/eclipse-forest-night.omp.json`](themes/eclipse/eclipse-forest-night.omp.json) | |
| `eclipse-851` | [`eclipse/eclipse-851.omp.json`](themes/eclipse/eclipse-851.omp.json) | Paleta violeta. |
| `eclipse-autum` | [`eclipse/eclipse-autum.omp.json`](themes/eclipse/eclipse-autum.omp.json) | Paleta otoñal. |
| `eclipse-Dracula` | [`eclipse/eclipse-Dracula.omp.json`](themes/eclipse/eclipse-Dracula.omp.json) | Paleta Dracula. |
| `eclipse-horizon` | [`eclipse/eclipse-horizon.omp.json`](themes/eclipse/eclipse-horizon.omp.json) | Paleta Horizon. |
| `eclipse-VioletTide` | [`eclipse/eclipse-VioletTide.omp.json`](themes/eclipse/eclipse-VioletTide.omp.json) | Paleta Violet Tide. |

### Otras familias

| Tema | Archivo | Descripción |
| --- | --- | --- |
| `catppuccin_macchiato` | [`catppuccin/catppuccin_macchiato.omp.json`](themes/catppuccin/catppuccin_macchiato.omp.json) | Prompt minimalista con paleta Catppuccin Macchiato. |
| `moden` | [`moden/moden.omp.json`](themes/moden/moden.omp.json) | Prompt de 17 segmentos con iconos de lenguajes, Docker, Kubernetes y hora. |

### Experimental

| Tema | Archivo | Descripción |
| --- | --- | --- |
| `polar` | [`experimental/polar.omp.json`](themes/experimental/polar.omp.json) | Prueba en curso. |
| `test-diamond` | [`experimental/test-diamond.omp.json`](themes/experimental/test-diamond.omp.json) | Prueba de estilo diamond. |
| `test-v2` | [`experimental/test-v2.omp.json`](themes/experimental/test-v2.omp.json) | Prueba de la versión 2 del esquema. |

### Archivo

| Tema | Archivo | Descripción |
| --- | --- | --- |
| `eclipse-legacy-v1` | [`archive/eclipse-legacy-v1.omp.json`](themes/archive/eclipse-legacy-v1.omp.json) | Primera versión del tema Eclipse, conservada como referencia. |

## Añadir un tema

1. Crea el archivo en la carpeta de la familia que corresponda, por ejemplo `themes/eclipse/mi-tema.omp.json`.
2. Copia la paleta de un tema existente y ajusta los colores.
3. Ejecuta `../scripts/validate-themes.ps1` para comprobar que renderiza.
4. Commit y push. El perfil lo detecta sin tocar nada más.

## Cómo se resuelve la ruta

El perfil prueba, en orden:

1. `~/Documents/terminal-setup/oh-my-posh/themes`
2. `~/Documents/terminal-septup/oh-my-posh/themes`
3. `~/terminal-setup/oh-my-posh/themes`

La primera que exista se guarda en `$global:OmpThemesDir`. Así el perfil sigue funcionando aunque renombres la carpeta del repositorio.
