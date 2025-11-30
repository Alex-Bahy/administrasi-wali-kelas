# 📤 PANDUAN UPLOAD KE GITHUB

## 🚀 CARA 1: OTOMATIS (Rekomendasi)

### Langkah-langkah:
1. Buka terminal/command prompt di folder proyek
2. Jalankan perintah:
```bash
bash upload-github.sh
```
3. Masukkan username GitHub Anda
4. Script akan otomatis upload

---

## 📝 CARA 2: MANUAL STEP-BY-STEP

### A. Persiapan di GitHub

1. **Login ke GitHub**
   - Buka https://github.com
   - Login dengan akun Anda

2. **Buat Repository Baru**
   - Klik tombol `New` (warna hijau) atau
   - Klik `+` di kanan atas > `New repository`

3. **Setup Repository**
   - Repository name: `smk-administrasi-wali-kelas`
   - Description: `Aplikasi Administrasi Wali Kelas SMK`
   - Public (gratis) atau Private
   - **JANGAN** centang:
     - Add a README file
     - Add .gitignore
     - Choose a license
   - Klik `Create repository`

### B. Upload dari Terminal/Command Prompt

Buka terminal di folder proyek, lalu jalankan:

```bash
# 1. Inisialisasi Git
git init

# 2. Tambahkan semua file
git add .

# 3. Commit pertama
git commit -m "Initial commit - Aplikasi Administrasi Wali Kelas SMK"

# 4. Hubungkan ke GitHub (ganti USERNAME dengan username Anda)
git remote add origin https://github.com/USERNAME/smk-administrasi-wali-kelas.git

# 5. Push ke GitHub
git branch -M main
git push -u origin main
```

**Catatan**: Saat push, Anda akan diminta:
- Username: username GitHub Anda
- Password: Personal Access Token (bukan password biasa!)

### C. Upload via GitHub Website (Alternatif)

1. Buka repository yang sudah dibuat
2. Klik `uploading an existing file`
3. Drag & drop semua file proyek (kecuali node_modules)
4. Tulis commit message: "Initial commit"
5. Klik `Commit changes`

---

## 🔑 MEMBUAT PERSONAL ACCESS TOKEN

GitHub sekarang menggunakan token, bukan password:

1. Buka https://github.com/settings/tokens
2. Klik `Generate new token (classic)`
3. Beri nama: "Upload Project"
4. Centang: `repo` (full control)
5. Klik `Generate token`
6. **COPY TOKEN SEKARANG** (tidak bisa dilihat lagi!)
7. Gunakan token ini sebagai password saat push

---

## 🌐 DEPLOY KE GITHUB PAGES (OPTIONAL)

### Otomatis dengan GitHub Actions:

1. **Buat file** `.github/workflows/deploy.yml`:

```yaml
name: Deploy to GitHub Pages

on:
  push:
    branches: [main]

jobs:
  build-and-deploy:
    runs-on: ubuntu-latest
    
    steps:
      - uses: actions/checkout@v3
      
      - name: Setup Node.js
        uses: actions/setup-node@v3
        with:
          node-version: 18
          
      - name: Install dependencies
        run: npm install
        
      - name: Build project
        run: npm run build
        
      - name: Deploy to GitHub Pages
        uses: peaceiris/actions-gh-pages@v3
        with:
          github_token: ${{ secrets.GITHUB_TOKEN }}
          publish_dir: ./dist
```

2. **Push file ini ke GitHub**

3. **Aktifkan GitHub Pages**:
   - Settings > Pages
   - Source: `Deploy from a branch`
   - Branch: `gh-pages` / `/ (root)`
   - Save

4. **Tunggu 2-5 menit**

5. **Akses di**: `https://USERNAME.github.io/smk-administrasi-wali-kelas`

---

## ❌ TROUBLESHOOTING

### Error: Permission denied
```bash
# Gunakan Personal Access Token, bukan password
```

### Error: Repository not found
```bash
# Cek nama repository dan username
git remote -v
git remote set-url origin https://github.com/USERNAME/REPO-NAME.git
```

### Error: src refspec main does not match
```bash
# Gunakan branch master
git branch -M master
git push -u origin master
```

### Error: Large files
```bash
# Pastikan node_modules tidak terupload
echo "node_modules/" >> .gitignore
git rm -r --cached node_modules
git commit -m "Remove node_modules"
```

---

## 📱 QUICK COMMANDS

```bash
# Update perubahan
git add .
git commit -m "Update fitur X"
git push

# Lihat status
git status

# Lihat history
git log --oneline

# Batalkan perubahan
git reset --hard HEAD
```

---

## 🎉 SELESAI!

Repository Anda: `https://github.com/[USERNAME]/smk-administrasi-wali-kelas`

Live Demo (jika pakai GitHub Pages): `https://[USERNAME].github.io/smk-administrasi-wali-kelas`
