#!/usr/bin/env bash
# Compile les quatre versions du document :
#   main-enonce.pdf       énoncés seuls
#   main-indications.pdf  énoncés + indications
#   main-reponses.pdf     énoncés + indications + réponses
#   main-complet.pdf      tout (solutions rédigées comprises)
# Usage : ./build.sh [mode ...]     ex. ./build.sh complet
#         ./build.sh clean          supprime les fichiers auxiliaires
set -euo pipefail
cd "$(dirname "$0")"

if [[ "${1:-}" == "clean" ]]; then
  latexmk -C -jobname=main-enonce main.tex >/dev/null 2>&1 || true
  rm -f main-*.{aux,log,toc,out,fls,fdb_latexmk,pdf} main.{aux,log,toc,out,fls,fdb_latexmk}
  exit 0
fi

modes=("$@")
[[ ${#modes[@]} -eq 0 ]] && modes=(enonce indications reponses complet)

for mode in "${modes[@]}"; do
  echo "==> $mode"
  # latexmk relance pdflatex autant de fois que nécessaire (index, références).
  latexmk -pdf -interaction=nonstopmode -halt-on-error \
    -jobname="main-$mode" \
    -pdflatex="pdflatex %O '\\def\\collemode{$mode}\\input{%S}'" \
    main.tex
done
