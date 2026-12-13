# Exercice libre — Ajout de livre avec requête préparée

## Énoncé

Concevez, sans squelette fourni, un formulaire d'ajout de livre dans la base de données.

## Fonctionnalités attendues

1. Un formulaire HTML avec les champs : `titre`, `auteur`, `prix`, `categorie`.
2. Un script PHP qui reçoit les données via `$_POST`.
3. Une requête préparée INSERT pour ajouter le livre dans la table `livres`.
4. Un message de confirmation après l'ajout.
5. Protection contre l'injection SQL (requête préparée obligatoire).
6. Protection contre le XSS (utiliser `htmlspecialchars()` pour l'affichage).

## Contraintes

- Aucun squelette n'est fourni.
- Utilisez `PDO` avec requêtes préparées.
- Validez que les champs ne sont pas vides avant l'insertion.

## Exemple de sortie attendue

```
Le livre "Dune" a été ajouté avec succès (ID : 4).
```

Bonne chance !