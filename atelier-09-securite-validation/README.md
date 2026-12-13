# Atelier 09 — Sécurité et validation

## Objectifs

À la fin de cet atelier, vous serez capable de :

1. Valider et nettoyer les données utilisateur avec `filter_var()` ;
2. Protéger contre les injections SQL avec les requêtes préparées PDO ;
3. Protéger contre le XSS (Cross-Site Scripting) avec `htmlspecialchars()` ;
4. Protéger contre le CSRF avec des jetons uniques ;
5. Hachager des mots de passe avec `password_hash()` et `password_verify()` ;
6. Comprendre les bonnes pratiques de sécurité en PHP procédural.

---

## 1. Validation et nettoyage des données avec `filter_var()`

`filter_var()` permet de valider ou de nettoyer une variable selon un filtre prédéfini.

### Valider une adresse email

```php
<?php
$email = "utilisateur@example.com";
if (filter_var($email, FILTER_VALIDATE_EMAIL)) {
    echo "Email valide";
} else {
    echo "Email invalide";
}
?>
```

### Valider une adresse IP

```php
<?php
$ip = "192.168.1.1";
if (filter_var($ip, FILTER_VALIDATE_IP)) {
    echo "IP valide";
}
?>
```

### Nettoyer une chaîne

```php
<?php
$chaine = "<script>alert('xss')</script>Bonjour";
$nettoye = filter_var($chaine, FILTER_SANITIZE_SPECIAL_CHARS);
echo $nettoye; // &lt;script&gt;alert('xss')&lt;/script&gt;Bonjour
?>
```

### Autres filtres utiles

| Filtre | Rôle |
|--------|------|
| `FILTER_VALIDATE_INT` | Valide un entier |
| `FILTER_VALIDATE_FLOAT` | Valide un nombre décimal |
| `FILTER_VALIDATE_URL` | Valide une URL |
| `FILTER_SANITIZE_NUMBER_INT` | Garde seulement les chiffres et les signes |
| `FILTER_SANITIZE_EMAIL` | Supprime les caractères non valides pour un email |

---

## 2. Protection contre l'injection SQL

L'injection SQL consiste à injecter du code SQL malveillant via des données utilisateur. La protection principale est l'utilisation de **requêtes préparées** avec PDO.

```php
<?php
// ❌ DANGEREUX
$id = $_GET['id'];
$pdo->query("SELECT * FROM utilisateurs WHERE id = $id");

// ✅ SÛR
$id = $_GET['id'];
$stmt = $pdo->prepare("SELECT * FROM utilisateurs WHERE id = :id");
$stmt->execute([':id' => $id]);
?>
```

**Règle d'or :** jamais de concaténation de variables directement dans une requête SQL. Toujours utiliser des marqueurs nommés (`:nom`) ou point d'interrogation (`?`).

---

## 3. Protection contre le XSS (Cross-Site Scripting)

Le XSS consiste à injecter du code JavaScript dans une page web via des données utilisateur. Pour s'en protéger, il faut échapper toutes les données affichées avec `htmlspecialchars()`.

```php
<?php
$nom = $_GET['nom'] ?? 'inconnu';
echo "Bonjour " . htmlspecialchars($nom, ENT_QUOTES, 'UTF-8');
?>
```

Si un utilisateur passe `?nom=<script>alert('pirate')</script>`, le navigateur affichera le texte littéralement au lieu d'exécuter le script.

### Quand utiliser `htmlspecialchars()`

- Toujours quand vous affichez du contenu utilisateur dans du HTML.
- Utilisez `ENT_QUOTES` pour échapper aussi les guillemets simples.
- Précisez `'UTF-8'` comme encodage.

---

## 4. Protection contre le CSRF (Cross-Site Request Forgery)

Le CSRF force un utilisateur authentifié à exécuter une action non souhaitée. Protection : jeton unique stocké en session et vérifié à la soumission.

```php
<?php
session_start();
if (empty($_SESSION['csrf_token'])) {
    $_SESSION['csrf_token'] = bin2hex(random_bytes(32));
}
$token = $_SESSION['csrf_token'];
?>

<form method="post">
    <input type="hidden" name="csrf_token" value="<?= htmlspecialchars($token) ?>">
    <!-- champs du formulaire -->
</form>
```

