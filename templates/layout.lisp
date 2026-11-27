(in-package :pund-site)

(defparameter *pages*
  '(("Profile" "index.html" profile-page)
    ("Publications" "publications.html" publications-page)
    ("Software" "software.html" software-page)))

(deftemplate page-layout (title template)
  (write-line "<!DOCTYPE html>" *html*)
  (tag html (:lang "en")
    (tag head ()
      (tag meta (:charset "utf-8"))
      (tag meta (:name "viewport" :content "width=device-width, initial-scale=1"))
      (tag title () (escape-html title) " · Rugved Pund")
      (tag link (:rel "stylesheet" :href "styles.css")))
    (tag body ()
      (tag header ()
        (tag a (:class "signature" :href "index.html") "~/pund")
        (tag nav (:aria-label "Pages")
          (loop for (label href) in *pages* do
            (if (string= title label)
                (tag a (:href href :aria-current "page") (escape-html label))
                (tag a (:href href) (escape-html label))))))
      (tag main () (funcall template)))))
