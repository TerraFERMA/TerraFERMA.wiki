#!/bin/bash


pdflatex classstructure.tex
convert -verbose -density 300 -trim classstructure.pdf -quality 100 -sharpen 0x1.0 classstructure.png

pdflatex flowchart.tex
convert -verbose -density 300 -trim flowchart.pdf -quality 100 -sharpen 0x1.0 flowchart.png

pdflatex branchstructure.tex
convert -verbose -density 300 -trim branchstructure.pdf -quality 100 -sharpen 0x1.0 branchstructure.png


