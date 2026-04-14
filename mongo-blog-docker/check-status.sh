#!/bin/bash

CONTAINER_NAME="mongo-blog-container"

echo "Vérification du conteneur..."

# Vérifie que le conteneur tourne
if ! docker ps --format '{{.Names}}' | grep -q "$CONTAINER_NAME"; then
  echo "ERREUR : le conteneur n'est pas en cours d'exécution."
  exit 1
fi

echo "Conteneur en cours d'exécution."

# Vérifie Mongo
DB_CHECK=$(docker exec $CONTAINER_NAME mongosh \
  -u admin -p admin123 \
  --authenticationDatabase admin \
  --quiet \
  --eval "db.getSiblingDB('blog_db').posts.countDocuments()")

if [ $? -ne 0 ]; then
  echo "ERREUR : impossible d'accéder à la base."
  exit 1
fi

echo "MongoDB OK - Nombre de posts : $DB_CHECK"

# Vérifie le process Mongo
PROCESS=$(docker exec $CONTAINER_NAME ps aux | grep mongod | grep -v grep)

if [ -z "$PROCESS" ]; then
  echo "ERREUR : processus mongod introuvable."
  exit 1
fi

echo "Process Mongo détecté :"
echo "$PROCESS"

echo "SUCCÈS : tout est conforme."