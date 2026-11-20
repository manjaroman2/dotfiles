return {
    "gcmt/vessel.nvim",
    config = function()
        require("vessel").setup({
            create_commands = true,
        })
    end,
}
