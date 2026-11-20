local M = {}

local project = require("project")

local map = vim.keymap.set
local remap_group = vim.api.nvim_create_augroup("user.remap", { clear = true })

local function telescope_picker(name)
  return function()
    require("telescope.builtin")[name]()
  end
end

local function flash_action(method)
  return function()
    require("flash")[method]()
  end
end

-- local function configure_c_family(makeprg)
--   return function(args)
--     vim.bo[args.buf].cindent = true
--     vim.bo[args.buf].shiftwidth = 4
--     vim.bo[args.buf].tabstop = 4
--     vim.bo[args.buf].expandtab = true
--
--     local root = project.get_root(args.buf)
--     if root and project.root_has(root, "Makefile") then
--       return
--     end
--
--     vim.api.nvim_set_option_value("makeprg", makeprg, { buf = args.buf, scope = "local" })
--     vim.api.nvim_set_option_value("errorformat", "%f:%l:%c: %m", { buf = args.buf, scope = "local" })
--   end
-- end

map("n", "0", "^");
map({"n", "v"}, "<C-j>", "<C-b>")

-- telescope
map("n", "<leader>r", "<cmd>Telescope resume<cr>", { desc = "Resume Telescope"})
map("n", "<leader>f", telescope_picker("find_files"), { desc = "Find files" })
map("n", "<leader>g", telescope_picker("live_grep"), { desc = "Live grep" })
map("n", "<leader>bb", telescope_picker("buffers"), { desc = "Find buffers" })
-- map("n", "<leader>t", telescope_picker("planets"), { desc = "Browse planets" })
map("n", "<leader>bd", "<cmd>bd<CR>", { desc = "Delete buffer" })
map("n", "<leader>bj", "<cmd>b#<CR>", { desc = "Jump to last buffer" })

-- flash
map({ "n", "x", "o" }, "s", flash_action("jump"), { desc = "Flash" })
map("o", "r", flash_action("remote"), { desc = "Remote Flash" })
map({ "o", "x" }, "R", flash_action("treesitter_search"), { desc = "Treesitter Search" })
map("c", "<C-s>", flash_action("toggle"), { desc = "Toggle Flash Search" })

map("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
map("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })
map("n", "<leader>s", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]], { desc = "Replace word under cursor" })
map({ "n", "x" }, "d", '"_d', { desc = "Delete without yanking", noremap = true })

map("n", "[f", "zc", { desc = "Close fold under cursor" })
map("n", "]f", "zo", { desc = "Open fold under cursor" })

local function toggle_nvim_tree()
  local api = require("nvim-tree.api")

  api.tree.toggle({ focus = true })

  local win = vim.api.nvim_get_current_win()
  vim.api.nvim_win_set_width(win, vim.o.columns)
  vim.api.nvim_win_set_height(win, vim.o.lines)
end
map("n", "<leader>e", toggle_nvim_tree, { desc = "Toggle file tree", noremap = true, silent = true })

map("i", "<C-k>", function()
  require("luasnip").expand_or_jump()
end, { desc = "Snippet expand or jump" })

map("i", "<CR>", function()
  return vim.fn.pumvisible() == 1 and "<C-y>" or "<CR>"
end, { desc = "Accept completion", expr = true, noremap = true })

-- C insert \ for macro --
vim.api.nvim_create_user_command("AlignBackslash", function(opts)
    local col = 80

    for lnum = opts.line1, opts.line2 do
        local line = vim.api.nvim_buf_get_lines(0, lnum - 1, lnum, false)[1]

        -- Remove existing trailing whitespace and backslash
        line = line:gsub("%s*\\?$", "")

        -- Pad to the desired column (1-indexed)
        local padding = math.max(1, col - #line)

        vim.api.nvim_buf_set_lines(0, lnum - 1, lnum, false, {
            line .. string.rep(" ", padding) .. "\\"
        })
    end
end, { range = true, desc = "Align trailing backslashes" })

-- vim.api.nvim_create_autocmd("FileType", {
--   group = remap_group,
--   pattern = "zig",
--   callback = function(args)
--     vim.api.nvim_buf_create_user_command(args.buf, "Makeargs", function(opts)
--       local arg_str = table.concat(opts.fargs, " ")
--       vim.g.zig_make_args = arg_str
--       print("zig_make_args set to: " .. arg_str)
--     end, {
--       nargs = "+",
--       desc = "Set zig build args",
--     })
--   end,
-- })

-- vim.api.nvim_create_autocmd("FileType", {
--   group = remap_group,
--   pattern = "c",
--   callback = configure_c_family("gcc % -o %<"),
-- })
--
-- vim.api.nvim_create_autocmd("FileType", {
--   group = remap_group,
--   pattern = "cpp",
--   callback = configure_c_family("g++ % -o %<"),
-- })

-- project.setup()

vim.keymap.set("n", "<leader>jl", "<Plug>(VesselViewJumps)")
vim.keymap.set("n", "<leader>jm", "<Plug>(VesselViewExternalJumps)")

return M
