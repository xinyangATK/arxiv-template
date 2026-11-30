.DEFAULT_GOAL := pdf
LATEXMK ?= latexmk

.PHONY: pdf clean
pdf:
	$(LATEXMK) -pdf -interaction=nonstopmode -halt-on-error -outdir=build main.tex

clean:
	$(LATEXMK) -C -outdir=build main.tex
