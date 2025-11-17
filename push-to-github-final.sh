#!/usr/bin/env bash

# 🚀 PUSH TO GITHUB - SCRIPT FINAL
# This script is designed for Linux/Mac users
# For Windows users, use: push-to-github.ps1

echo "=========================================="
echo "🚀 PUSH E-COMMERCE PROJECT TO GITHUB"
echo "=========================================="
echo ""

# Configuration
GITHUB_USERNAME="NazimCHETTAB06"
REPO_NAME="e-commerce"
REPO_URL="https://github.com/${GITHUB_USERNAME}/${REPO_NAME}.git"

echo "📋 Configuration:"
echo "   GitHub User: $GITHUB_USERNAME"
echo "   Repository: $REPO_NAME"
echo "   URL: $REPO_URL"
echo ""

# Step 1: Verify Git is initialized
if [ ! -d ".git" ]; then
    echo "❌ Error: Git repository not found!"
    echo "   Please run: git init"
    exit 1
fi

echo "✅ Git repository found"

# Step 2: Check Git status
echo ""
echo "📊 Current Git Status:"
git status

# Step 3: Verify remote
echo ""
echo "🔗 Checking remote configuration..."

CURRENT_REMOTE=$(git remote get-url origin 2>/dev/null)

if [ -z "$CURRENT_REMOTE" ]; then
    echo "⚠️  Remote not configured. Adding origin..."
    git remote add origin "$REPO_URL"
    echo "✅ Remote added: $REPO_URL"
else
    echo "✅ Remote already configured: $CURRENT_REMOTE"
fi

# Step 4: Ask for confirmation
echo ""
echo "📦 Ready to push:"
echo ""
git log origin/main..HEAD --oneline 2>/dev/null | while read line; do
    echo "   $line"
done

echo ""
read -p "Do you want to push to GitHub? (yes/no): " CONFIRM

if [ "$CONFIRM" != "yes" ] && [ "$CONFIRM" != "y" ]; then
    echo "❌ Push cancelled."
    exit 0
fi

# Step 5: Push to GitHub
echo ""
echo "🚀 Pushing to GitHub..."
echo ""

git push -u origin main

if [ $? -eq 0 ]; then
    echo ""
    echo "=========================================="
    echo "✅ SUCCESS! Project pushed to GitHub!"
    echo "=========================================="
    echo ""
    echo "📍 Visit your repository:"
    echo "   https://github.com/${GITHUB_USERNAME}/${REPO_NAME}"
    echo ""
    echo "📚 Next steps:"
    echo "   1. Check your repository on GitHub"
    echo "   2. Verify all files are present"
    echo "   3. Add to your portfolio"
    echo "   4. Share the link on LinkedIn"
    echo ""
else
    echo ""
    echo "=========================================="
    echo "❌ Push failed!"
    echo "=========================================="
    echo ""
    echo "Common issues:"
    echo "   1. Repository doesn't exist on GitHub"
    echo "      → Go to https://github.com/new and create it"
    echo "   2. Authentication failed"
    echo "      → Use Personal Access Token instead of password"
    echo "   3. Branch conflict"
    echo "      → Run: git pull origin main --allow-unrelated-histories"
    echo ""
    exit 1
fi


