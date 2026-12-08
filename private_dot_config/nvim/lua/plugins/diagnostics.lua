-- Errores estilo VS Code:
--   * Al detener el cursor sobre una línea con error se abre una ventana con el mensaje completo
--     y su código (p. ej. "ts(2345)"). Si todos los errores de la línea son de TypeScript, se
--     muestran formateados con pretty-ts-errors (como la extensión Pretty TS Errors).
--   * Al pasar el mouse sobre un error aparece la misma ventana junto al mouse.
-- Atajos de LazyVim que siguen igual: <leader>cd (error de la línea), <leader>xx / <leader>xX
-- (panel de errores), ]d / [d (siguiente / anterior), <leader>ca o Ctrl+. (arreglo rápido).

local PRETTY_CLI = "pretty-ts-errors-markdown"
local TS_SOURCES = { tsserver = true, ts = true, typescript = true, ["deno-ts"] = true }

-- "  ts(2345)" al final de cada error, como VS Code
local function suffix(d)
  local src = d.source and d.source:gsub("%.$", "") or ""
  if d.code and d.code ~= "" then
    return string.format("  %s(%s)", src, d.code), "Comment"
  end
  return src ~= "" and ("  " .. src) or "", "Comment"
end

-- ¿Hay ya una ventana flotante enfocable (K, pretty-ts-errors, Lazy, un picker…)? Entonces no
-- abrimos la nuestra: la taparía o la cerraría.
local function float_open()
  for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
    local cfg = vim.api.nvim_win_get_config(win)
    if cfg.relative ~= "" and cfg.focusable ~= false then
      return true
    end
  end
  return false
end

local function is_code_buffer(buf)
  return vim.bo[buf].buftype == "" and vim.api.nvim_buf_get_name(buf) ~= ""
end

-- Config global de la ventana de errores (también la usa <leader>cd)
local float_opts = {
  border = "rounded",
  source = false,
  header = "",
  suffix = suffix,
}

-- Ventana al detener el cursor
local function hover_cursor()
  local buf = vim.api.nvim_get_current_buf()
  if vim.fn.mode() ~= "n" or not is_code_buffer(buf) or float_open() then
    return
  end
  local lnum = vim.api.nvim_win_get_cursor(0)[1] - 1
  local diags = vim.diagnostic.get(buf, { lnum = lnum })
  if #diags == 0 then
    return
  end

  local only_ts = true
  for _, d in ipairs(diags) do
    if not TS_SOURCES[d.source or ""] then
      only_ts = false
      break
    end
  end
  if only_ts and vim.fn.executable(PRETTY_CLI) == 1 then
    require("pretty-ts-errors").show_formatted_error()
  else
    vim.diagnostic.open_float({ scope = "line", focusable = false })
  end
end

-- Ventana al pasar el mouse
local mouse = { win = nil, key = nil, timer = nil }

local function close_mouse_float()
  if mouse.win and vim.api.nvim_win_is_valid(mouse.win) then
    vim.api.nvim_win_close(mouse.win, true)
  end
  mouse.win, mouse.key = nil, nil
end

-- Error bajo la posición del mouse (o nil) y una clave para saber si sigue siendo el mismo
local function diag_under_mouse(pos)
  if pos.winid == 0 or pos.line == 0 then
    return nil
  end
  local buf = vim.api.nvim_win_get_buf(pos.winid)
  if not is_code_buffer(buf) then
    return nil
  end
  local lnum, col = pos.line - 1, pos.column - 1
  for _, d in ipairs(vim.diagnostic.get(buf, { lnum = lnum })) do
    local last = (d.end_lnum == lnum and d.end_col and d.end_col > d.col) and d.end_col or d.col + 1
    if col >= d.col and col < last then
      return { buf = buf, win = pos.winid, lnum = lnum, col = col, key = table.concat({ buf, lnum, d.col }, ":") }
    end
  end
  return nil
end

local function on_mouse_move()
  local pos = vim.fn.getmousepos()
  local hit = diag_under_mouse(pos)
  -- El mouse salió del error que estábamos mostrando: cerrar ya
  if mouse.key and (not hit or hit.key ~= mouse.key) then
    close_mouse_float()
  end
  if not hit or hit.key == mouse.key then
    return
  end
  -- Pequeño retraso, como el hover de VS Code
  mouse.timer = mouse.timer or vim.uv.new_timer()
  mouse.timer:stop()
  mouse.timer:start(
    350,
    0,
    vim.schedule_wrap(function()
      local now = diag_under_mouse(vim.fn.getmousepos())
      if not now or now.key ~= hit.key or float_open() or not vim.api.nvim_win_is_valid(now.win) then
        return
      end
      vim.api.nvim_win_call(now.win, function()
        local _, win = vim.diagnostic.open_float({
          focusable = false,
          bufnr = now.buf,
          scope = "cursor",
          pos = { now.lnum, now.col },
          relative = "mouse",
          close_events = { "CursorMoved", "CursorMovedI", "InsertEnter", "BufLeave", "WinScrolled" },
        })
        mouse.win, mouse.key = win, now.key
      end)
    end)
  )
end

return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      diagnostics = {
        float = float_opts,
      },
    },
    init = function()
      -- Se mezcla con el resto de la config de LazyVim; `updatetime` (en options.lua) marca
      -- cuánto hay que detener el cursor para que aparezca la ventana
      vim.api.nvim_create_autocmd("CursorHold", {
        group = vim.api.nvim_create_augroup("vscode_hover_diagnostics", { clear = true }),
        callback = hover_cursor,
      })

      vim.o.mousemoveevent = true
      vim.keymap.set("n", "<MouseMove>", on_mouse_move, { desc = "Error bajo el mouse" })
    end,
  },

  -- Errores de TypeScript legibles (necesita `npm i -g pretty-ts-errors-markdown`, lo instala
  -- el script de chezmoi). Su ventana automática va apagada: la abre hover_cursor() de arriba
  {
    "youyoumu/pretty-ts-errors.nvim",
    lazy = true,
    cmd = { "PrettyTsError", "PrettyTsErrors" },
    keys = {
      {
        "<leader>ce",
        function() require("pretty-ts-errors").open_all_errors() end,
        desc = "Errores TS del archivo (legibles)",
      },
    },
    opts = {
      auto_open = false,
      float_opts = { max_width = 100, max_height = 25, wrap = true },
    },
  },
}
