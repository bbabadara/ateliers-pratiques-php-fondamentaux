# Atelier 12 — MVC complet : Application Bibliothèque

## Objectifs

À la fin de cet atelier, vous serez capable de :

1. Construire une application complète en MVC "maison" (sans framework) ;
2. Gérer plusieurs contrôleurs (Livres, Utilisateurs, Emprunts) ;
3. Mettre en place un routage simple avec paramètres d'URL ;
4. Intégrer l'authentification (connexion/déconnexion avec session) ;
5. Protéger certaines pages selon le rôle de l'utilisateur ;
6. Associer les vues avec un layout commun (header/footer).

---

## 1. Architecture complète

```
bibliotheque-mvc/
├── index.php              # Contrôleur frontal unique
├── config.php             # Connexion PDO + constantes
├── modeles/
│   ├── Livre.php
│   ├── Utilisateur.php
│   └── Emprunt.php
├── controleurs/
│   ├── AccueilControleur.php
│   ├── LivresControleur.php
│   ├── UtilisateursControleur.php
│   └── EmpruntsControleur.php
├── vues/
│   ├── layout/
│   │   ├── header.php
│   │   └── footer.php
│   ├── accueil.php
│   ├── livres/
│   │   ├── liste.php
│   │   ├── detail.php
│   │   └── formulaire.php
│   ├── utilisateurs/
│   │   ├── connexion.php
│   │   ├── inscription.php
│   │   └── liste.php
│   └── emprunts/
│       ├── liste.php
│       └── formulaire.php
└── public/
    └── style.css
```

---

## 2. Contrôleur frontal avec authentification

```php
<?php
session_start();
require_once 'config.php';
require_once 'modeles/Livre.php';
require_once 'modeles/Utilisateur.php';
require_once 'modeles/Emprunt.php';
require_once 'controleurs/AccueilControleur.php';
require_once 'controleurs/LivresControleur.php';
require_once 'controleurs/UtilisateursControleur.php';
require_once 'controleurs/EmpruntsControleur.php';

// Pages publiques (accessibles sans connexion)
$pagesPubliques = ['accueil', 'livres', 'connexion', 'inscription'];

// Pages réservées aux lecteurs
$pagesLecteur = ['emprunts', 'mon-compte'];

// Pages réservées aux bibliothécaires/administrateurs
$pagesBibliothecaire = ['gerer-livres', 'gerer-emprunts', 'gerer-utilisateurs'];

$page = $_GET['page'] ?? 'accueil';
$action = $_GET['action'] ?? 'index';

// Vérification de l'authentification pour les pages protégées
$connecte = isset($_SESSION['utilisateur_id']);
$role = $_SESSION['utilisateur_role'] ?? '';

if (!in_array($page, $pagesPubliques) && !$connecte) {
    header('Location: index.php?page=connexion');
    exit;
}

// Routage
switch ($page) {
    case 'accueil':
        $c = new AccueilControleur($pdo);
        $c->index();
        break;
    case 'livres':
        $c = new LivresControleur($pdo);
        if ($action === 'detail') {
            $c->detail($_GET['id'] ?? 1);
        } else {
            $c->index();
        }
        break;
    case 'connexion':
        $c = new UtilisateursControleur($pdo);
        $c->connexion();
        break;
    case 'inscription':
        $c = new UtilisateursControleur($pdo);
        $c->inscription();
        break;
    case 'deconnexion':
        session_destroy();
        header('Location: index.php');
        exit;
    case 'emprunts':
        $c = new EmpruntsControleur($pdo);
        $c->liste();
        break;
    default:
        http_response_code(404);
        require_once 'vues/404.php';
}
?>
```

---

## 3. Layout commun (header/footer)

### `vues/layout/header.php`

```php
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Bibliothèque MVC</title>
    <link rel="stylesheet" href="public/style.css">
</head>
<body>
    <nav>
        <a href="index.php?page=accueil">Accueil</a> |
        <a href="index.php?page=livres">Livres</a>
        <?php if (isset($_SESSION['utilisateur_id'])) : ?>
            | <a href="index.php?page=emprunts">Mes emprunts</a>
            | <a href="index.php?page=deconnexion">Déconnexion (<?= htmlspecialchars($_SESSION['utilisateur_nom']) ?>)</a>
        <?php else : ?>
            | <a href="index.php?page=connexion">Connexion</a>
            | <a href="index.php?page=inscription">Inscription</a>
        <?php endif; ?>
    </nav>
    <main>
```

### `vues/layout/footer.php`

```php
    </main>
    <footer>
        <p>&copy; 2026 Bibliothèque MVC - PHP Procédural</p>
    </footer>
</body>
</html>
```

---

## 4. Contrôleur Livres (exemple)

```php
<?php
class LivresControleur {
    private $livreModel;
    
    public function __construct($pdo) {
        $this->livreModel = new Livre($pdo);
    }
    
    public function index() {
        $livres = $this->livreModel->getTous();
        require_once 'vues/layout/header.php';
        require_once 'vues/livres/liste.php';
        require_once 'vues/layout/footer.php';
    }
    
    public function detail($id) {
        $livre = $this->livreModel->getParId($id);
        if (!$livre) {
            require_once 'vues/layout/header.php';
            require_once 'vues/404.php';
            require_once 'vues/layout/footer.php';
            return;
        }
        require_once 'vues/layout/header.php';
        require_once 'vues/livres/detail.php';
        require_once 'vues/layout/footer.php';
    }
}
?>
```

---

## 5. Sécurité dans le MVC complet

- **Injection SQL** : toutes les requêtes utilisent des requêtes préparées PDO.
- **XSS** : toutes les données affichées passent par `htmlspecialchars()`.
- **CSRF** : jeton unique en session pour les formulaires de modification.
- **Authentification** : mots de passe hachés avec `password_hash()`, session côté serveur.
- **Contrôle d'accès** : certaines pages réservées aux rôles spécifiques (lecteur, bibliothécaire, admin).

---

## 6. Exercices

### Exercice guidé

Voir le dossier `exercice-guide/`. Créer l'application complète avec contrôleurs Livres, Utilisateurs et Emprunts.

### Exercice libre

Voir le dossier `exercice-libre/`. Ajouter une gestion des catégories avec CRUD complet dans l'architecture MVC.

---