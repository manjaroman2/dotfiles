vim.g.mapleader = " "
vim.g.localmapleader = " "
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

require("lazy_init")
require("set")
require("remap")
require("lsp")
require("util")
require("quickfix")
require("qfwatch")
