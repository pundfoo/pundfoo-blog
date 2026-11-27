#lang scribble/html
@(require scribble/html/extra "layout.rkt" "papers.rkt")
@; Fill these in when ready. Empty values display as a blank rule.
@(define dissertation "")
@(define advisor "")
@(define defense "")
@(define cv-url "")
@(define (field label value)
   (div (dt label) (dd (if (equal? value "") (span class: "blank" aria-label: "To be added" " ") value))))
@page["Profile"]{
  @section[class: "hero"]{
    @div{@p[class: "kicker"]{Stony Brook University}
    @h1{Rugved Pund}
    @p[class: "intro"]{I’m a physics PhD student studying the cosmic Dark Ages through low-frequency radio observations.}}
    @img[src: "profile.jpg" alt: "A loop of light traced against a twilight sky" width: "640" height: "960"]}
  @section[id: "research"]{@h2{Research}
    @div{@p{Before the first stars formed, neutral hydrogen left a faint radio signal. My work asks how we can recover that sky-averaged 21 cm signal in the presence of much brighter Galactic emission.}
    @p{@a[href: "https://www.cosmo.bnl.gov/node/3"]{Brookhaven Cosmology & Astrophysics Group}}
    @p{I also study how to reconstruct the initial matter distribution from projected cosmological fields.}
    @dl{@(field "Dissertation" dissertation) @(field "Advisor" advisor) @(field "Expected defense" defense)}}}
  @section[id: "contact"]{@h2{Contact}
    @div{@p{Department of Physics and Astronomy@br[]Stony Brook University}
    @p{@a[href: "mailto:rugved.pund@stonybrook.edu"]{rugved.pund@"@"stonybrook.edu}}
    @p{@a[href: "https://github.com/rugvedpund"]{github.com/rugvedpund}}
    @(unless (equal? cv-url "") (p (a href: cv-url "Curriculum vitae")))}}
  @section[id: "publications"]{@h2{Publications}
    @publication-list}
}
