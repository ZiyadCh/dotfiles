-- bootstrap lazy.nvim, LazyVim and your plugins
require("config.lazy")
require("lspconfig").qmlls.setup({})
vim.lsp.config("qmlls", {
  on_init = function(client)
    client.server_capabilities.documentSymbolProvider = false
  end,
})
