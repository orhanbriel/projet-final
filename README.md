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
Prerequis : Ubuntu, Git et Docker demarre.
```bash
mkdir -p ~/serveur
cd ~/serveur
git clone https://github.com/orhanbriel/projet-final.git projet-final
cd projet-final
ls -la scripts/
```

Les deux scripts doivent déjà avoir le droit d’exécution après le clonage.

Ajoutez le domaine local dans `/etc/hosts` :

```text
127.0.0.1 projet-final.test
```

Puis déployez et vérifiez le site :

```bash
./scripts/deploy.sh
curl http://projet-final.test:8081
```

`deploy.sh` récupère les dernières modifications, reconstruit l’image Docker, remplace le conteneur `site` et vérifie que le site répond.

## Statistiques

Après avoir visité le site, lancez :

```bash
./scripts/stats.sh
```

`stats.sh` affiche le nombre de requêtes, les erreurs 404, l’adresse IP la plus active et la page la plus demandée.

## Résultats attendus

- `./scripts/deploy.sh` : reconstruit l'image, relance le conteneur et confirme que le site répond.
- `./scripts/stats.sh` : affiche le nombre de requêtes, les erreurs 404, l'IP la plus active et la page la plus demandée.
- `curl http://projet-final.test:8081` : renvoie le code HTML de la page d'accueil.

## Auteurs et contributions

- **VEGBA Briel** — Bachelor IA — Creation du site,ecriture du dockerfile,ecriture du script de deploiement.
- **VODOUNOU Orhan** — Bachelor IA — ecriture du script des statistiques,redaction du read me.
