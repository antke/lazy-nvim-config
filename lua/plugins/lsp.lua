return {
  {
    "neovim/nvim-lspconfig",
    opts = function()
      local function disable_semantic_tokens(_, client)
        client.server_capabilities.semanticTokensProvider = nil
      end
      Snacks.util.lsp.on({ name = "vtsls" }, disable_semantic_tokens)
      Snacks.util.lsp.on({ name = "vue_ls" }, disable_semantic_tokens)
    end,
  },
}
