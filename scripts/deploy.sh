

cd "$(dirname "$0")/.." || exit 1


git pull || { echo "Erreur lors du git pull"; exit 1; }


docker build -t projet-final . || { echo "Erreur lors de la construction Docker"; exit 1; }


docker rm -f site 2>/dev/null


docker run -d --name site -p 8081:80 projet-final || { echo "Erreur lors du lancement du conteneur"; exit 1; }

curl -f http://localhost:8081 > /dev/null || { echo "Erreur : le site ne répond pas"; exit 1; }

echo "Déploiement réussi"
