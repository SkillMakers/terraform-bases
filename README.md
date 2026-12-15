# Terraform : tutoriel pour débutant

Code de la vidéo ItSkillsMaker « Terraform : tutoriel en français pour débutant ».
Vidéo : https://youtu.be/GR_7u0jzWFY

Une base PostgreSQL 17 dans Docker, créée par Terraform, sur ton ordinateur. Pas de compte AWS, donc pas de facture.
Trois ressources : l'image, un volume pour les données, et le conteneur.

| Fichier | Contenu |
|---|---|
| `main.tf` | Le provider Docker et les trois ressources |
| `variables.tf` | Le port et le mot de passe (`sensitive`) |
| `outputs.tf` | L'adresse de la base, affichée à la fin |
| `terraform.tfvars.example` | Les valeurs : à copier en `terraform.tfvars` (qui ne va pas dans Git) |
| `tf.sh` | Lance Terraform 1.17.3 dans Docker, sans rien installer (Git Bash ou Linux) |
| `preuves/` | Les vraies sorties de la vidéo, scène par scène |
| `solution/` | La réponse à l'exercice : ne l'ouvre pas avant d'avoir essayé |

## Lancer la démo

Il faut Docker. Terraform installé, ou `tf.sh` à sa place.

```sh
cp terraform.tfvars.example terraform.tfvars
terraform init
terraform plan      # 3 to add
terraform apply     # tape yes
terraform plan      # No changes
terraform destroy   # tout supprimer à la fin
```

Avec `tf.sh` : `./tf.sh init`, `./tf.sh plan`, `./tf.sh apply`…

## Les scènes de la vidéo

| Preuve | Scène |
|---|---|
| `init.txt`, `01` à `03` | init, plan (3 to add), apply, puis « No changes » |
| `04` | La table avec trois clients |
| `05` | `restart` changé : la vague `~`, 1 to change |
| `06`, `07` | Port changé : `-/+` sur le conteneur, et les données sont toujours là |
| `09` à `11` | L'accident : volume renommé, `-/+` sur le volume, la table a disparu |
| `08` | `prevent_destroy` : Terraform refuse le plan |
| `12` | Dérive : conteneur supprimé à la main, Terraform propose de le recréer |
| `13` | L'exercice |
| `14` | `terraform destroy` |

## Exercice

Ajoute une deuxième base de données, avec son propre volume et un autre port. Lance un plan : combien de ressources
veut-il créer ? Donne ta réponse en commentaire sous la vidéo.

## À retenir

- Lis la dernière ligne du plan avant de taper `yes`. Un « to destroy » différent de zéro : tu t'arrêtes.
- `-/+` sur une ressource qui contient des données = données perdues.
- `sensitive` cache le mot de passe à l'écran, mais il est en clair dans le state : le state ne va jamais dans Git.
