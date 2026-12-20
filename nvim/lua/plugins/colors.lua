return {
  { "nvim-treesitter/nvim-treesitter", build = ":TSUpdate" },
  {
    "baliestri/aura-theme",
    lazy = false,
    priority = 1000,
    config = function(plugin)
      vim.opt.rtp:append(plugin.dir .. "/packages/neovim")
    end,
  },
  {
    "scottmckendry/cyberdream.nvim",
    lazy = false,
    priority = 1000,
  },
  { "EdenEast/nightfox.nvim", priority = 1001 },
  config = function(plugin)
    vim.cmd.colorscheme("nightfox")
  end,
  {
    "bluz71/vim-moonfly-colors",
    name = "moonfly",
    lazy = false,
    priority = 1001,
    config = function(plugin)
      vim.opt.rtp:append(plugin.dir .. "/packages/neovim")
    end,
  },
  {
    "vague-theme/vague.nvim",
    lazy = false, -- make sure we load this during startup if it is your main colorscheme
    priority = 1000, -- make sure to load this before all the other plugins
    config = function()
      -- NOTE: you do not need to call setup if you don't want to.
      require("vague").setup({
        -- optional configuration here
      })
    end,
  },
  {
    "olimorris/onedarkpro.nvim",
    priority = 1000, -- Ensure it loads first
    config = function(plugin)
      --vim.cmd.colorscheme("onedark_dark")
      --vim.cmd.colorscheme("tokyonight-night")
    end,
  },

  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000,
  },
  {
    "rebelot/kanagawa.nvim",
    lazy = false, -- Load this plugin during startup
    priority = 1000, -- Load this before other plugins
    opts = {
      -- You can add your Kanagawa configurations here
      compile = true, -- Enables compilation for faster load times
      undercurl = true,
      commentStyle = { italic = true },
      keywordStyle = { italic = true },
      transparent = false,
      dimInactive = false,
      theme = "wave", -- Load "wave" theme by default. Options: "wave", "dragon", "lotus"
    },
  },
  {
    "sharpchen/Eva-Theme.nvim",
    lazy = false,
    priority = 1000,
  },
  {
    "tiagovla/tokyodark.nvim",
    opts = {
      -- custom options here
    },
    config = function(_, opts)
      require("tokyodark").setup(opts) -- calling setup is optional
      vim.cmd([[colorscheme catppuccin]])
    end,
  },
}
