# Atelier 02 — Structures de contrôle

## Objectifs

À la fin de cet atelier, vous serez capable de :

1. Utiliser les instructions conditionnelles `if / elseif / else` ;
2. Utiliser l'instruction `switch` ;
3. Écrire des boucles `for`, `while` et `do-while` ;
4. Utiliser `break` et `continue` pour contrôler une boucle ;
5. Imbriquer des conditions et des boucles.

---

## 1. Instruction conditionnelle `if / elseif / else`

```php
<?php
$age = 20;

if ($age < 18) {
    echo "Mineur";
} elseif ($age < 65) {
    echo "Adulte";
} else {
    echo "Senior";
}
?>
```

### Règles

- Seule la première condition vraie est exécutée.
- Si aucune condition n'est vraie, le bloc `else` (s'il existe) est exécuté.
- Les accolades sont obligatoires pour les blocs de plusieurs instructions, recommandées même pour une seule.

---

## 2. Instruction `switch`

```php
<?php
$jour = 3;

switch ($jour) {
    case 1:
        echo "Lundi";
        break;
    case 2:
        echo "Mardi";
        break;
    case 3:
        echo "Mercredi";
        break;
    default:
        echo "Jour inconnu";
        break;
}
?>
```

### Règles importantes

- `break` sort du `switch`. Sans `break`, l'exécution "glisse" vers le cas suivant (**fall-through**).
- `default` est optionnel.
- On peut utiliser `switch` sur des nombres, des chaînes ou des énumérations.

---

## 3. Boucle `for`

Idéale quand on connaît le nombre d'itérations.

```php
<?php
for ($i = 1; $i <= 5; $i++) {
    echo "Numéro : $i<br>";
}
?>
```

Syntaxe générale :

```php
for (initialisation; condition; incrémentation) {
    // corps de la boucle
}
```

---

## 4. Boucle `while`

Tant qu'une condition est vraie, on répète le bloc.

```php
<?php
$compteur = 0;
while ($compteur < 5) {
    echo "Compteur : $compteur<br>";
    $compteur++;
}
?>
```

---

## 5. Boucle `do-while`

Identique à `while`, mais le corps s'exécute **au moins une fois** car la condition est testée à la fin.

```php
<?php
$saisie = 0;
do {
    echo "Entrez un nombre positif : ";
    $saisie = (int) readline(">");
} while ($saisie < 0);
?>
```

> En CLI, utilisez `readline()`. Sur un serveur web, utilisez un formulaire `$_POST`.

---

## 6. `break` et `continue`

- `break` : sort immédiatement de la boucle (ou du `switch`) ;
- `continue` : saute le reste de l'itération actuelle et passe à la suivante.

```php
<?php
for ($i = 1; $i <= 10; $i++) {
    if ($i == 5) {
        continue; // saute l'affichage du 5
    }
    if ($i == 8) {
        break;    // s'arrête complètement à 8
    }
    echo "$i ";
}
// Affiche : 1 2 3 4 6 7
?>
```

---

## 7. Exemple complet : table de multiplication

```php
<?php
$nombre = 7;

echo "Table de multiplication de $nombre :<br>";
for ($i = 1; $i <= 10; $i++) {
    $produit = $nombre * $i;
    echo "$nombre x $i = $produit<br>";
}
?>
```

---

## 8. Exercices

### Exercice guidé

Voir le dossier `exercice-guide/`. Table de multiplication et calcul de la somme des résultats.

### Exercice libre

Voir le dossier `exercice-libre/`. Jeu du nombre mystère avec `while` et `readline()` (console) ou formulaire (web).

---