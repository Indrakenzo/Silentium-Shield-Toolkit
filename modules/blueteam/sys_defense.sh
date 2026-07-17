#!/bin/bash

echo -e "\033[0;36m\n[=== BLUE TEAM: SYSTEM DEFENSE & MONITORING ===]\033[0m"
echo "1) Cek Koneksi Jaringan Aktif (Netstat)"
echo "2) Pindai Rootkit Dasar (Memerlukan chkrootkit)"
read -p "Pilih opsi pertahanan [1-2]: " DEF_OPT

mkdir -p reports

case $DEF_OPT in
    1)
        echo -e "\033[0;33m[*] Mengumpulkan data koneksi jaringan...\033[0m"
        # Menampilkan koneksi TCP/UDP yang sedang established
        netstat -tunapl 2>/dev/null | grep ESTABLISHED > reports/active_connections.txt
        echo -e "\033[0;32m[+] Data disimpan di reports/active_connections.txt\033[0m"
        ;;
    2)
        if command -v chkrootkit &> /dev/null; then
            echo -e "\033[0;33m[*] Menjalankan chkrootkit (Mungkin memerlukan akses sudo/root)...\033[0m"
            chkrootkit > reports/rootkit_scan.txt 2>/dev/null
            echo -e "\033[0;32m[+] Scan selesai. Hasil disimpan di reports/rootkit_scan.txt\033[0m"
        else
            echo -e "\033[0;31m[-] chkrootkit belum terinstal. Silakan jalankan setup.sh\033[0m"
        fi
        ;;
    *)
        echo -e "\033[0;31m[!] Pilihan tidak valid.\033[0m"
        ;;
esac

echo -e "\nTekan Enter untuk kembali ke menu utama..."
read
