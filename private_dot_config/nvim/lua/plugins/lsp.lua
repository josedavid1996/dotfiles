-- Servidores web generales que no trae ningún extra.
-- La parte de Shopify/Liquid (shopify_theme_ls, Tailwind, Prettier) está en liquid.lua
return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      -- Sin texto gris de tipos/parámetros (": Element", "initialState:")
      inlay_hints = { enabled = false },
      servers = {
        html = {},
        cssls = {},
        cssmodules_ls = {},
        emmet_language_server = {
          filetypes = { "html", "css", "scss", "javascript", "javascriptreact", "typescriptreact", "vue", "liquid" },
        },
      },
    },
  },
}
