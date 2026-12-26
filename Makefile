# Keep generated PDFs and auxiliary files separate from the published PDF.
LATEXMK ?= latexmk
FLAGS := -interaction=nonstopmode -halt-on-error -file-line-error -no-shell-escape
BOOK := VividBook.tex

.PHONY: all xe lua fast fast-lua check clean
all: xe

xe lua fast fast-lua:
	$(LATEXMK) $(FLAGS) $(if $(findstring lua,$@),-lualatex,-xelatex) \
	  $(if $(findstring fast,$@),-usepretex='\PassOptionsToClass{render=fast}{vividbook}') \
	  -outdir=build/$@ $(BOOK)

# Exercise alternate languages, plain theorem styles, appendices and labels.
check: xe lua regression
	@if grep -nE 'Warning:|Missing character:|Overfull|Underfull' build/xe/VividBook.log build/lua/VividBook.log; then exit 1; fi

.PHONY: regression
regression:
	@set -eu; \
	for engine in xelatex lualatex; do \
	  for opts in lang=en lang=cn,scheme=chinese,toc=twocol lang=en,simple,twoside,noanswer lang=cn,pad,simple,nocolor,noanswer; do \
	    dir=build/check/$$engine/$$(printf "%s" "$$opts" | tr "=," "__"); \
	    $(LATEXMK) $(FLAGS) -$$engine -outdir="$$dir" \
	      -usepretex="\PassOptionsToClass{$$opts}{vividbook}" tests/regression.tex; \
	    grep -Fq 'VIVID-CHECK-PASSED' "$$dir/regression.log"; \
	  done; \
	done
	@if grep -nE 'Warning:|Missing character:|Overfull|Underfull' \
	  build/check/*/*/regression.log; then exit 1; fi

clean:
	rm -rf build/xe build/lua build/fast build/fast-lua build/check
