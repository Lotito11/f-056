# Nome do arquivo principal (sem a extensao .tex)
# Se o seu arquivo se chamar documento.tex, altere para MAIN = documento
MAIN = main

# Compiladores
LATEX = pdflatex
BIBER = biber

.PHONY: all clean purge view

# Regra padrao: compila o documento completo
all: $(MAIN).pdf

# Compilacao do PDF gerenciando as dependencias do BibLaTeX
$(MAIN).pdf: $(MAIN).tex referencias.bib
	$(LATEX) $(MAIN)
	$(BIBER) $(MAIN)
	$(LATEX) $(MAIN)
	$(LATEX) $(MAIN)

# Visualizar o PDF gerado
view: $(MAIN).pdf
	@xdg-open $(MAIN).pdf 2>/dev/null || open $(MAIN).pdf 2>/dev/null || echo "Abra o arquivo $(MAIN).pdf manualmente."

# Limpa arquivos temporarios de compilacao
clean:
	rm -f *.aux *.log *.out *.toc *.bbl *.bcf *.blg *.run.xml *.fls *.fdb_latexmk *.synctex.gz

# Limpa arquivos temporarios E o PDF final
purge: clean
	rm -f $(MAIN).pdf