#!/bin/bash

# ============================================
# E-COMMERCE PLATFORM - SETUP WIZARD
# ============================================

echo "🛍️ === E-Commerce Platform Setup ==="
echo ""
echo "Développé par: CHETTAB Nazim (ESTIN)"
echo "Date: 17 Novembre 2024"
echo ""

# Vérifier les prérequis
echo "✓ Vérification des prérequis..."

if ! command -v docker &> /dev/null; then
    echo "❌ Docker n'est pas installé"
    echo "📖 Téléchargez Docker: https://www.docker.com/download"
    exit 1
fi

if ! command -v git &> /dev/null; then
    echo "❌ Git n'est pas installé"
    exit 1
fi

if ! command -v node &> /dev/null; then
    echo "⚠️ Node.js n'est pas installé (optionnel pour Docker)"
fi

echo "✅ Prérequis validés"
echo ""

# Créer les fichiers d'environnement
echo "📝 Création des fichiers d'environnement..."

if [ ! -f .env.local ]; then
    cp .env.example .env.local
    echo "✅ .env.local créé"
else
    echo "⚠️ .env.local existe déjà"
fi

if [ ! -f apps/backend/.env ]; then
    cp apps/backend/.env.example apps/backend/.env
    echo "✅ apps/backend/.env créé"
else
    echo "⚠️ apps/backend/.env existe déjà"
fi

if [ ! -f apps/frontend/.env.local ]; then
    cp apps/frontend/.env.example apps/frontend/.env.local
    echo "✅ apps/frontend/.env.local créé"
else
    echo "⚠️ apps/frontend/.env.local existe déjà"
fi

echo ""

# Information sur Stripe
echo "💳 === Configuration Stripe ==="
echo ""
echo "Pour configurer le paiement Stripe:"
echo "1. Créez un compte: https://stripe.com"
echo "2. Récupérez vos clés API"
echo "3. Mettez à jour .env.local avec:"
echo "   - STRIPE_SECRET_KEY=sk_test_..."
echo "   - NEXT_PUBLIC_STRIPE_PUBLISHABLE_KEY=pk_test_..."
echo "   - STRIPE_WEBHOOK_SECRET=whsec_..."
echo ""

# Démarrage
echo "🚀 === Démarrage de l'application ==="
echo ""
echo "Commande pour démarrer:"
echo "  docker-compose up -d"
echo ""
echo "Services disponibles:"
echo "  • Frontend: http://localhost:3000"
echo "  • API: http://localhost:3001"
echo "  • DB Admin: http://localhost:5050"
echo ""

# Données de test
echo "🧪 === Comptes de Test ==="
echo ""
echo "Admin:"
echo "  Email: admin@ecommerce.com"
echo "  Password: admin123"
echo ""
echo "Client:"
echo "  Email: client@ecommerce.com"
echo "  Password: user123"
echo ""

# Commandes utiles
echo "📚 === Commandes Utiles ==="
echo ""
echo "Développement:"
echo "  npm run dev:frontend     # Démarrer Next.js"
echo "  npm run dev:backend      # Démarrer Express"
echo "  npm run lint             # Vérifier le code"
echo "  npm run test             # Exécuter les tests"
echo ""
echo "Base de données:"
echo "  npx prisma migrate dev   # Créer migrations"
echo "  npx prisma db seed       # Remplir données test"
echo "  npx prisma studio        # UI pour la BD"
echo ""
echo "Docker:"
echo "  docker-compose up -d     # Démarrer tous les services"
echo "  docker-compose down      # Arrêter"
echo "  docker-compose logs -f   # Voir les logs"
echo ""

# Documentation
echo "📖 === Documentation ==="
echo ""
echo "Consultez les fichiers suivants:"
echo "  • README.md              - Vue d'ensemble complète"
echo "  • QUICKSTART.md          - Démarrage rapide"
echo "  • docs/INSTALLATION.md   - Guide d'installation détaillé"
echo "  • docs/ARCHITECTURE.md   - Architecture système"
echo "  • PROJECT_STATUS.md      - État du projet"
echo ""

# Support
echo "💬 === Support & Contact ==="
echo ""
echo "GitHub: https://github.com/chettab-nazim"
echo "Email: chettab.nazim@example.com"
echo "LinkedIn: https://linkedin.com/in/chettab-nazim"
echo ""

# Fin
echo "✨ === Configuration Terminée ==="
echo ""
echo "Prochaines étapes:"
echo "1. docker-compose up -d"
echo "2. Attendre 30 secondes"
echo "3. Ouvrir http://localhost:3000"
echo ""
echo "Bon développement! 🚀"
echo ""
