return {
  -- dependência básica para vários plugins
  { lazy = true, "nvim-lua/plenary.nvim" },

  -- telescope
  {
    "nvim-telescope/telescope.nvim",
    tag = "v0.2.2", -- 0.1.x não funciona com o nvim-treesitter "main"
    dependencies = { "nvim-lua/plenary.nvim" },
    cmd = "Telescope", -- lazy-load ao executar o comando :Telescope
    opts = {
      defaults = {
        mappings = {
          i = {
            ["<C-h>"] = "which_key",
          },
        },
      },
    },
  },

  -- formatadores
  { lazy = false, "MunifTanjim/prettier.nvim" },
  {
    "stevearc/conform.nvim",
    opts = require "plugins.configs.conform",
  },

  -- ícones
  { "nvim-tree/nvim-web-devicons", opts = {}, cond = vim.g.have_nerd_font },

  -- aparência
  { lazy = false, "xiyaowong/transparent.nvim" },
  { lazy = false, "jeffkreeftmeijer/vim-dim" },

  -- gerenciador de arquivos
  {
    "nvim-tree/nvim-tree.lua",
    cmd = { "NvimTreeToggle", "NvimTreeFocus" },
    opts = vim.g.have_nerd_font and {} or {
      renderer = {
        icons = {
          show = { file = false, folder = false, git = false, modified = false, diagnostics = false, bookmarks = false },
          glyphs = { folder = { arrow_closed = "+", arrow_open = "-" } },
        },
      },
    },
  },

  -- syntax highlight
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    config = function()
      require "plugins.configs.treesitter"
    end,
  },

  -- gerenciador de LSP e formatadores
  {
    "williamboman/mason.nvim",
    build = ":MasonUpdate",
    cmd = { "Mason", "MasonInstall" },
    opts = {},
  },
  {
    "williamboman/mason-lspconfig.nvim",
    opts = {},
  },
  {
    "neovim/nvim-lspconfig",
  },
}
