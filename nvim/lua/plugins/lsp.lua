return {
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      rust_analyzer = {},
      phpactor = {
        -- optional: only enable phpactor if you want to keep it (many people prefer intelephense nowadays)
        enabled = true,

        init_options = {
          -- Core Phpactor diagnostics (most common source of style/noise like brace placement, blank lines, etc.)
          ["language_server_worse_reflection.diagnostics.enable"] = false,

          -- Disable integrated static analyzers (if you have pint/phpcs running separately anyway)
          ["language_server_phpstan.enabled"] = false,
          ["language_server_psalm.enabled"] = false,

          -- Prevent Phpactor from sending diagnostics at all (extra safety layer)
          ["language_server.diagnostics_on_update"] = false,
          ["language_server.diagnostics_on_open"] = false,
          ["language_server.diagnostics_on_save"] = false,

          -- Optional: keep other nice features like completion, hover, goto-definition
          -- (feel free to disable more if you only want code actions/refactoring)
          -- ["completion.enable"] = false,
          -- ["hover.enable"] = false,
        },
      },
    },
  },
}
