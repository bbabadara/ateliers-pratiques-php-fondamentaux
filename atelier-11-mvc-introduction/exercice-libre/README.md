# Exercice libre — MVC Maison : Gestion d'utilisateurs

## Énoncé

Concevez, sans squelette fourni, un contrôleur Utilisateur dans l'architecture MVC.

## Fonctionnalités attendues

1. `index.php?page=utilisateurs&action=liste` : afficher tous les utilisateurs (table `utilisateurs`).
2. `index.php?page=utilisateurs&action=ajouter` : formulaire d'inscription (nom, email, mot de passe haché).
3. Protection contre l'injection SQL (requêtes préparées) et le XSS (`htmlspecialchars`).
4. Redirection après insertion (`header('Location: ...')`).

## Contraintes

- Aucun squelette n'est fourni.
- Respectez l'architecture MVC (contrôleur frontal, modèles, vues séparées).
- Hachez les mots de passe avec `password_hash()`.

## Livrable attendu

Un contrôleur Utilisateur fonctionnel intégré à l'architecture MVC.

Bonne chance !