#!/bin/bash

# ==============================================================================
# Script: install-tools.sh
# Description: Automates installation of Docker, Nginx, and monitoring tools.
# ==============================================================================

# Install Docker and Docker Compose
install_docker() {
    log_info "Installing Docker Engine and Docker Compose..."

    # Install prerequisites
    apt-get install -y ca-certificates curl gnupg lsb-release

    # Add Docker's official GPG key
    mkdir -p /etc/apt/keyrings
    curl -fsSL https://download.docker.com/linux/ubuntu/gpg | gpg --dearmor -o /etc/apt/keyrings/docker.gpg

    # Add Docker repository
    echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu $(lsb_release -cs) stable" | tee /etc/apt/sources.list.d/docker.list > /dev/null

    # Install Docker and Docker Compose plugin
    apt-get update
    apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

    # Add user to docker group (if provided)
    if [[ -n "$1" ]]; then
        usermod -aG docker "$1"
        log_info "Added user $1 to docker group."
    fi

    log_success "Docker and Docker Compose installed successfully."
}

# Install Nginx as Reverse Proxy
install_nginx() {
    log_info "Installing Nginx..."
    apt-get install -y nginx
    
    # Simple check for Nginx status
    if systemctl is-active --quiet nginx; then
        log_success "Nginx installed and running."
    else
        log_warn "Nginx was installed but failed to start automatically."
    fi
}

# Install monitoring tools
install_monitoring() {
    log_info "Installing basic monitoring tools (htop, glances)..."
    apt-get install -y htop glances
    log_success "Monitoring tools installed."
}
