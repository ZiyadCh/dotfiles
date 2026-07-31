return {
  {
    "mfussenegger/nvim-lint",
    optional = true,
    opts = {
      linters_by_ft = {
        php = {}, -- ← this removes ALL linters for PHP files (phpcs, phpstan, etc.)
      },
    },
  },
}
