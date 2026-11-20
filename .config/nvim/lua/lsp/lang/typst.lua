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
