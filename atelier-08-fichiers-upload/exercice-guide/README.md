# Exercice guidé — Upload d'images avec validation

## Énoncé

Créez une page permettant d'uploader des images avec validation de sécurité.

## Ce que vous devez faire

1. Créez un dossier `uploads/` à la racine de votre projet.
2. Créez un formulaire HTML avec un champ `<input type="file">` et `enctype="multipart/form-data"`.
3. Dans le script de traitement :
   - Vérifiez que l'upload n'a pas eu d'erreur (`$_FILES['fichier']['error'] === UPLOAD_ERR_OK`)
   - Vérifiez l'extension (jpg, jpeg, png, gif)
   - Vérifiez le type MIME avec `finfo`
   - Vérifiez la taille (max 2 Mo)
   - Générez un nom unique avec `uniqid()`
   - Déplacez le fichier avec `move_uploaded_file()`
4. Affichez un message de succès ou d'erreur approprié.

## Squelette à compléter

```php
<?php
$message = '';
$typeMessage = ''; // 'success' ou 'error'

if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_FILES['monfichier'])) {
    $fichier = $_FILES['monfichier'];
    
    // TODO 1 : Vérifier qu'il n'y a pas eu d'erreur d'upload
    
    // TODO 2 : Vérifier l'extension (jpg, jpeg, png, gif)
    
    // TODO 3 : Vérifier le type MIME avec finfo
    
    // TODO 4 : Vérifier la taille (max 2 Mo)
    
    // TODO 5 : Générer un nom unique avec uniqid()
    
    // TODO 6 : Déplacer le fichier avec move_uploaded_file()
    
    // TODO 7 : Définir $message et $typeMessage selon le résultat
}
?>

<form method="post" enctype="multipart/form-data">
    <label>Image : <input type="file" name="monfichier"></label>
    <button type="submit">Uploader</button>
</form>

<?php if ($message) : ?>
    <p style="color: <?= $typeMessage === 'success' ? 'green' : 'red' ?>"><?= htmlspecialchars($message) ?></p>
<?php endif; ?>
```

## Livrable attendu

Un formulaire d'upload sécurisé qui valide l'extension, le type MIME et la taille, et stocke le fichier avec un nom unique dans `uploads/`.

---