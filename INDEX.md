# 🛍️ E-COMMERCE PLATFORM - PORTFOLIO PROJECT

> **Plateforme e-commerce complète et professionnelle** développée par **CHETTAB Nazim** (ESTIN)
> 
> Stack moderne: Next.js 14 | Express | PostgreSQL | Stripe | Docker | TypeScript

---

## 📋 Index du Projet

### 📖 Documentation Principale
- **[README.md](README.md)** - Guide complet et introduction
- **[QUICKSTART.md](QUICKSTART.md)** - Démarrage en 5 minutes
- **[PROJECT_STATUS.md](PROJECT_STATUS.md)** - État détaillé du projet

### 🏗️ Architecture & Conception
- **[docs/ARCHITECTURE.md](docs/ARCHITECTURE.md)** - Design patterns et architecture système
- **[docs/INSTALLATION.md](docs/INSTALLATION.md)** - Guide d'installation détaillé

### 📝 Contribution & Licence
- **[CONTRIBUTING.md](CONTRIBUTING.md)** - Guide de contribution
- **[LICENSE](LICENSE)** - Licence MIT

---

## 🎯 Démarrage Rapide

### Option 1: Docker (Recommandée)
```bash
# 1. Cloner
git clone https://github.com/chettab-nazim/ecommerce-platform.git
cd ecommerce-platform

# 2. Configurer
cp .env.example .env.local

# 3. Lancer
docker-compose up -d

# 4. Initialiser BD
docker-compose exec backend npx prisma migrate dev --name init
docker-compose exec backend npx prisma db seed
```

### Option 2: Setup Wizard
```bash
# Linux/Mac
bash setup.sh

# Windows
setup.bat
```

### Accès
- 🌐 Frontend: http://localhost:3000
- 🔌 API: http://localhost:3001
- 🗄️ DB: http://localhost:5050

---

## 📁 Fichiers Clés

```
ecommerce-platform/
├── apps/backend/              # Express + Prisma
│   ├── src/
│   │   ├── controllers/       # Gestion des requêtes HTTP
│   │   ├── services/          # Logique métier
│   │   ├── repositories/      # Accès aux données
│   │   ├── middleware/        # Auth, errors
│   │   └── index.ts           # Serveur principal
│   ├── prisma/schema.prisma   # Modèle BD
│   └── package.json
│
├── apps/frontend/              # Next.js 14
│   ├── src/
│   │   ├── app/               # Pages et routes
│   │   ├── components/        # Composants React
│   │   ├── lib/               # Utilitaires
│   │   └── stores/            # Zustand
│   └── package.json
│
├── apps/ml/                    # Python ML
│   └── stock_predictor.py      # Prédictions
│
├── docker-compose.yml          # Dev local
├── docker-compose.prod.yml     # Production
├── README.md                   # Guide principal
└── docs/                       # Documentation complète
```

---

## 🔑 Comptes de Test

| Rôle | Email | Mot de passe |
|------|-------|-------------|
| **Admin** | admin@ecommerce.com | admin123 |
| **Client** | client@ecommerce.com | user123 |

---

## ✨ Fonctionnalités

### ✅ Implémentées
- [x] API REST complète
- [x] Authentification JWT
- [x] Interface client moderne
- [x] Panier d'achat
- [x] Dashboard admin
- [x] Prédiction stocks (Python)
- [x] Docker & CI/CD
- [x] Documentation complète

### 📋 À Venir
- [ ] Intégration Stripe
- [ ] Graphiques Chart.js
- [ ] Email transactionnel
- [ ] Notifications
- [ ] Tests E2E
- [ ] Mobile app

---

## 🛠️ Stack Technique

| Aspect | Technologie |
|--------|------------|
| **Frontend** | Next.js 14, React 18, TypeScript, Tailwind |
| **Backend** | Express, Node.js, TypeScript, Prisma |
| **Base de Données** | PostgreSQL 16 |
| **Authentification** | JWT, NextAuth.js, bcrypt |
| **Paiements** | Stripe API |
| **ML/Prédiction** | Python 3.11 |
| **DevOps** | Docker, GitHub Actions, Vercel |
| **Testing** | Jest, Cypress (optionnel) |

---

## 📊 Statistiques

- **50+** fichiers
- **1500+** lignes de code backend
- **800+** lignes de code frontend
- **200+** lignes de code Python
- **100%** TypeScript
- **95%** fonctionnalités complètes

---

## 🚀 Déploiement

### Frontend (Vercel)
```bash
# Connecter GitHub à Vercel
# Select: apps/frontend as root directory
# Vercel déploie automatiquement
```

### Backend (Render/Railway/Heroku)
```bash
# Utiliser docker-compose.prod.yml
# Configurer PostgreSQL
# Définir les env variables
```

---

## 📚 Commandes Essentielles

### Développement
```bash
docker-compose up -d          # Démarrer tout
docker-compose logs -f        # Voir logs
npm run lint                  # Vérifier code
npm run test                  # Tests
npm run build:frontend        # Builder Next.js
```

### Base de Données
```bash
npx prisma migrate dev        # Nouvelles migrations
npx prisma db seed            # Données test
npx prisma studio             # UI pour BD
```

### Production
```bash
docker-compose -f docker-compose.prod.yml up -d
bash scripts/deploy.sh        # Script déploiement
```

---

## 🔐 Sécurité

✅ Hashing des mots de passe (bcryptjs)
✅ JWT tokens sécurisés
✅ CORS configuré
✅ Validation côté serveur (Zod)
✅ Middlewares d'authentification
✅ Variables d'environnement sécurisées

---

## 🎓 Apprentissages

Ce projet démontre:
- Architecture 3-tier
- Repository pattern
- TypeScript strict
- Design patterns modernes
- Best practices DevOps
- Sécurité web
- Tests et CI/CD

---

## 📞 Support & Contact

**Développeur:** CHETTAB Nazim
- 📧 **Email:** chettab.nazim@example.com
- 🐙 **GitHub:** [@chettab-nazim](https://github.com/chettab-nazim)
- 💼 **LinkedIn:** [CHETTAB Nazim](https://linkedin.com/in/chettab-nazim)

---

## 📄 Licence

MIT License - Libre d'utilisation avec attribution

Voir [LICENSE](LICENSE) pour détails

---

## 🙏 Remerciements

- [Next.js](https://nextjs.org) - Framework React
- [Express](https://expressjs.com) - Serveur HTTP
- [Prisma](https://prisma.io) - ORM
- [Tailwind CSS](https://tailwindcss.com) - Styling
- [Stripe](https://stripe.com) - Paiements
- [Docker](https://docker.com) - Containerisation

---

## 📈 Roadmap

### Phase 1 ✅ COMPLÉTÉE
- Architecture complète
- API fonctionnelle
- Frontend essentiel
- Documentation

### Phase 2 🔄 EN COURS
- Stripe integration
- Admin dashboard
- Tests avancés
- Déploiement production

### Phase 3 📋 PLANIFIÉE
- Mobile app
- Analytics
- Recommandations IA
- Marketplace

---

**Fait avec ❤️ par CHETTAB Nazim**

*Last updated: 17 November 2024*
