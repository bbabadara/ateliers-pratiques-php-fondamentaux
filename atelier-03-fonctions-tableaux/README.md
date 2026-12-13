# Atelier 03 — Fonctions et tableaux

## Objectifs

À la fin de cet atelier, vous serez capable de :

1. Déclarer et appeler des fonctions avec le mot-clé `function` ;
2. Utiliser des paramètres et des valeurs de retour (`return`) ;
3. Définir des paramètres par défaut ;
4. Créer et manipuler des tableaux indexés et associatifs ;
5. Parcourir des tableaux avec `foreach`, `for`, `array_map`, `array_filter` ;
6. Comprendre la portée des variables (locale vs globale).

---

## 1. Les fonctions

Une fonction encapsule un bloc de code réutilisable.

```php
<?php
function direBonjour($nom) {
    return "Bonjour $nom !";
}

echo direBonjour("Alice");  // Affiche : Bonjour Alice !
?>
```

### Paramètres par défaut

```php
<?php
function saluer($nom, $message = "Bonjour") {
    return "$message, $nom !";
}

echo saluer("Jean");           // Bonjour, Jean !
echo saluer("Marie", "Salut"); // Salut, Marie !
?>
```

### Valeur de retour

Une fonction peut retourner une valeur avec `return`. Si aucun `return` n'est présent, elle retourne `null`.

```php
<?php
function additionner($a, $b) {
    return $a + $b;
}

$resultat = additionner(5, 3);  // 8
?>
```

### Portée des variables

Les variables définies à l'intérieur d'une fonction sont locales. Les variables définies à l'extérieur sont globales. Pour accéder à une variable globale dans une fonction, utilisez le mot-clé `global` ou le tableau `$GLOBALS`.

```php
<?php
$compteur = 0;

function incrementer() {
    global $compteur;
    $compteur++;
}

incrementer();
echo $compteur;  // 1
?>
```

---

## 2. Les tableaux indexés

Un tableau indexé stocke des valeurs avec des clés numériques (0, 1, 2, ...).

```php
<?php
$fruits = ["pomme", "banane", "cerise"];

// Accès
echo $fruits[0];  // pomme

// Ajout
$fruits[] = "datte";  // ajoute à la fin

// Longueur
echo count($fruits);  // 4

// Suppression
unset($fruits[1]);  // retire "banane"
?>
```

---

## 3. Les tableaux associatifs

Un tableau associatif stocke des valeurs avec des clés nommées.

```php
<?php
$utilisateur = [
    "nom" => "Dupont",
    "prenom" => "Jean",
    "age" => 25,
    "email" => "jean@example.com"
];

// Accès
echo $utilisateur["nom"];  // Dupont

// Ajout / modification
$utilisateur["ville"] = "Lyon";

// Parcours
foreach ($utilisateur as $cle => $valeur) {
    echo "$cle : $valeur<br>";
}
?>
```

---

## 4. Parcourir un tableau

### Boucle `foreach`

```php
<?php
$fruits = ["pomme", "banane", "cerise"];

foreach ($fruits as $fruit) {
    echo "$fruit<br>";
}

// Avec les clés
foreach ($utilisateur as $cle => $valeur) {
    echo "$cle = $valeur<br>";
}
?>
```

### Boucle `for` classique

```php
<?php
for ($i = 0; $i < count($fruits); $i++) {
    echo $fruits[$i] . "<br>";
}
?>
```

---

## 5. Fonctions utiles sur les tableaux

| Fonction | Rôle | Exemple |
|----------|------|---------|
| `array_push()` | Ajoute un élément à la fin | `array_push($t, $val)` |
| `array_pop()` | Retire le dernier élément | `array_pop($t)` |
| `array_shift()` | Retire le premier élément | `array_shift($t)` |
| `array_unshift()` | Ajoute au début | `array_unshift($t, $val)` |
| `array_map()` | Applique une fonction à chaque élément | `array_map('strtoupper', $t)` |
| `array_filter()` | Filtre les éléments | `array_filter($t, fn($x) => $x > 5)` |
| `array_reduce()` | Réduit le tableau à une seule valeur | `array_reduce($t, fn($c, $x) => $c + $x, 0)` |
| `sort()` / `rsort()` | Trie le tableau | `sort($t)` |
| `array_keys()` / `array_values()` | Récupère les clés ou les valeurs | `array_keys($t)` |

---

## 6. Exemple complet : gestion d'une liste de courses

```php
<?php
$panier = [
    ["nom" => "Pomme", "prix" => 0.50, "quantite" => 4],
    ["nom" => "Pain", "prix" => 1.20, "quantite" => 1],
    ["nom" => "Lait", "prix" => 0.90, "quantite" => 2],
];

$total = 0;

foreach ($panier as $article) {
    $sousTotal = $article["prix"] * $article["quantite"];
    $total += $sousTotal;
    echo "{$article['nom']} : {$article['quantite']} x {$article['prix']} € = $sousTotal €<br>";
}

echo "<br>Total : $total €";
?>
```

---

## 7. Exercices

### Exercice guidé

Voir le dossier `exercice-guide/`. Gestion d'une liste de produits avec fonctions et tableaux.

### Exercice libre

Voir le dossier `exercice-libre/`. Gestionnaire de notes d'étudiants avec tableaux associatifs et fonctions.

---