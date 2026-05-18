#!/bin/bash

# PSAM Dashboard - GitHub Pages Deployment Script
# 部署脚本

set -e  # Exit on error

echo "🚀 PSAM Dashboard Deployment Script"
echo "===================================="
echo ""

# Check if we're in the right directory
if [ ! -f "index.html" ]; then
    echo "❌ Error: index.html not found. Are you in the correct directory?"
    exit 1
fi

# Check if git is initialized
if [ ! -d ".git" ]; then
    echo "❌ Error: Git repository not initialized"
    exit 1
fi

# Get GitHub username
echo "📝 Please enter your GitHub username:"
read -r GITHUB_USERNAME

if [ -z "$GITHUB_USERNAME" ]; then
    echo "❌ Error: GitHub username cannot be empty"
    exit 1
fi

REPO_NAME="psam-regional-seller-dashboard"
REPO_URL="https://github.com/${GITHUB_USERNAME}/${REPO_NAME}.git"

echo ""
echo "Repository will be created at:"
echo "  $REPO_URL"
echo ""
echo "⚠️  IMPORTANT: Please create this repository on GitHub first!"
echo "   Visit: https://github.com/new"
echo "   Repository name: $REPO_NAME"
echo "   Visibility: Public"
echo "   DO NOT initialize with README, .gitignore, or license"
echo ""
read -p "Have you created the repository on GitHub? (y/n) " -n 1 -r
echo ""

if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "Please create the repository first, then run this script again."
    exit 0
fi

# Check if remote already exists
if git remote get-url origin &> /dev/null; then
    echo "⚠️  Remote 'origin' already exists. Removing it..."
    git remote remove origin
fi

# Add remote
echo "🔗 Adding remote repository..."
git remote add origin "$REPO_URL"

# Verify branch name
CURRENT_BRANCH=$(git branch --show-current)
if [ "$CURRENT_BRANCH" != "main" ]; then
    echo "🔄 Renaming branch to 'main'..."
    git branch -M main
fi

# Push to GitHub
echo "⬆️  Pushing to GitHub..."
git push -u origin main

echo ""
echo "✅ Deployment successful!"
echo ""
echo "📊 Your dashboard is being built on GitHub Pages..."
echo "   This may take 1-3 minutes."
echo ""
echo "🌐 Your public URLs will be:"
echo "   Landing page:"
echo "   https://${GITHUB_USERNAME}.github.io/${REPO_NAME}/"
echo ""
echo "   English GMV Overview:"
echo "   https://${GITHUB_USERNAME}.github.io/${REPO_NAME}/PSAM_Regional_Seller_Management.html"
echo ""
echo "   English Performance Overview:"
echo "   https://${GITHUB_USERNAME}.github.io/${REPO_NAME}/PSAM_Seller_Performance_Management.html"
echo ""
echo "📋 Next steps:"
echo "   1. Go to: https://github.com/${GITHUB_USERNAME}/${REPO_NAME}/settings/pages"
echo "   2. Under 'Source', select 'Deploy from a branch'"
echo "   3. Select branch: 'main', folder: '/ (root)'"
echo "   4. Click 'Save'"
echo "   5. Wait 1-3 minutes for deployment"
echo "   6. Visit your dashboard URL!"
echo ""
echo "🎉 Happy analyzing!"
