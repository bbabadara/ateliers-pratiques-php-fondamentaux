# Exercice guidé — Connexion avec session et CSRF

## Énoncé

Créez un système de connexion simple avec session PHP et protection CSRF.

## Fichiers à créer

| Fichier | Rôle |
|---------|------|
| `connexion.php` | Formulaire de connexion avec jeton CSRF |
| `accueil.php` | Page protégée, accessible uniquement si connecté |
| `deconnexion.php` | Détruit la session et redirige vers la connexion |

## `connexion.php`

```php
<?php
session_start();

// Générer un jeton CSRF s'il n'existe pas
if (empty($_SESSION['csrf_token'])) {
    $_SESSION['csrf_token'] = bin2hex(random_bytes(32));
}
$token = $_SESSION['csrf_token'];

$erreur = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // TODO : Vérifier le jeton CSRF avec hash_equals()
    // TODO : Vérifier les identifiants (ex: admin / password123)
    // TODO : Si OK, définir $_SESSION['connecte'] = true et rediriger vers accueil.php
    // TODO : Sinon, définir $erreur = "Identifiants incorrects"
}
?>

<form method="post">
    <input type="hidden" name="csrf_token" value="<?= $token ?>">
    <label>Login : <input type="text" name="login"></label><br>
    <label>Mot de passe : <input type="password" name="mdp"></label><br>
    <button type="submit">Se connecter</button>
    <?php if ($erreur) : ?><p style="color:red"><?= htmlspecialchars($erreur) ?></p><?php endif; ?>
</form>
```

## `accueil.php`

```php
<?php
session_start();

// TODO : Si pas connecté, rediriger vers connexion.php
?>

<h1>Accueil</h1>
<p>Bonjour <?= htmlspecialchars($_SESSION['utilisateur'] ?? 'utilisateur') ?></p>
<a href="deconnexion.php">Se déconnecter</a>
```

## `deconnexion.php`

```php
<?php
session_start();
session_destroy();
header('Location: connexion.php');
exit;
?>
```

## Livrable attendu

Trois fichiers PHP fonctionnels :
1. `connexion.php` avec formulaire, jeton CSRF et vérification des identifiants
2. `accueil.php` protégé par session (redirection si non connecté)
3. `deconnexion.php` qui détruit la session

---