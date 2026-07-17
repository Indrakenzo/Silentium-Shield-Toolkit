#!/bin/bash

# ==============================================================================
# Vigi-Framework (Project: Silentium Shield)
# Author: Indrayaza Z. (Lonewolf) & Vigi AI
# OS: Kali Linux, Parrot OS, Termux
# ==============================================================================

# --- Konfigurasi Warna ---
GREEN='\033[0;32m'
RED='\033[0;31m'
CYAN='\033[0;36m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# --- Variabel Kredensial ---
AUTH_USER="Lonewolf"
AUTH_PASS="Silentium-Shield"

# --- Fungsi Autentikasi ---
function login_screen() {
    clear
    echo -e "${CYAN}====================================================${NC}"
    echo -e "${CYAN}   SILENTIUM SHIELD TOOLKIT - AUTHORIZED PERSONNEL  ${NC}"
    echo -e "${CYAN}====================================================${NC}"
    
    read -p "Username: " input_user
    read -s -p "Password: " input_pass
    echo ""

    if [[ "$input_user" == "$AUTH_USER" && "$input_pass" == "$AUTH_PASS" ]]; then
        echo -e "${GREEN}[+] Akses Diberikan. Selamat datang, $AUTH_USER.${NC}"
        sleep 1
    else
        echo -e "${RED}[!] Akses Ditolak. Upaya login dicatat.${NC}"
        exit 1
    fi
}

# --- Main Menu ---
function main_menu() {
    while true; do
        clear
        echo -e "${CYAN}====================================================${NC}"
        echo -e "         VIGI-FRAMEWORK: MAIN OPERATIONS CENTER       "
        echo -e "${CYAN}====================================================${NC}"
        echo "1. Red Team Ops      (Recon & Scanning)"
        echo "2. Blue Team Ops     (Defense & Monitoring)"
        echo "3. Digital Forensics (Artifacts & Extraction)"
        echo "4. Exit Sistem"
        echo -e "${CYAN}====================================================${NC}"
        read -p "Pilih kompartemen [1-4]: " MENU_OPT

        case $MENU_OPT in
            1) 
                if [ -f "./modules/redteam/01_recon.sh" ]; then
                    bash ./modules/redteam/01_recon.sh
                else
                    echo -e "${RED}[!] Modul Recon tidak ditemukan. Pastikan direktori lengkap.${NC}"
                    sleep 2
                fi
                ;;
            2) 
                if [ -f "./modules/blueteam/sys_defense.sh" ]; then
                    bash ./modules/blueteam/sys_defense.sh
                else
                    echo -e "${RED}[!] Modul Blue Team tidak ditemukan.${NC}"
                    sleep 2
                fi
                ;;
            3) 
                if [ -f "./modules/forensics/artifacts.sh" ]; then
                    bash ./modules/forensics/artifacts.sh
                else
                    echo -e "${RED}[!] Modul Forensik tidak ditemukan.${NC}"
                    sleep 2
                fi
                ;;
            4) 
                echo -e "${YELLOW}[*] Menutup sistem. Sampai jumpa, Bos.${NC}"
                exit 0 
                ;;
            *) 
                echo -e "${RED}[!] Pilihan tidak valid!${NC}"
                sleep 1
                ;;
        esac
    done
}

# Eksekusi
login_screen
main_menu
