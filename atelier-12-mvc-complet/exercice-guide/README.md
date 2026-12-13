# Exercice guidé — Application Bibliothèque MVC complète

## Énoncé

Créez une application complète de gestion de bibliothèque en MVC "maison".

## Structure attendue

```
index.php
config.php
modeles/
    Livre.php
    Utilisateur.php
    Emprunt.php
controleurs/
    AccueilControleur.php
    LivresControleur.php
    UtilisateursControleur.php
    EmpruntsControleur.php
vues/
    layout/header.php
    layout/footer.php
    accueil.php
    livres/
        liste.php
        detail.php
    utilisateurs/
        connexion.php
        inscription.php
    emprunts/
        liste.php
    404.php
```

## Base de données

```sql
CREATE DATABASE bibliotheque_mvc CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE bibliotheque_mvc;

CREATE TABLE utilisateurs (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    mot_de_passe VARCHAR(255),
    role ENUM('lecteur', 'bibliothecaire', 'admin') DEFAULT 'lecteur'
);

CREATE TABLE livres (
    id INT AUTO_INCREMENT PRIMARY KEY,
    titre VARCHAR(100),
    auteur VARCHAR(100),
    prix DECIMAL(5,2),
    categorie VARCHAR(50),
    quantite INT DEFAULT 1
);

CREATE TABLE emprunts (
    id INT AUTO_INCREMENT PRIMARY KEY,
    utilisateur_id INT,
    livre_id INT,
    date_emprunt DATE,
    date_retour_prevue DATE,
    FOREIGN KEY (utilisateur_id) REFERENCES utilisateurs(id),
    FOREIGN KEY (livre_id) REFERENCES livres(id)
);

-- Utilisateur de test
INSERT INTO utilisateurs (nom, email, mot_de_passe, role) VALUES
('Admin', 'admin@biblio.fr', '$2y$10$...', 'admin');
-- Le hash doit être généré avec password_hash('admin123', PASSWORD_DEFAULT)
```

## Fonctionnalités à implémenter

1. **Accueil** : page d'accueil avec liens selon le rôle.
2. **Livres** : liste complète, détail d'un livre.
3. **Connexion/Inscription** : avec hachage de mot de passe et session.
4. **Emprunts** : liste des emprunts (réservée aux connectés).
5. **Déconnexion** : destruction de session.
6. **404** : page d'erreur pour les routes inexistantes.

## Règles de sécurité

- Requêtes préparées PDO partout.
- `htmlspecialchars()` pour tout affichage de données utilisateur.
- Hachage des mots de passe avec `password_hash()`.
- Protection CSRF sur les formulaires de modification.
- Vérification de session sur les pages protégées.

## Livrable attendu

Une application MVC complète et fonctionnelle avec authentification.

---