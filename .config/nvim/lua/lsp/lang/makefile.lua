vim.api.nvim_create_autocmd("FileType", {
    pattern = "make",
    callback = function()
        vim.bo.expandtab = false
        vim.bo.tabstop = 2
        vi.bo.shiftwidth = 2
        vim.bo.softtabstop = 0
    end,
})
