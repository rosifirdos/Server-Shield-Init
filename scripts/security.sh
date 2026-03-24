#!/bin/bash

# ==============================================================================
# Script: security.sh
# Description: Handles SSH hardening, UFW setup, and system-wide security.
# ==============================================================================

# Update system packages
update_system() {
    log_info "Updating system packages..."
    apt-get update && apt-get upgrade -y
    apt-get autoremove -y
    log_success "System update complete."
}

# SSH Hardening (Disable Root Login, Change Port)
harden_ssh() {
    local ssh_port=$1
    local ssh_config="/etc/ssh/sshd_config"

    log_info "Starting SSH hardening process (Port: $ssh_port)..."

    # Backup current SSH config
    cp "$ssh_config" "$ssh_config.bak"

    # Modify SSH parameters
    sed -i "s/^#Port 22/Port $ssh_port/" "$ssh_config"
    sed -i "s/^Port 22/Port $ssh_port/" "$ssh_config"
    sed -i "s/^PermitRootLogin yes/PermitRootLogin no/" "$ssh_config"
    sed -i "s/^#PermitRootLogin prohibit-password/PermitRootLogin no/" "$ssh_config"
    sed -i "s/^#PasswordAuthentication yes/PasswordAuthentication no/" "$ssh_config"
    sed -i "s/^PasswordAuthentication yes/PasswordAuthentication no/" "$ssh_config"

    # Restart SSH service
    systemctl restart ssh
    log_success "SSH hardened. Root login disabled, port changed to $ssh_port, and password auth disabled."
}

# Firewall Configuration (UFW)
setup_firewall() {
    local ssh_port=$1
    log_info "Configuring UFW Firewall..."

    # Default policies: Deny incoming, Allow outgoing
    ufw default deny incoming
    ufw default allow outgoing

    # Allow custom SSH Port
    ufw allow "$ssh_port"/tcp
    # Allow HTTP/HTTPS
    ufw allow 80/tcp
    ufw allow 443/tcp

    # Enable firewall (non-interactive)
    ufw --force enable
    log_success "UFW configured and enabled with rules for port $ssh_port, 80, and 443."
}
