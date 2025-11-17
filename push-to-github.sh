#!/bin/bash

# 🚀 Script Push GitHub - E-Commerce Platform
# Pousser le projet vers GitHub automatiquement

echo "╔═══════════════════════════════════════════════════════════╗"
echo "║        🚀 PUSH GITHUB - E-COMMERCE PLATFORM 🚀           ║"
echo "╚═══════════════════════════════════════════════════════════╝"
echo ""

# Couleurs
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m'

# Configuration
GITHUB_USER="NazimCHETTAB06"
REPO_NAME="e-commerce"
GITHUB_REPO="https://github.com/${GITHUB_USER}/${REPO_NAME}.git"

echo "📋 Configuration:"
echo "  User: $GITHUB_USER"
echo "  Repo: $REPO_NAME"
echo "  URL: $GITHUB_REPO"
echo ""

# Vérifier si dans le bon répertoire
if [ ! -f "README.md" ]; then
    echo -e "${RED}✗ Erreur: README.md not found${NC}"
    echo "  Êtes-vous dans le bon répertoire?"
    exit 1
fi

# Vérifier Git
if ! command -v git &> /dev/null; then
    echo -e "${RED}✗ Git n'est pas installé${NC}"
    exit 1
fi

echo -e "${GREEN}✓ Répertoire OK${NC}"
echo ""

# Vérifier statut Git
echo "🔍 Vérification statut Git..."
git_status=$(git status --porcelain)
if [ ! -z "$git_status" ]; then
    echo -e "${YELLOW}⚠ Fichiers modifiés détectés${NC}"
    echo "$git_status"
    echo ""
    read -p "Voulez-vous les ajouter et committer? (y/n): " -n 1 -r
    echo ""
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        git add .
        read -p "Message de commit: " commit_msg
        git commit -m "$commit_msg"
    fi
else
    echo -e "${GREEN}✓ Working tree clean${NC}"
fi

echo ""
echo "📤 Configuration du remote..."

# Vérifier si remote existe
if git remote get-url origin &> /dev/null; then
    echo -e "${YELLOW}ℹ Remote 'origin' existe déjà${NC}"
    current_url=$(git remote get-url origin)
    echo "  URL actuelle: $current_url"
    
    if [ "$current_url" != "$GITHUB_REPO" ]; then
        echo "  Mise à jour URL..."
        git remote set-url origin "$GITHUB_REPO"
    fi
else
    echo "Ajout du remote..."
    git remote add origin "$GITHUB_REPO"
fi

echo -e "${GREEN}✓ Remote configuré${NC}"
echo ""

# Vérifier branche
current_branch=$(git rev-parse --abbrev-ref HEAD)
echo "📌 Branche actuelle: $current_branch"

if [ "$current_branch" != "main" ] && [ "$current_branch" != "master" ]; then
    echo -e "${YELLOW}⚠ Branche non-standard détectée${NC}"
    read -p "Créer branche 'main'? (y/n): " -n 1 -r
    echo ""
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        git checkout -b main
    fi
fi

echo ""
echo "📊 Statut des commits:"
git log --oneline -5
echo ""

echo "🚀 Prêt à pousser vers GitHub"
echo "  URL: $GITHUB_REPO"
echo ""
read -p "Continuer? (y/n): " -n 1 -r
echo ""

if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo -e "${YELLOW}Annulé${NC}"
    exit 0
fi

echo ""
echo "📤 Push en cours..."
git push -u origin main

if [ $? -eq 0 ]; then
    echo ""
    echo -e "${GREEN}╔═══════════════════════════════════════════════════════════╗${NC}"
    echo -e "${GREEN}║           ✅ PUSH RÉUSSI! ✅                             ║${NC}"
    echo -e "${GREEN}╚═══════════════════════════════════════════════════════════╝${NC}"
    echo ""
    echo "📍 Votre repository: https://github.com/${GITHUB_USER}/${REPO_NAME}"
    echo ""
    echo "⏭️  Prochaines étapes:"
    echo "  1. Visiter votre repo GitHub"
    echo "  2. Vérifier les fichiers"
    echo "  3. Ajouter à votre portfolio"
    echo "  4. Configurer GitHub Pages (optionnel)"
    echo ""
else
    echo ""
    echo -e "${RED}✗ ERREUR lors du push${NC}"
    echo ""
    echo "Dépannage:"
    echo "  1. Vérifiez votre connexion Internet"
    echo "  2. Vérifiez votre authentification GitHub"
    echo "  3. Vérifiez les permissions du repository"
    echo "  4. Lisez: GITHUB_PUSH_FINAL.md"
    exit 1
fi

echo ""
echo "✨ Fait!"


