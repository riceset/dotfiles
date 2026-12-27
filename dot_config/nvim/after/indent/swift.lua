-- Neovim has no indentation for Swift, and Tree-sitter's fails on half-typed code.
-- C indentation works once it knows that lines don't end in ";" (+0).
vim.bo.cindent = true
vim.bo.cinoptions = "g0,+0,:0,L0,(s,m1,j1,J1"
