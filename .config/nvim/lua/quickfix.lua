local map = vim.keymap.set

local function quickfix_step(command)
  return function()
    local qf_winid = vim.fn.win_getid()
    pcall(vim.cmd, command)
    vim.fn.win_gotoid(qf_winid)
  end
end

vim.api.nvim_create_autocmd("FileType", {
  group = remap_group,
  pattern = "qf",
  callback = function(event)
    local opts = { buffer = event.buf, noremap = true, silent = true }
    map("n", "j", quickfix_step("cnext"), opts)
    map("n", "k", quickfix_step("cprevious"), opts)
  end,
})

local function toggle_quickfix()
  if vim.fn.getqflist({ winid = 0 }).winid ~= 0 then
    vim.cmd("cclose")
    return
  end
  vim.cmd("copen")
end

map("n", "<leader>q", toggle_quickfix, { desc = "Toggle quickfix" })
