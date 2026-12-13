# Cours PHP — Fondamentaux, Console, Procédural, Single Page et MVC

🔗 **Dépôt GitHub :** [bbabadara/ateliers-pratiques-php-fondamentaux](https://github.com/bbabadara/ateliers-pratiques-php-fondamentaux) (public)

Apprenez la programmation **PHP procédurale** pas à pas, sans passer par la POO ni les frameworks. Ce cours est conçu pour maîtriser les bases du langage, exécuter du PHP en console, construire des pages dynamiques, des applications à page unique (Single Page) et une architecture MVC "maison".

## Prérequis

- **XAMPP / WAMP / Laragon** (Apache + PHP 8+ + MySQL)
- Un navigateur web
- Un éditeur de texte (VS Code, Notepad++, etc.)
- Un terminal pour les ateliers en console

## Philosophie du cours

1. **Fondamentaux PHP** (ateliers 00 → 03) : syntaxe, variables, types, opérateurs, structures de contrôle, fonctions, tableaux.
2. **PHP en console (CLI)** (atelier 04) : exécuter du PHP sans serveur web, scripts en ligne de commande.
3. **Programmation procédurale** (ateliers 05 → 09) : fonctions, inclusions, formulaires, sessions, base de données avec PDO, tout en procédural.
4. **Single Page Application** (atelier 10) : une seule page PHP qui gère toute l'application via des paramètres d'URL et de l'AJAX.
5. **MVC maison** (ateliers 11 → 12) : séparation Modèle / Vue / Contrôleur sans framework, routage manuel.
6. **Projet final** : application Bibliothèque numérique en procédural + MVC.

## Comment utiliser ce cours

1. Placez le dossier dans `htdocs` (XAMPP) ou le répertoire racine de votre serveur local.
2. Ouvrez le **portail** : `http://localhost/cours-php-fondamentaux/index.html`
3. Suivez les ateliers **dans l'ordre**.
4. Chaque atelier contient :
   - **`README.md`** : le cours détaillé avec des exemples de code PHP commentés.
   - **`exercice-guide/`** : un énoncé pas à pas avec du code à compléter.
   - **`exercice-libre/`** : un énoncé autonome sans guide.

## Sommaire des ateliers

| # | Atelier | Thème | Approche |
|---|---------|-------|----------|
| 00 | Installation et premier script | `<?php ?>`, echo, serveur web | Fondamentaux |
| 01 | Variables, types et opérateurs | `$var`, types, calculs, casts | Fondamentaux |
| 02 | Structures de contrôle | if/else, switch, boucles | Fondamentaux |
| 03 | Fonctions et tableaux | `function`, `array`, `foreach` | Fondamentaux / Procédural |
| 04 | PHP en console (CLI) | `php -f`, `$argv`, `$argc`, stdin | Console |
| 05 | Programmation procédurale | `include`, `require`, fonctions utilitaires | Procédural |
| 06 | Formulaires GET/POST et sessions | `$_GET`, `$_POST`, `$_SESSION` | Procédural / Web |
| 07 | Base de données avec PDO | Connexion, requêtes, préparation | Procédural / Web |
| 08 | Fichiers et upload | `fopen`, `file_get_contents`, `$_FILES` | Procédural / Web |
| 09 | Sécurité et validation | `filter_var`, hachage, XSS, SQL injection | Procédural / Web |
| 10 | Single Page Application | Une page, plusieurs vues, AJAX | Single Page |
| 11 | MVC maison | Contrôleur, Modèle, Vue, routage | MVC |
| 12 | MVC complet | Projet bibliothèque avec routes | MVC |
| Projet | Bibliothèque procédurale MVC | Application complète | MVC |

## Projet final

Le dossier `projet-final/` contient l'application complète de gestion de bibliothèque en PHP procédural avec architecture MVC : utilisateurs, livres, catégories, emprunts, authentification, interface en single page.

## Exécuter un atelier

Sur votre serveur local (XAMPP/WAMP/Laragon) :

```bash
# Placez le dossier dans htdocs
# Puis ouvrez dans le navigateur :
http://localhost/cours-php-fondamentaux/index.html
```

Pour les ateliers en console (atelier 04) :

```bash
php atelier-04-php-console-cli/exercice-guide/mon_script.php
```

---

## 🔗 Parcours et liens vers les autres cours

Ce cours fait partie d'un ensemble de 6 supports pédagogiques disponibles dans le dossier parent `cours-php/`.

| Cours | Dossier | Thème principal | Niveau |
|-------|---------|-----------------|--------|
| **PHP POO → Laravel** | `cours-php/` | POO, architecture type Laravel, API REST, projet bibliothèque | Débutant → Avancé |
| **Java** | `cours-java/` | POO, architecture en couches, Spring Boot, MVC, JPA, API REST, Security | Intermédiaire → Avancé |
| **Python** | `cours-python/` | POO, architecture en couches console, Flask, SQLAlchemy, API REST, Django | Intermédiaire → Avancé |
| **UML** | `cours-uml/` | Cas d'utilisation, classes, séquences, activités, états, composants, déploiement (StarUML) | Conception |
| **MERISE** | `cours-merise/` | MCD, MLD, MPD, MCT, MLT, MOT | Conception |

### 🗺️ Parcours suggéré depuis ce cours

1. **PHP POO → Laravel** — pour approfondir la POO et découvrir l'architecture type Laravel
2. **Java** — pour découvrir Spring Boot et l'architecture en couches professionnelle
3. **Python** — pour découvrir Flask et Django
4. **UML / MERISE** — pour modéliser avant de coder (conception)

### 🏗️ Projet interconnecté

Un **projet transversal Médiathèque complète** assemble tous les cours :
- API REST Java (Spring Boot)
- Interface web PHP procédural (consomme l'API Java)
- Scripts Python d'automatisation
- Conception UML et MERISE

Voir : `../projet-intercours/README.md`

---