#!/usr/bin/env bash
# Rebuilds the PDF. Run from the repository folder: bash style/build.sh
pandoc vscode_git_latex_setup_guide.md -o vscode_git_latex_setup_guide.pdf \
  -f markdown+autolink_bare_uris --pdf-engine=xelatex --shift-heading-level-by=-1 --number-sections \
  --toc --toc-depth=2 -H style/header.tex --lua-filter=style/filter.lua \
  -M author="Arthur Lins de Vasconcellos" -V papersize=a4 -V geometry:margin=2.4cm -V fontsize=11pt \
  -V colorlinks=true -V linkcolor=navy -V urlcolor=accent
