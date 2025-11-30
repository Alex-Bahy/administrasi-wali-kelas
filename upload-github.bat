@echo off
echo ====================================
echo   GitHub Upload - SMK Admin App
echo ====================================
echo.

REM Check if git is installed
git --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Git tidak terinstall!
    echo Download di: https://git-scm.com/download/win
    pause
    exit /b
)

REM Get user input
set /p USERNAME="Masukkan GitHub Username: "
set /p REPONAME="Nama Repository (tekan Enter untuk 'smk-administrasi-wali-kelas'): "
if "%REPONAME%"=="" set REPONAME=smk-administrasi-wali-kelas

echo.
echo Inisialisasi Git...
git init

echo.
echo Menambahkan file...
git add .

echo.
echo Membuat commit...
git commit -m "Initial commit - Aplikasi Administrasi Wali Kelas SMK"

echo.
echo Menghubungkan ke GitHub...
git remote add origin https://github.com/%USERNAME%/%REPONAME%.git

echo.
echo Upload ke GitHub...
echo (Anda akan diminta password/token)
git branch -M main
git push -u origin main

echo.
echo ====================================
echo   BERHASIL UPLOAD KE GITHUB!
echo ====================================
echo Link: https://github.com/%USERNAME%/%REPONAME%
echo ====================================
echo.
pause
