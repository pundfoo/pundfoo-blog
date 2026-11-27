#lang scribble/html
@(require racket/list scribble/html/extra)
@(provide page)
@(define routes '(("Profile" "index.html") ("Publications" "publications.html") ("Software" "software.html")))
@(define (page page-name . content)
   (list (doctype 'html)
         @html[lang: "en"]{@head{
  @meta[charset: "utf-8"]
  @meta[name: "viewport" content: "width=device-width, initial-scale=1"]
  @title{@page-name · Rugved Pund}
  @link[rel: "stylesheet" href: "styles.css"]}
@body{
@header{@nav[aria-label: "Pages"]{@(add-between (for/list ([route (in-list routes)])
   (define name (car route))
   (if (equal? page-name name)
       (a href: (cadr route) aria-current: "page" name)
       (a href: (cadr route) name))) " · ")}}
@hr[]
@main{@content}}}))
