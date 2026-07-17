# Vigi-Framework (Project: Silentium Shield)

**Author:** Indrayaza Z. (Lonewolf) & Vigi AI
**Role:** SOC Analyst, Junior Pentester, Digital Forensics, Red Team Ops
**Compatibility:** Kali Linux, Parrot OS, Termux (Android)

Sebuah framework otomatis gabungan yang komprehensif untuk keperluan Red Team (Offensive / Blackhat simulation), Blue Team (Defensive / Whitehat), Purple Team (Auditing / Greyhat), dan Digital Forensics.

Dirancang khusus agar sangat ringan dijalankan di Virtual Machine berkapasitas memori terbatas maupun melalui mobile command line (Termux), tanpa mengorbankan fungsionalitas operasional keamanan siber.

## ⚠️ Legal Disclaimer
Framework ini dibangun KHUSUS untuk tujuan edukasi, audit keamanan yang diotorisasi (Authorized Penetration Testing), dan investigasi forensik digital (Blue Team/SOC operations). Segala bentuk penggunaan alat ini di luar kewenangan, untuk target yang tidak Anda miliki, dan tanpa izin tertulis dari pemilik sistem adalah ILEGAL. Penulis tidak bertanggung jawab atas penyalahgunaan, kerusakan, atau implikasi hukum apa pun yang diakibatkan oleh penggunaan skrip dan tools di dalam repository ini. 

## Cara Instalasi & Penggunaan
Pastikan OS kamu sudah terinstal dependensi dasar (git, bash, curl, wget).
    
1. Clone repositori ini ke lokal mesin kamu:
   \`git clone https://github.com/USERNAME_KAMU/Silentium-Shield-Toolkit.git\`
2. Masuk ke direktori repository:
   \`cd Silentium-Shield-Toolkit\`
3. Berikan hak akses eksekusi pada skrip utama dan setup:
   \`chmod +x vigi_framework.sh\`
   \`chmod +x setup.sh\`
4. (Opsional) Jalankan setup untuk menginstal dependencies yang kurang:
   \`./setup.sh\`
5. Jalankan framework:
   \`./vigi_framework.sh\`

**Note:** Sistem ini dilindungi dengan gerbang autentikasi. Akses publik diizinkan untuk melihat *source code*, namun eksekusi dibatasi hanya untuk *Authorized Personnel*.
