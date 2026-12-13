# Atelier 01 — Variables, types et opérateurs

## Objectifs

À la fin de cet atelier, vous serez capable de :

1. Déclarer et utiliser des variables en PHP avec le symbole `$` ;
2. Comprendre les types de données de PHP (entier, décimal, chaîne, booléen, tableau, null) ;
3. Manipuler les opérateurs arithmétiques, de comparaison et logiques ;
4. Utiliser les casts (conversions de type) ;
5. Comprendre la portée des variables et la superglobale `$_SERVER`.

---

## 1. Les variables en PHP

En PHP, une variable commence toujours par le signe `$` et est sensible à la casse.

```php
<?php
$nom = "Dupont";           // Chaîne de caractères
$age = 25;                 // Entier
$prix = 19.99;             // Nombre décimal (float)
$estConnecte = true;       // Booléen
$couleurs = ["rouge", "vert", "bleu"]; // Tableau
$rien = null;              // Valeur nulle
?>
```

### Règles de nommage

- Commence par une lettre ou un underscore `_` (pas de chiffre au début) ;
- Ne contient pas d'espaces ;
- Sensible à la casse : `$Age` et `$age` sont deux variables différentes.

---

## 2. Les types de données

| Type | Exemple | Description |
|------|---------|-------------|
| `string` | `"Bonjour"` | Texte |
| `int` | `42` | Nombre entier |
| `float` | `3.14` | Nombre à virgule flottante |
| `bool` | `true` / `false` | Valeur de vérité |
| `array` | `[1, 2, 3]` | Tableau ordonné |
| `null` | `null` | Aucune valeur |

Pour connaître le type d'une variable, utilisez `var_dump()` ou `gettype()` :

```php
<?php
$age = 25;
var_dump($age);       // int(25)
echo gettype($age);   // integer
?>
```

---

## 3. Les opérateurs

### Opérateurs arithmétiques

| Opérateur | Nom | Exemple | Résultat |
|-----------|-----|---------|----------|
| `+` | Addition | `5 + 3` | `8` |
| `-` | Soustraction | `10 - 4` | `6` |
| `*` | Multiplication | `6 * 7` | `42` |
| `/` | Division | `10 / 3` | `3.333...` |
| `%` | Modulo (reste) | `10 % 3` | `1` |
| `**` | Puissance | `2 ** 3` | `8` |

### Opérateurs de comparaison

| Opérateur | Signification | Exemple | Résultat |
|-----------|---------------|---------|----------|
| `==` | Égal | `5 == "5"` | `true` (comparaison souple) |
| `===` | Identique | `5 === "5"` | `false` (comparaison stricte) |
| `!=` ou `<>` | Différent | `5 != 3` | `true` |
| `!==` | Non identique | `5 !== "5"` | `true` |
| `<` | Inférieur | `5 < 3` | `false` |
| `>` | Supérieur | `5 > 3` | `true` |
| `<=` | Inférieur ou égal | `5 <= 5` | `true` |
| `>=` | Supérieur ou égal | `5 >= 3` | `true` |

### Opérateurs logiques

| Opérateur | Nom | Exemple | Résultat |
|-----------|-----|---------|----------|
| `&&` ou `and` | ET | `true && false` | `false` |
| `\|\|` ou `or` | OU | `true \|\| false` | `true` |
| `!` | NON | `!true` | `false` |

### Opérateur de concatenation

En PHP, on concatène des chaînes avec le point `.` :

```php
<?php
$prenom = "Jean";
$nom = "Dupont";
$nomComplet = $prenom . " " . $nom;  // "Jean Dupont"
echo "Bonjour $prenom $nom !";       // Interpolation dans les doubles guillemets
?>
```

---

## 4. Les casts (conversions de type)

PHP convertit automatiquement les types dans la plupart des cas, mais vous pouvez forcer une conversion :

```php
<?php
$nombre = "42";
$entier = (int) $nombre;       // 42 (int)
$chaine = (string) 42;         // "42"
$booleen = (bool) 0;           // false
$flottant = (float) "3.14";    // 3.14
?>
```

---

## 5. Exemple complet : calcul de TVA

```php
<?php
$prixHt = 100.00;
$tauxTva = 0.20;

$montantTva = $prixHt * $tauxTva;
$prixTtc = $prixHt + $montantTva;

echo "Prix HT : " . $prixHt . " €<br>";
echo "TVA (20%) : " . $montantTva . " €<br>";
echo "Prix TTC : " . $prixTtc . " €<br>";
?>
```

---

## 6. Exercices

### Exercice guidé

Voir le dossier `exercice-guide/`. Vous y trouverez un énoncé pas à pas pour créer une petite calculatrice en PHP.

### Exercice libre

Voir le dossier `exercice-libre/`. Énoncé autonome pour pratiquer les variables, types et opérateurs.

---