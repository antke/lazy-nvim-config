return {
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      vim.list_extend(opts.ensure_installed, {
        "bash",
        "css",
        "html",
        "javascript",
        "json",
        "json5",
        "lua",
        "markdown",
        "markdown_inline",
        "prisma",
        "python",
        "query",
        "regex",
        "scss",
        "tsx",
        "typescript",
        "vue",
        "yaml",
      })

      local filetypes = {
        javascript = true,
        ["javascript.jsx"] = true,
        javascriptreact = true,
        typescript = true,
        ["typescript.tsx"] = true,
        typescriptreact = true,
        vue = true,
      }

      local function start_treesitter(buf)
        if filetypes[vim.bo[buf].filetype] then
          pcall(vim.treesitter.start, buf)
        end
      end

      vim.api.nvim_create_autocmd("FileType", {
        group = vim.api.nvim_create_augroup("user_treesitter_start", { clear = true }),
        callback = function(ev)
          start_treesitter(ev.buf)
        end,
      })

      vim.schedule(function()
        for _, buf in ipairs(vim.api.nvim_list_bufs()) do
          if vim.api.nvim_buf_is_loaded(buf) then
            start_treesitter(buf)
          end
        end
      end)
    end,
  },
}
