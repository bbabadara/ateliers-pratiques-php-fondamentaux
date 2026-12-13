# Quiz — Atelier 08 : Fichiers et upload

## Questions

**Q1.** Quelle fonction lit tout le contenu d'un fichier dans une chaîne ?
- [ ] `fopen()`
- [ ] `file_get_contents()`
- [ ] `fread()`
- [ ] `file_read()`

**Q2.** Quelle fonction déplace un fichier uploadé depuis son emplacement temporaire vers un dossier permanent ?
- [ ] `move_file()`
- [ ] `upload_file()`
- [ ] `move_uploaded_file()`
- [ ] `copy_file()`

**Q3.** Quel superglobal contient les informations sur les fichiers uploadés ?
- [ ] `$_POST`
- [ ] `$_GET`
- [ ] `$_FILES`
- [ ] `$_UPLOAD`

**Q4.** Quelle fonction vérifie le type MIME réel d'un fichier ?
- [ ] `pathinfo()`
- [ ] `finfo()`
- [ ] `mime_type()`
- [ ] `file_type()`

**Q5.** Pourquoi ne doit-on pas se fier uniquement à l'extension d'un fichier uploadé ?
- [ ] L'extension peut être facilement modifiée par l'utilisateur
- [ ] L'extension est toujours en majuscules
- [ ] L'extension n'est pas stockée dans `$_FILES`
- [ ] L'extension ralentit l'upload

---

## Corrigé

| Question | Réponse | Explication |
|----------|---------|-------------|
| Q1 | **b)** `file_get_contents()` | Lit tout le contenu d'un fichier dans une chaîne |
| Q2 | **c)** `move_uploaded_file()` | Déplace un fichier uploadé depuis son emplacement temporaire |
| Q3 | **c)** `$_FILES` | Contient les informations sur les fichiers uploadés (nom, type, taille, erreur, tmp_name) |
| Q4 | **b)** `finfo()` | Détermine le type MIME réel d'un fichier (plus fiable que l'extension) |
| Q5 | **a)** L'extension peut être facilement modifiée par l'utilisateur | Un fichier malveillant peut avoir une extension `.jpg` mais être un script PHP |

**Score :** 5/5 = Maîtrise des fichiers et upload