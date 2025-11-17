#!/bin/bash

# Script de déploiement production

set -e

echo "🚀 Déploiement en production..."

# Variables
DOCKER_REGISTRY="yourusername"
IMAGE_BACKEND="ecommerce-backend"
IMAGE_FRONTEND="ecommerce-frontend"
VERSION=$(date +%Y%m%d-%H%M%S)

# 1. Builder les images Docker
echo "📦 Construction des images Docker..."
docker build -t $DOCKER_REGISTRY/$IMAGE_BACKEND:$VERSION ./apps/backend
docker build -t $DOCKER_REGISTRY/$IMAGE_FRONTEND:$VERSION ./apps/frontend

# 2. Tagger avec latest
echo "🏷️  Création des tags latest..."
docker tag $DOCKER_REGISTRY/$IMAGE_BACKEND:$VERSION $DOCKER_REGISTRY/$IMAGE_BACKEND:latest
docker tag $DOCKER_REGISTRY/$IMAGE_FRONTEND:$VERSION $DOCKER_REGISTRY/$IMAGE_FRONTEND:latest

# 3. Pusher les images
echo "📤 Upload des images au registre..."
docker push $DOCKER_REGISTRY/$IMAGE_BACKEND:$VERSION
docker push $DOCKER_REGISTRY/$IMAGE_BACKEND:latest
docker push $DOCKER_REGISTRY/$IMAGE_FRONTEND:$VERSION
docker push $DOCKER_REGISTRY/$IMAGE_FRONTEND:latest

# 4. Déployer sur le serveur
echo "🌐 Déploiement sur le serveur..."
ssh deploy@your-server-ip << EOF
  cd /opt/ecommerce
  
  # Mettre à jour le docker-compose
  sed -i 's|$DOCKER_REGISTRY/$IMAGE_BACKEND:.*|$DOCKER_REGISTRY/$IMAGE_BACKEND:$VERSION|g' docker-compose.prod.yml
  sed -i 's|$DOCKER_REGISTRY/$IMAGE_FRONTEND:.*|$DOCKER_REGISTRY/$IMAGE_FRONTEND:$VERSION|g' docker-compose.prod.yml
  
  # Redémarrer les services
  docker-compose -f docker-compose.prod.yml pull
  docker-compose -f docker-compose.prod.yml up -d
  
  # Vérifier la santé
  docker-compose -f docker-compose.prod.yml ps
  
  # Cleanup des images anciennes
  docker image prune -f
EOF

echo "✅ Déploiement terminé avec succès!"
echo "Version déployée: $VERSION"


