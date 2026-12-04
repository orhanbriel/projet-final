


cd "$(dirname "$0")/.." || { echo "Échec : impossible d'accéder au dépôt"; exit 1; }


git pull || { echo "Échec : impossible de récupérer les modifications"; exit 1; }


docker build -t projet-final . || { echo "Échec : construction de l'image Docker"; exit 1; }


docker rm -f site 2>/dev/null || true


docker run -d --name site -p 8081:80 projet-final || { echo "Échec : lancement du conteneur"; exit 1; }

curl -f http://localhost:8081 > /dev/null || { echo "Échec : le site ne répond pas"; exit 1; }


echo "Déploiement réussi"
