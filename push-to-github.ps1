#!/usr/bin/env pwsh

# 🚀 Script Push GitHub - E-Commerce Platform (PowerShell)
# Pousser le projet vers GitHub automatiquement

Write-Host ""
Write-Host "╔═══════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║        🚀 PUSH GITHUB - E-COMMERCE PLATFORM 🚀           ║" -ForegroundColor Cyan
Write-Host "╚═══════════════════════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""

# Configuration
$GITHUB_USER = "NazimCHETTAB06"
$REPO_NAME = "e-commerce"
$GITHUB_REPO = "https://github.com/$GITHUB_USER/$REPO_NAME.git"

Write-Host "📋 Configuration:" -ForegroundColor Yellow
Write-Host "  User: $GITHUB_USER"
Write-Host "  Repo: $REPO_NAME"
Write-Host "  URL: $GITHUB_REPO"
Write-Host ""

# Vérifier si dans le bon répertoire
if (-not (Test-Path "README.md")) {
    Write-Host "✗ Erreur: README.md not found" -ForegroundColor Red
    Write-Host "  Êtes-vous dans le bon répertoire?"
    exit 1
}

# Vérifier Git
try {
    git --version > $null 2>&1
} catch {
    Write-Host "✗ Git n'est pas installé" -ForegroundColor Red
    exit 1
}

Write-Host "✓ Répertoire OK" -ForegroundColor Green
Write-Host ""

# Vérifier statut Git
Write-Host "🔍 Vérification statut Git..." -ForegroundColor Cyan
$git_status = git status --porcelain

if ($git_status) {
    Write-Host "⚠ Fichiers modifiés détectés" -ForegroundColor Yellow
    Write-Host "$git_status"
    Write-Host ""
    $response = Read-Host "Voulez-vous les ajouter et committer? (y/n)"
    
    if ($response -eq "y" -or $response -eq "Y") {
        git add .
        $commit_msg = Read-Host "Message de commit"
        git commit -m "$commit_msg"
    }
} else {
    Write-Host "✓ Working tree clean" -ForegroundColor Green
}

Write-Host ""
Write-Host "📤 Configuration du remote..." -ForegroundColor Cyan

# Vérifier si remote existe
try {
    $current_url = git remote get-url origin 2>$null
    if ($current_url) {
        Write-Host "ℹ Remote 'origin' existe déjà" -ForegroundColor Yellow
        Write-Host "  URL actuelle: $current_url"
        
        if ($current_url -ne $GITHUB_REPO) {
            Write-Host "  Mise à jour URL..."
            git remote set-url origin $GITHUB_REPO
        }
    }
} catch {
    Write-Host "Ajout du remote..."
    git remote add origin $GITHUB_REPO
}

Write-Host "✓ Remote configuré" -ForegroundColor Green
Write-Host ""

# Vérifier branche
$current_branch = git rev-parse --abbrev-ref HEAD
Write-Host "📌 Branche actuelle: $current_branch"

if ($current_branch -ne "main" -and $current_branch -ne "master") {
    Write-Host "⚠ Branche non-standard détectée" -ForegroundColor Yellow
    $response = Read-Host "Créer branche 'main'? (y/n)"
    
    if ($response -eq "y" -or $response -eq "Y") {
        git checkout -b main
    }
}

Write-Host ""
Write-Host "📊 Statut des commits:" -ForegroundColor Cyan
git log --oneline -5
Write-Host ""

Write-Host "🚀 Prêt à pousser vers GitHub" -ForegroundColor Green
Write-Host "  URL: $GITHUB_REPO"
Write-Host ""

$response = Read-Host "Continuer? (y/n)"
if ($response -ne "y" -and $response -ne "Y") {
    Write-Host "Annulé" -ForegroundColor Yellow
    exit 0
}

Write-Host ""
Write-Host "📤 Push en cours..." -ForegroundColor Cyan

git push -u origin main

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "╔═══════════════════════════════════════════════════════════╗" -ForegroundColor Green
    Write-Host "║           ✅ PUSH RÉUSSI! ✅                             ║" -ForegroundColor Green
    Write-Host "╚═══════════════════════════════════════════════════════════╝" -ForegroundColor Green
    Write-Host ""
    Write-Host "📍 Votre repository: https://github.com/$GITHUB_USER/$REPO_NAME" -ForegroundColor Green
    Write-Host ""
    Write-Host "⏭️  Prochaines étapes:" -ForegroundColor Yellow
    Write-Host "  1. Visiter votre repo GitHub"
    Write-Host "  2. Vérifier les fichiers"
    Write-Host "  3. Ajouter à votre portfolio"
    Write-Host "  4. Configurer GitHub Pages (optionnel)"
    Write-Host ""
    
    # Proposer d'ouvrir le repo
    $response = Read-Host "Ouvrir le repository dans le navigateur? (y/n)"
    if ($response -eq "y" -or $response -eq "Y") {
        Start-Process "https://github.com/$GITHUB_USER/$REPO_NAME"
    }
} else {
    Write-Host ""
    Write-Host "✗ ERREUR lors du push" -ForegroundColor Red
    Write-Host ""
    Write-Host "Dépannage:" -ForegroundColor Yellow
    Write-Host "  1. Vérifiez votre connexion Internet"
    Write-Host "  2. Vérifiez votre authentification GitHub"
    Write-Host "  3. Vérifiez les permissions du repository"
    Write-Host "  4. Lisez: GITHUB_PUSH_FINAL.md"
    exit 1
}

Write-Host ""
Write-Host "✨ Fait!"


