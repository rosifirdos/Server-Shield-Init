#!/bin/bash

# ==============================================================================
# Script: main.sh
# Description: Entry point for Server-Shield-Init (Server Hardening Tool).
# Author: Senior DevOps Engineer (10 Years Experience)
# ==============================================================================

# --- Configuration (Adjust as needed) ---
SSH_PORT="2222" # Custom SSH port for hardening
NEW_USER="awros" # Replace with your target username
# Paste your SSH Public Key here for secure login:
SSH_PUB_KEY=""

# --- Terminal Colors ---
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[0;33m'
NC='\033[0m' # No Color

# --- Logging Functions ---
log_info()    { echo -e "${NC}[INFO]    $1${NC}"; }
log_success() { echo -e "${GREEN}[SUCCESS] $1${NC}"; }
log_warn()    { echo -e "${YELLOW}[WARN]    $1${NC}"; }
log_error()   { echo -e "${RED}[ERROR]   $1${NC}"; }

# --- Prerequisite Checks ---

# 1. Check if running as root
check_root() {
    if [[ "$EUID" -ne 0 ]]; then
        log_error "This script must be run as root (or with sudo)."
        exit 1
    fi
}

# 2. Check for internet connectivity
check_internet() {
    log_info "Checking internet connection..."
    if ping -q -c 1 -W 1 google.com >/dev/null; then
        log_success "Internet connection is stable."
    else
        log_error "No internet connection detected. Please check your network."
        exit 1
    fi
}

# --- Main Execution Flow ---

main() {
    clear
    echo "===================================================="
    echo "       🚀 SERVER-SHIELD-INIT: AUTOMATION TOOL        "
    echo "===================================================="
    
    check_root
    check_internet

    # Load modular scripts
    source "./scripts/user-mgmt.sh"
    source "./scripts/security.sh"
    source "./scripts/install-tools.sh"

    # Step 1: System Update
    update_system

    # Step 2: User Management
    setup_user "$NEW_USER" "$SSH_PUB_KEY"

    # Step 3: Security Hardening (SSH & UFW)
    harden_ssh "$SSH_PORT"
    setup_firewall "$SSH_PORT"

    # Step 4: Tool Installation
    install_docker "$NEW_USER"
    install_nginx
    install_monitoring

    echo "===================================================="
    log_success "SERVER SETUP AND HARDENING COMPLETE!"
    echo "===================================================="
    log_warn "PLEASE NOTE:"
    log_warn "1. SSH port has been changed to: $SSH_PORT"
    log_warn "2. Root login and Password Auth are DISABED."
    log_warn "3. Connect using: ssh -p $SSH_PORT $NEW_USER@your-server-ip"
    echo "===================================================="
}

# Run the main function
main "$@"
