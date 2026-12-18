# Atajos para compilar la plantilla con latexmk (requiere TeX Live con XeLaTeX y biber).
#   make            -> memoria con guía (modalidad desarrollo)
#   make todo       -> las tres variantes
#   make limpiar    -> borra ficheros auxiliares
LATEXMK = latexmk -interaction=nonstopmode -file-line-error

.PHONY: guia investigacion final todo limpiar

guia:
	$(LATEXMK) report.tex

investigacion:
	$(LATEXMK) variante-investigacion.tex

final:
	$(LATEXMK) variante-sin-guia.tex

todo: guia investigacion final

limpiar:
	latexmk -C report.tex variante-investigacion.tex variante-sin-guia.tex
