local map = vim.keymap.set

local function count_non_space_chars()
  local mode = vim.fn.visualmode()
  local start_pos = vim.fn.getpos("'<")
  local end_pos = vim.fn.getpos("'>")
  local start_line = start_pos[2]
  local start_col = start_pos[3]
  local end_line = end_pos[2]
  local end_col = end_pos[3]
  local lines = vim.fn.getline(start_line, end_line)
  local text = {}

  if mode == "\22" then
    local s_col = math.min(start_col, end_col)
    local e_col = math.max(start_col, end_col)

    for _, line in ipairs(lines) do
      table.insert(text, string.sub(line, s_col, e_col))
    end
  else
    lines[1] = string.sub(lines[1], start_col)
    if #lines > 1 then
      lines[#lines] = string.sub(lines[#lines], 1, end_col)
    end
    text = lines
  end

  local joined = table.concat(text, "\n")
  local count = #joined:gsub("%s", "")
  print("Non-space characters: " .. count)
end
map("v", "<leader>cc", count_non_space_chars, { desc = "Count non-space chars", silent = true })
