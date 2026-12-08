# Neovim (LazyVim) — config de Jose David

Neovim 0.12.6 en `~/.local/opt/nvim-linux-x86_64` (symlink en `~/.local/bin/nvim`), con LazyVim 16.
Tecla líder: `Espacio`. Pulsa `Espacio` y espera: which-key muestra todos los atajos.

## Archivos

| Archivo | Qué hace |
|---|---|
| `init.lua` | Arranca `config/lazy.lua` |
| `lazyvim.json` | Extras de LazyVim activados (editable también con `:LazyExtras`) |
| `lua/config/lazy.lua` | Bootstrap de lazy.nvim (luarocks desactivado, `:Tutor` habilitado) |
| `lua/config/options.lua` | Sin format on save, 2 espacios, whitespace visible, cursor, diff |
| `lua/config/autocmds.lua` | Autoguardado al perder foco / cambiar de buffer o ventana |
| `lua/config/keymaps.lua` | Atajos estilo VS Code |
| `lua/plugins/colorscheme.lua` | Tema `vscode` (Dark Modern, fondo #1F1F1F) en editor y lualine, espacios visibles tenues; tokyonight y catppuccin desactivados |
| `lua/plugins/claude.lua` | claudecode.nvim: panel derecho al 40%, `<leader>as` en el explorador |
| `lua/plugins/lsp.lua` | html, cssls, cssmodules_ls, emmet (los demás LSP vienen de los extras) |
| `lua/plugins/ui.lua` | Libera `<C-b>` de noice para el explorador |
| `lua/plugins/liquid.lua` | Shopify: `shopify_theme_ls` (incluye Theme Check), Tailwind en `.liquid`, Prettier + plugin Liquid, parsers y directiva de inyección |
| `queries/liquid/injections.scm` | Resaltado correcto en `.js.liquid`, `.css.liquid`, `.scss.liquid` |
| `snippets/liquid.json` | Snippets propios: `schema`, `sblock`, `stext`, `simage`, `scolor`, `srange`, `sselect`, `forblocks`, `sectionstyle`… |

## Shopify / Liquid

- **LSP**: usa el `shopify` global (`npm i -g @shopify/cli`). Raíz del tema: `.shopifyignore`, `.theme-check.yml`, `shopify.theme.toml` o `.git`.
  Diagnósticos de Theme Check, hover de objetos/filtros, ir a snippets/sections. Comprobar con `:checkhealth vim.lsp`.
- **Formatear** (`Espacio cf` / `Alt+Shift+f`): si el tema tiene `@shopify/prettier-plugin-liquid` en su `node_modules`, usa ese;
  si no, el compartido en `~/.local/share/nvim/prettier-liquid` (no hace falta tocar el `package.json` del tema).
  Siempre respeta el `.prettierrc` del tema. Actualizarlo: `cd ~/.local/share/nvim/prettier-liquid && npm update`.
- **Hot reload**: `shopify theme dev` en la terminal (`Ctrl+/`).

Extras activos: `ai.claudecode`, `editor.overseer`, `formatting.prettier`, `lang.json`, `lang.markdown`,
`lang.sql`, `lang.tailwind`, `lang.typescript` (vtsls), `lang.vue`, `lang.yaml`, `linting.eslint`.

## Atajos estilo VS Code

| Atajo | Acción |
|---|---|
| `Ctrl+s` | Guardar |
| `Ctrl+p` / `Espacio Espacio` | Buscar archivo |
| `Ctrl+Shift+f` / `Espacio /` | Buscar texto en el proyecto |
| `Ctrl+b` / `Espacio e` | Explorador de archivos |
| ``Ctrl+` `` / `Ctrl+/` | Terminal |
| `F12` / `gd` | Ir a definición |
| `Shift+F12` / `gr` | Referencias |
| `F2` / `Espacio cr` | Renombrar símbolo |
| `Ctrl+.` / `Espacio ca` | Code action |
| `Alt+Shift+f` / `Espacio cf` | Formatear (solo manual) |
| `Alt+j` / `Alt+k` | Mover línea |
| `gcc` / `gc` (visual) | Comentar |
| `Espacio gg` | lazygit |
| `Espacio gb` | Blame de la línea |

## Claude Code

| Atajo | Acción |
|---|---|
| `Espacio ac` | Abrir/cerrar Claude (panel derecho) |
| `Espacio af` | Enfocar Claude |
| `Espacio ar` / `Espacio aC` | `--resume` / `--continue` |
| `Espacio ab` | Añadir el buffer actual al contexto |
| `Espacio as` | Visual: enviar selección · Explorador: añadir archivo |
| `Espacio aa` / `Espacio ad` | Aceptar / rechazar diff |

## Mantenimiento

- `:Lazy` plugins · `:Mason` LSP/formateadores · `:LazyExtras` extras · `:checkhealth` diagnóstico.
- Actualizar Neovim: descargar el tarball nuevo y extraerlo de nuevo en `~/.local/opt`.

## Pendiente

- PHP/WordPress + Xdebug: más adelante.
