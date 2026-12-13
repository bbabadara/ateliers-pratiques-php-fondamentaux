# Quiz — Atelier 09 : Sécurité et validation

## Questions

**Q1.** Quelle fonction valide ou nettoie une variable selon un filtre prédéfini ?
- [ ] `validate()`
- [ ] `filter_var()`
- [ ] `sanitize()`
- [ ] `clean_var()`

**Q2.** Quelle est la meilleure protection contre l'injection SQL ?
- [ ] `htmlspecialchars()`
- [ ] Les requêtes préparées PDO
- [ ] `strip_tags()`
- [ ] `md5()`

**Q3.** Quelle fonction protège contre le XSS (Cross-Site Scripting) lors de l'affichage ?
- [ ] `strip_tags()`
- [ ] `htmlspecialchars()`
- [ ] `filter_var()`
- [ ] `addslashes()`

**Q4.** Quelle fonction hache un mot de passe de façon sécurisée en PHP ?
- [ ] `md5()`
- [ ] `sha1()`
- [ ] `password_hash()`
- [ ] `crypt()`

**Q5.** Quelle fonction vérifie un mot de passe contre son hachage ?
- [ ] `password_check()`
- [ ] `password_verify()`
- [ ] `password_match()`
- [ ] `verify_password()`

---

## Corrigé

| Question | Réponse | Explication |
|----------|---------|-------------|
| Q1 | **b)** `filter_var()` | Valide ou nettoie une variable selon un filtre (email, int, etc.) |
| Q2 | **b)** Les requêtes préparées PDO | Les paramètres sont envoyés séparément de la structure SQL |
| Q3 | **b)** `htmlspecialchars()` | Échappe les caractères HTML spéciaux pour empêcher l'exécution de JavaScript |
| Q4 | **c)** `password_hash()` | Utilise un algorithme fort (bcrypt) avec sel automatique |
| Q5 | **b)** `password_verify()` | Vérifie si un mot de passe correspond à son hachage stocké |

**Score :** 5/5 = Maîtrise de la sécurité et validation