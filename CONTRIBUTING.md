# Contribuer

C'est fort sympathique de votre part de bien vouloir participer!

## Envoyer un exercice via les issues de github


### Écrire un exercice

- Ajouter l'exercice dans `main.tex` (ou le fichier concerné) avec
  l'environnement `exercice` : le premier argument est le nombre d'étoiles
  (difficulté), le second, optionnel, le titre.
  ```latex
  \begin{exercice}{2}[Titre facultatif]
    Énoncé…
  \end{exercice}
  ```
- Les environnements `indication`, `solution` et `reponse` se placent
  à la suite de l'énoncé.
- Utiliser les macros de `preamble.tex` plutôt que de redéfinir ses
  propres commandes. Ne pas modifier `preamble.tex` sans en discuter
  d'abord dans une issue.
- Pour renvoyer vers un autre exercice, utiliser `\voiraussi{nom_de_l'exo}`.

### Envoyer l'éxercice
Faire une issue avec code du problème (et de sa solution) dedans.


## Contribuer directement au repo
### 1. Préparer son environnement

1. Forker le dépôt (bouton **Fork**), puis cloner son fork :
   ```bash
   git clone https://github.com/<votre-compte>/<depot>.git
   cd <depot>
   ```
2. Installer une distribution LaTeX (TeX Live ou MiKTeX) avec `latexmk`
   et le package français (`babel`).
3. Créer une branche dédiée :
   ```bash
   git checkout -b ajout-exercice-suites
   ```

### 2. Écrire un exercice

voir [comment ecrire un exercice](#écrire-un-exercice)

### 3. Compiler et vérifier

```bash
./compile.sh            # compile les quatre versions
./compile.sh complet    # une seule version
```

Vérifier que les quatre versions compilent sans erreur et que l'exercice
apparaît correctement (énoncé seul, avec indications, etc.).

**Ne pas committer** les PDF ni les fichiers auxiliaires (`.aux`, `.log`…) :
ils sont générés automatiquement.

### 4. Proposer la modification

```bash
git add main.tex
git commit -m "Ajout d'un exercice sur les suites"
git push origin ajout-exercice-suites
```

Ouvrir ensuite une **pull request** vers `main`. Une vérification
automatique compile le document ; elle doit être verte avant la relecture.

### Conventions (si possible, si vous oubliez, c'est okay)

- Un exercice (ou un sujet) par pull request. 
- Messages de commit courts, à l'impératif ou au passé, en français.
- Indiquer dans la PR la difficulté choisie et la source éventuelle
  de l'exercice.
