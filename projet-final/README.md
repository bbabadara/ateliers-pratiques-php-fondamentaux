# 🏛️ Projet final — Bibliothèque numérique (PHP Procédural + MVC)

Ce projet final consiste à réaliser une application complète de gestion de bibliothèque en **PHP procédural** avec une architecture **MVC "maison"** (sans framework).

## Objectif

Produire une application web complète et fonctionnelle, structurée selon le pattern MVC, avec authentification, gestion des livres, des emprunts et des utilisateurs.

## Architecture attendue

```
bibliotheque-mvc/
├── index.php              # Contrôleur frontal unique (toutes les requêtes passent par ici)
├── config.php             # Connexion PDO + constantes
├── modeles/
│   ├── Livre.php
│   ├── Utilisateur.php
    └── Emprunt.php
├── controleurs/
│   ├── AccueilControleur.php
│   ├── LivresControleur.php
│   ├── UtilisateursControleur.php
│   └── EmpruntsControleur.php
├── vues/
│   ├── layout/
│   │   ├── header.php     # En-tête avec menu de navigation
│   │   └── footer.php     # Pied de page
│   ├── accueil.php
│   ├── livres/
│   │   ├── liste.php
│   │   ├── detail.php
│   │   └── formulaire.php
│   ├── utilisateurs/
│   │   ├── connexion.php
│   │   ├── inscription.php
│   │   └── profil.php
│   └── emprunts/
│       ├── liste.php
│       └── formulaire.php
├── public/
│   └── style.css
└── uploads/               # Couvertures de livres (optionnel)
```

## Fonctionnalités requises

| Fonctionnalité | Rôle requis |
|----------------|-------------|
| Consulter la liste des livres | Public |
| Voir le détail d'un livre | Public |
| S'inscrire / se connecter | Public |
| Voir ses emprunts en cours | Connecté (lecteur) |
| Ajouter un livre | Bibliothécaire / Admin |
| Modifier un livre | Bibliothécaire / Admin |
| Supprimer un livre | Bibliothécaire / Admin |
| Gérer les utilisateurs | Admin |
| Voir les statistiques | Admin |

## Règles métier

- Un lecteur ne peut pas emprunter plus de 3 livres simultanément.
- Un livre indisponible (quantité = 0) ne peut pas être emprunté.
- Lors d'un retour, la quantité du livre augmente.
- Les mots de passe sont hachés avec `password_hash()`.
- Seuls les connectés peuvent emprunter.

## Sécurité requise

- ✅ Requêtes préparées PDO (pas de concaténation SQL)
- ✅ `htmlspecialchars()` pour tout affichage de données utilisateur
- ✅ Protection CSRF sur les formulaires de modification
- ✅ Sessions PHP pour l'authentification
- ✅ Contrôle d'accès par rôle sur les contrôleurs/vues
- ✅ Redirection avec `header('Location: ...')` après les actions POST

## Base de données (exemple)

```sql
CREATE DATABASE bibliotheque_final CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE bibliotheque_final;

CREATE TABLE utilisateurs (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    mot_de_passe VARCHAR(255),
    role ENUM('lecteur', 'bibliothecaire', 'admin') DEFAULT 'lecteur'
);

CREATE TABLE livres (
    id INT AUTO_INCREMENT PRIMARY KEY,
    isbn VARCHAR(20),
    titre VARCHAR(100),
    auteur VARCHAR(100),
    categorie VARCHAR(50),
    quantite INT DEFAULT 0,
    disponible TINYINT(1) DEFAULT 1
);

CREATE TABLE emprunts (
    id INT AUTO_INCREMENT PRIMARY KEY,
    utilisateur_id INT,
    livre_id INT,
    date_emprunt DATE,
    date_retour_prevue DATE,
    date_retour_effective DATE NULL,
    statut ENUM('en_cours', 'retourne') DEFAULT 'en_cours',
    FOREIGN KEY (utilisateur_id) REFERENCES utilisateurs(id),
    FOREIGN KEY (livre_id) REFERENCES livres(id)
);
```

## Livrable attendu

- Une application web complète, accessible via `http://localhost/votre-dossier/projet-final/index.php`
- Tous les fichiers PHP organisés selon l'architecture MVC
- Une base de données fonctionnelle avec des données de test
- Un fichier `README.md` à la racine du projet expliquant comment l'installer et l'utiliser

## Étapes suggérées

1. Créez la base de données et les tables.
2. Créez `config.php` avec la connexion PDO.
3. Créez les modèles (Livre, Utilisateur, Emprunt).
4. Créez le contrôleur frontal `index.php` avec routage.
5. Créez les contrôleurs (Accueil, Livres, Utilisateurs, Emprunts).
6. Créez les vues avec layout commun.
7. Testez chaque fonctionnalité (connexion, liste des livres, emprunt, etc.).
8. Vérifiez la sécurité (pas de faille SQL injection, pas de XSS, sessions protégées).

---