-- El extra ai.claudecode (lazyvim.json) instala coder/claudecode.nvim y sus keymaps <leader>a*.
-- Aquí solo ajustamos el panel y el atajo para añadir archivos desde el explorador de snacks
return {
  {
    "coder/claudecode.nvim",
    opts = {
      terminal = {
        split_side = "right",
        split_width_percentage = 0.40,
      },
    },
    keys = {
      { "<leader>as", "<cmd>ClaudeCodeTreeAdd<cr>", desc = "Add file", ft = { "snacks_picker_list" } },
    },
  },
}
