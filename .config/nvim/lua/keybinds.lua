local map = vim.keymap.set


-- prevent conflict with tmux
map({"n", "v"}, "<C-j>", "<C-b>")

-- telescope
  local function telescope_picker(name)
return function()
  require("telescope.builtin")[name]()
  end
  end
map({"n"}, "<leader>r",  "<cmd>Telescope resume<cr>",    { desc = "Resume Telescope"})
map({"n"}, "<leader>f",  telescope_picker("find_files"), { desc = "Find files" })
map({"n"}, "<leader>g",  telescope_picker("live_grep"),  { desc = "Live grep" })
map({"n"}, "<leader>bb", telescope_picker("buffers"),    { desc = "Find buffers" })
-- map("n", "<leader>t", telescope_picker("planets"), { desc = "Browse planets" })
map({"n"}, "<leader>bd", "<cmd>bd<CR>",                  { desc = "Delete buffer" })
map({"n"}, "<leader>bj", "<cmd>b#<CR>",                  { desc = "Jump to last buffer" })

-- flash
local function flash_action(method)
  return function()
    require("flash")[method]()
  end
end
map({"n", "x", "o"}, "s",     flash_action("jump"),              { desc = "Flash" })
map({"o"},           "r",     flash_action("remote"),            { desc = "Remote Flash" })
map({"o", "x"},      "R",     flash_action("treesitter_search"), { desc = "Treesitter Search" })
map({"c"},           "<C-s>", flash_action("toggle"),            { desc = "Toggle Flash Search" })

-- make '0' behave better
map({"n"},      "0",     "^");

-- move selection
map({"v"}, "J", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
map({"v"}, "K", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })

-- deselect search
map({"n"}, "<leader>v", "<cmd>noh<CR>", { desc = "Deselect search" })

-- replace word under cursor 
map({"n"}, "<leader>s", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]], { desc = "Replace word under cursor" })

-- delete without yanking
map({"n", "x"}, "d", '"_d', { desc = "Delete without yanking", noremap = true })

-- folds
map({"n"}, "[f", "zc", { desc = "Close fold under cursor" })
map({"n"}, "]f", "zo", { desc = "Open fold under cursor" })

-- vessel
vim.keymap.set("n", "<leader>jl", "<Plug>(VesselViewJumps)")
vim.keymap.set("n", "<leader>jm", "<Plug>(VesselViewExternalJumps)")

-- util
local util = require("modules/util")
map({"v"}, "<leader>cc", util.count_non_space_chars, { desc = "Count non-space chars", silent = true })

-- nvim-tree
local nvim_tree_ext = require("ext/nvim-tree_ext")
map({"n"}, "<leader>e", nvim_tree_ext.toggle_nvim_tree, { desc = "Toggle file tree" })
map({"n"}, "x", nvim_tree_ext.system_open_node, { desc = "System Open", buffer = true })

-- quickfix
local quickfix = require("modules/quickfix")
map("n", "<leader>q", quickfix.toggle , { desc = "Toggle quickfix" })

