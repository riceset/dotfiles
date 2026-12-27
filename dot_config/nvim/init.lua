-- Nerd Font icons, unless the terminal can't draw them (NO_NERD_FONT, see exports.zsh)
vim.g.have_nerd_font = vim.env.NO_NERD_FONT == nil

require "options"
require "mappings"
require "commands"
require "binary"

-- bootstrap plugins & lazy.nvim
local lazypath = vim.fn.stdpath "data" .. "/lazy/lazy.nvim" -- path where its going to be installed

vim.opt.conceallevel = 2

if not vim.loop.fs_stat(lazypath) then
  vim.fn.system {
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  }
end

vim.opt.rtp:prepend(lazypath)

local plugins = require "plugins"

require("lazy").setup(plugins, require "lazy_config")

-- Hide status bar
vim.opt.laststatus = 0
vim.opt.cmdheight = 0

-- Use terminal colors (One Dark Darker, set in Ghostty's themes)
vim.opt.termguicolors = false
require "highlights" -- before the color scheme loads
vim.cmd.colorscheme("dim")

-- Show padding before line numbers only when needed
vim.opt.signcolumn = "auto"

vim.o.mouse = ""

-- Tab
--vim.opt.tabstop = 4
--vim.opt.shiftwidth = 4
--vim.opt.expandtab = true

-- Telescope
local builtin = require('telescope.builtin')
vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Telescope find files' })
vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = 'Telescope live grep' })
