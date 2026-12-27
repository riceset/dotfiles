-- nvim-treesitter (main branch) only installs parsers and queries; Neovim does the highlighting.
-- Needs the tree-sitter CLI: brew install tree-sitter-cli
local ts = require "nvim-treesitter"
local can_install = vim.fn.executable "tree-sitter" == 1

-- Always installed. Any other supported language is installed the first time you open a file of it.
local languages = {
  -- C family, Apple, low level
  "c", "cpp", "objc", "swift", "asm", "make", "cmake", "rust", "go",
  -- web
  "html", "css", "javascript", "typescript", "tsx", "jsdoc",
  -- scripting
  "python", "ruby", "bash", "zsh", "lua", "luadoc", "vim", "vimdoc", "query",
  -- data, config, docs
  "json", "yaml", "toml", "xml", "sql", "dockerfile", "terraform", "hcl",
  "markdown", "markdown_inline", "regex", "comment",
  -- git
  "diff", "gitcommit", "git_rebase", "git_config", "gitignore",
}

-- Parsers go in this folder. Neovim ignores folders that are missing when it starts, so on a new
-- machine create it and make Neovim look again
local site = vim.fn.stdpath "data" .. "/site"
if not vim.uv.fs_stat(site) then
  vim.fn.mkdir(site, "p")
  vim.opt.runtimepath:remove(site)
  vim.opt.runtimepath:prepend(site)
end

if can_install then
  ts.install(languages)
end

-- Objective-C++ (.mm) has no parser of its own
vim.treesitter.language.register("objc", "objcpp")

local function start(buf, lang)
  if not pcall(vim.treesitter.start, buf, lang) then
    return -- no parser: keep Vim's regex highlighting
  end
  -- classic syntax on top: Ruby's indentation reads it, and it colors the values in Makefiles
  if lang == "ruby" or lang == "make" then
    vim.bo[buf].syntax = vim.bo[buf].filetype
  end
  -- Neovim's own indentation is better on half-typed code, so this only fills in where there is none
  local has_indent = vim.bo[buf].indentexpr ~= "" or vim.bo[buf].cindent
  if not has_indent and vim.treesitter.query.get(lang, "indents") then
    vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
  end
end

vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("UserTreesitter", {}),
  callback = function(ev)
    local lang = vim.treesitter.language.get_lang(ev.match)
    if not lang then
      return
    end

    if vim.treesitter.language.add(lang) or not can_install or not vim.tbl_contains(ts.get_available(), lang) then
      start(ev.buf, lang)
      return
    end

    -- missing parser: install it in the background, then highlight
    ts.install(lang):await(vim.schedule_wrap(function()
      if vim.api.nvim_buf_is_valid(ev.buf) and vim.bo[ev.buf].filetype == ev.match then
        start(ev.buf, lang)
      end
    end))
  end,
})
