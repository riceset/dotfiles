; extends

; Words that no other rule colors, such as foo in [[ $NAME != foo ]]
((word) @string
  (#set! priority 90))
