#!/bin/bash

# Setup error mode
set -euo pipefail

# Check if we're root
if [ "$(id -u)" -ne 0 ]; then
  echo "Please run this installer as root."
  exit 1
fi

# Shortcuts
URL="https://apt.indi-engine.ai"
KEYRING="/etc/apt/keyrings/indi.gpg"

# Print where we are
echo "Installing Indi Engine CLI..."

# Install prerequisites
apt-get update
apt-get install -y curl ca-certificates

# Register the signing key
install -d -m 0755 /etc/apt/keyrings
curl -fsSL "$URL/keyring.gpg" -o "$KEYRING"
chmod 644 "$KEYRING"

# Register the APT repository
echo "deb [signed-by=$KEYRING] $URL stable main" > "/etc/apt/sources.list.d/indi.list"

# Install Indi Engine CLI
apt-get update
apt-get install -y indi

# Print result
echo
echo "Indi Engine CLI installed successfully."