#!/usr/bin/env zsh

# compile avec et sans solutions


setopt errexit nounset pipefail
cd "${0:A:h}"

SRC=main.tex

# Avec solutions
latexmk -pdf -interaction=nonstopmode -halt-on-error \
  -jobname=sujets_avec_solutions "$SRC"

# Sans solutions (\hidesolutions est défini avant le chargement de main.tex)
latexmk -pdf -interaction=nonstopmode -halt-on-error \
  -jobname=sujets_sans_solutions \
  -usepretex='\def\hidesolutions{1}' "$SRC"

  # nettoyage des fichiers auxiliaires
latexmk -c -jobname=sujets_avec_solutions "$SRC" >/dev/null
latexmk -c -jobname=sujets_sans_solutions "$SRC" >/dev/null

