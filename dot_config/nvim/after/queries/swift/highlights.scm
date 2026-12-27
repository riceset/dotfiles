; extends

; More color than the default. Later rules win, so the general ones come first.

; Names that start with a capital are types: VStack { }, UIButton.Configuration, Foo.self
((simple_identifier) @type
  (#lua-match? @type "^%u"))

((navigation_suffix
  (simple_identifier) @type)
  (#lua-match? @type "^%u"))

((type_identifier) @type.builtin
  (#any-of? @type.builtin
    "Any" "AnyObject" "Array" "Bool" "CGFloat" "Character" "Data" "Date" "Dictionary" "Double"
    "Error" "Float" "Int" "Int8" "Int16" "Int32" "Int64" "Never" "Optional" "Result" "Self" "Set"
    "String" "Substring" "UInt" "UInt8" "UInt16" "UInt32" "UInt64" "URL" "UUID" "Void"))

(import_declaration
  (identifier
    (simple_identifier) @module))

; Enum cases: .primary, case .done, case home
(prefix_expression
  "."
  (simple_identifier) @constant)

(pattern
  "."
  (simple_identifier) @constant)

(enum_entry
  name: (simple_identifier) @constant)

; .init() and .easeInOut() are still calls
(call_expression
  (prefix_expression
    "."
    (simple_identifier) @function.call))

; { item in } and func move(to point:), where "to" matches the labels at the call
(lambda_parameter
  name: (simple_identifier) @variable.parameter)

(parameter
  external_name: (simple_identifier) @variable.member)

; $0, newValue and oldValue
((simple_identifier) @variable.builtin
  (#lua-match? @variable.builtin "^%$%d+$"))

((simple_identifier) @variable.builtin
  (#any-of? @variable.builtin "newValue" "oldValue"))

; @State, @MainActor, @Test
(attribute
  "@" @attribute
  (user_type
    (type_identifier) @attribute))

; #expect(...), #Preview { }
(macro_invocation
  "#" @function.macro
  (simple_identifier) @function.macro)
