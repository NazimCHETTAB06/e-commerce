# Architecture et Design

## Vue d'ensemble

Cette plateforme suit une architecture **3-tier** complète :

```
┌─────────────────────────────────────────────────────────────────┐
│                    CLIENT LAYER (Next.js)                        │
│  - Pages & Routing                                               │
│  - Composants React                                              │
│  - Gestion d'état Zustand                                        │
│  - Styles Tailwind CSS                                           │
└─────────────────────────────────────────────────────────────────┘
                              ↓↑
                         HTTP/REST
                              ↓↑
┌─────────────────────────────────────────────────────────────────┐
│                   API LAYER (Express.js)                         │
│  - Controllers                                                   │
│  - Services                                                      │
│  - Repositories (Data Access Pattern)                            │
│  - Middleware (Auth, Error Handling)                             │
│  - Validation (Zod)                                              │
└─────────────────────────────────────────────────────────────────┘
                              ↓↑
                         Prisma ORM
                              ↓↑
┌─────────────────────────────────────────────────────────────────┐
│               DATA LAYER (PostgreSQL + Python)                   │
│  - Relational Database                                           │
│  - Data Persistence                                              │
│  - ML Models (Prédiction)                                        │
└─────────────────────────────────────────────────────────────────┘
```

## Patterns de Conception

### 1. Repository Pattern
Abstraction de l'accès aux données :

```typescript
// repositories/user.repository.ts
class UserRepository {
  async findByEmail(email: string) { }
  async findById(id: string) { }
  async create(data: CreateUserDTO) { }
}

// services/auth.service.ts
class AuthService {
  constructor(private userRepo: UserRepository) {}
  
  async login(email: string, password: string) {
    const user = await this.userRepo.verifyPassword(email, password);
    // ...
  }
}
```

### 2. Service Layer Pattern
Logique métier centralisée :

```typescript
// services/product.service.ts
export class ProductService {
  async getAllProducts(page, limit, filters) {
    // Logique métier complexe
  }
  
  async searchProducts(query, filters) {
    // Recherche intelligente
  }
}
```

### 3. Controller Pattern
Gestion des requêtes HTTP :

```typescript
// controllers/product.controller.ts
export class ProductController {
  getAllProducts = asyncHandler(async (req, res) => {
    const result = await this.productService.getAllProducts();
    res.json({ success: true, data: result });
  });
}
```

### 4. Middleware Pattern
Cross-cutting concerns :

```typescript
// Authentification
app.use('/api/admin', authMiddleware, adminMiddleware);

// Gestion d'erreurs
app.use(errorHandler);
```

### 5. Zustand Pattern (Client)
Gestion d'état prévisible :

```typescript
export const useCartStore = create<CartStore>((set, get) => ({
  items: [],
  addItem: (item) => set(state => ({
    items: [...state.items, item]
  })),
}));
```

## Modèle de Données

### Schéma Entités-Relations

```
┌─────────────┐
│    User     │
├─────────────┤
│ id (PK)     │
│ email (U)   │
│ password    │
│ firstName   │
│ lastName    │
│ role        │◄────────┐
└─────────────┘         │
      │                 │
      │ 1:N             │
      ├──────────────────┤
      │                  │
      ▼                  │
┌─────────────┐     ADMIN
│  Address    │
├─────────────┤
│ id (PK)     │
│ userId (FK) │
│ street      │
│ city        │
│ zipCode     │
└─────────────┘
      │
      │ 1:N
      │
      ▼
  ┌─────────────┐
  │   Order     │
  ├─────────────┤
  │ id (PK)     │
  │ userId (FK) │◄────┐
  │ addressId   │     │
  │ status      │     │
  │ total       │     │
  └─────────────┘     │
       │              │
       │ 1:N          │
       │              │
       ▼              │
  ┌─────────────┐     │
  │ OrderItem   │     │
  ├─────────────┤     │
  │ id (PK)     │     │
  │ orderId(FK) │     │
  │ productId   │     │
  │ quantity    │     │
  │ price       │     │
  └─────────────┘     │
                      │
  ┌─────────────┐     │
  │  Product    │     │
  ├─────────────┤     │
  │ id (PK)     │►────┤
  │ name        │     │
  │ slug (U)    │     │
  │ price       │     │
  │ stock       │     │
  │ categoryId  │     │
  └─────────────┘     │
       │              │
       │ 1:N          │
       │              │
       ▼              │
  ┌─────────────┐     │
  │  Review     │     │
  ├─────────────┤     │
  │ id (PK)     │     │
  │ productId   │     │
  │ userId      │►────┘
  │ rating      │
  │ comment     │
  └─────────────┘
```

