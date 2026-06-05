return {
  {
    "nvim-telescope/telescope.nvim",
    keys = {
      {
        "<leader>ff",
        function()
          require("telescope.builtin").find_files()
        end,
        desc = "Find: files",
      },
      {
        "<leader>fg",
        function()
          require("telescope.builtin").live_grep()
        end,
        desc = "Find: live grep",
      },
      {
        "<leader>fw",
        function()
          require("telescope.builtin").live_grep()
        end,
        desc = "Find: live grep",
      },
      {
        "<leader>fb",
        function()
          require("telescope.builtin").buffers()
        end,
        desc = "Find: buffers",
      },
      {
        "<leader>fr",
        function()
          require("telescope.builtin").oldfiles()
        end,
        desc = "Find: recent files",
      },
      {
        "<leader>fs",
        function()
          require("telescope.builtin").lsp_document_symbols()
        end,
        desc = "Find: document symbols",
      },
      {
        "<leader>fS",
        function()
          require("telescope.builtin").lsp_dynamic_workspace_symbols()
        end,
        desc = "Find: workspace symbols",
      },
      {
        "<leader>fc",
        function()
          require("telescope.builtin").commands()
        end,
        desc = "Find: commands",
      },
      {
        "<leader>fk",
        function()
          require("telescope.builtin").keymaps()
        end,
        desc = "Find: keymaps",
      },

      -- Telescope Git utilities
      {
        "<leader>gc",
        function()
          require("telescope.builtin").git_commits()
        end,
        desc = "Git: commits",
      },
      {
        "<leader>gC",
        function()
          require("telescope.builtin").git_bcommits()
        end,
        desc = "Git: buffer commits",
      },
      {
        "<leader>gB",
        function()
          require("telescope.builtin").git_branches()
        end,
        desc = "Git: branches",
      },
      {
        "<leader>gS",
        function()
          require("telescope.builtin").git_status()
        end,
        desc = "Git: status picker",
      },
    },
    opts = {
      defaults = {
        path_display = { "filename_first" },
        file_ignore_patterns = {
          "node_modules",
          ".git/",
          "dist",
          "build",
        },
      },
    },
  },
}
