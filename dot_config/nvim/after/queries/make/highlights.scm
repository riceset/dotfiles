; extends

; More color than the default. The @make.* colors are in lua/highlights.lua.
(variable_reference) @make.symbol
(variable_reference (word) @make.reference)
(substitution_reference) @make.symbol
(substitution_reference text: (word) @make.reference)
((automatic_variable) @make.automatic
  (#set! priority 110))

(variable_assignment ["=" ":=" "::=" "?=" "+="] @make.symbol)
(rule [":" "::" "&:" "|"] @make.symbol)

; The targets that another one needs: re: fclean all
(rule
  normal: (prerequisites
    (word) @function))
