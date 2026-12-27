; extends

; Images, paths and commands that no other rule colors
((image_name) @type
  (#set! priority 90))

((image_alias) @variable
  (#set! priority 90))

([
  (image_tag)
  (param)
] @constant
  (#set! priority 90))

([
  (path)
  (unquoted_string)
  (json_string)
] @string
  (#set! priority 90))
