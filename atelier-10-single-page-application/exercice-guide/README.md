# Exercice guidé — SPA Bibliothèque

## Énoncé

Créez une application à page unique (SPA) pour une bibliothèque avec PHP.

## Structure attendue

```
index.php          # Contrôleur frontal
config.php         # Configuration
views/
    header.php     # En-tête commun avec menu de navigation
    footer.php     # Pied de page commun
    accueil.php    # Vue d'accueil
    livres.php     # Vue liste des livres
    contact.php    # Vue de contact
    a-propos.php   # Vue À propos
    404.php        # Page d'erreur
```

## `index.php`

```php
<?php
session_start();
require_once 'config.php';

// TODO 1 : Déterminer la page demandée avec $_GET['page'] ?? 'accueil'

// TODO 2 : Définir une whitelist de pages autorisées

// TODO 3 : Vérifier que la page est autorisée, sinon mettre '404'

// TODO 4 : Inclure views/header.php

// TODO 5 : Construire le chemin de la vue et l'inclure si elle existe, sinon inclure views/404.php

// TODO 6 : Inclure views/footer.php
?>
```

## `views/header.php`

```php
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Bibliothèque SPA</title>
</head>
<body>
    <nav>
        <!-- TODO : Liens vers index.php?page=accueil, livres, contact, a-propos -->
    </nav>
    <main>
```

## `views/footer.php`

```php
    </main>
    <footer><p>&copy; 2026 Bibliothèque SPA</p></footer>
</body>
</html>
```

## Vues (`accueil.php`, `livres.php`, etc.)

Chaque vue est un simple fichier HTML/PHP avec son contenu (ex: `<h1>Accueil</h1><p>Bienvenue...</p>`).

## Livrable attendu

Une SPA fonctionnelle où cliquer sur les liens du menu change le contenu sans changer de page (seul le paramètre `?page=` change dans l'URL).

---