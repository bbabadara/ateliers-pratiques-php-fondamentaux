# Exercice libre — SPA avec AJAX et ajout de livre

## Énoncé

Concevez, sans squelette fourni, une SPA de bibliothèque avec ajout de livre via formulaire et AJAX.

## Fonctionnalités attendues

1. Page d'accueil avec menu de navigation.
2. Page "Livres" affichant la liste des livres (stockée dans un tableau PHP en session ou dans un fichier JSON).
3. Formulaire d'ajout de livre qui s'affiche dans la même page (AJAX) sans rechargement.
4. Après ajout, la liste se met à jour dynamiquement.

## Contraintes

- Aucun squelette n'est fourni.
- Utilisez `fetch()` en JavaScript pour charger les vues sans rechargement.
- Stockez les livres dans un tableau PHP en session (`$_SESSION['livres']`).
- Protégez contre le XSS avec `htmlspecialchars()`.

## Livrable attendu

Une SPA complète avec ajout dynamique de livres.

Bonne chance !