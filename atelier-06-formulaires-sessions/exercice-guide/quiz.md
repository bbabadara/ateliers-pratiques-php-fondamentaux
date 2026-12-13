# Quiz — Atelier 06 : Formulaires GET/POST et sessions

## Questions

**Q1.** Quelle superglobale récupère les données envoyées par un formulaire en méthode GET ?
- [ ] `$_POST`
- [ ] `$_GET`
- [ ] `$_REQUEST`
- [ ] `$_SESSION`

**Q2.** Quelle superglobale récupère les données envoyées par un formulaire en méthode POST ?
- [ ] `$_GET`
- [ ] `$_POST`
- [ ] `$_SESSION`
- [ ] `$_FILES`

**Q3.** Quelle fonction démarre une session PHP ?
- [ ] `start_session()`
- [ ] `session_start()`
- [ ] `session_begin()`
- [ ] `open_session()`

**Q4.** Où sont stockées les données de session par défaut ?
- [ ] Dans le navigateur (cookies uniquement)
- [ ] Sur le serveur, avec un identifiant de session dans un cookie
- [ ] Dans la base de données uniquement
- [ ] Dans un fichier texte côté client

**Q5.** Quelle fonction détruit une session complète ?
- [ ] `session_close()`
- [ ] `session_end()`
- [ ] `session_destroy()`
- [ ] `session_kill()`

---

## Corrigé

| Question | Réponse | Explication |
|----------|---------|-------------|
| Q1 | **b)** `$_GET` | Récupère les données envoyées par méthode GET (visible dans l'URL) |
| Q2 | **b)** `$_POST` | Récupère les données envoyées par méthode POST (dans le corps de la requête) |
| Q3 | **b)** `session_start()` | Démarre ou reprend une session PHP existante |
| Q4 | **b)** Sur le serveur, avec un identifiant de session dans un cookie | Les données sont côté serveur, l'identifiant est dans un cookie côté client |
| Q5 | **c)** `session_destroy()` | Détruit toutes les données de session sur le serveur |

**Score :** 5/5 = Maîtrise des formulaires et sessions