# Atajos (iguales en Linux y macOS)

"Ctrl" = la tecla **física** de la esquina. En Mac, fuera de la terminal actúa como ⌘ (Karabiner); dentro de Ghostty es Ctrl.

Capas, de fuera hacia dentro. Cada capa solo usa teclas que las de dentro no necesitan:

```
Ghostty  →  herdr (prefijo Ctrl+Espacio)  →  nvim / Claude Code / shell
```

## Ghostty

| Atajo | Acción |
|---|---|
| `Ctrl+C` | copiar si hay selección; si no, interrumpir (SIGINT) |
| `Ctrl+Shift+C` / `Ctrl+Shift+V` | copiar / pegar |
| `Shift+Enter` | manda `Ctrl+J` (salto de línea en Claude Code) |
| `Ctrl+V` | se pasa a la app (Claude Code: pegar imagen; nvim: pegar) |

## herdr — prefijo `Ctrl+Espacio`

| Atajo | Acción |
|---|---|
| `prefijo ?` | ayuda |
| `prefijo c` / `prefijo n` / `prefijo p` / `prefijo 1..9` | pestaña nueva / siguiente / anterior / ir a |
| `prefijo v` / `prefijo -` | dividir vertical / horizontal |
| `prefijo h j k l` | mover foco entre paneles |
| `prefijo z` | zoom del panel |
| `prefijo x` | cerrar panel |
| `prefijo r` | modo redimensionar |
| `prefijo w` | selector de workspaces |
| `prefijo Shift+N` | workspace nuevo |
| `prefijo b` | mostrar/ocultar barra lateral |
| `prefijo e` | editar scrollback |
| `prefijo s` | ajustes |
| `prefijo q` | desacoplar (la sesión sigue viva) |
| `prefijo Shift+R` | recargar config |

## Neovim (LazyVim + atajos estilo VS Code)

| Atajo | Acción |
|---|---|
| `Ctrl+P` | buscar archivos |
| `Ctrl+Shift+F` | buscar texto (grep) |
| `Ctrl+B` | explorador |
| `` Ctrl+` `` | terminal |
| `Ctrl+S` | guardar |
| `Ctrl+C` (visual) / `Ctrl+V` | copiar / pegar con el portapapeles |
| `Ctrl+Q` | modo visual en bloque |
| `F12` / `Shift+F12` / `F2` | definición / referencias / renombrar |
| `Ctrl+.` | code action |
| `Alt+Shift+F` | formatear |
| `Alt+J` / `Alt+K` | mover línea |
| `<leader>a…` | Claude Code dentro de nvim |

Nota: `Ctrl+Espacio` (abrir autocompletado a mano) lo usa herdr; el autocompletado aparece solo igualmente.

## Claude Code

| Atajo | Acción |
|---|---|
| `Ctrl+J` o `Shift+Enter` | salto de línea |
| `Enter` | enviar |
| `Esc` | cancelar |
| `Shift+Tab` | cambiar modo (plan / auto-aceptar) |
| `Ctrl+R` | buscar en el historial |
| `Ctrl+G` | escribir el prompt en el editor externo |
| `Ctrl+B` | mandar tarea a segundo plano |
| `Ctrl+V` | pegar imagen |
| `Ctrl+O` | ver transcript |
| `Ctrl+T` | lista de tareas |
