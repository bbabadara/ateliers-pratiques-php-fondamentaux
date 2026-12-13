# Atelier 05 — Programmation procédurale

## Objectifs

À la fin de cet atelier, vous serez capable de :

1. Comprendre le principe de la programmation procédurale (suite d'instructions, pas de classes) ;
2. Utiliser `include` et `require` pour découper le code en fichiers réutilisables ;
3. Organiser un projet en plusieurs fichiers (fonctions, configuration, pages) ;
4. Créer des fonctions utilitaires réutilisables ;
5. Comprendre la différence entre `include`, `include_once`, `require` et `require_once`.

---

## 1. Qu'est-ce que la programmation procédurale ?

La programmation procédurale consiste à écrire du code comme une suite d'instructions exécutées les unes après les autres, organisées en fonctions. Il n'y a pas de classes, d'objets ni d'héritage.

C'est l'approche historique de PHP, simple et efficace pour les petits et moyens projets.

---

## 2. Inclusion de fichiers : `include` et `require`

Pour découper un projet en plusieurs fichiers, PHP permet d'inclure le contenu d'un fichier dans un autre.

| Instruction | Comportement si le fichier est introuvable | Utilisation |
|-------------|-------------------------------------------|-------------|
| `include` | Avertissement (`Warning`), le script continue | Fichiers optionnels |
| `require` | Erreur fatale (`Fatal Error`), le script s'arrête | Fichiers indispensables |
| `include_once` | Comme `include`, mais n'inclut qu'une seule fois | Éviter les inclusions doubles |
| `require_once` | Comme `require`, mais n'inclut qu'une seule fois | Éviter les inclusions doubles (recommandé pour la config) |

### Exemple

```php
<?php
// config.php
define('DB_HOST', 'localhost');
define('DB_NAME', 'bibliotheque');
define('DB_USER', 'root');
define('DB_PASS', '');

// fonctions.php
function seConnecterDB() {
    return new PDO(
        "mysql:host=" . DB_HOST . ";dbname=" . DB_NAME,
        DB_USER,
        DB_PASS
    );
}

function afficherEntete() {
    echo "<html><head><title>Mon site</title></head><body>";
}

function afficherPiedDePage() {
    echo "</body></html>";
}
```

Puis dans votre page principale :

```php
<?php
require_once 'config.php';
require_once 'fonctions.php';

afficherEntete();
echo "<h1>Bienvenue sur le site</h1>";
afficherPiedDePage();
?>
```

---

## 3. Organisation d'un projet procédural

Voici une structure typique pour un projet procédural :

```
mon-projet/
├── index.php          # Point d'entrée
├── config.php         # Constantes, configuration DB
├── fonctions.php      # Fonctions utilitaires
├── db.php             # Connexion à la base de données
├── header.php         # HTML d'en-tête réutilisable
├── footer.php         # HTML de pied de page réutilisable
└── pages/             # Pages du site
    ├── accueil.php
    ├── livre.php
    └── contact.php
```

---

## 4. Exemple complet : petite bibliothèque procédurale

### `config.php`

```php
<?php
define('DB_HOST', 'localhost');
define('DB_NAME', 'bibliotheque');
define('DB_USER', 'root');
define('DB_PASS', '');
?>
```

### `db.php`

```php
<?php
require_once 'config.php';

function getConnexion() {
    try {
        $pdo = new PDO(
            "mysql:host=" . DB_HOST . ";dbname=" . DB_NAME . ";charset=utf8",
            DB_USER,
            DB_PASS
        );
        $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
        return $pdo;
    } catch (PDOException $e) {
        die("Erreur de connexion : " . $e->getMessage());
    }
}
?>
```

### `fonctions.php`

```php
<?php
require_once 'db.php';

function getTousLesLivres() {
    $pdo = getConnexion();
    $stmt = $pdo->query("SELECT * FROM livres ORDER BY titre");
    return $stmt->fetchAll(PDO::FETCH_ASSOC);
}

function getLivreParId($id) {
    $pdo = getConnexion();
    $stmt = $pdo->prepare("SELECT * FROM livres WHERE id = :id");
    $stmt->execute([':id' => $id]);
    return $stmt->fetch(PDO::FETCH_ASSOC);
}

function formaterPrix($prix) {
    return number_format($prix, 2, ',', ' ') . " €";
}
?>
```

### `index.php`

```php
<?php
require_once 'header.php';
require_once 'fonctions.php';

$livres = getTousLesLivres();
?>

<h1>Liste des livres</h1>
<table border="1">
    <tr><th>Titre</th><th>Auteur</th><th>Prix</th></tr>
    <?php foreach ($livres as $livre) : ?>
    <tr>
        <td><?= htmlspecialchars($livre['titre']) ?></td>
        <td><?= htmlspecialchars($livre['auteur']) ?></td>
        <td><?= formaterPrix($livre['prix']) ?></td>
    </tr>
    <?php endforeach; ?>
</table>

<?php
require_once 'footer.php';
?>
```

---

## 5. Exercices

### Exercice guidé

Voir le dossier `exercice-guide/`. Créer une petite application procédurale avec fichiers séparés (config, fonctions, pages).

### Exercice libre

Voir le dossier `exercice-libre/`. Créer un gestionnaire de tâches (TODO) procédural avec inclusion de fichiers.

---