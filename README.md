# Aplikasi Administrasi Wali Kelas SMK

Aplikasi web modern untuk mengelola data siswa SMK dengan fitur CRUD, export data, dan dashboard interaktif.

## 🚀 Fitur Utama

- ✅ **Autentikasi**: Login dengan kredensial yang aman
- ✅ **Dashboard**: Statistik dan grafik data siswa
- ✅ **CRUD Siswa**: Tambah, edit, hapus, dan lihat data siswa
- ✅ **Search & Filter**: Pencarian dan filter berdasarkan kelas/rombel
- ✅ **Export Data**: Export ke JSON dan Excel
- ✅ **Responsive Design**: Tampilan optimal di desktop dan mobile
- ✅ **LocalStorage**: Penyimpanan data lokal dengan opsi migrasi ke cloud

## 📋 Prasyarat

- Node.js (versi 14 atau lebih tinggi)
- npm atau yarn
- Git

## 🛠️ Instalasi

### 1. Clone atau Download Proyek

```bash
# Clone dari GitHub (jika sudah diupload)
git clone https://github.com/username/smk-administrasi-wali-kelas.git
cd smk-administrasi-wali-kelas

# Atau extract file ZIP jika download manual
```

### 2. Install Dependencies

```bash
npm install
```

### 3. Jalankan Aplikasi

```bash
# Mode development
npm run dev

# Aplikasi akan berjalan di http://localhost:3000
```

## 📦 Build untuk Production

```bash
# Build aplikasi
npm run build

# Preview hasil build
npm run preview
```

## 🔑 Kredensial Login

- **Username**: walikelasXMPLB
- **Password**: SMKBisaHebat

## 📁 Struktur Folder

```
smk-administrasi-wali-kelas/
├── src/
│   ├── components/       # Komponen React reusable
│   │   ├── Navbar.jsx
│   │   ├── StudentCard.jsx
│   │   ├── SearchBar.jsx
│   │   └── DashboardStats.jsx
│   ├── pages/            # Halaman aplikasi
│   │   ├── Login.jsx
│   │   ├── Dashboard.jsx
│   │   ├── StudentList.jsx
│   │   └── StudentForm.jsx
│   ├── utils/            # Utility functions
│   │   ├── auth.js       # Autentikasi
│   │   ├── storage.js    # Data management
│   │   └── export.js     # Export functionality
│   ├── data/            # Data awal
│   │   └── students.json
│   ├── App.jsx          # Main app component
│   ├── main.jsx         # Entry point
│   └── index.css        # Tailwind CSS
├── public/
├── index.html
├── package.json
├── vite.config.js
├── tailwind.config.js
├── postcss.config.js
└── README.md
```

## 📤 Upload ke GitHub

### 1. Buat Repository Baru di GitHub

1. Login ke GitHub
2. Klik tombol "New" atau "Create repository"
3. Beri nama: `smk-administrasi-wali-kelas`
4. Set sebagai Public atau Private
5. Jangan centang "Initialize this repository with README"
6. Klik "Create repository"

### 2. Upload dari Terminal/Command Line

```bash
# Inisialisasi Git
git init

# Tambahkan semua file
git add .

# Commit pertama
git commit -m "Initial commit - Aplikasi Administrasi Wali Kelas SMK"

# Tambahkan remote repository (ganti USERNAME dengan username GitHub Anda)
git remote add origin https://github.com/USERNAME/smk-administrasi-wali-kelas.git

# Push ke GitHub
git branch -M main
git push -u origin main
```

### 3. Update Perubahan

```bash
# Setelah melakukan perubahan
git add .
git commit -m "Deskripsi perubahan"
git push
```

## 🔄 Migrasi ke Firebase

### 1. Setup Firebase

```bash
# Install Firebase
npm install firebase
```

### 2. Konfigurasi Firebase

Edit file `src/utils/storage.js` dan uncomment bagian Firebase:

