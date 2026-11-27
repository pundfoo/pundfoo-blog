.PHONY: build
build:
	mkdir -p docs
	for page in index publications software; do \
		racket $$page.scrbl > docs/$$page.html.tmp && mv docs/$$page.html.tmp docs/$$page.html || exit 1; \
	done
	cp CNAME styles.css profile.jpg docs/
	cp -R fonts raylisp cl-fitsio docs/
