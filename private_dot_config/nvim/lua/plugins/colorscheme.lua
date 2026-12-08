return {
  -- VS Code Dark Modern (fondo #1F1F1F)
  {
    "Mofiqul/vscode.nvim",
    lazy = false,
    priority = 1000,
    opts = {
      style = "dark",
      group_overrides = {
        -- Espacios/tabs visibles pero tenues, como renderWhitespace de VS Code
        Whitespace = { fg = "#3B3B3B" },
        NonText = { fg = "#3B3B3B" },
      },
    },
  },
  {
    "LazyVim/LazyVim",
    opts = { colorscheme = "vscode" },
  },
  {
    "nvim-lualine/lualine.nvim",
    opts = { options = { theme = "vscode" } },
  },

  -- Temas que trae LazyVim y no usamos
  { "folke/tokyonight.nvim", enabled = false },
  { "catppuccin/nvim", name = "catppuccin", enabled = false },
}
