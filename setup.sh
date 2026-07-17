#!/bin/bash

# Script instalasi dependensi otomatis
# Menyesuaikan dengan Kali/Parrot (apt) atau Termux (pkg)

echo -e "\033[0;36m[*] Memulai proses instalasi dependensi untuk Vigi-Framework...\033[0m"

# Deteksi package manager
if command -v apt &> /dev/null; then
    PKG_MANAGER="apt"
    UPDATE_CMD="sudo apt update -y"
    INSTALL_CMD="sudo apt install -y"
elif command -v pkg &> /dev/null; then
    PKG_MANAGER="pkg"
    UPDATE_CMD="pkg update -y"
    INSTALL_CMD="pkg install -y"
else
    echo -e "\033[0;31m[!] Package manager tidak didukung. Harap instal tools secara manual.\033[0m"
    exit 1
fi

echo -e "\033[0;33m[*] Menggunakan $PKG_MANAGER. Memperbarui repositori...\033[0m"
eval $UPDATE_CMD

# Daftar tools dasar yang dibutuhkan
TOOLS=(
    "nmap"
    "whois"
    "dnsutils" # untuk dig
    "exiftool"
    "binwalk"
    "curl"
    "wget"
)

# Instalasi loop
for tool in "${TOOLS[@]}"; do
    if ! command -v $tool &> /dev/null; then
        echo -e "\033[0;33m[*] Menginstal $tool...\033[0m"
        eval "$INSTALL_CMD $tool"
    else
        echo -e "\033[0;32m[+] $tool sudah terinstal.\033[0m"
    fi
done

echo -e "\033[0;32m[+] Setup selesai! Anda bisa menjalankan ./vigi_framework.sh sekarang.\033[0m"