## Flux de Données

### Authentification
```
1. POST /auth/register
   └─> UserRepository.create()
       └─> hashPassword + create in DB
       └─> generateToken
2. Response: { user, token }
```

### Ajout au Panier (Client)
```
1. User clicks "Ajouter au panier"
2. useCartStore.addItem({ productId, quantity, ... })
   └─> Zustand state update
   └─> localStorage persistence
3. UI update immédiat
4. Panier synchronisé across tabs
```

### Checkout & Paiement
```
1. User click "Checkout"
2. Frontend: POST /payments/intent
   └─> Backend: create Stripe PaymentIntent
   └─> Return clientSecret
3. Frontend: Stripe.confirmPayment(clientSecret)
4. Stripe handles payment securely
5. Webhook: POST /webhooks/stripe
   └─> Update order status
   └─> Inventory management
```

### Prédiction de Stock
```
1. Cron job daily
2. Pour chaque produit:
   └─> Récupérer l'historique des ventes
   └─> Appeler Python script
   └─> Recevoir prédiction + recommandation
   └─> Mettre à jour StockPrediction table
3. Admin peut voir les alertes
```

## Sécurité

### Authentification JWT
- Token généré à la connexion
- Stocké dans localStorage (client)
- Envoyé en header: `Authorization: Bearer token`
- Vérifié par middleware `authMiddleware`

### CORS
- Whitelist des domaines autorisés
- Credentials included

### Password Hashing
- bcryptjs avec salt 10
- Jamais stocker en clair

### Validation
- Zod pour backend
- HTML5 native + JS pour frontend
- Validation côté serveur obligatoire

### Rate Limiting (À implémenter)
```typescript
const limiter = rateLimit({
  windowMs: 15 * 60 * 1000,
  max: 100
});
app.use('/api/', limiter);
```

## Performance

### Frontend
- Image lazy loading
- Code splitting automatique
- Caching des assets
- Compression Gzip

### Backend
- Connection pooling (Prisma)
- Query optimization (indexes)
- Caching des réponses
- Pagination

### Database
```sql
-- Index sur les colonnes fréquemment requêtées
CREATE INDEX idx_product_category ON Product(categoryId);
CREATE INDEX idx_order_user ON Order(userId);
CREATE INDEX idx_product_slug ON Product(slug);
```

## Testing

### Stratégie de test
```
Unit Tests       80%
├─ Services
├─ Repositories
└─ Utilities

Integration Tests 15%
├─ API endpoints
└─ Database

E2E Tests        5% (Optionnel)
└─ User workflows
```

## Déploiement

### Environnements
- **Development** - Local avec Docker
- **Staging** - Test avant production
- **Production** - Live

### CI/CD Pipeline
```
Code Push → GitHub
    ↓
Lint & Type Check
    ↓
Unit Tests
    ↓
Build
    ↓
Docker Build
    ↓
Deploy to Staging
    ↓
Deploy to Production
```

## Scalabilité

### Améliorations futures
- **Caching:** Redis pour sessions et cache
- **Message Queue:** RabbitMQ pour emails async
- **Microservices:** Découper en services
- **CDN:** CloudFlare pour assets statiques
- **Database Sharding:** Partitionnement horizontal


