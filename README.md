# Sujets de kholles de mathématique en maths spé

Une compilation d'éxercices de kholles, qui se remplit petit à petit.

# Contribuer : ajouter un exercice

## Structure du projet

- `main.tex` : le contenu (sections, exercices, solutions)
- `preamble.tex` : la mise en forme (ne pas modifier sans en parler)
- `compile.sh` : génère les PDF

## Ajouter un exercice

Dans `main.tex`, mettre l'exercice dans la bonne section et sous section.



Les exercices utilisent des environnement prédéfinis.

Par exemple:


```latex
\begin{exercise}{2}[Titre de l'exercice]
  Énoncé de l'exercice...
  \begin{enumerate}
    \item Première question.
    \item Deuxième question.
  \end{enumerate}
\end{exercise}

\begin{solution}
  Indications ou correction.
\end{solution}
```

- **Premier argument `{2}`** (obligatoire) : la difficulté, de 1 à 3 étoiles.
  - 1 : application directe du cours
  - 2 : exercice standard
  - 3 : exercice difficile
- **Titre `[...]`** (optionnel) : à omettre s'il n'apporte rien
  (`\begin{exercise}{2}` suffit).
- **Numérotation** : automatique (1.1, 1.2, ...), ne pas numéroter à la main.

## Les aides

- `solution` : Pour indiquer tout le raisonnement.
- `reponse` : Donne le résultat directement, sans le raisonnement.
- `indication` : Donne quelques indications sans pour autant divulguer tout le raisonnement.

Par la suite, on peut compiler différentes versions incluant plus ou moins d'aides.
## Compiler et vérifier

```bash
./compile.sh
```

Cela produit `main-complet.pdf`,`main-indications.pdf`,`main-reponses.pdf` et `main-enonce.pdf`.
Avant de proposer ta contribution, vérifie que :

1. les deux PDF se compilent sans erreur ;
2. l'exercice est dans le bon cadre, avec le bon nombre d'étoiles ;
3. la solution apparaît dans le premier PDF et pas dans le second.

## Bonnes pratiques

- Un exercice = un environnement `exercise` (pas d'imbrications d'exercices).
- Utiliser les macros et notations de `preamble.tex` plutôt que d'en recréer.
- Ne pas utiliser `verbatim` dans une solution (ça casse tout).
- Faire des messages de pull request et de commit clairs.
- Ne pas inclure les fichiers auxiliaires générés lors de la compilation (`.aux`, `.log`, etc)
