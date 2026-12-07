;; extends

; module docstring
(module . (expression_statement
  (string (string_content) @injection.content))
  (#set! injection.language "rst"))

; function / method docstrings
(function_definition
  body: (block . (expression_statement
    (string (string_content) @injection.content)))
  (#set! injection.language "rst"))

; class docstrings
(class_definition
  body: (block . (expression_statement
    (string (string_content) @injection.content)))
  (#set! injection.language "rst"))
