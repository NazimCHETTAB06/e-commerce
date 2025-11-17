# Guide d'Installation Détaillé

## Prérequis

Assurez-vous d'avoir installé :

- **Git** 2.40+
- **Node.js** 18.0.0+
- **npm** 9.0.0+
- **Docker** 20.10+
- **Docker Compose** 2.0+

### Vérifier les versions

```bash
node --version      # v18.x.x ou supérieur
npm --version       # 9.x.x ou supérieur
docker --version    # 20.10.x ou supérieur
docker-compose --version  # 2.x.x ou supérieur
git --version       # 2.40.x ou supérieur
```

## Installation Rapide (Docker)

La méthode la plus simple et recommandée.

### 1. Cloner le repository

```bash
git clone https://github.com/NazimCHETTAB06/ecommerce-platform.git
cd ecommerce-platform
```

### 2. Créer les fichiers d'environnement

```bash
# À la racine
cp .env.example .env.local

# Backend
cp apps/backend/.env.example apps/backend/.env

# Frontend
cp apps/frontend/.env.example apps/frontend/.env.local
```

### 3. (Optionnel) Configurer les variables Stripe

Éditer `.env.local` :

```env
STRIPE_SECRET_KEY=sk_test_YOUR_KEY_HERE
NEXT_PUBLIC_STRIPE_PUBLISHABLE_KEY=pk_test_YOUR_KEY_HERE
STRIPE_WEBHOOK_SECRET=whsec_YOUR_SECRET_HERE
```

### 4. Lancer avec Docker Compose

```bash
docker-compose up -d
```

### 5. Initialiser la base de données

```bash
# Attendre que PostgreSQL soit prêt (5-10 sec)
docker-compose exec backend npx prisma migrate dev --name init
docker-compose exec backend npx prisma db seed
```

### 6. Vérifier les services

- Frontend: http://localhost:3000
- Backend API: http://localhost:3001/api/health
- PgAdmin: http://localhost:5050
  - Email: admin@example.com
  - Password: admin

### 7. Tester les endpoints

```bash
# Vérifier la santé du serveur
curl http://localhost:3001/api/health

# Récupérer les catégories
curl http://localhost:3001/api/products/categories

# Lister les produits
curl http://localhost:3001/api/products
```

## Installation Locale (sans Docker)

### 1. Cloner et configurer

```bash
git clone https://github.com/NazimCHETTAB06/ecommerce-platform.git
cd ecommerce-platform
cp .env.example .env.local
```

### 2. Installer PostgreSQL

**Windows (Chocolatey):**
```bash
choco install postgresql
```

**macOS (Homebrew):**
```bash
brew install postgresql@15
brew services start postgresql@15
```

**Linux (Ubuntu/Debian):**
```bash
sudo apt-get update
sudo apt-get install postgresql postgresql-contrib
sudo service postgresql start
```

### 3. Créer la base de données

```bash
# Connexion à PostgreSQL
psql -U postgres

# Dans la console psql:
CREATE DATABASE ecommerce_db;
CREATE USER ecommerce WITH PASSWORD 'changeme123';
ALTER ROLE ecommerce WITH SUPERUSER;
\q
```

### 4. Configurer les variables d'environnement

**apps/backend/.env:**
```env
DATABASE_URL=postgresql://ecommerce:changeme123@localhost:5432/ecommerce_db
NODE_ENV=development
API_PORT=3001
JWT_SECRET=your-secret-jwt-key-change-in-production
STRIPE_SECRET_KEY=sk_test_your_key
FRONTEND_URL=http://localhost:3000
```

**apps/frontend/.env.local:**
```env
NEXT_PUBLIC_API_URL=http://localhost:3001
NEXT_PUBLIC_STRIPE_PUBLISHABLE_KEY=pk_test_your_key
NEXTAUTH_URL=http://localhost:3000
NEXTAUTH_SECRET=your-secret
```

### 5. Installer les dépendances

```bash
npm install --workspaces
```

### 6. Configurer la base de données

```bash
cd apps/backend

# Générer le client Prisma
npx prisma generate

# Créer les tables
npx prisma migrate dev --name init

# Remplir avec les données de test
npx prisma db seed

cd ../..
```

### 7. Lancer l'application

**Terminal 1 - Backend:**
```bash
cd apps/backend
npm run dev
# Serveur à l'écoute sur http://localhost:3001
```

**Terminal 2 - Frontend:**
```bash
cd apps/frontend
npm run dev
# Application à http://localhost:3000
```

## Configuration Stripe

### 1. Créer un compte Stripe

1. Aller sur https://stripe.com
2. S'inscrire et créer un compte
3. Vérifier l'email

### 2. Récupérer les clés d'API

