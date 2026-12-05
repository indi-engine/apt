#!/bin/bash

set -euo pipefail

# Check if we're root
if [ "$(id -u)" -ne 0 ]; then
    echo "Please run this installer as root."
    exit 1
fi

# Shortcuts
URL="https://apt.indi-engine.ai"
KEYRING="/etc/apt/keyrings/indi.gpg"
SOURCES="/etc/apt/sources.list.d/indi.list"

echo "Installing Indi Engine CLI..."

# Install prerequisites
apt-get update
apt-get install -y curl ca-certificates

# Register the signing key
install -d -m 0755 /etc/apt/keyrings
curl -fsSL "$URL/keyring.gpg" -o "$KEYRING"
chmod 644 "$KEYRING"

# Register the APT repository
echo "deb [signed-by=$KEYRING] $URL stable main" > "$SOURCES"

# Install Indi Engine CLI
apt-get update
apt-get install -y indi

# Print result
echo
echo "Indi Engine CLI installed successfully."
indi --version