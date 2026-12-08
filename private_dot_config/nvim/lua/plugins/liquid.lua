-- Shopify / Liquid: LSP oficial (incluye Theme Check), Tailwind en .liquid (Emmet en lsp.lua),
-- treesitter con inyecciones para .js/.css/.scss.liquid y formateo manual con Prettier + plugin Liquid

-- Prettier + @shopify/prettier-plugin-liquid compartidos, para temas que no los traen en su node_modules.
-- Instalación: cd ~/.local/share/nvim/prettier-liquid && npm i prettier @shopify/prettier-plugin-liquid
local shared = vim.fn.stdpath("data") .. "/prettier-liquid/node_modules"
local plugin_entry = "/@shopify/prettier-plugin-liquid/dist/index.js"

-- node_modules del tema si tiene el plugin instalado, si no el compartido
local function node_modules(dirname)
  for dir in vim.fs.parents(dirname .. "/_") do
    if vim.uv.fs_stat(dir .. "/node_modules" .. plugin_entry) then
      return dir .. "/node_modules"
    end
  end
  return shared
end

return {
  -- LSP
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        shopify_theme_ls = {
          mason = false, -- usa el `shopify` global (npm i -g @shopify/cli)
          -- .git como respaldo: muchos temas no traen .theme-check.yml ni shopify.theme.toml
          root_markers = { ".shopifyignore", ".theme-check.yml", ".theme-check.yaml", "shopify.theme.toml", ".git" },
        },
        tailwindcss = {
          filetypes_include = { "liquid" },
          settings = { tailwindCSS = { includeLanguages = { liquid = "html" } } },
        },
      },
    },
  },

  -- Formateo (solo manual: <leader>cf / Alt+Shift+F). Respeta el .prettierrc del tema
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = { liquid = { "prettier_liquid" } },
      formatters = {
        prettier_liquid = {
          inherit = "prettier",
          command = function(_, ctx)
            return node_modules(ctx.dirname) .. "/.bin/prettier"
          end,
          prepend_args = function(_, ctx)
            return { "--plugin", node_modules(ctx.dirname) .. plugin_entry }
          end,
        },
      },
    },
  },

  -- Treesitter
  {
    "nvim-treesitter/nvim-treesitter",
    opts = { ensure_installed = { "liquid", "html", "css", "scss", "javascript", "json" } },
    init = function()
      -- Directiva del README de hankthetank27/tree-sitter-liquid: elige el lenguaje inyectado
      -- según la extensión (.liquid -> html, .js.liquid -> javascript, ...). La usa queries/liquid/injections.scm
      vim.treesitter.query.add_directive("set-lang-by-filetype!", function(_, _, bufnr, pred, metadata)
        local filename = vim.fs.basename(vim.api.nvim_buf_get_name(bufnr))
        if filename:sub(-#pred[2] - 1) == "." .. pred[2] then
          metadata["injection.language"] = pred[3]
        end
      end, { force = true, all = false })
    end,
  },
}
