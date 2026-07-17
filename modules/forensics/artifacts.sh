#!/bin/bash

echo -e "\033[0;36m\n[=== DIGITAL FORENSICS: ARTIFACTS & EXTRACTION ===]\033[0m"
echo "1) Analisis Metadata File (ExifTool)"
echo "2) Ekstraksi File Tersembunyi / Firmware (Binwalk)"
echo "3) Kalkulasi Hash (SHA256 Check)"
read -p "Pilih opsi forensik [1-3]: " FOR_OPT
    
read -p "Masukkan full path file target (contoh: /home/user/file.jpg): " FILE_TARGET
if [ ! -f "$FILE_TARGET" ]; then
    echo -e "\033[0;31m[!] File tidak ditemukan atau path salah!\033[0m"
    sleep 2
    exit
fi

mkdir -p reports

case $FOR_OPT in
    1)
        echo -e "\033[0;33m[*] Mengekstrak metadata...\033[0m"
        exiftool "$FILE_TARGET" > reports/metadata_report.txt
        echo -e "\033[0;32m[+] Metadata disimpan di reports/metadata_report.txt\033[0m"
        ;;
    2)
        echo -e "\033[0;33m[*] Menjalankan Binwalk extraction...\033[0m"
        binwalk -e "$FILE_TARGET"
        echo -e "\033[0;32m[+] Proses binwalk selesai. Periksa direktori file target untuk hasil ekstraksi.\033[0m"
        ;;
    3)
        echo -e "\033[0;33m[*] Menghitung SHA256 Hash...\033[0m"
        HASH=$(sha256sum "$FILE_TARGET")
        echo -e "\033[0;32m[+] Hasil SHA256: $HASH\033[0m"
        echo "$HASH" > reports/hash_report.txt
        ;;
    *)
        echo -e "\033[0;31m[!] Pilihan tidak valid.\033[0m"
        ;;
esac

echo -e "\nTekan Enter untuk kembali ke menu utama..."
read
