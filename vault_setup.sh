#!/bin/bash

# Step 1: Create the secure_vault directory
mkdir -p ~/secure_vault

# Step 2: Create files with welcome messages using I/O redirection
echo "Welcome to Keys Storage - Handle with Care!" > ~/secure_vault/keys.txt
echo "Welcome to Secrets Storage - Confidential Data Only!" > ~/secure_vault/secrets.txt
echo "Welcome to System Logs - Security Events Tracked Here!" > ~/secure_vault/logs.txt

# Step 3: Print success message
echo "✅ Secure Vault has been successfully created!"
echo ""
echo "📁 Vault contents:"
echo ""

# Step 4: List all files in long format
ls -l ~/secure_vault
