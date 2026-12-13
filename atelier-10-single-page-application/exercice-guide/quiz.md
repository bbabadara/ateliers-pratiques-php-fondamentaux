# Quiz — Atelier 10 : Single Page Application (SPA) en PHP

## Questions

**Q1.** Qu'est-ce qu'une Single Page Application (SPA) en PHP ?
- [ ] Une application avec une seule page HTML qui ne change jamais
- [ ] Une application où une seule page PHP gère plusieurs vues via un paramètre d'URL
- [ ] Une application qui utilise uniquement du JavaScript
- [ ] Une application sans base de données

**Q2.** Comment détermine-t-on la page à afficher dans une SPA PHP ?
- [ ] Par le paramètre `$_GET['page']`
- [ ] Par le paramètre `$_POST['page']`
- [ ] Par le paramètre `$_SESSION['page']`
- [ ] Par le paramètre `$_COOKIE['page']`

**Q3.** Pourquoi utilise-t-on une "whitelist" (liste blanche) des pages autorisées ?
- [ ] Pour accélérer le chargement
- [ ] Pour éviter l'inclusion de fichiers arbitraires (attaque par traversal de chemin)
- [ ] Pour améliorer le design
- [ ] Pour réduire la consommation de mémoire

**Q4.** Quel fichier est généralement le point d'entrée unique d'une SPA PHP ?
- [ ] `config.php`
- [ ] `index.php`
- [ ] `header.php`
- [ ] `footer.php`

**Q5.** Quelle technologie permet de charger du contenu sans recharger toute la page ?
- [ ] PHP uniquement
- [ ] AJAX (JavaScript `fetch`)
- [ ] MySQL uniquement
- [ ] CSS uniquement

---

## Corrigé

| Question | Réponse | Explication |
|----------|---------|-------------|
| Q1 | **b)** Une application où une seule page PHP gère plusieurs vues via un paramètre d'URL | Définition d'une SPA PHP simplifiée |
| Q2 | **a)** Par le paramètre `$_GET['page']` | Le paramètre d'URL détermine la vue à inclure |
| Q3 | **b)** Pour éviter l'inclusion de fichiers arbitraires | Empêche des attaques comme `?page=../../etc/passwd` |
| Q4 | **b)** `index.php` | Le point d'entrée unique qui route toutes les requêtes |
| Q5 | **b)** AJAX (JavaScript `fetch`) | Permet de charger du contenu de manière asynchrone sans rechargement |

**Score :** 5/5 = Maîtrise de la SPA en PHP