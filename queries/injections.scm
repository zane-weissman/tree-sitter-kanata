; extends

;; not working?
;; (line_comment (#set! @injection.language "comment"))
;; (block_comment (#set! @injection.language "comment"))

;; 2nd try?
;; ((comment) @injection.content
;;  (#set! injection.language "comment"))

;; 3rd try
;; ((comment) @injection.content
;;  (#set! injection.language "comment")
;; (#set! injection.include-children))