```javascript
import { initializeApp } from 'firebase/app'
import { getFirestore } from 'firebase/firestore'

const firebaseConfig = {
  apiKey: "your-api-key",
  authDomain: "your-auth-domain",
  projectId: "your-project-id",
  storageBucket: "your-storage-bucket",
  messagingSenderId: "your-sender-id",
  appId: "your-app-id"
}

const app = initializeApp(firebaseConfig)
const db = getFirestore(app)

// Ganti export default storage dengan FirebaseAdapter
```

### 3. Setup Firestore

1. Buka Firebase Console
2. Buat collection "students"
3. Import data awal dari `students.json`

## 🔄 Migrasi ke Supabase

### 1. Setup Supabase

```bash
# Install Supabase client
npm install @supabase/supabase-js
```

### 2. Konfigurasi Supabase

Edit file `src/utils/storage.js` dan uncomment bagian Supabase:

```javascript
import { createClient } from '@supabase/supabase-js'

const supabaseUrl = 'https://your-project.supabase.co'
const supabaseKey = 'your-anon-key'

const supabase = createClient(supabaseUrl, supabaseKey)

// Ganti export default storage dengan SupabaseAdapter
```

### 3. Setup Database

```sql
-- Buat tabel di Supabase
CREATE TABLE students (
  id SERIAL PRIMARY KEY,
  nis VARCHAR(20),
  nama VARCHAR(100),
  kelas VARCHAR(10),
  jurusan VARCHAR(20),
  rombel VARCHAR(30),
  jenisKelamin CHAR(1),
  alamat TEXT,
  noHp VARCHAR(15),
  namaOrtu VARCHAR(100),
  created_at TIMESTAMP DEFAULT NOW()
);
```

## 🎨 Kustomisasi

### Mengubah Warna Tema

Edit `tailwind.config.js`:

```javascript
theme: {
  extend: {
    colors: {
      primary: '#60A5FA',   // Ubah warna utama
      secondary: '#3B82F6', // Ubah warna sekunder
      accent: '#1E40AF'     // Ubah warna aksen
    }
  }
}
```

### Menambah Jurusan Baru

Edit `src/pages/StudentForm.jsx` pada bagian select jurusan:

```javascript
<option value="MPLB">MPLB</option>
<option value="AKL">AKL</option>
// Tambahkan jurusan baru di sini
<option value="DKV">DKV</option>
```

## 📱 Screenshots

- **Login Page**: Halaman autentikasi dengan desain modern
- **Dashboard**: Statistik dan grafik interaktif
- **Data Siswa**: Tampilan grid dan tabel dengan search/filter
- **Form Siswa**: Form input dengan validasi

## 🛠️ Teknologi yang Digunakan

- **React 18**: Library UI modern
- **Vite**: Build tool super cepat
- **Tailwind CSS**: Utility-first CSS framework
- **React Router**: Routing navigasi
- **Recharts**: Grafik dan chart
- **XLSX**: Export ke Excel
- **LocalStorage**: Penyimpanan lokal

## 📝 Lisensi

MIT License - Bebas digunakan untuk keperluan apapun

## 🤝 Kontribusi

1. Fork repository
2. Buat branch fitur (`git checkout -b fitur-baru`)
3. Commit perubahan (`git commit -m 'Tambah fitur baru'`)
4. Push ke branch (`git push origin fitur-baru`)
5. Buat Pull Request

## 🐛 Troubleshooting

### Error: Module not found

```bash
# Hapus node_modules dan install ulang
rm -rf node_modules
npm install
```

### Port 3000 sudah digunakan

Edit `vite.config.js`:

```javascript
server: {
  port: 3001 // Ganti ke port lain
}
```

### Build error

```bash
# Clear cache
npm cache clean --force
npm install
npm run build
```

## 📧 Support

Untuk bantuan dan pertanyaan, silakan buat Issue di GitHub repository.

---

**Dibuat dengan ❤️ untuk SMK Indonesia**
