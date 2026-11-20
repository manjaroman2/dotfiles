local map = vim.keymap.set

-- snippets
vim.snippet.expand = function(snippet)
  local luasnip = require("luasnip")
  luasnip.lsp_expand(snippet)
end

vim.g.zig_fmt_parse_errors = 0
vim.g.zig_fmt_autosave = 0
vim.opt.pummaxwidth = 80
vim.opt.completeopt:append({ "menuone", "noselect", "popup" })

local augroup_lsp = vim.api.nvim_create_augroup("user.lsp", { clear = true })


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

----------------
-- LSP config --
----------------

-- zig
vim.lsp.config("zls", {
  settings = {
    zls = {
      semantic_tokens = "partial",
    },
  },
})
vim.lsp.enable("zls")

vim.lsp.config("lua_ls", {})
vim.lsp.enable("lua_ls")

-- python
vim.api.nvim_create_autocmd("FileType", {
  pattern = "python",
  callback = function()
    vim.opt_local.expandtab = true
    vim.opt_local.shiftwidth = 4
    vim.opt_local.tabstop = 4
    vim.opt_local.softtabstop = 4
  end,
})

vim.lsp.config("ruff", {
  init_options = {
    settings = {
      showSyntaxErrors = true,
    },
  },
})

vim.lsp.enable("ruff")

local function find_venv_python()
  local cwd = vim.fn.getcwd()
  local candidates = {
    cwd .. '/.env/bin/python',
    cwd .. '/.venv/bin/python',
    cwd .. '/venv/bin/python',
    cwd .. '/env/bin/python',
  }

  for _, path in ipairs(candidates) do
    if vim.fn.executable(path) == 1 then
      return path
    end
  end

  return vim.fn.exepath('python') or 'python'
end

vim.lsp.config('pyright', {
  cmd = { 'pyright-langserver', '--stdio' },
  filetypes = { 'python' },
  root_markers = { 'pyrightconfig.json', 'pyproject.toml', 'setup.py', '.git' },
  settings = {
    pythonPath = find_venv_python(),
    python = {
      analysis = {
        typeCheckingMode = 'basic', -- or 'strict', 'off'
        autoSearchPaths = true,
        useLibraryCodeForTypes = true,
        diagnosticMode = 'workspace', -- or 'openFilesOnly'
      },
    },
  },
})
vim.lsp.enable('pyright')

-- typst
vim.lsp.config("tinymist", {
  settings = {
    formatterMode = "typstyle",
    exportPdf = "onType",
    semanticTokens = "partial",
  },
})
vim.lsp.enable("tinymist")
vim.api.nvim_create_autocmd("BufWritePost", {
  group = lsp_group,
  pattern = { "*.typ" },
  callback = function(ev)
    local input = ev.file
    local base = vim.fn.fnamemodify(input, ":r")
    local pdf_default = base .. ".pdf"
    local pdf_target = base .. ".typ.pdf"
    if vim.fn.filereadable(pdf_default) == 1 then
      vim.fn.rename(pdf_default, pdf_target)
    end
  end,
})

-- c/c++
vim.lsp.config("clangd", {})
vim.lsp.enable("clangd")

-- slang
vim.lsp.config("slangd", {})
vim.lsp.enable("slangd")

-- go
vim.lsp.config("gopls", {})
vim.lsp.enable("gopls")


------------------
-- lsp keybinds --
------------------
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

