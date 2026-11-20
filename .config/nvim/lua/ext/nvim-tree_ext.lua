M = {}
M.toggle_nvim_tree = function()
  local api = require("nvim-tree.api")

  api.tree.toggle({ focus = true })

  local win = vim.api.nvim_get_current_win()
  vim.api.nvim_win_set_width(win, vim.o.columns)
  vim.api.nvim_win_set_height(win, vim.o.lines)
end

M.system_open_node = function()
  local api = require("nvim-tree.api")
  local node = api.tree.get_node_under_cursor()
  if not node then
    return
  end

  local path = node.absolute_path
  local cmd

  if vim.fn.has("macunix") == 1 then
    cmd = { "open", path }
  elseif vim.fn.has("unix") == 1 then
    cmd = { "xdg-open", path }
  elseif vim.fn.has("win32") == 1 then
    cmd = { "start", path }
  else
    vim.notify("Unsupported OS", vim.log.levels.ERROR)
    return
  end
  vim.system(cmd, { detach = true })
end
return M

