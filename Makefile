# Compila la plantilla con latexmk (TeX Live con XeLaTeX, biber y makeglossaries).
#
#   make            -> pdf/memoria-guia-desarrollo.pdf      (con guía, desarrollo)
#   make investigacion -> pdf/memoria-guia-investigacion.pdf
#   make final      -> pdf/memoria-ejemplo-sin-guia.pdf    (sin cajas de guía)
#   make todo       -> las tres
#   make limpiar    -> borra pdf/ y cualquier resto de compilación
#
# Los ficheros auxiliares se generan en una carpeta temporal fuera del proyecto
# (las carpetas sincronizadas con OneDrive, iCloud o Dropbox corrompen el .aux)
# y se borran al terminar: en el proyecto solo quedan los PDF en pdf/.

BUILD   := $(shell mktemp -d 2>/dev/null || echo /tmp/urjc-tfg-build)
LATEXMK  = latexmk -interaction=nonstopmode -file-line-error -outdir="$(BUILD)"

.PHONY: guia investigacion final todo pdf limpiar

guia:          ; @$(MAKE) --no-print-directory compilar FUENTE=report NOMBRE=memoria-guia-desarrollo
investigacion: ; @$(MAKE) --no-print-directory compilar FUENTE=variante-investigacion NOMBRE=memoria-guia-investigacion
final:         ; @$(MAKE) --no-print-directory compilar FUENTE=variante-sin-guia NOMBRE=memoria-ejemplo-sin-guia

todo pdf: guia investigacion final

compilar:
	@mkdir -p pdf
	@echo "Compilando $(FUENTE).tex ..."
	@$(LATEXMK) $(FUENTE).tex > "$(BUILD)/latexmk.out" 2>&1 \
	  || { tail -30 "$(BUILD)/latexmk.out"; cp "$(BUILD)/$(FUENTE).log" pdf/ 2>/dev/null; rm -rf "$(BUILD)"; echo "Error: revisa pdf/$(FUENTE).log"; exit 1; }
	@cp "$(BUILD)/$(FUENTE).pdf" "pdf/$(NOMBRE).pdf"
	@rm -rf "$(BUILD)"
	@echo "  -> pdf/$(NOMBRE).pdf"

limpiar:
	rm -rf pdf
	latexmk -C report.tex variante-investigacion.tex variante-sin-guia.tex >/dev/null 2>&1 || true
