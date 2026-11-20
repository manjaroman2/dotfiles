vim.g.zig_fmt_parse_errors = 0
vim.g.zig_fmt_autosave = 0
vim.lsp.config("zls", {
  settings = {
    zls = {
      semantic_tokens = "partial",
    },
  },
})
vim.lsp.enable("zls")
