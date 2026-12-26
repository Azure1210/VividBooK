LATEXMK ?= latexmk
PYTHON ?= python3
FLAGS := -no-shell-escape -interaction=nonstopmode -file-line-error -halt-on-error
xe := xelatex
lua := lualatex

.PHONY: all xe lua preview examples examples-xe examples-lua test-xe test-lua check clean
all: xe

# All jobs start in the project root. Never overwrite the reference PDF.
xe lua:
	$(LATEXMK) $(FLAGS) -$($@) -outdir=build/$@ VividBook.tex

preview:
	$(LATEXMK) $(FLAGS) -xelatex -outdir=build/preview \
	  -usepretex='\PassOptionsToClass{mode=draft}{vividbook}' VividBook.tex

examples: examples-xe examples-lua
examples-xe examples-lua test-xe test-lua: ENGINE = $(lastword $(subst -, ,$@))
examples-xe examples-lua: SOURCES := examples/minimal-zh.tex examples/minimal-en.tex
test-xe test-lua: SOURCES := tests/core.tex tests/regression.tex tests/custom.tex
examples-xe examples-lua test-xe test-lua:
	@set -e; for source in $(SOURCES); do \
	  $(LATEXMK) $(FLAGS) -$($(ENGINE)) -outdir=build/$(ENGINE) "$$source"; \
	done

check: xe lua examples test-xe test-lua
	$(PYTHON) tests/check.py

clean:
	rm -rf build/xe build/lua build/preview build/invalid
