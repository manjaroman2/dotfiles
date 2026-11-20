M = {}
M.count_non_space_chars = function()
  local lines = vim.fn.getregion(
    vim.fn.getpos("'<"),
    vim.fn.getpos("'>"),
    { type = vim.fn.visualmode() }
  )

  local count = 0

  for _, line in ipairs(lines) do
    line = line:gsub("%s", "")
    count = count + vim.fn.strchars(line)
  end

  print("Non-space characters: " .. count)
end
return M
