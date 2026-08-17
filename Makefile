####################################################################################################
#   Resume makefile using LaTex
####################################################################################################

TEXPATH=C:\Program Files\MiKTeX 2.9\miktex\bin
SOURCE=resume
TEMPLATE=resume.cls

.PHONY: all clean

#all: $(SOURCE).pdf
$(SOURCE).pdf: $(SOURCE).tex
	$(TEXPATH)\latex.exe $(SOURCE).tex
	$(TEXPATH)\dvips.exe -P pdf $(SOURCE).dvi
	$(TEXPATH)\ps2pdf.exe $(SOURCE).ps
#	$(TEXPATH)\pdflatex.exe $(SOURCE).tex

clean:
	rm -rf $(SOURCE).pdf $(SOURCE).dvi $(SOURCE).ps $(SOURCE).log $(SOURCE).aux

