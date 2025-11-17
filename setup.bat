@echo off
REM ============================================
REM E-COMMERCE PLATFORM - SETUP WIZARD (Windows)
REM ============================================

echo.
echo ^>^> E-Commerce Platform Setup
echo.
echo Developpe par: CHETTAB Nazim (ESTIN)
echo Date: 17 Novembre 2024
echo.

REM Verifier Docker
where docker >nul 2>nul
if %errorlevel% neq 0 (
    echo ^! Docker n'est pas installe
    echo Telecharger: https://www.docker.com/download
    exit /b 1
)

echo ^+ Docker trouve
echo.

REM Creer les fichiers d'environnement
echo Prepperation des fichiers d'environnement...
echo.

if not exist ".env.local" (
    copy .env.example .env.local
    echo ^+ .env.local cree
) else (
    echo - .env.local existe deja
)

if not exist "apps\backend\.env" (
    copy apps\backend\.env.example apps\backend\.env
    echo ^+ apps\backend\.env cree
) else (
    echo - apps\backend\.env existe deja
)

if not exist "apps\frontend\.env.local" (
    copy apps\frontend\.env.example apps\frontend\.env.local
    echo ^+ apps\frontend\.env.local cree
) else (
    echo - apps\frontend\.env.local existe deja
)

echo.
echo ^>^> Configuration Stripe
echo.
echo Pour configurer Stripe:
echo 1. Allez sur https://stripe.com
echo 2. Recupérez vos clés API
echo 3. Mettez à jour .env.local avec vos clés
echo.

echo ^>^> Demarrage
echo.
echo Executez cette commande pour demarrer:
echo   docker-compose up -d
echo.
echo Services disponibles:
echo   * Frontend: http://localhost:3000
echo   * API: http://localhost:3001
echo   * DB Admin: http://localhost:5050
echo.

echo ^>^> Comptes de Test
echo.
echo Admin:
echo   Email: admin@ecommerce.com
echo   Password: admin123
echo.
echo Client:
echo   Email: client@ecommerce.com
echo   Password: user123
echo.

echo ^>^> Commandes Utiles
echo.
echo Developpement:
echo   npm run dev:frontend
echo   npm run dev:backend
echo   npm run lint
echo   npm run test
echo.
echo Docker:
echo   docker-compose up -d
echo   docker-compose down
echo   docker-compose logs -f
echo.

echo ^>^> Documentation
echo.
echo Consultez:
echo   * README.md - Vue d'ensemble
echo   * QUICKSTART.md - Demarrage rapide
echo   * docs/INSTALLATION.md - Guide complet
echo   * docs/ARCHITECTURE.md - Architecture
echo.

echo Configuration terminee!
echo.
pause
