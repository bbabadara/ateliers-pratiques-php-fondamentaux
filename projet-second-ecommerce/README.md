# 🛒 Projet Second — Site e-commerce (PHP procédural + MVC)

Ce projet est une application complète de vente en ligne (e-commerce) pour un petit vendeur, indépendante du projet bibliothèque. Elle met en pratique la programmation procédurale PHP, les sessions, PDO, et l'architecture MVC "maison".

## Fonctionnalités attendues

| Domaine | Entités | Fonctionnalités |
|---------|---------|-----------------|
| **Produits** | Produit, Categorie, Stock | Gérer le catalogue, rechercher, filtrer par catégorie |
| **Panier** | Panier, Ligne panier | Ajouter, modifier la quantité, supprimer, vider |
| **Commandes** | Commande, Ligne commande | Passer commande, suivre le statut, historique |
| **Utilisateurs** | Utilisateur, Rôle (Client, Admin) | Connexion, inscription, gestion de compte |

## Rôles et permissions

| Rôle | Peut ajouter au panier | Peut passer commande | Peut gérer les produits | Peut voir toutes les commandes |
|------|-----------------------|---------------------|--------------------------|-------------------------------|
| Client | ✅ | ✅ | ❌ | ❌ (uniquement les siennes) |
| Admin | ✅ | ✅ | ✅ | ✅ |

## Règles métier

- Un produit ne peut pas être ajouté au panier si le stock est insuffisant.
- Une commande ne peut être validée que si le panier n'est pas vide.
- Le stock diminue lors de la validation d'une commande.
- Une commande annulée remet les produits en stock.

## Architecture attendue (procédurale + MVC)

```
ecommerce/
├── index.php              # Contrôleur frontal
├── config.php             # Connexion PDO
├── modeles/
│   ├── Produit.php
│   ├── Categorie.php
│   ├── Commande.php
│   └── Utilisateur.php
├── controleurs/
│   ├── ProduitControleur.php
│   ├── PanierControleur.php
│   ├── CommandeControleur.php
│   └── UtilisateurControleur.php
├── vues/
│   ├── layout/
│   ├── produits/
│   ├── panier/
│   ├── commandes/
│   └── utilisateurs/
└── public/
    └── style.css
```

## Exercices associés

Cet exercice peut être réalisé en parallèle des ateliers 00 à 12 du cours PHP Fondamentaux. Chaque atelier peut être appliqué à ce projet (panier en session, formulaires, PDO, sécurité, SPA, MVC).

---

*Ce projet est un exercice d'application indépendant. Il n'est pas lié au projet bibliothèque du cours principal.*