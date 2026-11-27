#lang scribble/html
@(require scribble/html/extra "layout.rkt" "papers.rkt")
@; Add a CV URL when ready.
@(define cv-url "")
@page["Profile"]{
  @header[class: "profile-intro"]{
    @div{@h1{Rugved Pund}
    @p{Stony Brook University}
    @p{I’m a physics PhD student studying the cosmic Dark Ages through low-frequency radio observations.}}
    @figure{@img[src: "profile.jpg" alt: "A loop of light traced against a twilight sky" width: "640" height: "960"]}}
  @section[id: "research"]{@h2{Research}
    @div{@p{Before the first stars formed, neutral hydrogen left a faint radio signal. I study how to recover that sky-averaged 21 cm signal from much brighter emission from our Galaxy. My work involves theoretical modelling of physics and learning the statistics of everything else that makes up data.}
    @p{@a[href: "https://www.cosmo.bnl.gov/node/3"]{Brookhaven Cosmology & Astrophysics Group}}}}
  @section[id: "contact"]{@h2{Contact}
    @address{@p{Department of Physics and Astronomy@br[]Stony Brook University}
    @p{@a[href: "mailto:rugved.pund@stonybrook.edu"]{rugved.pund@"@"stonybrook.edu}}
    @p{@a[href: "https://github.com/rugvedpund"]{github.com/rugvedpund}}
    @(unless (equal? cv-url "") (p (a href: cv-url "Curriculum vitae")))}}
  @hr[]
  @section[id: "publications"]{@h2{Publications}
    @publication-list}
}
