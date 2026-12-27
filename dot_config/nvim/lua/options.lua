local o = vim.o

vim.g.mapleader = " "

o.laststatus = 3 -- global statusline
o.showmode = false

o.clipboard = "unnamedplus"

-- Indenting
o.expandtab = true
o.shiftwidth = 4
o.smartindent = true
o.tabstop = 4
o.softtabstop = 4
o.cinoptions = "g0" -- C++: private: and public: at the margin

vim.opt.fillchars = { eob = " " }
o.ignorecase = true
o.smartcase = true
o.mouse = "a"

o.number = true

o.signcolumn = "yes"
o.splitbelow = true
o.splitright = true
o.termguicolors = true
o.timeoutlen = 400
o.undofile = true
o.cursorline = true
-- highlight only the line number: with terminal colors the "dim" theme draws the line as an underline
o.cursorlineopt = "number"

-- add binaries installed by mason.nvim to path
local is_windows = vim.loop.os_uname().sysname == "Windows_NT"
vim.env.PATH = vim.env.PATH .. (is_windows and ";" or ":") .. vim.fn.stdpath "data" .. "/mason/bin"

vim.api.nvim_set_hl(0, "IndentLine", { link = "Comment" })

-- Neovim guesses these from their content, so new, empty files opened as something else
-- (.m as MATLAB, .mm as nroff, .h as C++, .tf as TinyFugue)
vim.filetype.add {
  extension = { m = "objc", mm = "objcpp", tf = "terraform" },
  pattern = {
    -- a header next to .m files is Objective-C; any other keeps Neovim's own detection
    [".*%.h"] = {
      function(path)
        for name in vim.fs.dir(vim.fs.dirname(path)) do
          if name:match "%.mm?$" then
            return "objc"
          end
        end
      end,
      { priority = 10 },
    },
  },
}
