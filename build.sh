#!/bin/bash
# Build the paper: pdflatex -> bibtex -> pdflatex x2
set -euo pipefail
cd "$(dirname "$0")"
export TEXINPUTS=".:styles:${TEXINPUTS:-}"
mkdir -p build
pdflatex -interaction=nonstopmode -halt-on-error -output-directory=build main.tex > build/pass1.log 2>&1 || { tail -30 build/pass1.log; exit 1; }
BIBINPUTS=".:styles" bibtex build/main > build/bibtex.log 2>&1 || { tail -30 build/bibtex.log; exit 1; }
pdflatex -interaction=nonstopmode -halt-on-error -output-directory=build main.tex > build/pass2.log 2>&1 || { tail -30 build/pass2.log; exit 1; }
pdflatex -interaction=nonstopmode -halt-on-error -output-directory=build main.tex > build/pass3.log 2>&1 || { tail -30 build/pass3.log; exit 1; }
echo "OK -> build/main.pdf"
grep -E "Warning|Overfull|undefined" build/pass3.log | head -30 || true
