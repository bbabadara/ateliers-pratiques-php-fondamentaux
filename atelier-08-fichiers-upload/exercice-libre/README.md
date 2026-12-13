# Exercice libre — Notes personnelles en fichiers texte

## Énoncé

Concevez, sans squelette fourni, un système de notes personnelles stockées dans des fichiers texte.

## Fonctionnalités attendues

1. Créer une note : formulaire avec titre et contenu, stocké dans un fichier texte dans un dossier `notes/`.
2. Lister toutes les notes : afficher les titres des fichiers présents dans `notes/`.
3. Lire une note : cliquer sur un titre pour afficher le contenu complet.
4. Supprimer une note : bouton pour supprimer le fichier correspondant.

## Contraintes

- Aucun squelette n'est fourni.
- Utilisez `file_put_contents()`, `file_get_contents()`, `file_exists()`, `unlink()`.
- Stockez chaque note dans un fichier séparé nommé avec l'ID ou un slug du titre.
- Protégez contre le XSS avec `htmlspecialchars()` pour l'affichage.
- Validez que le titre et le contenu ne sont pas vides.

## Exemple de structure

```
notes/
    note_20261213_001.txt
    note_20261213_002.txt
```

## Livrable attendu

Un système de notes fonctionnel avec création, lecture, listage et suppression.

Bonne chance !