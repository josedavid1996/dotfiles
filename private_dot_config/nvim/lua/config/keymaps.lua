-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- Atajos estilo VS Code. <C-s> (guardar), <A-j>/<A-k> (mover línea) y gcc/gc (comentar) ya vienen de serie
local map = vim.keymap.set

-- Archivos, búsqueda y explorador
map("n", "<C-p>", LazyVim.pick("files"), { desc = "Find Files (Root Dir)" })
map("n", "<C-S-f>", LazyVim.pick("grep"), { desc = "Grep (Root Dir)" })
map("n", "<C-b>", function() Snacks.explorer({ cwd = LazyVim.root() }) end, { desc = "Explorer (Root Dir)" })

-- Terminal (Ctrl+`), igual que el <C-/> de LazyVim
map({ "n", "t" }, "<C-`>", function() Snacks.terminal.focus(nil, { cwd = LazyVim.root() }) end, { desc = "Terminal (Root Dir)" })

-- LSP
map("n", "<F12>", function() Snacks.picker.lsp_definitions() end, { desc = "Goto Definition" })
map("n", "<S-F12>", function() Snacks.picker.lsp_references() end, { desc = "References" })
map("n", "<F2>", vim.lsp.buf.rename, { desc = "Rename" })
map({ "n", "x" }, "<C-.>", vim.lsp.buf.code_action, { desc = "Code Action" })

-- Formatear a mano (Alt+Shift+F), igual que <leader>cf
map({ "n", "x" }, "<M-F>", function() LazyVim.format({ force = true }) end, { desc = "Format" })

-- Copiar/pegar con el portapapeles del sistema (Ctrl+C / Ctrl+V, también los botones del MX Master 3S)
-- El modo visual en bloque que hacía <C-v> sigue disponible con <C-q>
map("x", "<C-c>", '"+y', { desc = "Copy to clipboard" })
map("n", "<C-v>", '"+p', { desc = "Paste from clipboard" })
map("x", "<C-v>", '"+P', { desc = "Paste over selection" })
map("i", "<C-v>", "<C-r><C-o>+", { desc = "Paste from clipboard" })
map("c", "<C-v>", "<C-r>+", { desc = "Paste from clipboard" })
