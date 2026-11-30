# Entomology

Par Émile Sirois

### Introduction

Entomolgy est un jeux de relaxation, ou un _chill game_, dans lequel vous incarnez une personne désirant remplir son almanach d'insectes. Vous pourrez explorer la nature envirronante à la recherche des différentes espèces d'insectes se trouvant dans l'Almanach. La boucle de jeux est simple : explorez, capturez, documentez. Entomology se veut être une expérience relaxante sans pression, timer ou ennemis.

### Concepts utilisés

#### Capture

Un des objectifs d'Entomology est la capture des insectes pour les ajouter à votre collection. Le système de capture utilise deux systèmes : les biomes et le RNG. Les nodes de capture (voire plus bas) ont toutes un biome leur étant associé selon la région dans laquelle elles se trouvent. Le biome détermine le pool d'insectes disponible sur cette node de capture avec une génération de nombres alléatoires. 

![alt text](<images/Capture d’écran 2026-11-30 153747.png>)

#### Inventaire

Entomology est doté d'un système d'inventaire simple utilisant les Ressources. Les items de l'inventaire sont ajoutés à un tableau dans ue ressource, la rendant accessible globalement. Le UI du livre prend ensuite le contenu de l'inventaire et génère un rendu visuel du contenu.

![alt text](<images/Capture d’écran 2026-11-30 144745.png>)

---

#### Spawns randomisés

Les nodes de captures sont dispersées alléatoirement dans le monde à partir du groupe de scenes Trees. Ces arbres sont instanciés dans un TilemapLayer en Scene collections et le script respectif à chaque arbre les ajoute au groupe Trees. Le manager de cpature récupère ensuite ces arbres et détermine alléatoirement si ces arbres sont aptes à la capture (une chance sur 4).

![alt text](<images/Capture d’écran 2026-11-30 164620.png>)

#### Almanach

L'almanach est un système crucial d'Entomology. En effet, c'est le rendu visuel de la rogression du joueur dans l'objectif principal du jeux : documenter touts les insectes. Au départ, l'almanach est «vide», les insectes sont grisés à l'aide d'un shader et sont marqués comme non découverts. 

![alt text](<images/Capture d’écran 2026-11-30 164948.png>)

À la suite de la documentation (voir plus bas), la page correspondante à l'insecte est marquée comme découverte, le nombre de capture est indiqué et l'image de l'insecte est coloré. Ces changements sont possibles grâce aux ressources d'insectes utilisées pour bâtir les pages de l'almanach, ainsi qu'au manager d'events global permettant la communiquation globale entre les scripts.

![alt text](<images/Capture d’écran 2026-11-30 165046.png>)

#### Documentation

L'étape finale du cycle de gameplay d'Entomology est la documentation, c'est à dire l'enregistrement de vos trouvailles dans l'almanach. Afin de vider votre inventaire et d'ajouter ces insectes à votre almanach, vous devrez interragir avec la station de recherche se trouvant dans la maison.

![alt text](<images/Capture d’écran 2026-11-30 165035.png>)

Cette interraction met à jour les ressources néscéssaires. update l'UI de l'inventaire et de l'Almanach et démontre votre progrès vers votre objectif.

---

Sources : 

https://admurin.itch.io/admurins-insects/download/eyJleHBpcmVzIjoxNzk0NDAyMDY0LCJpZCI6OTIwNTI4fQ%3D%3D.amBQcu83UVkUh0Hh%2BFrKv6MjtAc%3D 
https://crusenho.itch.io/complete-ui-book-styles-pack/download/eyJpZCI6Mjk0OTI3NSwiZXhwaXJlcyI6MTc5NDUxOTE0OH0%3D.8X1TsnhoKMizPZ7RwTS8wMhu7Yw%3D
