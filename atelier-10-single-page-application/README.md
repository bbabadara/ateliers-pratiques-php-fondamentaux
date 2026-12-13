# Atelier 10 — Single Page Application (SPA) en PHP

## Objectifs

À la fin de cet atelier, vous serez capable de :

1. Comprendre le concept d'application à page unique (Single Page Application) ;
2. Construire une application PHP où une seule page gère plusieurs vues via un paramètre d'URL (`?page=...`) ;
3. Inclure dynamiquement des vues selon le paramètre demandé ;
4. Gérer une vue par défaut et une page d'erreur 404 ;
5. (Optionnel) Utiliser de l'AJAX pour charger du contenu sans rechargement de page.

---

## 1. Qu'est-ce qu'une Single Page Application (SPA) ?

Une SPA est une application web qui charge une **seule page HTML** et met à jour le contenu dynamiquement sans recharger toute la page. En PHP pur (sans framework JavaScript lourd), on simule ce comportement avec :

- Une page d'entrée unique (`index.php`) ;
- Un paramètre d'URL (`?page=accueil`, `?page=livres`, etc.) qui détermine la vue à afficher ;
- L'inclusion conditionnelle de fichiers de vue (`include` ou `require`) ;
- Optionnellement, de l'AJAX (JavaScript `fetch`) pour charger du contenu sans rechargement.

---

## 2. Structure d'une SPA PHP

```
index.php          # Point d'entrée unique
config.php         # Configuration
fonctions.php      # Fonctions utilitaires
views/             # Vues (fichiers HTML/PHP)
    accueil.php
    livres.php
    contact.php
    404.php        # Page d'erreur
```

### `index.php` (le contrôleur frontal)

```php
<?php
session_start();
require_once 'config.php';
require_once 'fonctions.php';

// Déterminer la page demandée (par défaut : accueil)
$page = $_GET['page'] ?? 'accueil';

// Liste des pages autorisées (sécurité : whitelist)
$pagesAutorisees = ['accueil', 'livres', 'contact', 'a-propos'];

// Vérifier que la page demandée est autorisée
if (!in_array($page, $pagesAutorisees)) {
    $page = '404';
}

// Inclure l'en-tête commun
require_once 'views/header.php';

// Inclure la vue demandée
$vue = "views/$page.php";
if (file_exists($vue)) {
    require_once $vue;
} else {
    require_once 'views/404.php';
}

// Inclure le pied de page commun
require_once 'views/footer.php';
?>
```

### `views/header.php`

```php
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Ma SPA PHP</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <nav>
        <a href="index.php?page=accueil">Accueil</a> |
        <a href="index.php?page=livres">Livres</a> |
        <a href="index.php?page=contact">Contact</a> |
        <a href="index.php?page=a-propos">À propos</a>
    </nav>

    <main>
```

### `views/footer.php`

```php
    </main>
    <footer>
        <p>&copy; 2026 Ma Bibliothèque</p>
    </footer>
</body>
</html>
```

### `views/livres.php` (exemple de vue)

```php
<h1>Nos livres</h1>
<p>Voici notre sélection de livres disponibles.</p>
<ul>
    <li>1984 - George Orwell</li>
    <li>Le Petit Prince - Saint-Exupéry</li>
    <li>Fondation - Asimov</li>
</ul>
```

---

## 3. Whitelist de sécurité (très important)

Ne jamais inclure un fichier basé directement sur `$_GET['page']` sans validation. Un attaquant pourrait essayer `?page=../../etc/passwd` pour lire des fichiers sensibles.

Toujours utiliser une liste blanche (`$pagesAutorisees`) comme montré ci-dessus.

---

## 4. AJAX optionnel (chargement sans rechargement)

Vous pouvez utiliser JavaScript `fetch` pour charger le contenu d'une vue sans recharger la page entière.

```html
<!-- Dans index.php ou une vue -->
<button onclick="chargerPage('livres')">Voir les livres (AJAX)</button>
<div id="contenu"></div>

<script>
function chargerPage(page) {
    fetch(`index.php?page=${page}&ajax=1`)
        .then(response => response.text())
        .then(html => {
            document.getElementById('contenu').innerHTML = html;
        });
}
</script>
```

Et dans `index.php`, détecter l'AJAX :

```php
if (!empty($_GET['ajax'])) {
    // Ne renvoyer que le contenu de la vue, sans header/footer
    require_once $vue;
    exit;
}
```

---

## 5. Exercices

### Exercice guidé

Voir le dossier `exercice-guide/`. Créer une SPA avec 4 vues (accueil, livres, contact, a-propos) et une page 404.

### Exercice libre

Voir le dossier `exercice-libre/`. Créer une SPA de gestion de bibliothèque avec ajout de livre via formulaire AJAX.

---