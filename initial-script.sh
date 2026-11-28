#!/bin/bash

set -e

# Check root permission
if [ "$EUID" -ne 0 ]; then
    echo "Vui long chay script bang sudo!"
    exit 1
fi

echo "===== QUICKBITE INITIAL SETUP ====="

echo "[1/4] Updating system..."
apt-get update
apt-get upgrade -y

echo "[2/4] Installing packages..."
apt-get install -y openjdk-17-jdk git curl

echo "[3/4] Checking group..."
if ! getent group quickbite > /dev/null; then
    groupadd quickbite
    echo "Group quickbite created."
else
    echo "Group quickbite already exists."
fi

echo "[4/4] Checking user..."
if ! id quickbite > /dev/null 2>&1; then
    useradd -r -M -d /nonexistent -g quickbite -s /bin/false quickbite
    echo "User quickbite created."
else
    echo "User quickbite already exists."
fi

echo "===== SETUP COMPLETED ====="
