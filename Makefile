LATEXMK ?= latexmk
PYTHON ?= python3
FLAGS := -no-shell-escape -interaction=nonstopmode -file-line-error -halt-on-error
xe := xelatex
lua := lualatex
BOOKS := VividBook VividBook-en
EXAMPLES := minimal-zh minimal-en
TESTS := core regression custom teaching layout source covers illustrated boxthemes

.PHONY: all xe lua examples test-xe test-lua check preview publish clean
all: xe

define engine
$(1): $$(addprefix build/$(1)/,$$(addsuffix .pdf,$$(BOOKS)))
examples: $$(addprefix build/$(1)/,$$(addsuffix .pdf,$$(EXAMPLES)))
test-$(1): $$(addprefix build/$(1)/,$$(addsuffix .pdf,$$(TESTS)))
build/$(1)/%.pdf: %.tex FORCE
	$$(LATEXMK) $$(FLAGS) -$$($(1)) -outdir=build/$(1) $$<
endef
vpath %.tex manual examples tests
$(foreach e,xe lua,$(eval $(call engine,$(e))))
.PHONY: FORCE
FORCE:

preview:
	$(LATEXMK) $(FLAGS) -xelatex -outdir=build/preview \
	  -usepretex="\PassOptionsToClass{mode=draft}{vividbook}" manual/VividBook.tex

publish: xe
	mkdir -p docs/pdf
	cp build/xe/VividBook.pdf docs/pdf/VividBook-zh.pdf
	cp build/xe/VividBook-en.pdf docs/pdf/VividBook-en.pdf

check: xe lua examples test-xe test-lua
	$(PYTHON) tests/check.py

clean:
	@for dir in build/xe build/lua build/preview build/invalid build/comparison; do \
	  if test -d "$$dir"; then rm -r -- "$$dir"; fi; \
	done

.PHONY: compare
compare: publish build/xe/regression.pdf build/xe/teaching.pdf build/xe/source.pdf
	bash tests/compare.sh
