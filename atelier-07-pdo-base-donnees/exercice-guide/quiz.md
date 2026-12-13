# Quiz — Atelier 07 : Base de données avec PDO

## Questions

**Q1.** Que signifie l'acronyme PDO ?
- [ ] PHP Data Objects
- [ ] PHP Database Operation
- [ ] PHP Database Object
- [ ] PHP Data Orientation

**Q2.** Quelle méthode exécute une requête SELECT et retourne toutes les lignes ?
- [ ] `query()`
- [ ] `fetchAll()`
- [ ] `execute()`
- [ ] `prepare()`

**Q3.** Quelle méthode prépare une requête SQL avec des paramètres nommés ?
- [ ] `query()`
- [ ] `fetch()`
- [ ] `prepare()`
- [ ] `execute()`

**Q4.** Quel est l'avantage principal des requêtes préparées ?
- [ ] Elles s'exécutent plus vite
- [ ] Elles protègent contre les injections SQL
- [ ] Elles retournent plus de données
- [ ] Elles n'ont pas besoin de connexion

**Q5.** Quelle méthode retourne l'ID de la dernière ligne insérée ?
- [ ] `lastInsertId()`
- [ ] `lastId()`
- [ ] `getLastId()`
- [ ] `insertId()`

---

## Corrigé

| Question | Réponse | Explication |
|----------|---------|-------------|
| Q1 | **a)** PHP Data Objects | PDO est l'interface d'accès aux bases de données en PHP |
| Q2 | **b)** `fetchAll()` | Retourne toutes les lignes d'un résultat |
| Q3 | **c)** `prepare()` | Prépare une requête SQL avec des marqueurs de paramètres |
| Q4 | **b)** Elles protègent contre les injections SQL | Les paramètres sont envoyés séparément de la structure SQL |
| Q5 | **a)** `lastInsertId()` | Retourne l'ID de la dernière ligne insérée via AUTO_INCREMENT |

**Score :** 5/5 = Maîtrise de PDO