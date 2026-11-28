local map = vim.keymap.set
local augroup_lsp = vim.api.nvim_create_augroup("user.lsp", { clear = true })

-- snippets
vim.snippet.expand = function(snippet)
  local luasnip = require("luasnip")
  luasnip.lsp_expand(snippet)
end

-- 
vim.opt.pummaxwidth = 80
-- 
vim.opt.completeopt:append({ "menuone", "noselect", "popup" })

vim.api.nvim_create_autocmd("LspAttach", {
  group = augroup_lsp,
  callback = function(args)
    local client = assert(vim.lsp.get_client_by_id(args.data.client_id))
    if client:supports_method("textDocument/completion") then
      local chars = {}
      for i = 32, 126 do
        table.insert(chars, string.char(i))
      end
      client.server_capabilities.completionProvider.triggerCharacters = chars
      vim.lsp.completion.enable(true, client.id, args.buf, {
        autotrigger = true,
      })
    end
  end,
})


-- lsp keybinds --
local function lsp_rename_and_save()
  vim.lsp.buf.rename()
  vim.cmd("wall")
end

vim.api.nvim_create_autocmd("LspAttach", {
  group = augroup_lsp,
  callback = function(args)
    local client = vim.lsp.get_client_by_id(args.data.client_id)
    if not client then
      return
    end

    local opts = { buffer = args.buf, silent = true }

    map("n", "gi", vim.lsp.buf.implementation, vim.tbl_extend("force", opts, { desc = "Go to implementation" }))
    map("n", "gr", vim.lsp.buf.references, vim.tbl_extend("force", opts, { desc = "List references" }))
    map("n", "gd", vim.lsp.buf.definition, vim.tbl_extend("force", opts, { desc = "Go to definition" }))
    map("n", "gn", lsp_rename_and_save, vim.tbl_extend("force", opts, { desc = "Rename symbol and save" }))
    map("n", "gf", function()
      vim.lsp.buf.format({ bufnr = args.buf })
    end, vim.tbl_extend("force", opts, { desc = "Format buffer" }))
  end,
})

map("n", "<leader>ca", vim.lsp.buf.code_action, { desc = "Code Action" })

map("i", "<C-k>", function()
  require("luasnip").expand_or_jump()
end, { desc = "Snippet expand or jump" })

map("i", "<CR>", function()
  return vim.fn.pumvisible() == 1 and "<C-y>" or "<CR>"
end, { desc = "Accept completion", expr = true, noremap = true })

require("lsp/lang/lua")
require("lsp/lang/zig")
require("lsp/lang/python")
require("lsp/lang/typst")
require("lsp/lang/c_and_cpp")
require("lsp/lang/slang")
require("lsp/lang/go")
require("lsp/lang/makefile")
