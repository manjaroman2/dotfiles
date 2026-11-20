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

