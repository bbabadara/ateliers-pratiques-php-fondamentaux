# Quiz — Atelier 04 : PHP en console (CLI)

## Questions

**Q1.** Quelle variable contient le nombre d'arguments passés en ligne de commande (y compris le nom du script) ?
- [ ] `$argv`
- [ ] `$argc`
- [ ] `$args`
- [ ] `$parameters`

**Q2.** Quelle variable contient la liste des arguments passés en ligne de commande ?
- [ ] `$argc`
- [ ] `$argv`
- [ ] `$args`
- [ ] `$_SERVER`

**Q3.** Quelle fonction lit une saisie utilisateur depuis la console ?
- [ ] `readline()`
- [ ] `input()`
- [ ] `scanf()`
- [ ] `get_input()`

**Q4.** Quelle fonction lit une ligne depuis l'entrée standard (STDIN) ?
- [ ] `fgets(STDIN)`
- [ ] `read(STDIN)`
- [ ] `input()`
- [ ] `scan(STDIN)`

**Q5.** Quelle est la principale différence entre l'exécution web et console en PHP ?
- [ ] Le web utilise `echo`, la console utilise `print()`
- [ ] Le web affiche du HTML, la console affiche du texte brut
- [ ] Le web est plus rapide
- [ ] Il n'y a pas de différence

---

## Corrigé

| Question | Réponse | Explication |
|----------|---------|-------------|
| Q1 | **b)** `$argc` | Contient le nombre d'arguments (y compris le nom du script) |
| Q2 | **b)** `$argv` | Tableau contenant tous les arguments passés en ligne de commande |
| Q3 | **a)** `readline()` | Lit une saisie utilisateur depuis la console (nécessite l'extension readline) |
| Q4 | **a)** `fgets(STDIN)` | Lit une ligne depuis l'entrée standard |
| Q5 | **b)** Le web affiche du HTML, la console affiche du texte brut | En CLI, les balises HTML s'affichent telles quelles |

**Score :** 5/5 = Maîtrise du PHP en console (CLI)