; extends

; /* jai */ comment + marker DONE: skip the 4-char marker at both ends
(string_directive
  (block_comment) @_c
  .
  (heredoc_body) @injection.content
  (#match? @_c "^/\\*\\s*jai\\s*\\*/$")
  (#match? @injection.content "^DONE")
  (#offset! @injection.content 0 4 0 -4)
  (#set! injection.language "jai"))

; /* jai */ comment + any other marker: no offset
(string_directive
  (block_comment) @_c
  .
  (heredoc_body) @injection.content
  (#match? @_c "^/\\*\\s*jai\\s*\\*/$")
  (#not-match? @injection.content "^DONE")
  (#set! injection.language "jai"))

; marker JAI (3 chars), no comment needed
(string_directive
  (heredoc_body) @injection.content
  (#match? @injection.content "^JAI")
  (#offset! @injection.content 0 3 0 -3)
  (#set! injection.language "jai"))
