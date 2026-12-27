-- Binary files open as a readable, read-only summary instead of raw bytes. Programs and libraries
-- show what they link to, their symbols and their assembly; anything else, a hex dump.
-- `:e ++bin` shows the raw bytes.
local DUMP = 64 * 1024 -- bytes in the hex dump
local LIST = 40 -- lines per list
local ASM = 3000 -- lines of assembly

local function run(cmd)
  local ok, result = pcall(function()
    return vim.system(cmd, { text = true, timeout = 3000 }):wait()
  end)
  local out = ok and result.code == 0 and vim.trim(result.stdout) or ""
  return out ~= "" and vim.split(out, "\n") or {}
end

-- one shell pipeline over the file; the path is an argument, never part of the script
local function pipe(script, path)
  return run { "sh", "-c", script, "sh", path }
end

local function is_binary(buf)
  for _, line in ipairs(vim.api.nvim_buf_get_lines(buf, 0, 100, false)) do
    if line:find("\0", 1, true) then -- text files have no NUL bytes
      return true
    end
  end
  return false
end

local function show(buf, path)
  local lines, titles = {}, {}
  local function section(title, content, limit)
    limit = limit or LIST
    if #content == 0 then
      return
    end
    if #lines > 0 then
      table.insert(lines, "")
    end
    titles[#lines] = true
    table.insert(lines, title)
    vim.list_extend(lines, content, 1, math.min(#content, limit))
    if #content > limit then
      table.insert(lines, ("… %d more"):format(#content - limit))
    end
  end

  local size = vim.fn.getfsize(path)
  local kind = run { "file", "-b", "--", path }
  table.insert(kind, ("%d bytes"):format(size))
  section(vim.fn.fnamemodify(path, ":t"), kind)
  local asm = {}
  if kind[1]:find "Mach%-O" then
    local libraries = vim.tbl_filter(function(line)
      return line:find "^%s"
    end, run { "otool", "-L", path })
    section("Libraries", vim.tbl_map(function(line)
      return (vim.trim(line):gsub(" %(compatibility.*", ""))
    end, libraries))
    section("Symbols", pipe('nm -gU "$1" | c++filt', path))
    asm = pipe(('otool -tvV "$1" | c++filt | sed 1,2d | head -n %d'):format(ASM + 1), path)
    if #asm > ASM then
      asm[#asm] = "…"
    end
  end

  if #asm > 0 then
    section("Assembly", asm, #asm)
  else
    local title = size > DUMP and ("Hex (first %d KB)"):format(DUMP / 1024) or "Hex"
    local dump = run { "xxd", "-l", tostring(DUMP), path }
    section(title, dump, #dump)
  end

  local bo = vim.bo[buf]
  bo.undofile = false
  bo.undolevels = -1
  bo.modifiable = true
  vim.api.nvim_buf_set_lines(buf, 0, -1, false, lines)
  bo.filetype = #asm > 0 and "disasm" or "xxd" -- colors: syntax/disasm.vim
  bo.tabstop = 8
  bo.modified = false
  bo.modifiable = false
  bo.readonly = true
  bo.buftype = "nowrite" -- never write this text over the program

  local ns = vim.api.nvim_create_namespace "binary"
  vim.api.nvim_buf_clear_namespace(buf, ns, 0, -1)
  for row in pairs(titles) do
    vim.api.nvim_buf_set_extmark(buf, ns, row, 0, { line_hl_group = "Title" })
  end
end

local group = vim.api.nvim_create_augroup("UserBinary", {})
vim.api.nvim_create_autocmd("BufReadPre", {
  group = group,
  callback = function(ev) -- back to a normal buffer before :e reads the file again
    if vim.b[ev.buf].binary_view then
      vim.b[ev.buf].binary_view = nil
      vim.bo[ev.buf].buftype = ""
      vim.bo[ev.buf].modifiable = true
      vim.bo[ev.buf].readonly = false
    end
  end,
})
vim.api.nvim_create_autocmd("BufReadPost", {
  group = group,
  callback = function(ev)
    local path = vim.api.nvim_buf_get_name(ev.buf)
    if not vim.bo[ev.buf].binary and vim.bo[ev.buf].buftype == "" and vim.uv.fs_stat(path) and is_binary(ev.buf) then
      vim.b[ev.buf].binary_view = true
      show(ev.buf, path)
    end
  end,
})
