# Exercice guidé — Calculatrice en PHP

## Énoncé

Créez une page PHP qui affiche les résultats de plusieurs opérations arithmétiques.

## Ce que vous devez faire

1. Déclarez deux variables `$a` et `$b` avec des valeurs numériques de votre choix (ex: 15 et 4).
2. Calculez et affichez :
   - La somme : `$a + $b`
   - La différence : `$a - $b`
   - Le produit : `$a * $b`
   - Le quotient : `$a / $b`
   - Le reste de la division entière : `$a % $b`
   - La puissance : `$a ** $b`
3. Affichez le type de chaque résultat avec `gettype()`.
4. Testez une comparaison : affichez si `$a` est strictement supérieur à `$b` avec `===` ou `>`.

## Squelette à compléter

```php
<?php
// TODO 1 : Déclarer $a = 15 et $b = 4

// TODO 2 : Calculer et afficher la somme
// TODO 3 : Calculer et afficher la différence
// TODO 4 : Calculer et afficher le produit
// TODO 5 : Calculer et afficher le quotient
// TODO 6 : Calculer et afficher le modulo
// TODO 7 : Calculer et afficher la puissance

// TODO 8 : Afficher le type du quotient avec gettype()

// TODO 9 : Afficher si $a > $b (true ou false)
?>
```

## Résultat attendu (exemple)

```
15 + 4 = 19
15 - 4 = 11
15 * 4 = 60
15 / 4 = 3.75
15 % 4 = 3
15 ** 4 = 50625
Type du quotient : double
15 > 4 : 1
```

## Vérification

Ouvrez votre fichier dans le navigateur à l'adresse `http://localhost/votre-dossier/index.php`.

---