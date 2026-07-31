return {
  "nvim-lualine/lualine.nvim",
  opts = function(_, opts)
    opts.options = {
      theme = "auto",

      component_separators = { left = "", right = "" },
      section_separators = { left = "", right = "" },
    }

    return opts
  end,
}
