@echo off
REM 🛍️ E-COMMERCE PLATFORM - FINAL CHECKLIST (Windows)
REM ===================================================

echo.
echo ╔════════════════════════════════════════════════════════════╗
echo ║    🛍️  E-COMMERCE PLATFORM - PROJECT COMPLETION CHECKLIST ║
echo ╚════════════════════════════════════════════════════════════╝
echo.

REM Counters
setlocal enabledelayedexpansion
set total=0
set completed=0

REM Function to check item
:check_item
set /a total+=1
if exist "%~1" (
    echo [OK] %~2
    set /a completed+=1
) else (
    echo [XX] %~2
)
exit /b

echo 📁 DIRECTORY STRUCTURE
echo ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
if exist "apps\backend" (echo [OK] Backend Express API) else (echo [XX] Backend Express API)
if exist "apps\frontend" (echo [OK] Frontend Next.js) else (echo [XX] Frontend Next.js)
if exist "apps\ml" (echo [OK] Python ML Module) else (echo [XX] Python ML Module)
if exist "docs" (echo [OK] Documentation) else (echo [XX] Documentation)
if exist ".github\workflows" (echo [OK] GitHub Actions CI/CD) else (echo [XX] GitHub Actions CI/CD)
if exist "scripts" (echo [OK] Deployment Scripts) else (echo [XX] Deployment Scripts)
echo.

echo 📄 BACKEND FILES
echo ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
if exist "apps\backend\src\index.ts" (echo [OK] Express Server Entry) else (echo [XX] Express Server Entry)
if exist "apps\backend\src\controllers\auth.controller.ts" (echo [OK] Auth Controller) else (echo [XX] Auth Controller)
if exist "apps\backend\src\controllers\product.controller.ts" (echo [OK] Product Controller) else (echo [XX] Product Controller)
if exist "apps\backend\src\services\auth.service.ts" (echo [OK] Auth Service) else (echo [XX] Auth Service)
if exist "apps\backend\src\services\product.service.ts" (echo [OK] Product Service) else (echo [XX] Product Service)
if exist "apps\backend\src\repositories\user.repository.ts" (echo [OK] User Repository) else (echo [XX] User Repository)
if exist "apps\backend\src\repositories\product.repository.ts" (echo [OK] Product Repository) else (echo [XX] Product Repository)
if exist "apps\backend\src\middleware\auth.ts" (echo [OK] Auth Middleware) else (echo [XX] Auth Middleware)
if exist "apps\backend\src\middleware\errorHandler.ts" (echo [OK] Error Handler) else (echo [XX] Error Handler)
if exist "apps\backend\src\routes\auth.routes.ts" (echo [OK] Auth Routes) else (echo [XX] Auth Routes)
if exist "apps\backend\src\routes\product.routes.ts" (echo [OK] Product Routes) else (echo [XX] Product Routes)
if exist "apps\backend\src\schemas\validation.ts" (echo [OK] Validation Schemas) else (echo [XX] Validation Schemas)
if exist "apps\backend\src\types\auth.ts" (echo [OK] Auth Types) else (echo [XX] Auth Types)
if exist "apps\backend\src\utils\jwt.ts" (echo [OK] JWT Utilities) else (echo [XX] JWT Utilities)
if exist "apps\backend\src\utils\errors.ts" (echo [OK] Error Classes) else (echo [XX] Error Classes)
if exist "apps\backend\prisma\schema.prisma" (echo [OK] Prisma Schema) else (echo [XX] Prisma Schema)
if exist "apps\backend\prisma\seed.ts" (echo [OK] Database Seed) else (echo [XX] Database Seed)
echo.

echo 🎨 FRONTEND FILES
echo ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
if exist "apps\frontend\src\app\page.tsx" (echo [OK] Home Page) else (echo [XX] Home Page)
if exist "apps\frontend\src\app\layout.tsx" (echo [OK] Root Layout) else (echo [XX] Root Layout)
if exist "apps\frontend\src\app\auth\login\page.tsx" (echo [OK] Login Page) else (echo [XX] Login Page)
if exist "apps\frontend\src\app\auth\register\page.tsx" (echo [OK] Register Page) else (echo [XX] Register Page)
if exist "apps\frontend\src\app\products\page.tsx" (echo [OK] Products Page) else (echo [XX] Products Page)
if exist "apps\frontend\src\app\cart\page.tsx" (echo [OK] Cart Page) else (echo [XX] Cart Page)
if exist "apps\frontend\src\app\admin\page.tsx" (echo [OK] Admin Dashboard) else (echo [XX] Admin Dashboard)
if exist "apps\frontend\src\components\Header.tsx" (echo [OK] Header Component) else (echo [XX] Header Component)
if exist "apps\frontend\src\components\Footer.tsx" (echo [OK] Footer Component) else (echo [XX] Footer Component)
if exist "apps\frontend\src\lib\api.ts" (echo [OK] API Client) else (echo [XX] API Client)
if exist "apps\frontend\src\stores\auth.ts" (echo [OK] Auth Store) else (echo [XX] Auth Store)
if exist "apps\frontend\src\stores\cart.ts" (echo [OK] Cart Store) else (echo [XX] Cart Store)
if exist "apps\frontend\src\globals.css" (echo [OK] Global Styles) else (echo [XX] Global Styles)
echo.

