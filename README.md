# 🛡️ Server-Shield-Init

**Server-Shield-Init** is a production-grade automation script designed to transform a fresh Linux installation (Ubuntu/Debian) into a secure, optimized, and container-ready server environment in minutes.

---

## 🚀 Key Features

*   **⚡ Automated Deployment:** Single-command setup for the entire server.
*   **🔒 Security Hardening:**
    *   Changes default SSH port (22 → 2222).
    *   Disables Root login and Password Authentication.
    *   Configures a strict UFW Firewall (SSH, HTTP, HTTPS).
*   **👤 User Management:** Creates a secure non-root user with `sudo` privileges and SSH key setup.
*   **🐳 Modern Stack:** Automated installation of Docker Engine, Docker Compose, and Nginx.
*   **📊 Monitoring:** Ready-to-use basic monitoring tools (`htop`, `glances`).
*   **📜 Clean & Modular:** Bash scripts built with industry standards, clear logging, and error handling.

---

## 🛠️ Getting Started

### 1. Prerequisites
*   Operating System: Ubuntu 22.04 LTS / 24.04 LTS (Recommended).
*   Target Machine: Fresh VPS or Server instance.
*   Access: Must have `root` or `sudo` privileges.

### 2. Configuration
Before running, edit the configuration section in `main.sh`:
```bash
SSH_PORT="2222"   # Custom SSH port
NEW_USER="awros"  # Your desired non-root username
SSH_PUB_KEY="ssh-rsa AAAAB3..." # Your SSH Public Key
```

### 3. Installation
Clone the repository and run the setup tool:
```bash
git clone https://github.com/yourusername/Server-Shield-Init.git
cd Server-Shield-Init
chmod +x main.sh scripts/*.sh
sudo ./main.sh
```

---

## ⚠️ Important Post-Installation Note
After execution completes:
1.  **Do not close your current terminal session** until you verify you can connect via the new port.
2.  Log in using the new user and custom port:
    ```bash
    ssh -p 2222 awros@your-server-ip
    ```
3.  Root login via port 22 will be blocked permanently.

---

## 👨‍💻 Author
**Awanda Rosi Firdaus**  
*IT Infrastructure / DevOps Enthusiast*

---

## ⚖️ License
This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
