#!/bin/bash

echo "🚀 SMK Admin - GitHub Deployment Script"
echo "======================================="

# Check if git is installed
if ! command -v git &> /dev/null; then
    echo "❌ Git is not installed. Please install git first."
    exit 1
fi

# Initialize git if not already initialized
if [ ! -d .git ]; then
    echo "📦 Initializing Git repository..."
    git init
fi

# Add all files
echo "📝 Adding all files..."
git add .

# Commit
echo "💾 Creating commit..."
read -p "Enter commit message (default: 'Update'): " commit_msg
commit_msg=${commit_msg:-Update}
git commit -m "$commit_msg"

# Check if remote exists
if ! git remote | grep -q origin; then
    echo "🔗 No remote repository found."
    read -p "Enter your GitHub username: " username
    read -p "Enter repository name (default: smk-administrasi-wali-kelas): " repo_name
    repo_name=${repo_name:-smk-administrasi-wali-kelas}
    
    git remote add origin "https://github.com/$username/$repo_name.git"
    echo "✅ Remote repository added"
fi

# Push to GitHub
echo "📤 Pushing to GitHub..."
git branch -M main
git push -u origin main

echo "✅ Successfully deployed to GitHub!"
echo "🌐 Visit: https://github.com/$(git remote get-url origin | sed 's/.*github.com[:/]\(.*\)\.git/\1/')"
