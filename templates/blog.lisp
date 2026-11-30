(in-package :pund-site)

(defun post-url (slug)
  (format nil "blog-~A.html" slug))

(deftemplate blog-page ()
  (tag section (:id "blog")
       (tag h1 () "Blog")
       (if *blog-posts*
           (tag ul ()
                (dolist (post *blog-posts*)
                  (destructuring-bind (slug title date template) post
                    (declare (ignore template))
                    (tag li ()
                         (tag a (:href (post-url slug)) (escape-html title))
                         " · "
                         (tag time (:datetime date) (escape-html date))))))
           (tag p () "No posts yet."))))

(deftemplate blog-post-page (title date template)
  (tag section ()
       (tag article ()
            (tag h1 () (escape-html title))
            (tag p (:class "venue")
                 (tag time (:datetime date) (escape-html date)))
            (funcall template))
       (tag p () (tag a (:href "blog.html") "Back to blog"))))

(deftemplate first-note ()
  (tag p () "Your first paragraph goes here."))
