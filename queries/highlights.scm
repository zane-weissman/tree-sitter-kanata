; comments
(line_comment) @comment.line
(block_comment) @comment.block

; parentheses
[
  "("
  ")"
] @punctuation.bracket

; any declaration
(list
  . (unquoted_item) @keyword
    (#match? @keyword "platform|def(alias|aliasenvcond|cfg|chords|chordsv2-experimental|fakekeys|layer|layermap|localkeys-(win|winiov2|wintercept|linux|macos)|overrides|seq|src|template|t!|var|virtualkeys)"))

; named declarations - layers
(list
  .
  ((unquoted_item) @_ (#eq? @_ "deflayer")
    .
    (unquoted_item) @namespace))

; named declarations - layermaps
(list
  .
  ((unquoted_item) @_ (#eq? @_ "deflayermap")
    .
    (list (unquoted_item) @namespace))) ;; TODO: doesn't need list?

; named declarations - templates
(list
  .
  ((unquoted_item) @_ (#any-of? @_
                       "deftemplate "
                       "template"
                       "t!")
    .
    (list (unquoted_item) @function.macro)))

; list of named declarations - variables
; from google llm:
; (parent_node
;   (child_node)
;   (child_node) @second_sibling
;   (#is-not-last-sibling? @first_sibling) ; assuming the first child is named @first_sibling
;   (#is-not-last-sibling? @second_sibling)
; )
; my attempt:
; (list
;   .
;   (unquoted_item) @_ (#eq? @_ "defvar")
;   ((line_comment)* (unquoted_item) @variable (unquoted_item) @_ (line_comment)* )+
;
;   )
; new thought: #select-adjacent!
; or: dot-anchor, something like
; (list
;   .
;   [
;     item @_ matches "defvar"
;     @value
;   ]
;   .
;   (item @name item @value)
;                   ^ #set!, maybe
;

; includes
(list
  .
  (unquoted_item) @preproc (#eq? @preproc "include")
  .
  [
    (quoted_item)
    (unquoted_item)
  ] @string.special.path)

; platform name
(list
  .
  ((unquoted_item) @_ (#eq? @_ "platform")
    .
    (list (unquoted_item) @namespace)))

; functions (any other (____ ...)
(list
  (list
    .
    (unquoted_item) @function.builtin
    (_)))

; NOT chords

; strings
(quoted_item) @string

; aliases
((unquoted_item) @symbol
  (#match? @symbol "\\V@\\.\\+"))

; variables
((unquoted_item) @variable
  (#match? @variable "\\$.+"))

