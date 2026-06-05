return {
  -- Disable neo-tree if it is installed/enabled by LazyVim extras/defaults.
  {
    "nvim-neo-tree/neo-tree.nvim",
    enabled = false,
  },

  {
    "nvim-tree/nvim-tree.lua",
    version = "*",
    dependencies = {
      "nvim-tree/nvim-web-devicons",
    },
    keys = {
      { "<leader>e", "<cmd>NvimTreeToggle<cr>", desc = "Explorer: toggle nvim-tree" },
      { "<leader>ee", "<cmd>NvimTreeToggle<cr>", desc = "Explorer: toggle nvim-tree" },
      { "<leader>fe", "<cmd>NvimTreeFindFile<cr>", desc = "Explorer: reveal current file" },
      { "<leader>ef", "<cmd>NvimTreeFindFile<cr>", desc = "Explorer: reveal current file" },
      { "<leader>ec", "<cmd>NvimTreeCollapse<cr>", desc = "Explorer: collapse" },
      { "<leader>er", "<cmd>NvimTreeRefresh<cr>", desc = "Explorer: refresh" },
    },
    opts = {
      disable_netrw = true,
      hijack_netrw = true,
      view = {
        width = {
          min = 35,
          max = -1,
          padding = 2,
        },
        side = "left",
      },
      renderer = {
        group_empty = true,
        highlight_git = true,
        icons = {
          show = {
            git = true,
            folder = true,
            file = true,
            folder_arrow = true,
          },
        },
      },
      filters = {
        dotfiles = false,
      },
      git = {
        enable = true,
      },
      actions = {
        open_file = {
          quit_on_open = false,
        },
      },
    },
  },
}
