return {
  "nvim-telescope/telescope.nvim",
  branch = "0.1.x",
  dependencies = { "nvim-lua/plenary.nvim" },
  opts = function()
    local actions = require("telescope.actions")
    local remap = require("remap")

    return {
      defaults = {
        cache_picker = {
          num_pickers = 10,
        },
        mappings = {
            i = {
              ["<C-j>"] = actions.move_selection_next,
              ["<C-k>"] = actions.move_selection_previous,
            },
            n = {
              ["<C-j>"] = actions.move_selection_next,
              ["<C-k>"] = actions.move_selection_previous,
            },
        },
      },
      pickers = {
        buffers = {
          sort_mru = true,
          ignore_current_buffer = false,
        },
      },
    }
  end,
}
