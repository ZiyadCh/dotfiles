return {
  {
    "nickjvandyke/opencode.nvim",
    -- The `main` branch supports OpenCode v2 (uses /api/* endpoints).
    -- The released v1.x tag only talks to the old /tui/* endpoints.
    branch = "main",
    dependencies = {
      -- LazyVim already ships snacks.nvim; list it to guarantee load order
      { "folke/snacks.nvim", opts = { input = {}, picker = {}, terminal = {} } },
    },
    config = function()
      ---@type opencode.Opts
      vim.g.opencode_opts = {
        -- The plugin reads ~/.local/state/opencode/service.json itself, so it
        -- picks up the running service URL + password even when the port changes.
      }

      -- Auto-reload buffers edited by OpenCode
      vim.o.autoread = true

      -- Recommended/example keymaps
      vim.keymap.set({ "n", "x" }, "<C-a>", function() require("opencode").ask("@this: ") end, { desc = "Ask OpenCode" })
      vim.keymap.set({ "n", "x" }, "<C-x>", function() require("opencode").select() end, { desc = "Select OpenCode" })
      vim.keymap.set({ "n", "x" }, "go", function() return require("opencode").operator("@this ") end, { desc = "Append range to OpenCode", expr = true })
      vim.keymap.set({ "n" }, "goo", function() return require("opencode").operator("@this ") .. "_" end, { desc = "Append line to OpenCode", expr = true })
    end,
  },
}
