# Atelier 04 — PHP en console (CLI)

## Objectifs

À la fin de cet atelier, vous serez capable de :

1. Exécuter un script PHP sans serveur web, directement dans un terminal ;
2. Utiliser la commande `php -f` ou `php nom_fichier.php` ;
3. Récupérer les arguments passés en ligne de commande avec `$argv` et `$argc` ;
4. Lire une saisie utilisateur en console avec `readline()` ou `fgets(STDIN)` ;
5. Comprendre la différence entre exécution web et exécution console.

---

## 1. Exécuter PHP en console

Contrairement à l'exécution sur un serveur web (Apache/Nginx), PHP peut s'exécuter directement en ligne de commande :

```bash
php mon_script.php
```

Aucun serveur web n'est nécessaire. PHP utilise alors l'interpréteur CLI (Command Line Interface).

---

## 2. Arguments de la ligne de commande

Quand vous exécutez un script PHP, vous pouvez passer des arguments :

```bash
php script.php Alice 25
```

Dans le script, ces arguments sont disponibles dans deux variables spéciales :

| Variable | Rôle | Exemple |
|----------|------|---------|
| `$argc` | Nombre d'arguments (incluant le nom du script) | `3` |
| `$argv` | Tableau des arguments | `['script.php', 'Alice', '25']` |

```php
<?php
echo "Nombre d'arguments : $argc<br>";
echo "Nom du script : $argv[0]<br>";
echo "Premier argument : $argv[1]<br>";
?>
```

> En CLI, `echo` affiche dans le terminal. Les balises HTML comme `<br>` s'affichent telles quelles (sans interprétation), utilisez `PHP_EOL` pour un saut de ligne.

---

## 3. Lire une saisie utilisateur en console

### Avec `readline()` (recommandé)

```php
<?php
$nom = readline("Entrez votre nom : ");
echo "Bonjour $nom !\n";
?>
```

> `readline()` peut nécessiter l'extension `php-readline` sur certaines installations.

### Avec `fgets(STDIN)` (alternative universelle)

```php
<?php
echo "Entrez votre nom : ";
$nom = trim(fgets(STDIN));
echo "Bonjour $nom !\n";
?>
```

---

## 4. Exemple complet : calculatrice en console

```php
<?php
// calculatrice.php
if ($argc < 4) {
    echo "Usage : php calculatrice.php <nombre1> <operateur> <nombre2>\n";
    echo "Exemple : php calculatrice.php 10 + 5\n";
    exit;
}

$a = (float) $argv[1];
$operateur = $argv[2];
$b = (float) $argv[3];

switch ($operateur) {
    case '+':
        $resultat = $a + $b;
        break;
    case '-':
        $resultat = $a - $b;
        break;
    case '*':
        $resultat = $a * $b;
        break;
    case '/':
        if ($b == 0) {
            echo "Erreur : division par zéro\n";
            exit;
        }
        $resultat = $a / $b;
        break;
    default:
        echo "Opérateur inconnu : $operateur\n";
        exit;
}

echo "$a $operateur $b = $resultat\n";
?>
```

Exécution :

```bash
php calculatrice.php 10 + 5
# Affiche : 10 + 5 = 15
```

---

## 5. Différence web vs console

| Aspect | Sur le web (Apache) | En console (CLI) |
|--------|---------------------|------------------|
| Affichage | HTML dans le navigateur | Texte dans le terminal |
| Sauts de ligne | `<br>` | `\n` ou `PHP_EOL` |
| Entrée utilisateur | `$_POST`, `$_GET` | `readline()`, `fgets(STDIN)` |
| Arguments | Paramètres d'URL | `$argv`, `$argc` |
| Temps d'exécution | Limité (souvent 30s) | Illimité |

---

## 6. Exercices

### Exercice guidé

Voir le dossier `exercice-guide/`. Créer une calculatrice en console avec `$argv` et `readline()`.

### Exercice libre

Voir le dossier `exercice-libre/`. Créer un programme de conversion d'unités en console.

---