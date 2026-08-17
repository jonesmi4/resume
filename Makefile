####################################################################################################
#   Resume makefile using LaTex
####################################################################################################

UNAME:=$(shell uname)
ifneq ($(UNAME), Linux)
    PLATFORM=WIN
    #TEXPATH="C:\Program Files\MiKTeX 2.9\miktex\bin\x64"
    TEXPATH=C:/Program\ Files/MiKTeX\ 2.9/miktex/bin/x64
else
    PLATFORM=LNX
endif
SOURCE=resume
TEMPLATE=resume.cls

.PHONY: all clean

#all: $(SOURCE).pdf
$(SOURCE).pdf: $(SOURCE).tex
	$(TEXPATH)/latex $(SOURCE).tex
	$(TEXPATH)/dvips -P pdf $(SOURCE).dvi
	$(TEXPATH)/ps2pdf $(SOURCE).ps
#	$(TEXPATH)\pdflatex.exe $(SOURCE).tex

clean:
	rm -rf $(SOURCE).pdf $(SOURCE).dvi $(SOURCE).ps $(SOURCE).log $(SOURCE).aux

