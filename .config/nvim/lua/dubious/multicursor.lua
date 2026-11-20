return {
  "jake-stewart/multicursor.nvim",
  branch = "1.0",
  config = function()
    local mc = require("multicursor-nvim")
    mc.setup()

    -- vim.keymap.set({ "n" }, "<c-leftmouse>", mc.handleMouse)
    -- vim.keymap.set({ "n" }, "<c-leftdrag>", mc.handleMouseDrag)
    -- vim.keymap.set({ "n" }, "<c-leftrelease>", mc.handleMouseRelease)

    vim.keymap.set({ "n", "v" }, "<C-Space>", function()
      mc.addCursor("j")
    end)

    mc.addKeymapLayer(function(layerSet)
        -- Select a different cursor as the main one.
        layerSet({"n", "x"}, "<left>", mc.prevCursor)
        layerSet({"n", "x"}, "<right>", mc.nextCursor)

        -- Delete the main cursor.
        layerSet({"n", "x"}, "<leader>x", mc.deleteCursor)

        -- Enable and clear cursors using escape.
        layerSet({"n"}, "<esc>", function()
            if not mc.cursorsEnabled() then
                mc.enableCursors()
            else
                mc.clearCursors()
            end
        end)
    end)
  end,
}
