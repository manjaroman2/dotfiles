return {
  "jake-stewart/multicursor.nvim",
  branch = "1.0",
  config = function()
    local mc = require("multicursor-nvim")
    mc.setup()

    vim.keymap.set({ "n", "v" }, "<C-Space>", function()
      mc.addCursor("j")
    end)
  end,
}
