# Atelier 11 — MVC maison (introduction)

## Objectifs

À la fin de cet atelier, vous serez capable de :

1. Comprendre le pattern MVC (Modèle-Vue-Contrôleur) ;
2. Séparer les responsabilités : Modèle (données), Vue (affichage), Contrôleur (logique) ;
3. Créer un contrôleur frontal qui route les requêtes vers les bons contrôleurs ;
4. Faire communiquer un contrôleur avec un modèle et une vue ;
5. Construire une mini-application MVC sans framework.

---

## 1. Qu'est-ce que le MVC ?

Le **MVC** (Modèle-Vue-Contrôleur) est un pattern d'architecture qui sépare une application en trois composants distincts :

| Composant | Rôle | Responsabilité |
|-----------|------|----------------|
| **Modèle (Model)** | Données et logique métier | Accès à la base de données, règles de calcul, validation |
| **Vue (View)** | Affichage | Génération du HTML, présentation des données |
| **Contrôleur (Controller)** | Intermédiaire | Reçoit les requêtes, appelle le modèle, choisit la vue |

```
Utilisateur
     ↓ (requête HTTP)
Contrôleur ───► Modèle (données)
     │
     └────► Vue (affichage des données)
```

---

## 2. Le contrôleur frontal (Front Controller)

Toutes les requêtes passent par un point d'entrée unique (`index.php`) qui analyse l'URL et appelle le contrôleur approprié.

```php
<?php
// index.php
require_once 'config.php';
require_once 'controleurs/LivresControleur.php';
require_once 'controleurs/AccueilControleur.php';

// Déterminer l'action demandée
$page = $_GET['page'] ?? 'accueil';

switch ($page) {
    case 'accueil':
        $controleur = new AccueilControleur();
        $controleur->index();
        break;
    case 'livres':
        $controleur = new LivresControleur();
        $controleur->index();
        break;
    case 'livre-detail':
        $id = $_GET['id'] ?? 1;
        $controleur = new LivresControleur();
        $controleur->detail($id);
        break;
    default:
        http_response_code(404);
        require_once 'vues/404.php';
}
?>
```

---

## 3. Le Modèle

Le modèle contient la logique d'accès aux données. Il ne sait rien de l'affichage.

```php
<?php
// modeles/Livre.php
class Livre {
    private $pdo;
    
    public function __construct($pdo) {
        $this->pdo = $pdo;
    }
    
    public function getTous() {
        $stmt = $this->pdo->query("SELECT * FROM livres ORDER BY titre");
        return $stmt->fetchAll(PDO::FETCH_ASSOC);
    }
    
    public function getParId($id) {
        $stmt = $this->pdo->prepare("SELECT * FROM livres WHERE id = :id");
        $stmt->execute([':id' => $id]);
        return $stmt->fetch(PDO::FETCH_ASSOC);
    }
    
    public function ajouter($titre, $auteur, $prix) {
        $stmt = $this->pdo->prepare("INSERT INTO livres (titre, auteur, prix) VALUES (:titre, :auteur, :prix)");
        return $stmt->execute([':titre' => $titre, ':auteur' => $auteur, ':prix' => $prix]);
    }
}
?>
```

---

## 4. La Vue

La vue contient uniquement du HTML et du PHP d'affichage. Elle ne contient pas de logique métier.

```php
<?php
// vues/livres/liste.php
?>
<h1>Liste des livres</h1>
<table border="1">
    <tr><th>Titre</th><th>Auteur</th><th>Prix</th></tr>
    <?php foreach ($livres as $livre) : ?>
    <tr>
        <td><?= htmlspecialchars($livre['titre']) ?></td>
        <td><?= htmlspecialchars($livre['auteur']) ?></td>
        <td><?= number_format($livre['prix'], 2, ',', ' ') ?> €</td>
    </tr>
    <?php endforeach; ?>
</table>
<a href="index.php?page=livres&action=ajouter">Ajouter un livre</a>
```

---

## 5. Le Contrôleur

Le contrôleur reçoit la requête, interroge le modèle, et passe les données à la vue.

```php
<?php
// controleurs/LivresControleur.php
class LivresControleur {
    private $livreModel;
    
    public function __construct($pdo) {
        $this->livreModel = new Livre($pdo);
    }
    
    public function index() {
        $livres = $this->livreModel->getTous();
        require_once 'vues/livres/liste.php';
    }
    
    public function detail($id) {
        $livre = $this->livreModel->getParId($id);
        if (!$livre) {
            require_once 'vues/404.php';
            return;
        }
        require_once 'vues/livres/detail.php';
    }
    
    public function ajouter() {
        if ($_SERVER['REQUEST_METHOD'] === 'POST') {
            $this->livreModel->ajouter(
                $_POST['titre'],
                $_POST['auteur'],
                $_POST['prix']
            );
            header('Location: index.php?page=livres');
            exit;
        }
        require_once 'vues/livres/formulaire.php';
    }
}
?>
```

---

## 6. Exemple complet : architecture MVC

```
mon-projet/
├── index.php              # Contrôleur frontal
├── config.php             # Connexion PDO
├── modeles/
│   └── Livre.php          # Modèle
├── controleurs/
│   ├── AccueilControleur.php
│   └── LivresControleur.php
├── vues/
│   ├── header.php
│   ├── footer.php
    ├── accueil.php
    ├── livres/
    │   ├── liste.php
    │   ├── detail.php
    │   └── formulaire.php
    └── 404.php
└── public/
    └── style.css
```

---

## 7. Exercices

### Exercice guidé

Voir le dossier `exercice-guide/`. Créer une mini-application MVC avec contrôleur frontal, modèle Livre, et vues liste/détail.

### Exercice libre

Voir le dossier `exercice-libre/`. Créer un contrôleur Utilisateur avec inscription et connexion dans l'architecture MVC.

---