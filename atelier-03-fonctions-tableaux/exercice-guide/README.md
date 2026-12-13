# Exercice guidé — Gestion de produits

## Énoncé

Écrivez un programme PHP qui gère une liste de produits avec des fonctions et des tableaux.

## Ce que vous devez faire

1. Déclarez un tableau `$produits` contenant au moins 3 produits. Chaque produit est un tableau associatif avec : `nom`, `prix`, `quantite`.
2. Écrivez une fonction `afficherProduits($produits)` qui affiche tous les produits.
3. Écrivez une fonction `calculerValeurTotale($produits)` qui retourne la somme de `prix * quantite` pour tous les produits.
4. Écrivez une fonction `chercherProduit($produits, $nom)` qui cherche un produit par nom et retourne son tableau, ou `null` si non trouvé.
5. Testez les fonctions dans votre script principal.

## Squelette à compléter

```php
<?php
// TODO 1 : Déclarer le tableau $produits avec 3 produits minimum

// TODO 2 : Écrire la fonction afficherProduits($produits)

function afficherProduits($produits) {
    // ...
}

// TODO 3 : Écrire la fonction calculerValeurTotale($produits)

function calculerValeurTotale($produits) {
    // ...
    return $total;
}

// TODO 4 : Écrire la fonction chercherProduit($produits, $nom)

function chercherProduit($produits, $nom) {
    // ...
    return null;
}

// TODO 5 : Tester les fonctions
afficherProduits($produits);
echo "Valeur totale : " . calculerValeurTotale($produits) . " €<br>";
$resultat = chercherProduit($produits, "Cahier");
if ($resultat) {
    echo "Trouvé : {$resultat['nom']} - {$resultat['prix']} €";
} else {
    echo "Produit non trouvé";
}
?>
```

## Résultat attendu (exemple)

```
Stylo - 1.50 € (x 10)
Cahier - 3.20 € (x 5)
Ordinateur - 999.99 € (x 2)
Valeur totale : 2044.48 €
Trouvé : Cahier - 3.20 €
```

---