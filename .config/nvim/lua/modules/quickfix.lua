local map = vim.keymap.set
M = {}

M.step = function(command)
  return function()
    local qf_winid = vim.fn.win_getid()
    pcall(vim.cmd, command)
    vim.fn.win_gotoid(qf_winid)
  end
end

local quickfix_group = vim.api.nvim_create_augroup("user.quickfix", { clear = true })
vim.api.nvim_create_autocmd("FileType", {
  group = quickfix_group,
  pattern = "qf",
  callback = function(event)
    local opts = { buffer = event.buf, noremap = true, silent = true }
    map({"n"}, "j", M.quickfix_step("cnext"), opts)
    map({"n"}, "k", M.quickfix_step("cprevious"), opts)
  end,
})

M.toggle = function()
  if vim.fn.getqflist({ winid = 0 }).winid ~= 0 then
    vim.cmd("cclose")
    return
  end
  vim.cmd("copen")
end

return M


