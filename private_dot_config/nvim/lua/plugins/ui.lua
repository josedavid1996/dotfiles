return {
  -- Liberar <C-b> (scroll en la documentación flotante) para usarlo como toggle del explorador.
  -- Para desplazarte en la documentación sigue funcionando <C-f>
  {
    "folke/noice.nvim",
    keys = {
      { "<c-b>", false, mode = { "i", "n", "s" } },
    },
  },
  -- Sin sugerencia gris (ghost text) del autocompletado mientras escribes
  {
    "saghen/blink.cmp",
    opts = {
      completion = { ghost_text = { enabled = false } },
    },
  },
  -- Explorador (Ctrl+B) más angosto: 30 columnas en vez de 40
  {
    "folke/snacks.nvim",
    opts = {
      picker = {
        sources = {
          explorer = {
            layout = { layout = { width = 30, min_width = 30 } },
          },
        },
      },
    },
  },
}
