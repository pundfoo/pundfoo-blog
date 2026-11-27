#lang scribble/html
@(provide papers publication-list)
@(define papers
   '(("Joint Estimation of Properties of the Lunar Subsurface and Galactic Foregrounds with LuSEE-night"
      "Fatima Yousuf et al. (LuSEE-Night Collaboration)"
      "The Astronomical Journal 172, 123 (2026)"
      "https://doi.org/10.3847/1538-3881/ae876d")
     ("Linear map-making with LuSEE-Night"
      "Hugo Camacho et al."
      "The Open Journal of Astrophysics 9 (2026)"
      "https://doi.org/10.33232/001c.158626")
     ("Field-level likelihood for projected fields: Evolved projected fields from initial projected fields"
      "Kevin Hong, Rugved Pund, and Anže Slosar"
      "arXiv:2510.14089 (2025), revised June 2026"
      "https://arxiv.org/abs/2510.14089")
     ("Pioneering Ultra-Long-Wavelength Radio Science with LuSEE-Night"
      "Stuart D. Bale et al."
      "USNC-URSI National Radio Science Meeting, p. 45 (2025)"
      "https://doi.org/10.23919/USNC-URSINRSM66067.2025.10906958")
     ("Recovering 21cm Monopole Signals Without Smoothness"
      "Rugved Pund, Anže Slosar, and Aaron Parsons"
      "The Open Journal of Astrophysics 7 (2024)"
      "https://doi.org/10.33232/001c.120555")))

@(define publication-list
   (ol class: "papers"
       (for/list ([paper (in-list papers)])
         (apply (lambda (name authors venue url)
                  (li (h3 (a href: url name))
                      (p authors)
                      (p class: "venue" venue)))
                paper))))
