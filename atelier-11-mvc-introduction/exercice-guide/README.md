# Exercice guidé — MVC Maison : Gestion de livres

## Énoncé

Créez une mini-application MVC pour gérer des livres (liste, détail, ajout).

## Structure attendue

```
index.php              # Contrôleur frontal
config.php             # Connexion PDO à la base de données
modeles/
    Livre.php          # Modèle Livre
controleurs/
    AccueilControleur.php
    LivresControleur.php
vues/
    header.php         # En-tête commun
    footer.php         # Pied de page commun
    accueil.php
    livres/
        liste.php      # Liste des livres
        detail.php     # Détail d'un livre
        formulaire.php # Formulaire d'ajout
    404.php
```

## `config.php`

```php
<?php
try {
    $pdo = new PDO("mysql:host=localhost;dbname=bibliotheque;charset=utf8mb4", 'root', '');
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
} catch (PDOException $e) {
    die("Erreur : " . $e->getMessage());
}
?>
```

## `modeles/Livre.php`

```php
<?php
class Livre {
    private $pdo;
    
    public function __construct($pdo) {
        $this->pdo = $pdo;
    }
    
    // TODO : getTous() - retourne tous les livres
    // TODO : getParId($id) - retourne un livre par son ID
    // TODO : ajouter($titre, $auteur, $prix) - ajoute un livre
}
?>
```

## `controleurs/LivresControleur.php`

```php
<?php
require_once 'modeles/Livre.php';

class LivresControleur {
    private $livre;
    
    public function __construct($pdo) {
        $this->livre = new Livre($pdo);
    }
    
    // TODO : index() - récupérer tous les livres et afficher vues/livres/liste.php
    // TODO : detail($id) - récupérer un livre et afficher vues/livres/detail.php (ou 404)
    // TODO : ajouter() - afficher le formulaire (GET) ou insérer (POST)
}
?>
```

## `index.php`

```php
<?php
require_once 'config.php';
require_once 'controleurs/AccueilControleur.php';
require_once 'controleurs/LivresControleur.php';

$page = $_GET['page'] ?? 'accueil';

switch ($page) {
    case 'accueil':
        // TODO : instancier AccueilControleur et appeler index()
        break;
    case 'livres':
        // TODO : instancier LivresControleur et appeler index()
        break;
    case 'livre-detail':
        // TODO : instancier LivresControleur et appeler detail($_GET['id'])
        break;
    case 'livre-ajouter':
        // TODO : instancier LivresControleur et appeler ajouter()
        break;
    default:
        http_response_code(404);
        require_once 'vues/404.php';
}
?>
```

## Livrable attendu

Une application MVC fonctionnelle avec :
- Liste des livres
- Détail d'un livre (cliquable depuis la liste)
- Formulaire d'ajout de livre
- Contrôleur frontal qui route les requêtes

---