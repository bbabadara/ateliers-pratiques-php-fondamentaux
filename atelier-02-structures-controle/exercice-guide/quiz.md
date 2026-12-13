# Quiz — Atelier 02 : Structures de contrôle

## Questions

**Q1.** Quelle structure permet d'exécuter un bloc uniquement si une condition est vraie ?
- [ ] Boucle `for`
- [ ] Instruction `if`
- [ ] Instruction `switch`
- [ ] Instruction `break`

**Q2.** Quelle boucle s'exécute au moins une fois, même si la condition est fausse dès le début ?
- [ ] `for`
- [ ] `while`
- [ ] `do-while`
- [ ] `foreach`

**Q3.** Quelle instruction sort immédiatement d'une boucle ?
- [ ] `continue`
- [ ] `return`
- [ ] `break`
- [ ] `exit`

**Q4.** Quelle instruction saute le reste de l'itération actuelle et passe à la suivante ?
- [ ] `break`
- [ ] `continue`
- [ ] `return`
- [ ] `exit`

**Q5.** Dans un `switch`, que se passe-t-il si on oublie `break` après un `case` ?
- [ ] Le programme s'arrête
- [ ] L'exécution "glisse" vers le case suivant (fall-through)
- [ ] Une erreur est levée
- [ ] Le default est exécuté

---

## Corrigé

| Question | Réponse | Explication |
|----------|---------|-------------|
| Q1 | **b)** Instruction `if` | `if` exécute un bloc si une condition est vraie |
| Q2 | **c)** `do-while` | La condition est testée à la fin, donc le corps s'exécute au moins une fois |
| Q3 | **c)** `break` | Sort immédiatement de la boucle ou du switch |
| Q4 | **b)** `continue` | Saut le reste de l'itération et passe à la suivante |
| Q5 | **b)** L'exécution "glisse" vers le case suivant (fall-through) | Sans `break`, PHP continue d'exécuter les cases suivantes |

**Score :** 5/5 = Maîtrise des structures de contrôle