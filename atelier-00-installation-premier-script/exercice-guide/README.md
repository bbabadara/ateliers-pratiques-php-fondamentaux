# Exercice guidé — Ma première page PHP

## Énoncé

Créez une page PHP qui affiche vos informations personnelles.

## Ce que vous devez faire

1. Créez un fichier `index.php` dans un nouveau dossier sur votre serveur local.
2. Utilisez les balises `<?php ... ?>`.
3. Déclarez des variables pour :
   - Votre prénom
   - Votre nom
   - Votre âge
   - Une booléenne indiquant si vous êtes étudiant
4. Affichez ces informations avec `echo` et des f-strings PHP (concaténation avec `.` ou interpolation dans des doubles guillemets).
5. Affichez la date du jour avec la fonction `date()`.

## Squelette à compléter

```php
<?php
// TODO 1 : Déclarer une variable $prenom avec votre prénom

// TODO 2 : Déclarer une variable $nom avec votre nom

// TODO 3 : Déclarer une variable $age avec votre âge (entier)

// TODO 4 : Déclarer une variable $estEtudiant (true ou false)

// TODO 5 : Afficher "Bonjour [Prénom] [Nom] !" avec echo

// TODO 6 : Afficher "Vous avez [age] ans."

// TODO 7 : Afficher "Statut étudiant : oui" ou "non" selon la valeur de $estEtudiant

// TODO 8 : Afficher la date du jour avec la fonction date("d/m/Y")
?>
```

## Résultat attendu

```
Bonjour Jean Dupont !
Vous avez 25 ans.
Statut étudiant : oui
Date du jour : 13/12/2026
```

## Vérification

Ouvrez `http://localhost/votre-dossier/index.php` dans votre navigateur.

---