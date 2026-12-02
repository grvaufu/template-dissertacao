# Atalhos opcionais (a compilação é feita pelo latexmk; veja o arquivo latexmkrc,
# que também define o estilo do índice: upmendex -s grva-indice.ist)
.PHONY: all clean distclean

all:
	latexmk main.tex

clean:
	latexmk -c main.tex

distclean:
	latexmk -C main.tex
