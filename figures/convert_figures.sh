#!/bin/bash


pdflatex classstructure.tex
convert -verbose -density 300 -trim classstructure.pdf -quality 10 -sharpen 0x1.0 classstructure.png


