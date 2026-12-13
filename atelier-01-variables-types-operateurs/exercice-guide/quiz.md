# Quiz — Atelier 01 : Variables, types et opérateurs

## Questions

**Q1.** Comment déclare-t-on une variable en PHP ?
- [ ] `var nom`
- [ ] `$nom`
- [ ] `let nom`
- [ ] `nom := valeur`

**Q2.** Quel est le résultat de `5 === "5"` en PHP ?
- [ ] `true`
- [ ] `false`
- [ ] `null`
- [ ] Erreur

**Q3.** Quel opérateur concatène deux chaînes en PHP ?
- [ ] `+`
- [ ] `.`
- [ ] `&`
- [ ] `,`

**Q4.** Quel type a la variable `$prix = 19.99` ?
- [ ] `int`
- [ ] `float` (ou `double`)
- [ ] `string`
- [ ] `bool`

**Q5.** Quel est le résultat de `10 % 3` ?
- [ ] `3`
- [ ] `1`
- [ ] `0`
- [ ] `3.33`

---

## Corrigé

| Question | Réponse | Explication |
|----------|---------|-------------|
| Q1 | **b)** `$nom` | Les variables PHP commencent par `$` |
| Q2 | **b)** `false` | `===` est une comparaison stricte (type + valeur), `"5"` est une chaîne, pas un entier |
| Q3 | **b)** `.` | Le point est l'opérateur de concaténation en PHP |
| Q4 | **b)** `float` | 19.99 est un nombre décimal |
| Q5 | **b)** `1` | Le modulo (%) donne le reste de la division entière : 10 % 3 = 1 |

**Score :** 5/5 = Maîtrise des variables, types et opérateurs