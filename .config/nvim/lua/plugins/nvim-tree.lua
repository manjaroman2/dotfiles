local map = vim.keymap.set

return {
  "nvim-tree/nvim-tree.lua",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  config = function()
    require("nvim-tree").setup({
      git = {
        ignore = false,
      },
      open_on_tab = true,
      hijack_netrw = true,
      update_focused_file = { enable = false },
      view = {
        width = 30,
        side = "left",
        float = { enable = false },
      },
      actions = {
        open_file = {
          quit_on_open = true,
        },
      },
      on_attach = function(bufnr)
        local api = require("nvim-tree.api")
        api.config.mappings.default_on_attach(bufnr)

        local function system_open_node()
          local api = require("nvim-tree.api")
          local node = api.tree.get_node_under_cursor()
          if not node then
            return
          end

          local path = node.absolute_path
          local cmd

          if vim.fn.has("macunix") == 1 then
            cmd = { "open", path }
          elseif vim.fn.has("unix") == 1 then
            cmd = { "xdg-open", path }
          elseif vim.fn.has("win32") == 1 then
            cmd = { "start", path }
          else
            vim.notify("Unsupported OS", vim.log.levels.ERROR)
            return
          end
          vim.system(cmd, { detach = true })
        end

        map("n", "x", system_open_node, {
          buffer = bufnr,
          desc = "System Open",
          noremap = true,
          nowait = true,
          silent = true,
        })
      end,
    })
  end
}
