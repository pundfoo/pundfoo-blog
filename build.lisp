(defpackage :pund-site (:use :cl))
(in-package :pund-site)

(defparameter *source* (make-pathname :name nil :type nil :defaults *load-truename*))
(defvar *html*)

(defun escape-html (value)
  (loop for char across value do
    (write-string (case char
                    (#\& "&amp;") (#\< "&lt;") (#\> "&gt;")
                    (#\" "&quot;") (otherwise (string char)))
                  *html*)))

(defmacro deftemplate (name parameters &body body)
  `(defun ,name ,parameters ,@body))

;; Strings are escaped text. Use ordinary Lisp forms for dynamic markup.
(defmacro tag (name attributes &body children)
  (let ((name (string-downcase (symbol-name name))))
    `(progn
       (write-string ,(format nil "<~A" name) *html*)
       ,@(loop for (key value) on attributes by #'cddr
               collect `(progn
                          (write-string ,(format nil " ~A=\"" (string-downcase key)) *html*)
                          (escape-html ,value)
                          (write-char #\" *html*)))
       (write-char #\> *html*)
       ,@(mapcar (lambda (child) (if (stringp child) `(escape-html ,child) child)) children)
       ,@(unless (member name '("img" "meta" "link" "br" "hr") :test #'string=)
           `((write-string ,(format nil "</~A>" name) *html*))))))

(dolist (file '("publications-data.lisp" "templates/layout.lisp"
                "templates/publications.lisp" "templates/profile.lisp"
                "templates/software.lisp" "blog-posts.lisp" "templates/blog.lisp"))
  (load (merge-pathnames file *source*) :external-format :utf-8))

(defun copy-asset (source destination)
  (ensure-directories-exist destination)
  (with-open-file (input source :element-type '(unsigned-byte 8))
    (with-open-file (output destination :direction :output
                           :if-exists :supersede :element-type '(unsigned-byte 8))
      (let ((buffer (make-array 8192 :element-type '(unsigned-byte 8))))
        (loop for count = (read-sequence buffer input)
              while (plusp count)
              do (write-sequence buffer output :end count))))))

(defun write-page (output filename title template &optional (active-page title))
  (with-open-file (*html* (merge-pathnames filename output)
                         :direction :output :if-exists :supersede
                         :external-format :utf-8)
    (page-layout title template active-page)))

(defun build-site (output)
  (ensure-directories-exist output)
  (dolist (route *pages*)
    (destructuring-bind (title filename template) route
      (write-page output filename title template)))
  (dolist (post *blog-posts*)
    (destructuring-bind (slug title date template) post
      (write-page output (post-url slug) title
                  (lambda () (blog-post-page title date template))
                  "Blog")))
  (dolist (file '("CNAME" "profile.jpg" "styles.css"))
    (copy-asset (merge-pathnames file *source*) (merge-pathnames file output)))
  (dolist (folder '("fonts/" "raylisp/" "cl-fitsio/"))
    (dolist (source (directory (merge-pathnames "*.*" (merge-pathnames folder *source*))))
      (copy-asset source
                  (make-pathname :name (pathname-name source) :type (pathname-type source)
                                 :defaults (merge-pathnames folder output))))))

(build-site (merge-pathnames "docs/" *source*))
