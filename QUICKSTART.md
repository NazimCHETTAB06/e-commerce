## Guide de Démarrage Rapide

Pour mettre en route la plateforme rapidement, utilisez Docker Compose:

### 1️⃣ Prérequis
- Docker & Docker Compose
- Git

### 2️⃣ Installation
```bash
# Cloner
git clone https://github.com/chettab-nazim/ecommerce-platform.git
cd ecommerce-platform

# Configurer
cp .env.example .env.local
cp apps/backend/.env.example apps/backend/.env
cp apps/frontend/.env.example apps/frontend/.env.local

# Lancer
docker-compose up -d

# Initialiser la BD
docker-compose exec backend npx prisma migrate dev --name init
docker-compose exec backend npx prisma db seed
```

### 3️⃣ Accès
- 🌐 Frontend: http://localhost:3000
- 🔌 API: http://localhost:3001
- 🗄️ DB Admin: http://localhost:5050

### 4️⃣ Comptes de test
```
ADMIN: admin@ecommerce.com / admin123
USER: client@ecommerce.com / user123
```

## Fonctionnalités Implémentées

✅ **Backend Express**
- REST API complète
- Authentification JWT
- Prisma ORM avec PostgreSQL
- Validation Zod
- Gestion des erreurs

✅ **Frontend Next.js**
- Pages SSR/SSG
- Composants React
- Zustand pour l'état
- Tailwind CSS responsive
- Connexion/Inscription

✅ **Infrastructure**
- Docker & Docker Compose
- GitHub Actions CI/CD
- Prisma migrations
- Seed database

✅ **Documentation**
- README complet
- Architecture détaillée
- Guide d'installation
- API documentation

## Prochaines Étapes à Développer

### Court Terme
1. Intégration Stripe complète
2. Panier et checkout
3. Gestion admin des produits
4. Prédiction de stocks

### Moyen Terme
5. Tests unitaires & E2E
6. Déploiement Vercel + Backend
7. Dashboard analytics
8. Email transactionnel

### Long Terme
9. Système de notifications
10. Avis clients
11. Recommandations IA
12. Marketplace multi-vendeur

## Stack Complète

| Layer | Technologies |
|-------|--------------|
| Frontend | Next.js 14, React 18, TypeScript, Tailwind, Zustand |
| Backend | Express, Node.js, TypeScript, Prisma, PostgreSQL |
| Auth | NextAuth.js, JWT, bcrypt |
| Payments | Stripe API |
| ML | Python 3.11 pour prédictions |
| DevOps | Docker, GitHub Actions |
| Cloud | Vercel (frontend), Render/Railway (backend) |

## Ressources Utiles

- 📚 [Documentation Officielle](#)
- 🎓 [Architecture Guide](docs/ARCHITECTURE.md)
- 🔧 [Installation Guide](docs/INSTALLATION.md)
- 🐳 [Docker Setup](docker-compose.yml)
- 🔐 [API Docs](#)

## Support & Contact

**Développeur:** CHETTAB Nazim
- 📧 Email: chettab.nazim@example.com
- 🐙 GitHub: [@chettab-nazim](https://github.com/chettab-nazim)
- 💼 LinkedIn: [CHETTAB Nazim](https://linkedin.com/in/chettab-nazim)

---

**Bon développement! 🚀**
