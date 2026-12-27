" Tree-sitter sees the value of a variable (-Wall -Wextra) as one piece of plain text, so these
" rules color what is inside it. Everything else still comes from Tree-sitter, which wins.
syntax clear
syntax match makeValue "\v(^[^#=:]*[:?+]?\=\s*)@<=.*$" contains=makeFlag,makePath
syntax match makePath  "\v[[:alnum:]_./%*~-]*[[:alnum:]_%*]\.[[:alpha:]]\w*"
syntax match makeFlag  "\v(^|\s)@<=--?[[:alpha:]][^[:space:]$()]*"
highlight default link makeValue String
highlight default link makePath Function
highlight default link makeFlag Constant
let b:current_syntax = "make"
