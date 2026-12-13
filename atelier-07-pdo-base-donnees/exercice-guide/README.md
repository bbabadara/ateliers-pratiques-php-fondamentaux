# Exercice guidé — Connexion PDO et liste de livres

## Énoncé

Créez un script PHP qui se connecte à une base de données MySQL avec PDO et affiche la liste des livres.

## Étapes

1. Créez une base de données `bibliotheque` et une table `livres` :
   ```sql
   CREATE DATABASE bibliotheque CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
   USE bibliotheque;
   
   CREATE TABLE livres (
       id INT AUTO_INCREMENT PRIMARY KEY,
       titre VARCHAR(100) NOT NULL,
       auteur VARCHAR(100) NOT NULL,
       prix DECIMAL(5,2) NOT NULL,
       categorie VARCHAR(50)
   );
   
   INSERT INTO livres (titre, auteur, prix, categorie) VALUES
   ('1984', 'George Orwell', 12.50, 'Roman'),
   ('Le Petit Prince', 'Antoine de Saint-Exupéry', 9.90, 'Conte'),
   ('Fondation', 'Isaac Asimov', 14.00, 'Science-fiction');
   ```

2. Créez un fichier `connexion.php` avec la fonction `getConnexion()` qui retourne une instance PDO.

3. Créez un fichier `liste_livres.php` qui :
   - Inclut `connexion.php`
   - Récupère tous les livres avec une requête `SELECT`
   - Les affiche dans un tableau HTML

## Squelette de `connexion.php`

```php
<?php
function getConnexion() {
    // TODO : Créer une instance PDO avec gestion d'erreurs (try/catch)
    // TODO : Définir PDO::ATTR_ERRMODE à PDO::ERRMODE_EXCEPTION
    // TODO : Retourner l'objet $pdo
}
?>
```

## Squelette de `liste_livres.php`

```php
<?php
require_once 'connexion.php';

// TODO : Appeler getConnexion()
// TODO : Préparer et exécuter une requête SELECT sur la table livres
// TODO : Récupérer tous les résultats avec fetchAll(PDO::FETCH_ASSOC)
?>

<!DOCTYPE html>
<html>
<head><meta charset="UTF-8"><title>Liste des livres</title></head>
<body>
    <h1>Liste des livres</h1>
    <table border="1">
        <tr><th>ID</th><th>Titre</th><th>Auteur</th><th>Prix</th><th>Catégorie</th></tr>
        <?php
        // TODO : Boucle foreach pour afficher chaque livre
        ?>
    </table>
</body>
</html>
```

## Livrable attendu

Deux fichiers PHP fonctionnels qui affichent la liste des livres depuis la base de données.

---