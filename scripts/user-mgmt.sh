#!/bin/bash

# ==============================================================================
# Script: user-mgmt.sh
# Description: Handles non-root user creation and secure sudo configuration.
# ==============================================================================

# Create a new sudo user with SSH key support
setup_user() {
    local username=$1
    local pubkey=$2

    log_info "Starting User Management setup for: $username"

    # Check if user already exists
    if id "$username" &>/dev/null; then
        log_warn "User $username already exists. Skipping creation."
    else
        # Create user with bash shell
        useradd -m -s /bin/bash "$username"
        log_success "User $username created successfully."
        
        # Add to sudo group
        usermod -aG sudo "$username"
        
        # Configure passwordless sudo for the setup phase (optional, can be hardened later)
        echo "$username ALL=(ALL) NOPASSWD:ALL" > "/etc/sudoers.d/$username"
        chmod 0440 "/etc/sudoers.d/$username"
        log_info "Sudo privileges granted to $username."
    fi

    # Setup SSH Directory
    local user_home="/home/$username"
    mkdir -p "$user_home/.ssh"
    chmod 700 "$user_home/.ssh"

    if [[ -n "$pubkey" ]]; then
        echo "$pubkey" > "$user_home/.ssh/authorized_keys"
        log_success "SSH Public Key imported for $username."
    else
        log_warn "No SSH Public Key provided for $username. Ensure you set one manually!"
    fi

    # Fix permissions
    chown -R "$username:$username" "$user_home/.ssh"
    chmod 600 "$user_home/.ssh/authorized_keys"
}
