# Quiz — Atelier 05 : Programmation procédurale

## Questions

**Q1.** Quelle instruction inclut un fichier et génère un avertissement s'il est introuvable ?
- [ ] `require`
- [ ] `include`
- [ ] `import`
- [ ] `load`

**Q2.** Quelle instruction génère une erreur fatale si le fichier est introuvable ?
- [ ] `include`
- [ ] `require`
- [ ] `include_once`
- [ ] `require_once`

**Q3.** Quelle instruction inclut un fichier une seule fois, même si appelé plusieurs fois ?
- [ ] `include`
- [ ] `require`
- [ ] `include_once` ou `require_once`
- [ ] `load_once`

**Q4.** Dans la programmation procédurale, le code est organisé en :
- [ ] Classes et objets
- [ ] Fonctions et procédures
- [ ] Interfaces et implémentations
- [ ] Modules et packages uniquement

**Q5.** Dans un projet procédural, quel fichier contient généralement la configuration (constantes, accès base de données) ?
- [ ] `index.php`
- [ ] `config.php`
- [ ] `functions.php`
- [ ] `style.css`

---

## Corrigé

| Question | Réponse | Explication |
|----------|---------|-------------|
| Q1 | **b)** `include` | Génère un avertissement (Warning) si le fichier est introuvable, le script continue |
| Q2 | **b)** `require` | Génère une erreur fatale (Fatal Error) si le fichier est introuvable, le script s'arrête |
| Q3 | **c)** `include_once` ou `require_once` | Inclut le fichier une seule fois, évitant les inclusions doubles |
| Q4 | **b)** Fonctions et procédures | La programmation procédurale organise le code en fonctions appelées séquentiellement |
| Q5 | **b)** `config.php` | Contient généralement les constantes et la configuration (accès base de données, etc.) |

**Score :** 5/5 = Maîtrise de la programmation procédurale