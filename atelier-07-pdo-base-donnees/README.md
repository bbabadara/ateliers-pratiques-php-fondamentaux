# Atelier 07 — Base de données avec PDO

## Objectifs

À la fin de cet atelier, vous serez capable de :

1. Comprendre le rôle de PDO (PHP Data Objects) pour accéder à une base de données ;
2. Créer une connexion à une base MySQL avec PDO ;
3. Exécuter des requêtes SELECT, INSERT, UPDATE, DELETE ;
4. Utiliser les requêtes préparées pour éviter les injections SQL ;
5. Récupérer des résultats avec `fetch()` et `fetchAll()` ;
6. Gérer les erreurs avec `try/catch` et `PDOException`.

---

## 1. Qu'est-ce que PDO ?

PDO (PHP Data Objects) est une interface d'accès aux bases de données en PHP. Elle permet de se connecter à différents types de bases de données (MySQL, PostgreSQL, SQLite, etc.) avec une API uniforme.

PDO est préférable aux anciennes fonctions `mysql_*` (supprimées depuis PHP 7) car elle supporte les requêtes préparées et est orientée objet.

---

## 2. Connexion à une base de données

```php
<?php
$host = 'localhost';
$dbname = 'bibliotheque';
$user = 'root';
$pass = '';

try {
    $pdo = new PDO(
        "mysql:host=$host;dbname=$dbname;charset=utf8mb4",
        $user,
        $pass
    );
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
    echo "Connexion réussie !";
} catch (PDOException $e) {
    die("Erreur de connexion : " . $e->getMessage());
}
?>
```

### Attributs utiles de PDO

| Attribut | Rôle |
|----------|------|
| `PDO::ATTR_ERRMODE` | Mode de gestion des erreurs (`PDO::ERRMODE_EXCEPTION` pour lancer des exceptions) |
| `PDO::ATTR_DEFAULT_FETCH_MODE` | Mode de récupération par défaut (`PDO::FETCH_ASSOC` pour des tableaux associatifs) |

---

## 3. Requêtes SELECT (lecture)

### Récupérer plusieurs lignes

```php
<?php
$stmt = $pdo->query("SELECT id, titre, auteur FROM livres");
$livres = $stmt->fetchAll(PDO::FETCH_ASSOC);

foreach ($livres as $livre) {
    echo $livre['titre'] . " par " . $livre['auteur'] . "<br>";
}
?>
```

### Récupérer une seule ligne

```php
<?php
$id = 1;
$stmt = $pdo->prepare("SELECT * FROM livres WHERE id = :id");
$stmt->execute([':id' => $id]);
$livre = $stmt->fetch(PDO::FETCH_ASSOC);

if ($livre) {
    echo $livre['titre'];
} else {
    echo "Livre non trouvé";
}
?>
```

---

## 4. Requêtes préparées (sécurité contre l'injection SQL)

Les requêtes préparées séparent la structure SQL des données, empêchant l'injection SQL.

```php
<?php
// ❌ DANGEREUX : ne jamais faire ceci
$id = $_GET['id'];
$stmt = $pdo->query("SELECT * FROM livres WHERE id = $id");

// ✅ SÛR : requête préparée
$id = $_GET['id'];
$stmt = $pdo->prepare("SELECT * FROM livres WHERE id = :id");
$stmt->execute([':id' => $id]);
$livre = $stmt->fetch();
?>
```

---

## 5. Requêtes INSERT, UPDATE, DELETE

### INSERT

```php
<?php
$stmt = $pdo->prepare("INSERT INTO livres (titre, auteur, prix) VALUES (:titre, :auteur, :prix)");
$stmt->execute([
    ':titre' => '1984',
    ':auteur' => 'George Orwell',
    ':prix' => 12.50
]);
echo "Livre ajouté avec l'ID : " . $pdo->lastInsertId();
?>
```

### UPDATE

```php
<?php
$stmt = $pdo->prepare("UPDATE livres SET prix = :prix WHERE id = :id");
$stmt->execute([':prix' => 14.90, ':id' => 1]);
echo "Lignes modifiées : " . $stmt->rowCount();
?>
```

### DELETE

```php
<?php
$stmt = $pdo->prepare("DELETE FROM livres WHERE id = :id");
$stmt->execute([':id' => 1]);
echo "Lignes supprimées : " . $stmt->rowCount();
?>
```

---

## 6. Exemple complet : liste des livres avec PDO

```php
<?php
try {
    $pdo = new PDO("mysql:host=localhost;dbname=bibliotheque;charset=utf8mb4", 'root', '');
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
    
    $stmt = $pdo->query("SELECT * FROM livres ORDER BY titre");
    $livres = $stmt->fetchAll(PDO::FETCH_ASSOC);
    
    echo "<table border='1'><tr><th>Titre</th><th>Auteur</th></tr>";
    foreach ($livres as $livre) {
        echo "<tr><td>{$livre['titre']}</td><td>{$livre['auteur']}</td></tr>";
    }
    echo "</table>";
    
} catch (PDOException $e) {
    echo "Erreur : " . $e->getMessage();
}
?>
```

---

## 7. Exercices

### Exercice guidé

Voir le dossier `exercice-guide/`. Créer une connexion PDO et afficher une liste de livres depuis la base de données.

### Exercice libre

Voir le dossier `exercice-libre/`. Créer un formulaire d'ajout de livre avec requête préparée INSERT.

---