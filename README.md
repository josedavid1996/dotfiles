# dotfiles

Mi entorno de trabajo, igual en **Linux** y **macOS**: [Ghostty](https://ghostty.org) + [herdr](https://herdr.dev) + [Neovim (LazyVim)](https://www.lazyvim.org) + atajos de Claude Code. Gestionado con [chezmoi](https://chezmoi.io).

## Instalar en una máquina nueva

```sh
sh -c "$(curl -fsLS get.chezmoi.io)" -- -b ~/.local/bin init --apply josedavid1996
```

Eso clona este repo, instala las herramientas (`run_once_before_10-install-packages.sh.tmpl`) y copia las configs.

## Uso diario

| Quiero… | Comando |
|---|---|
| Editar una config | `chezmoi edit ~/.config/herdr/config.toml` (o edita en `~/.local/share/chezmoi`) |
| Ver qué cambiaría | `chezmoi diff` |
| Aplicar cambios | `chezmoi apply` |
| Traer al repo un cambio hecho directo en `~` | `chezmoi re-add` |
| Subir | `chezmoi cd && git add -A && git commit -m "..." && git push` |
| Bajar cambios en otra máquina | `chezmoi update` |

### Script de instalación

`run_once_before_10-install-packages.sh.tmpl` **no** se ejecuta en cada update: chezmoi guarda una huella de su contenido y solo lo vuelve a ejecutar si el script cambia o si nunca terminó bien. Es idempotente (lo que ya está instalado, aunque no venga de brew, se omite).

- Aplicar sin ejecutarlo: `chezmoi apply --exclude=scripts`
- Forzar que se vuelva a ejecutar: `chezmoi state delete-bucket --bucket=scriptState`

## Qué se gestiona

| Archivo | Notas |
|---|---|
| `~/.config/ghostty/config` | común; `os.conf` se genera por sistema desde `os.conf.tmpl` |
| `~/.config/herdr/config.toml` | prefijo `ctrl+space` |
| `~/.config/nvim/` | LazyVim completo, con `lazy-lock.json` |
| `~/.claude/keybindings.json` | solo los atajos; el resto de `~/.claude` se ignora |
| `~/.config/karabiner/karabiner.json` | **solo macOS** |

Los atajos están en [KEYMAP.md](KEYMAP.md).

## macOS: teclado (Karabiner-Elements)

Teclado: ARZOPA 75% (se identifica como "Gaming KB", USB `258a:002a`).
Fila inferior: `Ctrl · Win · Alt · espacio · Alt · Fn · Ctrl`.

La regla de Karabiner **intercambia Ctrl ↔ Cmd en todas las apps excepto Ghostty**, y solo en este teclado (el del MacBook no cambia):

- Fuera de la terminal, la tecla Ctrl física hace de ⌘ → Ctrl+C / Ctrl+V copian y pegan igual que en Linux.
- Dentro de Ghostty es Ctrl de verdad → Ctrl+J, el prefijo de herdr, nvim y Claude Code funcionan igual que en Linux.

Después de instalar:

1. **Ajustes del Sistema → Teclado → Teclas modificadoras → "Gaming KB" → Restaurar valores** (ya no se intercambia ahí; si no, se intercambiaría dos veces).
2. Abre Karabiner-Elements y concede los permisos (Monitorización de entrada + extensión del driver).
3. Comprueba el bundle id de Ghostty: `mdls -name kMDItemCFBundleIdentifier -r /Applications/Ghostty.app` → debe ser `com.mitchellh.ghostty`. Si es otro, cámbialo en `karabiner.json`.
4. Si usas varias fuentes de entrada: Ajustes → Teclado → Atajos → Fuentes de entrada → desactiva **Ctrl+Espacio** (es el prefijo de herdr).
5. Si cambias algo desde la app de Karabiner, guárdalo en el repo con `chezmoi re-add ~/.config/karabiner/karabiner.json`.
