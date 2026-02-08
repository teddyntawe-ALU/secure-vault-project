#!/bin/bash

# Function to update file permissions
update_permission() {
    local file=$1
    local default_perm=$2
    
    echo ""
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo "File: $file"
    echo "Current permissions:"
    ls -l ~/secure_vault/$file
    echo ""
    
    read -p "Do you want to update the permission? (y/n): " answer
    
    if [[ "$answer" == "y" || "$answer" == "Y" ]]; then
        read -p "Enter new permission (e.g., 600, 640, 644): " new_perm
        
        # If user presses Enter without input, use default
        if [[ -z "$new_perm" ]]; then
            chmod $default_perm ~/secure_vault/$file
            echo "✅ Applied default permission: $default_perm"
        else
            chmod $new_perm ~/secure_vault/$file
            echo "✅ Permission updated to: $new_perm"
        fi
    elif [[ "$answer" == "n" || "$answer" == "N" ]]; then
        echo "⏭️  Permission left unchanged"
    else
        # If neither y nor n, treat as pressing Enter (apply default)
        chmod $default_perm ~/secure_vault/$file
        echo "✅ Applied default permission: $default_perm"
    fi
}

# Check if secure_vault exists
if [[ ! -d ~/secure_vault ]]; then
    echo "❌ ERROR: secure_vault directory does not exist!"
    echo "Please run vault_setup.sh first."
    exit 1
fi

echo "🔒 VAULT PERMISSION MANAGER"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

# Update permissions for each file with their defaults
update_permission "keys.txt" "600"
update_permission "secrets.txt" "640"
update_permission "logs.txt" "644"

# Display final permissions
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "📋 FINAL FILE PERMISSIONS:"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
ls -l ~/secure_vault
