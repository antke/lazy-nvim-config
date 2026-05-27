return {
  {
    "tpope/vim-fugitive",
    cmd = {
      "Git",
      "Gdiffsplit",
      "Gvdiffsplit",
      "Gedit",
      "Gread",
      "Gwrite",
      "Ggrep",
      "GMove",
      "GDelete",
      "GBrowse",
    },
    keys = {
      { "<leader>gs", "<cmd>Git<cr>", desc = "Git: status" },
      { "<leader>gb", "<cmd>Git blame<cr>", desc = "Git: blame" },
      { "<leader>gd", "<cmd>Gdiffsplit<cr>", desc = "Git: diff split" },
      { "<leader>gl", "<cmd>Git log --oneline<cr>", desc = "Git: log" },
      { "<leader>gm", "<cmd>Git mergetool<cr>", desc = "Git: mergetool" },
    },
  },

  {
    "kdheepak/lazygit.nvim",
    cmd = "LazyGit",
    dependencies = {
      "nvim-lua/plenary.nvim",
    },
    keys = {
      { "<leader>gg", "<cmd>LazyGit<cr>", desc = "Git: LazyGit" },
    },
  },

  {
    "lewis6991/gitsigns.nvim",
    opts = {
      current_line_blame = false,
      on_attach = function(buffer)
        local gs = package.loaded.gitsigns

        local function map(mode, lhs, rhs, desc)
          vim.keymap.set(mode, lhs, rhs, { buffer = buffer, desc = desc })
        end

        map("n", "<leader>gp", gs.preview_hunk, "Git: preview hunk")
        map("n", "<leader>gr", gs.reset_hunk, "Git: reset hunk")
        map("n", "<leader>gn", gs.next_hunk, "Git: next hunk")
        map("n", "<leader>gN", gs.prev_hunk, "Git: previous hunk")
      end,
    },
  },
}
