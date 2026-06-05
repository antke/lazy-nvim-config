-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- Use ESLint diagnostics, but do not auto-fix on save yet.
vim.g.lazyvim_eslint_auto_format = false

-- LazyVim defaults to Snacks Explorer on new installs. Select neo-tree so the
-- Snacks explorer extra is not loaded; neo-tree itself is disabled in
-- lua/plugins/nvim-tree.lua because nvim-tree is the active file explorer.
vim.g.lazyvim_explorer = "neo-tree"
