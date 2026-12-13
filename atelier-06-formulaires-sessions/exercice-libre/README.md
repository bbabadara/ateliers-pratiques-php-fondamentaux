# Exercice libre — Panier d'achat en session

## Énoncé

Concevez, sans squelette fourni, un panier d'achat utilisant les sessions PHP.

## Fonctionnalités attendues

1. Une page `catalogue.php` affichant une liste de produits (nom, prix, bouton "Ajouter au panier").
2. Quand l'utilisateur clique sur "Ajouter au panier", le produit est ajouté à `$_SESSION['panier']`.
3. Une page `panier.php` affichant le contenu du panier avec le total.
4. Une possibilité de vider le panier ou de supprimer un article.

## Contraintes

- Aucun squelette n'est fourni.
- Utilisez `$_SESSION` pour stocker le panier.
- Protégez contre le CSRF si vous ajoutez un formulaire.
- Affichez les prix formatés avec `number_format()`.

## Exemple de structure du panier en session

```php
$_SESSION['panier'] = [
    ['id' => 1, 'nom' => 'Livre A', 'prix' => 15.00, 'quantite' => 2],
    ['id' => 2, 'nom' => 'Livre B', 'prix' => 22.50, 'quantite' => 1],
];
```

## Livrable attendu

Un panier d'achat fonctionnel avec sessions.

Bonne chance !