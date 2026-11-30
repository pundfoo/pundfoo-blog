(in-package :pund-site)

;; List newest posts first as (slug "Title" "YYYY-MM-DD" template-name).
;; Use a lowercase string with hyphens for the slug.
(defparameter *blog-posts*
  '(("first-note" "first-note" "2026-11-30" first-note)))
