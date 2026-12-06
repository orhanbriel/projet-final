# Portfolio personnel — VEGBA Briel

Site personnel de VEGBA Briel, étudiant en Bachelor Intelligence Artificielle. Il présente son parcours, ses compétences, ses projets et un moyen de contact. Le site est réalisé en HTML et CSS sans framework par VEGBA Briel et VODOUNOU Orhan.

## Structure

```text
projet-final/
├── Dockerfile
├── .dockerignore
├── README.md
├── scripts/
│   ├── deploy.sh
│   └── stats.sh
└── site/
    ├── index.html
    └── style.css
```

## Installation sur le serveur

Prérequis : Ubuntu, Git et Docker démarré. Remplacez `<URL_DU_DEPOT>` et `<nom-equipe>` par les valeurs de votre projet.

```bash
mkdir -p ~/serveur
cd ~/serveur
git clone <URL_DU_DEPOT> projet-final
cd projet-final
ls -l scripts/
```

Les deux scripts doivent déjà avoir le droit d’exécution après le clonage.

Ajoutez le domaine local dans `/etc/hosts` :

```text
127.0.0.1 <nom-equipe>.test
```

Puis déployez et vérifiez le site :

```bash
./scripts/deploy.sh
curl http://<nom-equipe>.test:8081
```

`deploy.sh` récupère les dernières modifications, reconstruit l’image Docker, remplace le conteneur `site` et vérifie que le site répond.

## Statistiques

Après avoir visité le site, lancez :

```bash
./scripts/stats.sh
```

`stats.sh` affiche le nombre de requêtes, les erreurs 404, l’adresse IP la plus active et la page la plus demandée.

## Captures à ajouter

- Résultat de `./scripts/deploy.sh`.
- Résultat de `./scripts/stats.sh`.
- Résultat de `curl http://<nom-equipe>.test:8081`.

## Auteurs et contributions

- **VEGBA Briel** — Bachelor Intelligence Artificielle — <décrire sa contribution>.
- **VODOUNOU Orhan** — <formation> — <décrire sa contribution>.
