(in-package :pund-site)

(deftemplate paper-list (papers)
  (tag ol (:class "papers")
    (dolist (paper papers)
      (destructuring-bind (title authors venue url) paper
        (tag li ()
          (tag p (:class "paper-title")
            (tag strong () (tag a (:href url) (escape-html title))))
          (tag p () (escape-html authors))
          (tag p (:class "venue") (escape-html venue)))))))

(deftemplate publication-list ()
  (paper-list *selected-papers*)
  (tag h3 () "LuSEE Night Collaboration")
  (paper-list *lusee-papers*)
  (tag p ()
    (tag a (:href "https://arxiv.org/search/astro-ph?query=Pund%2C+R&searchtype=author")
      "View all publications on arXiv")))

(deftemplate publications-page ()
  (tag section (:id "publications")
    (tag h1 () "Publications")
    (publication-list)))
