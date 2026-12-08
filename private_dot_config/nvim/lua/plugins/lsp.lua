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
        -- GraphQL: errores y autocompletado necesitan un .graphqlrc en el proyecto que apunte al schema
        graphql = {},
        emmet_language_server = {
          filetypes = { "html", "css", "scss", "javascript", "javascriptreact", "typescriptreact", "vue", "liquid" },
        },
      },
    },
  },
  -- Resaltado de .graphql y de las queries gql`...` dentro de TS/JS
  {
    "nvim-treesitter/nvim-treesitter",
    opts = { ensure_installed = { "graphql" } },
  },
}
