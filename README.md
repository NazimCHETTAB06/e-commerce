# 🛍️ Plateforme E-Commerce Complète

> **Plateforme e-commerce full-stack professionnelle avec système de paiement, gestion d'inventaire et dashboard administrateur**

**Développée par:** CHETTAB Nazim - Étudiant ESTIN

## 📋 Table des matières

- [Vue d'ensemble](#vue-densemble)
- [Stack Technique](#stack-technique)
- [Fonctionnalités](#fonctionnalités)
- [Installation](#installation)
- [Configuration](#configuration)
- [Utilisation](#utilisation)
- [Architecture](#architecture)
- [Déploiement](#déploiement)
- [Tests](#tests)
- [Documentation API](#documentation-api)
- [Contribution](#contribution)
- [Licence](#licence)

## 🎯 Vue d'ensemble

Cette plateforme e-commerce est un projet portfolio complet démontrant les meilleures pratiques en développement full-stack. Elle intègre :

- ✅ Interface client moderne et responsive
- ✅ Système de panier et checkout
- ✅ Paiements sécurisés via Stripe
- ✅ Dashboard administrateur avancé
- ✅ Gestion complète des produits et inventaire
- ✅ Système de recherche intelligent
- ✅ Prédiction de stocks avec IA
- ✅ Architecture TypeScript 100%
- ✅ Tests unitaires et d'intégration
- ✅ CI/CD automatisé
- ✅ Dockerisation complète

## 🛠️ Stack Technique

### Frontend
- **Next.js 14** - Framework React avec SSR/SSG
- **TypeScript** - Typage statique
- **Tailwind CSS** - Styling utilitaire
- **Zustand** - Gestion d'état
- **Axios** - HTTP client
- **NextAuth.js** - Authentification
- **Stripe.js** - Paiements
- **Chart.js** - Visualisations
- **Jest** - Tests unitaires

### Backend
- **Node.js & Express** - Serveur HTTP
- **TypeScript** - Typage statique
- **Prisma ORM** - Gestion BD
- **PostgreSQL** - Base de données
- **Stripe API** - Paiements
- **JWT** - Authentification
- **Zod** - Validation de données
- **Jest** - Tests

### ML/Prédiction
- **Python 3.11** - Prédiction de stocks
- **Numpy/Pandas** - Analyse de données

### DevOps
- **Docker & Docker Compose** - Containerisation
- **GitHub Actions** - CI/CD
- **Vercel** - Déploiement frontend
- **PostgreSQL Docker** - BD

## ✨ Fonctionnalités

### Pour les Clients
- 🔍 Recherche intelligente avec filtres avancés
- 🛒 Panier persistant
- 💳 Checkout sécurisé avec Stripe
- 👤 Authentification et profil utilisateur
- 📦 Historique des commandes
- ⭐ Avis et commentaires
- 📱 Interface mobile-first responsive
- 🔐 Connexion sécurisée

### Pour les Administrateurs
- 📊 Dashboard avec statistiques
- 📈 Graphiques de ventes
- 🛍️ Gestion complète des produits
- 📦 Gestion de l'inventaire
- 🤖 Prédiction de stocks automatique
- 👥 Gestion des utilisateurs
- 📋 Gestion des commandes
- 🔔 Alertes de stock bas

## 🚀 Installation

### Prérequis

- **Node.js** >= 18.0.0
- **npm** >= 9.0.0
- **Docker & Docker Compose**
- **PostgreSQL** >= 14 (optionnel si utilisation de Docker)
- **Git**

### Étapes d'installation

1. **Cloner le repository**
```bash
git clone https://github.com/NazimCHETTAB06/ecommerce-platform.git
cd ecommerce-platform
```

2. **Copier les fichiers d'environnement**
```bash
cp .env.example .env.local
cp apps/backend/.env.example apps/backend/.env
cp apps/frontend/.env.example apps/frontend/.env.local
```

3. **Installer les dépendances (pour développement local)**
```bash
npm install --workspaces
```

4. **Initialiser la base de données**
```bash
cd apps/backend
npx prisma generate
npx prisma migrate dev
npx prisma db seed
cd ../..
```

## ⚙️ Configuration

### Variables d'environnement

#### `.env.local` (Racine)
```env
# Database
POSTGRES_USER=ecommerce
POSTGRES_PASSWORD=changeme123
POSTGRES_DB=ecommerce_db
DATABASE_URL=postgresql://ecommerce:changeme123@localhost:5432/ecommerce_db

# Authentication
JWT_SECRET=your-super-secret-jwt-key
NEXTAUTH_SECRET=your-super-secret-nextauth-key
NEXTAUTH_URL=http://localhost:3000

# Stripe
STRIPE_SECRET_KEY=sk_test_your_key
NEXT_PUBLIC_STRIPE_PUBLISHABLE_KEY=pk_test_your_key
STRIPE_WEBHOOK_SECRET=whsec_your_webhook_secret

# API URLs
NEXT_PUBLIC_API_URL=http://localhost:3001
API_PORT=3001
FRONTEND_URL=http://localhost:3000
```

### Configuration Stripe

1. Créer un compte [Stripe](https://stripe.com)
2. Récupérer les clés d'API
3. Ajouter les clés dans les variables d'environnement
4. Configurer les webhooks: `http://localhost:3001/api/webhooks/stripe`

## 📦 Utilisation

### Développement avec Docker (Recommandé)

```bash
# Démarrer tous les services
docker-compose up -d

# Logs en temps réel
docker-compose logs -f

# Arrêter les services
docker-compose down

# Supprimer les volumes
docker-compose down -v
```

**Services disponibles:**
- Frontend: http://localhost:3000
- Backend API: http://localhost:3001
- PgAdmin: http://localhost:5050 (admin@example.com / admin)
- PostgreSQL: localhost:5432

### Développement local

**Terminal 1 - Backend:**
```bash
cd apps/backend
npm run dev
```

**Terminal 2 - Frontend:**
```bash
cd apps/frontend
npm run dev
```

**URL:**
- Frontend: http://localhost:3000
- Backend API: http://localhost:3001

### Commandes utiles

```bash
# Base de données
npm run prisma:generate    # Générer le client Prisma
npm run prisma:migrate     # Créer et exécuter les migrations
npm run prisma:seed        # Remplir la BD avec des données
npm run db:reset           # Réinitialiser la BD complètement

# Tests
npm run test               # Exécuter les tests
npm run test:watch         # Mode watch

# Linting
npm run lint               # Vérifier le code
npm run type-check         # Vérifier les types

# Build
npm run build:backend      # Builder le backend
npm run build:frontend     # Builder le frontend
```

## 🏗️ Architecture

### Structure du projet

```
ecommerce-platform/
├── apps/
│   ├── frontend/              # Application Next.js
│   │   ├── src/
│   │   │   ├── app/          # Pages et layouts
│   │   │   ├── components/   # Composants React
│   │   │   ├── lib/          # Utilitaires et API
│   │   │   ├── stores/       # Gestion d'état Zustand
│   │   │   └── hooks/        # Custom hooks
│   │   ├── public/           # Assets statiques
│   │   └── package.json
│   │
│   ├── backend/               # API Express
│   │   ├── src/
│   │   │   ├── index.ts      # Point d'entrée
│   │   │   ├── controllers/  # Contrôleurs
│   │   │   ├── services/     # Logique métier
│   │   │   ├── repositories/ # Accès aux données
│   │   │   ├── middleware/   # Middlewares
│   │   │   ├── routes/       # Routes
│   │   │   ├── schemas/      # Validation Zod
│   │   │   ├── types/        # Types TypeScript
│   │   │   └── utils/        # Utilitaires
│   │   ├── prisma/
│   │   │   ├── schema.prisma # Schéma de base de données
│   │   │   └── seed.ts       # Données initiales
│   │   └── package.json
│   │
│   └── ml/                    # Module de prédiction Python
│       ├── stock_predictor.py # Prédiction de stocks
│       └── test_stock_predictor.py
│
├── docs/                      # Documentation
├── .github/
│   └── workflows/
│       └── ci-cd.yml          # Pipeline CI/CD
├── docker-compose.yml         # Configuration Docker
├── .env.example               # Variables d'environnement
└── README.md

```

### Architecture REST API

```
GET    /api/health                    # État du serveur

# Authentication
POST   /api/auth/register             # Inscription
POST   /api/auth/login                # Connexion
GET    /api/auth/profile              # Profil utilisateur

# Products
GET    /api/products                  # Lister tous les produits
GET    /api/products/:id              # Détail d'un produit
GET    /api/products/slug/:slug       # Produit par slug
GET    /api/products/categories       # Lister les catégories
GET    /api/products/search?q=...     # Recherche produits

# Admin Products
POST   /api/products                  # Créer un produit (admin)
PATCH  /api/products/:id              # Modifier un produit (admin)
DELETE /api/products/:id              # Supprimer un produit (admin)

# Orders
POST   /api/orders                    # Créer une commande
GET    /api/orders                    # Lister les commandes
GET    /api/orders/:id                # Détail d'une commande

# Payments
POST   /api/payments/intent           # Créer un PaymentIntent Stripe
POST   /api/webhooks/stripe           # Webhook Stripe
```

## 🚀 Déploiement

### Vercel (Frontend)

1. **Connecter le repository:**
   - Aller sur [Vercel.com](https://vercel.com)
   - Importer le projet
   - Sélectionner `apps/frontend` comme root directory

2. **Variables d'environnement:**
```
NEXT_PUBLIC_API_URL=https://api.yourdomain.com
NEXT_PUBLIC_STRIPE_PUBLISHABLE_KEY=pk_live_...
NEXTAUTH_SECRET=your-secret
NEXTAUTH_URL=https://yourdomain.com
```

3. **Deploy:** Vercel déploie automatiquement à chaque push sur `main`

### Backend (Render/Railway/Heroku)

1. **Préparer l'image Docker:**
```bash
docker build -t ecommerce-backend:latest ./apps/backend
docker push your-registry/ecommerce-backend:latest
```

2. **Configurer le service:**
   - Créer un service PostgreSQL
   - Définir les variables d'environnement
   - Configurer les webhooks Stripe

3. **Déployer:**
   - Via Docker Compose en production
   - Via Kubernetes (optionnel)

### Docker (Production)

```bash
# Builder et pousser les images
docker build -t yourusername/ecommerce-backend:latest ./apps/backend
docker build -t yourusername/ecommerce-frontend:latest ./apps/frontend

docker push yourusername/ecommerce-backend:latest
docker push yourusername/ecommerce-frontend:latest

# Sur le serveur production
docker-compose -f docker-compose.prod.yml up -d
```

## 🧪 Tests

### Exécuter les tests

```bash
# Tous les tests
npm run test

# Mode watch
npm run test:watch

# Avec couverture
npm run test -- --coverage

# Tests Python
cd apps/ml
python -m pytest test_stock_predictor.py -v
```

### Structure des tests

- **Backend:** `apps/backend/src/__tests__/`
- **Frontend:** `apps/frontend/src/__tests__/`
- **Python:** `apps/ml/test_*.py`

## 📚 Documentation API

### Authentification

**POST** `/api/auth/register`
```json
{
  "email": "user@example.com",
  "password": "secure123",
  "firstName": "Jean",
  "lastName": "Dupont"
}
```

**Response:** `201 Created`
```json
{
  "success": true,
  "data": {
    "user": {
      "id": "cuid123",
      "email": "user@example.com",
      "firstName": "Jean",
      "lastName": "Dupont",
      "role": "CLIENT"
    },
    "token": "eyJhbGciOiJIUzI1NiIs..."
  }
}
```

---

**POST** `/api/auth/login`
```json
{
  "email": "user@example.com",
  "password": "secure123"
}
```

**Response:** `200 OK` (même format que register)

### Produits

**GET** `/api/products?page=1&limit=10&search=laptop&categoryId=cuid123`

**Response:** `200 OK`
```json
{
  "success": true,
  "data": {
    "products": [
      {
        "id": "cuid123",
        "name": "Laptop Pro 15",
        "slug": "laptop-pro-15",
        "price": 1299.99,
        "stock": 15,
        "image": "https://...",
        "category": {...}
      }
    ],
    "total": 50,
    "pages": 5
  }
}
```

## 👨‍💻 Développement

### Conventions de code

- **TypeScript** - Typage strict
- **Prettier** - Formatage
- **ESLint** - Linting
- **Commit messages:** `feat:`, `fix:`, `docs:`, etc.

### Ajouter une nouvelle fonctionnalité

1. Créer une branche: `git checkout -b feat/ma-feature`
2. Coder en respectant les conventions
3. Ajouter des tests
4. Commit: `git commit -m "feat: description"`
5. Push: `git push origin feat/ma-feature`
6. Créer une Pull Request

## 📝 Licence

MIT License - Voir [LICENSE](LICENSE)

---

## 📧 Contact

- **Email:** n_chettab@estin.dz
- **GitHub:** [@CHETTAB Nazim](https://github.com/NazimCHETTAB06)
- **LinkedIn:** [Nazim CHETTAB](https://www.linkedin.com/in/nazim-chettab-40ba60369/?lipi=urn%3Ali%3Apage%3Ad_flagship3_profile_view_base_contact_details%3BOUKASpp4TGiW2feoaNHI%2FA%3D%3D)

**Made with ❤️ by CHETTAB Nazim**


