-- Objective-C indentation: Neovim's own (indent/objc.vim), plus the @ directives it takes for
-- unfinished C statements. Tree-sitter has no indent rules for Objective-C.
local M = {}

local access = { private = true, protected = true, public = true, package = true }

local function directive(line)
  return line:match "^%s*@(%a+)"
end

-- is this line inside the { … } of an @interface or @implementation?
local function in_ivars(lnum)
  while lnum > 0 do
    local line = vim.fn.getline(lnum)
    if line:match "{%s*$" then
      local name = directive(line)
      return name == "interface" or name == "implementation"
    elseif line:match "^%s*[}@]" and not access[directive(line)] then
      return false
    end
    lnum = lnum - 1
  end
  return false
end

function M.expr()
  local lnum = vim.v.lnum
  local current = directive(vim.fn.getline(lnum))
  -- @private, @property, @end… sit at the margin, like private: in C++
  if access[current] or vim.tbl_contains(M.margin, current) then
    return 0
  end

  local above = vim.fn.prevnonblank(lnum - 1)
  local prev = vim.fn.getline(above)
  local before = directive(prev)
  -- an instance variable: one level in, unless it continues an unfinished line
  if in_ivars(above) and (access[before] or prev:match "[;{]%s*$" or prev:match "^%s*//") then
    return vim.fn.getline(lnum):match "^%s*}" and 0 or vim.fn.shiftwidth()
  end
  -- the line after "@interface Player : NSObject" (no brace), @implementation, @optional, @end…
  if vim.tbl_contains(M.margin, before) and not prev:match "[{,(]%s*$" then
    return 0
  end

  return vim.fn.GetObjCIndent()
end

M.margin = {
  "interface", "implementation", "protocol", "end", "property",
  "optional", "required", "synthesize", "dynamic", "class", "import",
}

function M.setup()
  vim.bo.indentexpr = "v:lua.require'objc_indent'.expr()"
  -- re-indent the line as soon as one of these is typed
  vim.opt_local.indentkeys:append { "0=@private", "0=@protected", "0=@public", "0=@package", "0=@property", "0=@end" }
end

return M