1. Aller à Dashboard → Developers → API Keys
2. Copier:
   - **Publishable Key** (commence par `pk_test_`)
   - **Secret Key** (commence par `sk_test_`)

### 3. Configurer les webhooks

1. Dashboard → Developers → Webhooks
2. Cliquer sur "Add endpoint"
3. Endpoint URL: `http://your-domain/api/webhooks/stripe`
4. Événements à surveiller:
   - `payment_intent.succeeded`
   - `payment_intent.payment_failed`
5. Récupérer le **Webhook Signing Secret**

### 4. Ajouter aux variables d'environnement

```env
STRIPE_SECRET_KEY=sk_test_your_actual_key
NEXT_PUBLIC_STRIPE_PUBLISHABLE_KEY=pk_test_your_actual_key
STRIPE_WEBHOOK_SECRET=whsec_your_webhook_secret
```

## Commandes Utiles

### Gestion de la base de données

```bash
# Afficher le status des migrations
npx prisma migrate status

# Créer une nouvelle migration
npx prisma migrate dev --name nom_migration

# Réinitialiser la BD (attention: supprime les données)
npx prisma migrate reset

# Pousser les changements du schéma
npx prisma db push

# Ouvrir Prisma Studio (UI pour la BD)
npx prisma studio
```

### Tests

```bash
# Exécuter tous les tests
npm run test

# Mode watch
npm run test:watch

# Tests avec couverture
npm run test -- --coverage

# Tests d'un fichier spécifique
npm run test -- path/to/test.spec.ts
```

### Linting et Typage

```bash
# Vérifier la syntaxe et style
npm run lint

# Vérifier les types TypeScript
npm run type-check

# Corriger automatiquement les erreurs de linting
npm run lint -- --fix
```

### Build

```bash
# Builder tout
npm run build:frontend
npm run build:backend

# Build pour production
npm run build

# Démarrer le build produit du backend
cd apps/backend
npm run build
npm run start
```

### Docker

```bash
# Lancer les services
docker-compose up -d

# Voir les logs
docker-compose logs -f

# Logs d'un service spécifique
docker-compose logs -f backend

# Arrêter les services
docker-compose down

# Supprimer les volumes (données)
docker-compose down -v

# Reconstruire les images
docker-compose up -d --build

# Exécuter une commande dans un container
docker-compose exec backend npx prisma studio

# Accéder au shell d'un container
docker-compose exec postgres /bin/bash
```

## Dépannage

### PostgreSQL ne démarre pas

```bash
# Vérifier si PostgreSQL est en écoute
netstat -an | grep 5432

# Si erreur de permission (Docker)
sudo chown -R $(whoami):$(whoami) ~/Library/Caches/Docker
```

### Erreur: "Cannot find module '@prisma/client'"

```bash
cd apps/backend
npm install
npx prisma generate
```

### Erreur: "Database connection refused"

```bash
# Vérifier la variable DATABASE_URL
echo $DATABASE_URL

# Vérifier PostgreSQL est actif
psql -U ecommerce -d ecommerce_db -c "SELECT 1"

# Réinitialiser si nécessaire
docker-compose down -v
docker-compose up -d
```

### Frontend ne se connecte pas à l'API

1. Vérifier que le backend est lancé: `curl http://localhost:3001/api/health`
2. Vérifier `NEXT_PUBLIC_API_URL` dans `.env.local`
3. Vérifier CORS dans `apps/backend/src/index.ts`

### Stripe API Key invalide

```bash
# Vérifier les clés
echo $STRIPE_SECRET_KEY
echo $NEXT_PUBLIC_STRIPE_PUBLISHABLE_KEY

# Récupérer les bonnes clés sur https://dashboard.stripe.com
```

## Données de Test

### Utilisateurs par défaut (après seed)

```
ADMIN:
  Email: admin@ecommerce.com
  Password: admin123
  Rôle: ADMIN

CLIENT:
  Email: client@ecommerce.com
  Password: user123
  Rôle: CLIENT
```

### Produits de test

4 produits sont pré-créés:
1. Laptop Pro 15 - 1299.99€
2. Smartphone Ultra X - 899.99€
3. Casque Wireless Pro - 349.99€
4. T-Shirt Premium - 49.99€

## Prochaines Étapes

1. ✅ Backend en développement
2. ✅ Frontend en développement
3. 📱 Tester la plateforme
4. 🧪 Écrire les tests
5. 🚀 Déployer sur production

## Support

- 📧 Email: support@ecommerce.com
- 💬 GitHub Issues: https://github.com/NazimCHETTAB06/ecommerce-platform/issues
- 📖 Documentation: Voir le README.md

Bon développement! 🚀


