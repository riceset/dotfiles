-- On top of the "dim" color scheme: which terminal color each piece of code gets (as in One Dark),
-- and VS Code style italics. The colors themselves live in Ghostty's themes.
local red, green, yellow, blue, purple, cyan, orange = 1, 2, 3, 4, 5, 6, 11

local colors = {
  -- classic groups: Tree-sitter's fall back to these
  Statement = purple, -- and Keyword, Conditional, Repeat…
  PreProc = purple,
  Type = yellow,
  Function = blue,
  Identifier = cyan,
  String = green,
  Constant = orange, -- and Number, Boolean
  Special = cyan,

  ["@type.builtin"] = orange, -- int, void, BOOL
  ["@constructor"] = blue,
  ["@function.builtin"] = blue,
  ["@function.macro"] = blue,
  ["@variable"] = red, -- upright; self and parameters are the italic ones
  ["@operator"] = purple, -- = + && ->
  ["@variable.builtin"] = red, -- self, super, this
  ["@variable.parameter"] = red,
  ["@variable.member"] = cyan,
  ["@property"] = cyan,
  ["@module"] = yellow,
  ["@attribute"] = cyan,
  ["@tag"] = red,
  ["@tag.builtin"] = red,
  ["@tag.attribute"] = orange,

  -- Makefiles (after/queries/make, after/syntax/make.vim)
  ["@make.symbol"] = purple, -- $( ) = :
  ["@make.reference"] = yellow, -- the CC in $(CC)
  ["@make.automatic"] = red, -- $@ $^ $<
}

local italics = { "Comment", "@keyword", "@variable.builtin", "@variable.parameter" }

-- symbols rather than words, so they stay upright
local upright = {
  "@keyword.operator",
  "@keyword.conditional.ternary", -- ? :
  "@keyword.function.objc", -- the - and + before a method
}

local function apply()
  for name, color in pairs(colors) do
    vim.api.nvim_set_hl(0, name, { ctermfg = color })
  end
  for _, name in ipairs(upright) do
    vim.api.nvim_set_hl(0, name, { link = "Keyword" })
  end
  for _, name in ipairs(italics) do
    local color = vim.api.nvim_get_hl(0, { name = name, link = false }).ctermfg
    vim.api.nvim_set_hl(0, name, { ctermfg = color, cterm = { italic = true } })
  end
end

-- the color scheme reloads (and clears this) when macOS switches between light and dark
vim.api.nvim_create_autocmd("ColorScheme", {
  group = vim.api.nvim_create_augroup("UserHighlights", {}),
  callback = apply,
})