Vérification côté serveur :

```php
<?php
session_start();
$tokenSoumis = $_POST['csrf_token'] ?? '';
$tokenSession = $_SESSION['csrf_token'] ?? '';

if (!hash_equals($tokenSession, $tokenSoumis)) {
    die("Jeton CSRF invalide");
}
?>
```

`hash_equals()` permet une comparaison sécurisée contre les attaques par timing.

---

## 5. Hachage des mots de passe

Ne stockez jamais les mots de passe en clair. Utilisez `password_hash()` et `password_verify()`.

### Hachage à l'inscription

```php
<?php
$motDePasse = "monSuperMotDePasse123";
$hash = password_hash($motDePasse, PASSWORD_DEFAULT);
// Stocker $hash dans la base de données
?>
```

### Vérification à la connexion

```php
<?php
$motDePasseSaisi = $_POST['mot_de_passe'] ?? '';
$hashStocke = "$2y$10$..."; // Récupéré depuis la base de données

if (password_verify($motDePasseSaisi, $hashStocke)) {
    echo "Mot de passe correct";
} else {
    echo "Mot de passe incorrect";
}
?>
```

### Pourquoi `password_hash()` ?

- Utilise un algorithme fort (actuellement bcrypt via `PASSWORD_DEFAULT`).
- Ajoute automatiquement un "sel" (salt) unique.
- Gère le coût de calcul (nécessite `password_get_info()` pour vérifier).

Ne jamais utiliser `md5()` ou `sha1()` pour les mots de passe.

---

## 6. Exemple complet : formulaire d'inscription sécurisé

```php
<?php
session_start();

$erreur = '';
$succes = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Vérification CSRF
    $tokenSoumis = $_POST['csrf_token'] ?? '';
    $tokenSession = $_SESSION['csrf_token'] ?? '';
    if (!hash_equals($tokenSession, $tokenSoumis)) {
        die("Jeton CSRF invalide");
    }
    
    // Récupération et nettoyage des données
    $email = filter_var($_POST['email'] ?? '', FILTER_SANITIZE_EMAIL);
    $motDePasse = $_POST['mot_de_passe'] ?? '';
    
    // Validation
    if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $erreur = "Email invalide";
    } elseif (strlen($motDePasse) < 8) {
        $erreur = "Le mot de passe doit faire au moins 8 caractères";
    } else {
        // Hachage du mot de passe
        $hash = password_hash($motDePasse, PASSWORD_DEFAULT);
        
        try {
            $pdo = new PDO("mysql:host=localhost;dbname=mon_site;charset=utf8mb4", 'root', '');
            $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
            
            $stmt = $pdo->prepare("INSERT INTO utilisateurs (email, mot_de_passe) VALUES (:email, :hash)");
            $stmt->execute([':email' => $email, ':hash' => $hash]);
            
            $succes = "Inscription réussie !";
        } catch (PDOException $e) {
            $erreur = "Erreur : " . $e->getMessage();
        }
    }
}

// Génération du jeton CSRF
if (empty($_SESSION['csrf_token'])) {
    $_SESSION['csrf_token'] = bin2hex(random_bytes(32));
}
$token = $_SESSION['csrf_token'];
?>

<form method="post">
    <input type="hidden" name="csrf_token" value="<?= htmlspecialchars($token) ?>">
    <label>Email : <input type="email" name="email"></label><br>
    <label>Mot de passe : <input type="password" name="mot_de_passe"></label><br>
    <button type="submit">S'inscrire</button>
    <?php if ($erreur) : ?><p style="color:red"><?= htmlspecialchars($erreur) ?></p><?php endif; ?>
    <?php if ($succes) : ?><p style="color:green"><?= htmlspecialchars($succes) ?></p><?php endif; ?>
</form>
```

---

## 6. Exercices

### Exercice guidé

Voir le dossier `exercice-guide/`. Créer un formulaire d'inscription avec validation email, hachage du mot de passe, protection CSRF et XSS.

### Exercice libre

Voir le dossier `exercice-libre/`. Créer un système de connexion complet avec hashage de mot de passe et protection contre toutes les failles vues.

---