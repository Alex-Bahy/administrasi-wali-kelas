#!/bin/bash

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${GREEN}==================================${NC}"
echo -e "${GREEN}  GitHub Auto Upload Script${NC}"
echo -e "${GREEN}  SMK Administrasi Wali Kelas${NC}"
echo -e "${GREEN}==================================${NC}"
echo ""

# Step 1: Check if git is installed
if ! command -v git &> /dev/null; then
    echo -e "${RED}❌ Git belum terinstall. Install dulu dengan: apt-get install git${NC}"
    exit 1
fi

# Step 2: Get GitHub credentials
echo -e "${YELLOW}📝 Masukkan data GitHub Anda:${NC}"
read -p "GitHub Username: " GITHUB_USER
read -p "Nama Repository (default: smk-administrasi-wali-kelas): " REPO_NAME
REPO_NAME=${REPO_NAME:-smk-administrasi-wali-kelas}

# Step 3: Initialize git
echo -e "${YELLOW}🔧 Inisialisasi Git...${NC}"
git init
git config user.name "$GITHUB_USER"
git config user.email "$GITHUB_USER@users.noreply.github.com"

# Step 4: Add all files
echo -e "${YELLOW}📦 Menambahkan semua file...${NC}"
git add .

# Step 5: Commit
echo -e "${YELLOW}💾 Membuat commit...${NC}"
git commit -m "Initial commit - Aplikasi Administrasi Wali Kelas SMK"

# Step 6: Create repo via GitHub API (optional)
echo -e "${YELLOW}🌐 Membuat repository di GitHub...${NC}"
echo -e "${YELLOW}Butuh Personal Access Token? (y/n):${NC}"
read -p "" CREATE_REPO

if [ "$CREATE_REPO" = "y" ]; then
    read -s -p "GitHub Personal Access Token: " TOKEN
    echo ""
    
    # Create repository
    curl -u "$GITHUB_USER:$TOKEN" https://api.github.com/user/repos -d "{\"name\":\"$REPO_NAME\",\"description\":\"Aplikasi Administrasi Wali Kelas SMK\",\"private\":false}"
    echo ""
fi

# Step 7: Add remote and push
echo -e "${YELLOW}📤 Upload ke GitHub...${NC}"
git remote add origin "https://github.com/$GITHUB_USER/$REPO_NAME.git"
git branch -M main

echo -e "${YELLOW}Push ke GitHub (butuh password/token)${NC}"
git push -u origin main

# Success message
echo ""
echo -e "${GREEN}✅ BERHASIL UPLOAD KE GITHUB!${NC}"
echo -e "${GREEN}==================================${NC}"
echo -e "${GREEN}📎 Link Repository:${NC}"
echo -e "${GREEN}   https://github.com/$GITHUB_USER/$REPO_NAME${NC}"
echo -e "${GREEN}==================================${NC}"
echo ""
echo -e "${YELLOW}📌 Langkah selanjutnya:${NC}"
echo "1. Buka link di atas"
echo "2. Klik Settings > Pages"
echo "3. Pilih Source: GitHub Actions"
echo "4. Deploy dengan Vite"
