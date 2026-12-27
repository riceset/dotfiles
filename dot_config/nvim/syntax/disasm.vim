" The assembly that lua/binary.lua shows for programs (otool's format, arm64 and x86-64)
if exists("b:current_syntax")
  finish
endif
syntax match disasmLabel    "^\S.*:$"
syntax match disasmAddress  "^\x\{16}\ze[\t ]" nextgroup=disasmOp skipwhite
syntax match disasmOp       "[a-z][a-z0-9.]*" contained nextgroup=disasmArgs
syntax match disasmArgs     ".*$" contained contains=disasmRegister,disasmNumber,disasmComment,disasmTarget
syntax match disasmRegister "\v<([xwvqdshb]\d{1,2}|sp|xzr|wzr|lr|fp|pc)>|\%\w+" contained
syntax match disasmNumber   "\v[#$]?-?<0x\x+>|[#$]-?\d+>|#-0x\x+>" contained
syntax match disasmTarget   "\v<_\w+|\w+::[^;]*" contained
syntax match disasmComment  ";.*$\|## .*$" contained
highlight default link disasmLabel    Function
highlight default link disasmAddress  LineNr
highlight default link disasmOp       Statement
highlight default link disasmRegister @variable.builtin
highlight default link disasmNumber   Constant
highlight default link disasmTarget   Function
highlight default link disasmComment  Comment
let b:current_syntax = "disasm"