echo 🐍 PYTHON FILES
echo ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
if exist "apps\ml\stock_predictor.py" (echo [OK] Stock Predictor) else (echo [XX] Stock Predictor)
if exist "apps\ml\test_stock_predictor.py" (echo [OK] Stock Tests) else (echo [XX] Stock Tests)
echo.

echo 🔧 CONFIGURATION FILES
echo ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
if exist "package.json" (echo [OK] Root Package) else (echo [XX] Root Package)
if exist "apps\backend\package.json" (echo [OK] Backend Package) else (echo [XX] Backend Package)
if exist "apps\frontend\package.json" (echo [OK] Frontend Package) else (echo [XX] Frontend Package)
if exist "apps\backend\tsconfig.json" (echo [OK] Backend TypeScript) else (echo [XX] Backend TypeScript)
if exist "apps\frontend\tsconfig.json" (echo [OK] Frontend TypeScript) else (echo [XX] Frontend TypeScript)
if exist "tsconfig.json" (echo [OK] Root TypeScript) else (echo [XX] Root TypeScript)
if exist "docker-compose.yml" (echo [OK] Docker Compose Dev) else (echo [XX] Docker Compose Dev)
if exist "docker-compose.prod.yml" (echo [OK] Docker Compose Prod) else (echo [XX] Docker Compose Prod)
if exist ".env.example" (echo [OK] Environment Template) else (echo [XX] Environment Template)
if exist ".env.production" (echo [OK] Production Env) else (echo [XX] Production Env)
if exist ".prettierrc" (echo [OK] Prettier Config) else (echo [XX] Prettier Config)
if exist ".gitignore" (echo [OK] Git Ignore) else (echo [XX] Git Ignore)
echo.

echo 📚 DOCUMENTATION FILES
echo ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
if exist "README.md" (echo [OK] Main README) else (echo [XX] Main README)
if exist "QUICKSTART.md" (echo [OK] Quick Start) else (echo [XX] Quick Start)
if exist "PROJECT_STATUS.md" (echo [OK] Project Status) else (echo [XX] Project Status)
if exist "CONTRIBUTING.md" (echo [OK] Contributing Guide) else (echo [XX] Contributing Guide)
if exist "LICENSE" (echo [OK] MIT License) else (echo [XX] MIT License)
if exist "INDEX.md" (echo [OK] Project Index) else (echo [XX] Project Index)
if exist "docs\ARCHITECTURE.md" (echo [OK] Architecture Doc) else (echo [XX] Architecture Doc)
if exist "docs\INSTALLATION.md" (echo [OK] Installation Doc) else (echo [XX] Installation Doc)
echo.

echo ⚙️  AUTOMATION FILES
echo ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
if exist ".github\workflows\ci-cd.yml" (echo [OK] GitHub Actions) else (echo [XX] GitHub Actions)
if exist "scripts\deploy.sh" (echo [OK] Deploy Script) else (echo [XX] Deploy Script)
if exist "setup.sh" (echo [OK] Setup Script ^(Linux/Mac^)) else (echo [XX] Setup Script ^(Linux/Mac^))
if exist "setup.bat" (echo [OK] Setup Script ^(Windows^)) else (echo [XX] Setup Script ^(Windows^))
echo.

echo 🧪 TEST FILES
echo ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
if exist "apps\backend\jest.config.js" (echo [OK] Backend Jest Config) else (echo [XX] Backend Jest Config)
if exist "apps\frontend\jest.config.js" (echo [OK] Frontend Jest Config) else (echo [XX] Frontend Jest Config)
if exist "apps\backend\.eslintrc.yml" (echo [OK] Backend ESLint) else (echo [XX] Backend ESLint)
if exist "apps\frontend\.eslintrc.yml" (echo [OK] Frontend ESLint) else (echo [XX] Frontend ESLint)
echo.

echo 📊 FINAL SUMMARY
echo ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
echo.

echo 🚀 NEXT STEPS:
echo ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
echo 1. setup.bat                          REM Windows setup
echo 2. docker-compose up -d               REM Start Docker services
echo 3. docker-compose exec backend npx prisma migrate dev
echo 4. docker-compose exec backend npx prisma db seed
echo 5. Open http://localhost:3000        REM Frontend
echo.
echo 📖 Documentation locations:
echo    README.md              - Start here
echo    QUICKSTART.md          - 5-minute setup
echo    docs\INSTALLATION.md   - Detailed guide
echo.

echo ═════════════════════════════════════════════════════════════
echo Made with ❤️  by CHETTAB Nazim
echo ═════════════════════════════════════════════════════════════
echo.

endlocal
pause
