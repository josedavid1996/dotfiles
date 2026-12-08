-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

local opt = vim.opt

-- Sin formateo automático (ni al guardar, ni al pegar). Formatear a mano con <leader>cf o Alt+Shift+F
vim.g.autoformat = false

-- Indentación fija a 2 espacios (equivale a detectIndentation=false). EditorConfig nativo sigue activo
opt.tabstop = 2
opt.shiftwidth = 2
opt.softtabstop = 2
opt.expandtab = true

-- Números de línea absolutos, como VS Code
opt.relativenumber = false

opt.wrap = false
opt.breakindent = true

-- Espacios en blanco visibles (renderWhitespace: all)
opt.list = true
opt.listchars = { space = "·", tab = "→ ", trail = "•", nbsp = "␣", extends = "›", precedes = "‹" }

-- Cursor: bloque en normal, línea parpadeante en insert
opt.guicursor = "n-v-c:block,i-ci-ve:ver25-blinkon500-blinkoff500,r-cr:hor20"

-- Diff sin ignorar espacios (ignoreTrimWhitespace: false)
opt.diffopt:append({ "algorithm:histogram", "linematch:60" })

-- Cuánto hay que detener el cursor para que salga la ventana de errores (LazyVim usa 200)
opt.updatetime = 400
