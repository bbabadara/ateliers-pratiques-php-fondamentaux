# Exercice guidé — Calculatrice en console

## Énoncé

Créez un script PHP qui fonctionne comme une calculatrice en ligne de commande.

## Ce que vous devez faire

1. Le script doit accepter 3 arguments : `nombre1`, `operateur`, `nombre2`.
2. Si le nombre d'arguments est incorrect, afficher un message d'usage et quitter.
3. Selon l'opérateur (`+`, `-`, `*`, `/`), effectuer le calcul.
4. Gérer la division par zéro.
5. Afficher le résultat dans le terminal.

## Squelette à compléter

```php
<?php
// TODO 1 : Vérifier que $argc vaut 4, sinon afficher l'usage et exit

// TODO 2 : Récupérer $a = (float)$argv[1], $operateur = $argv[2], $b = (float)$argv[3]

// TODO 3 : Switch sur $operateur pour calculer $resultat

// TODO 4 : Gérer la division par zéro

// TODO 5 : Afficher "$a $operateur $b = $resultat"
?>
```

## Exemple d'exécution

```bash
php calculatrice.php 10 + 5
# 10 + 5 = 15

php calculatrice.php 10 / 0
# Erreur : division par zéro

php calculatrice.php
# Usage : php calculatrice.php <nombre1> <operateur> <nombre2>
```

## Vérification

Ouvrez un terminal dans le dossier de l'exercice et lancez :

```bash
php calculatrice.php 7 * 6
```

---