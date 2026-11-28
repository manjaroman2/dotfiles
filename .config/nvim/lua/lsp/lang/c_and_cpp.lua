vim.filetype.add({
    extension = {
        c = "c",
        h = "c",
        cpp = "cpp",
        hpp = "cpp",
    },
})
vim.lsp.config("clangd", {
    cmd = { "clangd" },
    filetypes = { "c", "cpp", "objc", "objcpp" },
})
vim.lsp.enable("clangd")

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
