# Rugved Pund’s academic website

Run `make build` or `sbcl --script build.lisp` with SBCL installed, then open `docs/index.html`. The generated site and its assets are served from `docs/` on pund.foo.

Edit the profile copy and optional CV URL in `templates/profile.lisp`. Edit the publication records in `publications-data.lisp`. Rebuild and include the updated output with your source changes.

## Blog

Define each post with `deftemplate` in `blog-posts.lisp` and add it to
`*blog-posts*`, newest first. For example:

```lisp
(deftemplate first-note ()
  (tag p () "Your first paragraph goes here."))

(defparameter *blog-posts*
  '(("first-note" "First note" "2026-11-27" first-note)))
```

Run `make build` to regenerate the blog index and the post page at
`docs/blog-first-note.html`.
