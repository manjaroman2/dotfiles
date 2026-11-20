return {
  "nvim-telescope/telescope.nvim",
  branch = "0.1.x",
  dependencies = { "nvim-lua/plenary.nvim" },
  opts = function()
    local telescope_ext = require("ext/telescope_ext")
    return {
      defaults = {
        cache_picker = {
          num_pickers = 10,
        },
        mappings = telescope_ext.telescope_mappings(),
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
