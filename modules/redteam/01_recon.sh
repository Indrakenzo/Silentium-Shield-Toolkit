#!/bin/bash

# Pastikan folder reports ada
mkdir -p reports

echo -e "\033[0;36m\n[=== RED TEAM: RECONNAISSANCE MODULE ===]\033[0m"
read -p "Masukkan Target (IP/Domain): " TARGET
if [ -z "$TARGET" ]; then 
    echo "Target kosong. Kembali ke menu..."
    sleep 1
    exit
fi
    
echo -e "\033[0;33m[*] Menjalankan Whois Lookup...\033[0m"
whois $TARGET > "reports/whois_$TARGET.txt" 2>/dev/null
echo -e "\033[0;32m[+] Hasil disimpan di reports/whois_$TARGET.txt\033[0m"

echo -e "\033[0;33m[*] Menjalankan DNS Enumeration (dig)...\033[0m"
dig ANY $TARGET +short > "reports/dns_$TARGET.txt" 2>/dev/null
echo -e "\033[0;32m[+] Hasil disimpan di reports/dns_$TARGET.txt\033[0m"

echo -e "\033[0;33m[*] Menjalankan Fast Port Scan (nmap)...\033[0m"
nmap -F -T4 $TARGET -oN "reports/nmap_scan_$TARGET.txt" 2>/dev/null
echo -e "\033[0;32m[+] Hasil disimpan di reports/nmap_scan_$TARGET.txt\033[0m"

echo -e "\nTekan Enter untuk kembali ke menu utama..."
read
