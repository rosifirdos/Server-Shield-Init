# Product Requirements Document (PRD): **Server-Shield-Init**

**Status:** Draft / In-Progress  
**Author:** Awanda Rosi Firdaus  
**Target Role:** IT Infrastructure / DevOps Intern  

---

## 1. Ringkasan Proyek
**Server-Shield-Init** adalah sebuah proyek *open source* berbasis skrip automasi yang berfungsi untuk melakukan *deployment* awal pada server Linux (Ubuntu/Debian). Proyek ini mengubah server "kosong" menjadi lingkungan yang aman (*hardened*), teroptimasi, dan siap menjalankan aplikasi modern dalam satu perintah.

## 2. Latar Belakang & Masalah
* **Masalah:** Konfigurasi server secara manual memakan waktu lama, rawan terhadap kesalahan manusia (*human error*), dan seringkali mengabaikan standar keamanan dasar pada instalasi awal.
* **Solusi:** Sebuah skrip automasi yang memastikan setiap server memiliki standar keamanan dan perangkat lunak yang konsisten serta teruji.

## 3. Tujuan (Goals)
1. Menyediakan alat automasi "sekali klik" untuk setup server Linux.
2. Mengimplementasikan standar keamanan industri (*Security Hardening*).
3. Mengotomatisasi instalasi *container engine* (Docker) untuk kebutuhan *deployment* aplikasi.
4. Menunjukkan kompetensi teknis dalam manajemen sistem, keamanan jaringan, dan efisiensi operasional.

## 4. Target Pengguna
* **Developers:** Yang membutuhkan lingkungan server stabil untuk men-deploy aplikasi.
* **Junior SysAdmin/DevOps:** Sebagai *baseline* atau standar awal konfigurasi infrastruktur perusahaan.

## 5. Fitur Utama (Functional Requirements)

| Fitur | Deskripsi | Prioritas |
| :--- | :--- | :--- |
| **System Update** | Otomatisasi pembaharuan repositori dan *patching* keamanan sistem. | High |
| **User Management** | Pembuatan user non-root dengan hak akses sudo dan pengelolaan SSH Key. | High |
| **SSH Hardening** | Menonaktifkan login root, mengubah port default, dan mematikan autentikasi password. | High |
| **Firewall Setup** | Konfigurasi UFW untuk membatasi trafik masuk hanya pada port yang diperlukan. | High |
| **Docker Engine** | Instalasi otomatis Docker Engine dan Docker Compose plugin. | Medium |
| **Nginx Setup** | Instalasi dan konfigurasi dasar Nginx sebagai *Reverse Proxy*. | Medium |
| **Monitoring Tools** | Instalasi alat pemantauan sumber daya sistem dasar (htop, glances). | Low |

## 6. Spesifikasi Teknis
* **Environment:** Linux (Ubuntu 22.04 / 24.04 LTS).
* **Tools:** Bash Scripting / Ansible.
* **Version Control:** Git & GitHub.
* **Security Standards:** SSH Key-based authentication, UFW Firewall, Fail2Ban (Optional).

## 7. Struktur Repositori
```text
Server-Shield-Init/
├── scripts/
│   ├── security.sh       # Skrip hardening (Firewall, SSH)
│   ├── install-tools.sh  # Skrip instalasi software (Docker, Nginx)
│   └── cleanup.sh        # Pembersihan file sementara
├── configs/
│   ├── nginx.conf        # Template konfigurasi Nginx
│   └── sysctl.conf       # Optimasi kernel
├── main.sh               # Skrip utama (Entry Point)
├── LICENSE               # MIT License
└── README.md             # Dokumentasi penggunaan