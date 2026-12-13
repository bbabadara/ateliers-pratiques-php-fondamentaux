# Exercice libre — Convertisseur d'unités en console

## Énoncé

Écrivez, sans squelette fourni, un script PHP en console qui convertit des unités.

## Contraintes

- Accepter 3 arguments : `valeur`, `unite_source`, `unite_cible`.
- Supporter au moins 2 types de conversion (ex: Celsius ↔ Fahrenheit, km ↔ miles, kg ↔ livres).
- Afficher le résultat avec 2 décimales.
- Gérer les unités inconnues avec un message d'erreur.

## Exemple d'exécution

```bash
php convert.php 100 C F
# 100 C = 212.00 F

php convert.php 10 km miles
# 10 km = 6.21 miles
```

## Livrable attendu

Un fichier `convert.php` exécutable en console.

Bonne chance !