# Contribuer au Projet

Merci de votre intérêt pour contribuer à cette plateforme e-commerce! 

## Code de Conduite

Soyez respectueux et constructif dans toutes les interactions.

## Comment Contribuer

### 1. Fork & Clone
```bash
git clone https://github.com/YOUR_USERNAME/ecommerce-platform.git
cd ecommerce-platform
git checkout -b feat/feature-name
```

### 2. Installer les dépendances
```bash
npm install --workspaces
```

### 3. Faire vos changements
- Respectez les conventions TypeScript
- Écrivez des tests pour les nouvelles fonctionnalités
- Mettez à jour la documentation
- Formatez avec Prettier

### 4. Tester
```bash
npm run lint
npm run type-check
npm run test
```

### 5. Commit & Push
```bash
git commit -m "feat: description de la feature"
git push origin feat/feature-name
```

### 6. Créer une Pull Request
- Décrivez clairement les changements
- Référencez les issues pertinentes
- Fournissez des screenshots si applicable

## Standards de Code

### TypeScript
- ✅ Typage strict activé
- ✅ Aucun `any` sans justification
- ✅ Interfaces bien documentées

### Tests
- ✅ Couverture minimum 70%
- ✅ Tests unitaires et d'intégration
- ✅ Noms de tests explicites

### Commits
```
feat: Ajouter une nouvelle fonctionnalité
fix: Corriger un bug
docs: Mettre à jour la documentation
style: Changements de formatage
refactor: Restructurer du code
test: Ajouter des tests
chore: Tâches de maintenance
```

## Reporting de Bugs

1. Vérifier que le bug n'existe pas déjà
2. Créer une issue avec:
   - Description claire
   - Étapes pour reproduire
   - Résultat attendu vs réel
   - Screenshots/logs
   - Environnement (OS, Node version, etc.)

## Suggestions de Features

1. Créer une discussion ou issue
2. Décrire le use case
3. Discuter de l'implémentation
4. Commencer la développement

## Structure du Projet

```
ecommerce-platform/
├── apps/
│   ├── frontend/    # Next.js 14
│   ├── backend/     # Express + Prisma
│   └── ml/          # Python predictions
├── docs/            # Documentation
├── .github/         # CI/CD
└── docker-compose.yml
```

## Processus de Review

1. Vérification du code
2. Exécution des tests
3. Vérification de la documentation
4. Merge après approbation

---

Merci de contribuer! 🙏


