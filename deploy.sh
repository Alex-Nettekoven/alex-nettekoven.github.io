#!/bin/bash

# GitHub Pages Deployment Script for Portfolio Website
# This script helps deploy the portfolio to GitHub Pages

echo "🚀 Starting GitHub Pages deployment..."

# Check if git is initialized
if [ ! -d ".git" ]; then
    echo "❌ Git repository not found. Please run 'git init' first."
    exit 1
fi

# Check for required files
required_files=("index.html" "styles.css" "script.js")
for file in "${required_files[@]}"; do
    if [ ! -f "$file" ]; then
        echo "❌ Required file '$file' not found."
        exit 1
    fi
done

echo "✅ All required files found."

# Add all files
echo "📁 Adding files to git..."
git add .

# Commit changes
echo "💾 Committing changes..."
read -p "Enter commit message (or press Enter for default): " commit_message
if [ -z "$commit_message" ]; then
    commit_message="Update portfolio website - $(date '+%Y-%m-%d %H:%M:%S')"
fi

git commit -m "$commit_message"

# Push to GitHub
echo "🌐 Pushing to GitHub..."
git push origin main

echo "✅ Deployment complete!"
echo "🌍 Your website will be available at: https://alex-nettekoven.github.io"
echo "⏱️  Note: It may take a few minutes for changes to appear."

# Check if GitHub Pages is enabled
echo ""
echo "📋 GitHub Pages Setup Checklist:"
echo "   1. Repository should be named 'alex-nettekoven.github.io'"
echo "   2. Repository should be public"
echo "   3. Go to Settings > Pages"
echo "   4. Set Source to 'Deploy from a branch'"
echo "   5. Select 'main' branch and '/ (root)' folder"
echo "   6. Click Save"
