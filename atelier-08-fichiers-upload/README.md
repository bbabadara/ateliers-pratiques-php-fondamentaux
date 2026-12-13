# Atelier 08 — Fichiers et upload

## Objectifs

À la fin de cet atelier, vous serez capable de :

1. Lire et écrire un fichier texte avec `file_get_contents()`, `file_put_contents()`, `fopen()` et `fwrite()` ;
2. Vérifier qu'un fichier existe avec `file_exists()` ;
3. Gérer l'upload de fichiers avec `$_FILES` et `move_uploaded_file()` ;
4. Valider un fichier uploadé (type MIME avec `finfo`, taille, extension) ;
5. Comprendre les risques de sécurité liés à l'upload de fichiers.

---

## 1. Lire et écrire un fichier texte

### Avec `file_get_contents()` et `file_put_contents()` (méthode simple)

```php
<?php
// Lire tout le contenu d'un fichier
$contenu = file_get_contents('donnees.txt');
echo $contenu;

// Écrire dans un fichier (écrase le contenu existant)
file_put_contents('donnees.txt', "Nouveau contenu\n");
?>
```

### Avec `fopen()`, `fread()`, `fwrite()`, `fclose()` (méthode avancée)

```php
<?php
// Ouvrir un fichier en lecture
$fichier = fopen('donnees.txt', 'r');
if ($fichier) {
    while (!feof($fichier)) {
        $ligne = fgets($fichier);
        echo $ligne . "<br>";
    }
    fclose($fichier);
}

// Ouvrir un fichier en écriture
$fichier = fopen('log.txt', 'a'); // 'a' = ajouter à la fin
fwrite($fichier, "Nouvelle entrée : " . date('Y-m-d H:i:s') . "\n");
fclose($fichier);
?>
```

### Modes d'ouverture de `fopen()`

| Mode | Signification |
|------|---------------|
| `'r'` | Lecture seulement, pointeur au début |
| `'w'` | Écriture seulement, écrase le fichier, crée s'il n'existe pas |
| `'a'` | Écriture à la fin (ajout), crée s'il n'existe pas |
| `'r+'` | Lecture et écriture, pointeur au début |
| `'w+'` | Lecture et écriture, écrase le fichier |

---

## 2. Vérifier l'existence d'un fichier

```php
<?php
if (file_exists('donnees.txt')) {
    echo "Le fichier existe";
} else {
    echo "Le fichier n'existe pas";
}
?>
```

D'autres fonctions utiles : `is_file()`, `is_dir()`, `filesize()`, `filemtime()`.

---

## 3. Upload de fichiers avec `$_FILES`

Quand un formulaire utilise `enctype="multipart/form-data"` et `method="post"`, les fichiers uploadés sont disponibles dans le tableau superglobal `$_FILES`.

### Formulaire HTML

```html
<form method="post" action="upload.php" enctype="multipart/form-data">
    <label>Fichier : <input type="file" name="monfichier"></label>
    <button type="submit">Uploader</button>
</form>
```

### Traitement PHP

```php
<?php
if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_FILES['monfichier'])) {
    $fichier = $_FILES['monfichier'];
    
    // Vérifier qu'il n'y a pas eu d'erreur d'upload
    if ($fichier['error'] === UPLOAD_ERR_OK) {
        $nomOriginal = $fichier['name'];
        $nomTemporaire = $fichier['tmp_name'];
        $taille = $fichier['size'];
        
        // Déplacer le fichier vers un dossier permanent
        $dossierDestination = 'uploads/';
        $nouveauNom = $dossierDestination . basename($nomOriginal);
        
        if (move_uploaded_file($nomTemporaire, $nouveauNom)) {
            echo "Fichier uploadé avec succès : $nouveauNom";
        } else {
            echo "Erreur lors du déplacement du fichier";
        }
    } else {
        echo "Erreur d'upload : " . $fichier['error'];
    }
}
?>
```

---

## 4. Valider un fichier uploadé (sécurité)

L'upload de fichiers est risqué. Il faut toujours valider :

```php
<?php
$fichier = $_FILES['monfichier'];
$nomOriginal = $fichier['name'];
$nomTemporaire = $fichier['tmp_name'];
$taille = $fichier['size'];

// 1. Vérifier l'extension
$extension = strtolower(pathinfo($nomOriginal, PATHINFO_EXTENSION));
$extensionsAutorisees = ['jpg', 'jpeg', 'png', 'gif', 'pdf', 'txt'];
if (!in_array($extension, $extensionsAutorisees)) {
    die("Extension non autorisée");
}

// 2. Vérifier la taille (max 2 Mo)
$tailleMax = 2 * 1024 * 1024;
if ($taille > $tailleMax) {
    die("Fichier trop volumineux");
}

// 3. Vérifier le type MIME réel avec finfo (plus fiable que l'extension)
$finfo = new finfo(FILEINFO_MIME_TYPE);
$mimeType = $finfo->file($nomTemporaire);
$mimesAutorises = ['image/jpeg', 'image/png', 'image/gif', 'application/pdf', 'text/plain'];
if (!in_array($mimeType, $mimesAutorises)) {
    die("Type MIME non autorisé");
}

// 4. Générer un nom unique pour éviter les écrasements et les failles
$nouveauNom = uniqid() . '.' . $extension;
$dossierDestination = 'uploads/' . $nouveauNom;

if (move_uploaded_file($nomTemporaire, $dossierDestination)) {
    echo "Fichier uploadé et sécurisé : $nouveauNom";
}
?>
```

---

## 5. Dossier d'upload

Le dossier de destination doit exister et être accessible en écriture par le serveur web. Créez le dossier `uploads/` à la racine de votre projet et assurez-vous qu'il a les permissions d'écriture.

---

## 6. Exercices

### Exercice guidé

Voir le dossier `exercice-guide/`. Créer un système d'upload d'images avec validation (extension, type MIME, taille).

### Exercice libre

Voir le dossier `exercice-libre/`. Créer un système de notes personnelles stockées dans des fichiers texte (création, lecture, suppression).

---