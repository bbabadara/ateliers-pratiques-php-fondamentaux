# Atelier 00 — Installation et premier script PHP

## Objectifs

À la fin de cet atelier, vous serez capable de :

1. Installer un environnement local avec PHP 8+ (XAMPP, WAMP ou Laragon) ;
2. Écrire un premier script PHP avec les balises `<?php ?>` ;
3. Afficher du texte à l'écran avec `echo` ou `print` ;
4. Comprendre comment le serveur web exécute PHP et renvoie du HTML au navigateur ;
5. Vérifier que PHP fonctionne avec `phpinfo()`.

---

## 1. Installer l'environnement

Vous avez besoin d'un serveur web avec PHP et (optionnellement) MySQL :

| Outil | Système | Lien |
|-------|---------|------|
| **XAMPP** | Windows, macOS, Linux | https://www.apachefriends.org |
| **WAMP** | Windows | https://www.wampserver.com |
| **Laragon** | Windows | https://laragon.org |

Installez l'un de ces outils et démarrez Apache (et MySQL si nécessaire).

---

## 2. Votre premier script PHP

Créez un fichier `bonjour.php` dans le dossier `htdocs` (ou la racine de votre serveur) :

```php
<?php
// C'est un commentaire en PHP
echo "Bonjour le monde !";
?>
```

Ou avec `print` :

```php
<?php
print "Bonjour le monde !";
?>
```

### Règles de base

- Le code PHP est délimité par `<?php` et `?>`.
- Chaque instruction se termine par un point-virgule `;`.
- `echo` et `print` affichent du texte dans le navigateur.
- Les commentaires sur une ligne commencent par `//` ou `#`.
- Les commentaires sur plusieurs lignes sont entre `/*` et `*/`.

---

## 3. Tester votre script

Placez le fichier `bonjour.php` dans le dossier `htdocs` de XAMPP (ou l'équivalent), puis ouvrez votre navigateur à l'adresse :

```
http://localhost/bonjour.php
```

Vous devriez voir s'afficher :

```
Bonjour le monde !
```

---

## 4. Vérifier l'installation de PHP

Créez un fichier `info.php` :

```php
<?php
phpinfo();
?>
```

Ouvrez `http://localhost/info.php`. Vous devriez voir une page détaillée avec la version de PHP, les extensions activées et la configuration.

> ⚠️ N'oubliez pas de supprimer ce fichier en production, car il révèle des informations sensibles sur votre serveur.

---

## 5. PHP en ligne de commande (optionnel)

PHP peut aussi s'exécuter sans serveur web, directement dans un terminal :

```bash
php bonjour.php
```

Cela affichera `Bonjour le monde !` dans le terminal. Nous reviendrons sur l'utilisation en console à l'atelier 04.

---

## 6. Exercices

### Exercice guidé

Voir le dossier `exercice-guide/`. Vous y trouverez un énoncé pas à pas pour créer votre première page PHP.

### Exercice libre

Voir le dossier `exercice-libre/`. Énoncé autonome pour pratiquer les bases de PHP.

---