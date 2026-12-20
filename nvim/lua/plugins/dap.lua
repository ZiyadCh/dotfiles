return {
  "mfussenegger/nvim-dap",
  -- nvim-dap master removed `setup()`; LazyVim's typescript/overseer extras
  -- still inject `opts` without a `config`, which would make lazy.nvim auto-call
  -- require("dap").setup(). Override with a no-op config to avoid that.
  config = function() end,
}