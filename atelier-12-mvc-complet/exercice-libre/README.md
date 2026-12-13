# Exercice libre — Ajout des catégories dans le MVC

## Énoncé

Concevez, sans squelette fourni, l'ajout d'une gestion des catégories dans l'application MVC de bibliothèque.

## Fonctionnalités attendues

1. Nouvelle table `categories` (id, libelle).
2. Relation entre `livres` et `categories` (clé étrangère `categorie_id`).
3. Contrôleur `CategoriesControleur` avec actions : `liste`, `ajouter`, `modifier`, `supprimer`.
4. Vues associées : liste, formulaire d'ajout/modification.
5. Accès réservé aux bibliothécaires et administrateurs (vérification du rôle en session).
6. Protection CSRF sur les formulaires.
- Requêtes préparées et `htmlspecialchars()`.

## Contraintes

- Aucun squelette n'est fourni.
- Respectez l'architecture MVC existante.
- Gestion des erreurs (catégorie introuvable, etc.).

## Livrable attendu

Un CRUD complet de catégories intégré à l'application MVC.

Bonne chance !