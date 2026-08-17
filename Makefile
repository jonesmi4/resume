####################################################################################################
#   Resume makefile using LaTex
####################################################################################################

UNAME:=$(shell uname)
ifneq ($(UNAME), Linux)
    PLATFORM=WIN
#    TEXPATH=C:\Program Files\MiKTeX 2.9\miktex\bin
	TEXPATH=C:\Users\matti\AppData\Local\Programs\MiKTeX\miktex\bin\x64\
	EXT=.exe
else
    PLATFORM=LNX
	TEXPATH=/mnt/c/Users/matti/AppData/Local/Programs/MiKTeX/miktex/bin/x64/
    EXT=.exe
endif
SOURCE=resume
TEMPLATE=resume.cls

.PHONY: all clean

#all: $(SOURCE).pdf
$(SOURCE).pdf: $(SOURCE).tex
	$(TEXPATH)latex$(EXT) $(SOURCE).tex
	$(TEXPATH)dvips$(EXT) -P pdf $(SOURCE).dvi
	$(TEXPATH)ps2pdf$(EXT) $(SOURCE).ps
#	$(TEXPATH)pdflatex.exe $(SOURCE).tex

clean:
	rm -rf $(SOURCE).pdf $(SOURCE).dvi $(SOURCE).ps $(SOURCE).log $(SOURCE).aux

