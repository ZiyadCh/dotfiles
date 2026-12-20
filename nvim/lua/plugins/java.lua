return {
  "nvim-java/nvim-java",
  ft = "java",
  config = function()
    require("java").setup({
      jdk = {
        auto_install = true,
        version = "25",
      },
    })
    vim.lsp.enable("jdtls")
  end,
}