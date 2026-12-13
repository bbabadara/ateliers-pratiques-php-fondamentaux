# Atelier 06 — Formulaires GET/POST et sessions

## Objectifs

À la fin de cet atelier, vous serez capable de :

1. Créer un formulaire HTML et envoyer des données avec la méthode GET ;
2. Créer un formulaire HTML et envoyer des données avec la méthode POST ;
3. Récupérer les données envoyées avec les superglobales `$_GET` et `$_POST` ;
4. Utiliser les sessions PHP (`$_SESSION`) pour mémoriser des informations entre plusieurs pages ;
5. Protéger un formulaire avec un jeton CSRF simple ;
6. Rediriger l'utilisateur avec `header('Location: ...')`.

---

## 1. Les superglobales `$_GET` et `$_POST`

Quand un formulaire est soumis, PHP remplit automatiquement les tableaux superglobaux `$_GET` ou `$_POST` selon la méthode utilisée.

### Méthode GET

Les données sont visibles dans l'URL. Idéal pour des recherches, des filtres, des liens.

```html
<!-- formulaire_get.php -->
<form method="get" action="resultat.php">
    <label>Recherche : <input type="text" name="q"></label>
    <button type="submit">Rechercher</button>
</form>
```

```php
<?php
// resultat.php
if (isset($_GET['q'])) {
    $recherche = htmlspecialchars($_GET['q']);
    echo "Vous avez cherché : $recherche";
}
?>
```

URL résultante : `resultat.php?q=php`

### Méthode POST

Les données sont envoyées dans le corps de la requête, pas dans l'URL. Idéal pour les formulaires d'inscription, de connexion, de modification de données sensibles.

```html
<!-- formulaire_post.php -->
<form method="post" action="traiter.php">
    <label>Nom : <input type="text" name="nom"></label>
    <label>Email : <input type="email" name="email"></label>
    <button type="submit">Envoyer</button>
</form>
```

```php
<?php
// traiter.php
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $nom = htmlspecialchars($_POST['nom'] ?? '');
    $email = htmlspecialchars($_POST['email'] ?? '');
    echo "Bonjour $nom ($email)";
}
?>
```

---

## 2. Les sessions PHP

Une session permet de stocker des informations côté serveur et de les retrouver d'une page à l'autre pour un même utilisateur.

### Démarrer une session

```php
<?php
session_start(); // Doit être appelé AVANT tout affichage
?>
```

### Stocker et lire des données en session

```php
<?php
session_start();

// Stocker
$_SESSION['utilisateur'] = ['id' => 1, 'nom' => 'Jean', 'role' => 'lecteur'];
$_SESSION['panier'] = ['livre1', 'livre2'];

// Lire
if (isset($_SESSION['utilisateur'])) {
    echo "Connecté en tant que " . $_SESSION['utilisateur']['nom'];
}

// Supprimer une variable
unset($_SESSION['panier']);

// Détruire toute la session (déconnexion)
session_destroy();
?>
```

### Exemple complet : système de connexion simple

```php
<?php
// connexion.php
session_start();

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $login = $_POST['login'] ?? '';
    $mdp = $_POST['mdp'] ?? '';

    // Validation simplifiée (en production, utiliser une base de données et password_hash)
    if ($login === 'admin' && $mdp === 'password123') {
        $_SESSION['connecte'] = true;
        $_SESSION['utilisateur'] = $login;
        header('Location: accueil.php');
        exit;
    } else {
        $erreur = "Identifiants incorrects";
    }
}
?>

<form method="post">
    <label>Login : <input type="text" name="login"></label><br>
    <label>Mot de passe : <input type="password" name="mdp"></label><br>
    <button type="submit">Se connecter</button>
    <?php if (isset($erreur)) : ?><p style="color:red"><?= $erreur ?></p><?php endif; ?>
</form>
```

```php
<?php
// accueil.php
session_start();

if (!isset($_SESSION['connecte']) || $_SESSION['connecte'] !== true) {
    header('Location: connexion.php');
    exit;
}
?>

<h1>Accueil</h1>
<p>Bonjour <?= htmlspecialchars($_SESSION['utilisateur']) ?></p>
<a href="deconnexion.php">Se déconnecter</a>
```

```php
<?php
// deconnexion.php
session_start();
session_destroy();
header('Location: connexion.php');
exit;
?>
```

---

## 3. Protéger contre le CSRF (jeton simple)

Le CSRF (Cross-Site Request Forgery) consiste à forcer un utilisateur authentifié à exécuter une action non souhaitée. On s'en protège avec un jeton unique stocké en session et vérifié à la soumission.

```php
<?php
// formulaire.php
session_start();
if (empty($_SESSION['csrf_token'])) {
    $_SESSION['csrf_token'] = bin2hex(random_bytes(32));
}
$token = $_SESSION['csrf_token'];
?>

<form method="post" action="traiter.php">
    <input type="hidden" name="csrf_token" value="<?= $token ?>">
    <label>Message : <input type="text" name="message"></label>
    <button type="submit">Envoyer</button>
</form>
```

```php
<?php
// traiter.php
session_start();

$tokenSoumis = $_POST['csrf_token'] ?? '';
$tokenSession = $_SESSION['csrf_token'] ?? '';

if (!hash_equals($tokenSession, $tokenSoumis)) {
    die("Jeton CSRF invalide");
}

// Traitement...
?>
```

---

## 4. Redirection avec `header()`

Pour rediriger l'utilisateur vers une autre page :

```php
<?php
header('Location: autre-page.php');
exit; // Toujours mettre exit après un header Location
?>
```

> ⚠️ `header()` doit être appelé AVANT tout affichage (pas d'espace, pas de `echo` avant).

---

## 5. Exercices

### Exercice guidé

Voir le dossier `exercice-guide/`. Créer un formulaire de connexion avec session et protection CSRF.

### Exercice libre

Voir le dossier `exercice-libre/`. Créer un panier d'achat en session avec ajout/suppression d'articles.

---