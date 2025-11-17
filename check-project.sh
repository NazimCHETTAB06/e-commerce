#!/bin/bash

# 🛍️ E-COMMERCE PLATFORM - FINAL CHECKLIST
# ==========================================

echo "╔════════════════════════════════════════════════════════════╗"
echo "║    🛍️  E-COMMERCE PLATFORM - PROJECT COMPLETION CHECKLIST ║"
echo "╚════════════════════════════════════════════════════════════╝"
echo ""

# Colors for output
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Counter
total=0
completed=0

# Function to check item
check_item() {
    ((total++))
    if [ -d "$1" ] || [ -f "$1" ]; then
        echo -e "${GREEN}✓${NC} $2"
        ((completed++))
    else
        echo -e "${RED}✗${NC} $2"
    fi
}

echo "📁 DIRECTORY STRUCTURE"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
check_item "apps/backend" "Backend Express API"
check_item "apps/frontend" "Frontend Next.js"
check_item "apps/ml" "Python ML Module"
check_item "docs" "Documentation"
check_item ".github/workflows" "GitHub Actions CI/CD"
check_item "scripts" "Deployment Scripts"
echo ""

echo "📄 BACKEND FILES"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
check_item "apps/backend/src/index.ts" "Express Server Entry"
check_item "apps/backend/src/controllers/auth.controller.ts" "Auth Controller"
check_item "apps/backend/src/controllers/product.controller.ts" "Product Controller"
check_item "apps/backend/src/services/auth.service.ts" "Auth Service"
check_item "apps/backend/src/services/product.service.ts" "Product Service"
check_item "apps/backend/src/repositories/user.repository.ts" "User Repository"
check_item "apps/backend/src/repositories/product.repository.ts" "Product Repository"
check_item "apps/backend/src/middleware/auth.ts" "Auth Middleware"
check_item "apps/backend/src/middleware/errorHandler.ts" "Error Handler"
check_item "apps/backend/src/routes/auth.routes.ts" "Auth Routes"
check_item "apps/backend/src/routes/product.routes.ts" "Product Routes"
check_item "apps/backend/src/schemas/validation.ts" "Validation Schemas"
check_item "apps/backend/src/types/auth.ts" "Auth Types"
check_item "apps/backend/src/utils/jwt.ts" "JWT Utilities"
check_item "apps/backend/src/utils/errors.ts" "Error Classes"
check_item "apps/backend/prisma/schema.prisma" "Prisma Schema"
check_item "apps/backend/prisma/seed.ts" "Database Seed"
echo ""

echo "🎨 FRONTEND FILES"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
check_item "apps/frontend/src/app/page.tsx" "Home Page"
check_item "apps/frontend/src/app/layout.tsx" "Root Layout"
check_item "apps/frontend/src/app/auth/login/page.tsx" "Login Page"
check_item "apps/frontend/src/app/auth/register/page.tsx" "Register Page"
check_item "apps/frontend/src/app/products/page.tsx" "Products Page"
check_item "apps/frontend/src/app/cart/page.tsx" "Cart Page"
check_item "apps/frontend/src/app/admin/page.tsx" "Admin Dashboard"
check_item "apps/frontend/src/components/Header.tsx" "Header Component"
check_item "apps/frontend/src/components/Footer.tsx" "Footer Component"
check_item "apps/frontend/src/lib/api.ts" "API Client"
check_item "apps/frontend/src/stores/auth.ts" "Auth Store"
check_item "apps/frontend/src/stores/cart.ts" "Cart Store"
check_item "apps/frontend/src/globals.css" "Global Styles"
echo ""

echo "🐍 PYTHON FILES"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
check_item "apps/ml/stock_predictor.py" "Stock Predictor"
check_item "apps/ml/test_stock_predictor.py" "Stock Tests"
echo ""

echo "🔧 CONFIGURATION FILES"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
check_item "package.json" "Root Package"
check_item "apps/backend/package.json" "Backend Package"
check_item "apps/frontend/package.json" "Frontend Package"
check_item "apps/backend/tsconfig.json" "Backend TypeScript"
check_item "apps/frontend/tsconfig.json" "Frontend TypeScript"
check_item "tsconfig.json" "Root TypeScript"
check_item "docker-compose.yml" "Docker Compose Dev"
check_item "docker-compose.prod.yml" "Docker Compose Prod"
check_item ".env.example" "Environment Template"
check_item ".env.production" "Production Env"
check_item ".prettierrc" "Prettier Config"
check_item ".gitignore" "Git Ignore"
echo ""

echo "📚 DOCUMENTATION FILES"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
check_item "README.md" "Main README"
check_item "QUICKSTART.md" "Quick Start"
check_item "PROJECT_STATUS.md" "Project Status"
check_item "CONTRIBUTING.md" "Contributing Guide"
check_item "LICENSE" "MIT License"
check_item "INDEX.md" "Project Index"
check_item "docs/ARCHITECTURE.md" "Architecture Doc"
check_item "docs/INSTALLATION.md" "Installation Doc"
echo ""

echo "⚙️  AUTOMATION FILES"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
check_item ".github/workflows/ci-cd.yml" "GitHub Actions"
check_item "scripts/deploy.sh" "Deploy Script"
check_item "setup.sh" "Setup Script (Linux/Mac)"
check_item "setup.bat" "Setup Script (Windows)"
echo ""

echo "🧪 TEST FILES"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
check_item "apps/backend/jest.config.js" "Backend Jest Config"
check_item "apps/frontend/jest.config.js" "Frontend Jest Config"
check_item "apps/backend/.eslintrc.yml" "Backend ESLint"
check_item "apps/frontend/.eslintrc.yml" "Frontend ESLint"
echo ""

echo "📊 FINAL SUMMARY"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
percentage=$((completed * 100 / total))
echo -e "Files/Directories: ${GREEN}${completed}/${total}${NC} (${percentage}%)"
echo ""

if [ $completed -eq $total ]; then
    echo -e "${GREEN}✓ ALL FILES CREATED SUCCESSFULLY!${NC}"
    echo ""
    echo "🚀 NEXT STEPS:"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo "1. bash setup.sh                    # (or setup.bat on Windows)"
    echo "2. docker-compose up -d             # Start Docker services"
    echo "3. docker-compose exec backend npx prisma migrate dev"
    echo "4. docker-compose exec backend npx prisma db seed"
    echo "5. Open http://localhost:3000       # Frontend"
    echo ""
    echo "📖 Documentation locations:"
    echo "   • README.md              - Start here"
    echo "   • QUICKSTART.md          - 5-minute setup"
    echo "   • docs/INSTALLATION.md   - Detailed guide"
    echo ""
else
    echo -e "${YELLOW}⚠️  MISSING FILES DETECTED${NC}"
    echo "Please check the items marked with ✗"
fi

echo ""
echo "═════════════════════════════════════════════════════════════"
echo "Made with ❤️  by CHETTAB Nazim"
echo "═════════════════════════════════════════════════════════════"


