-- Neovim has no indent file for Objective-C++
vim.cmd "runtime! indent/objc.vim"
require("objc_indent").setup()
