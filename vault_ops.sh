#!/bin/bash

# Main menu loop
while true; do
    echo ""
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo "🔐 SECURE VAULT OPERATIONS"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo "1. Add Secret"
    echo "2. Update Secret"
    echo "3. Add Log Entry"
    echo "4. Access Keys"
    echo "5. Exit"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    read -p "Select an option (1-5): " choice
    
    case $choice in
        1)
            # Add Secret
            echo ""
            read -p "Enter the secret to add: " secret
            echo "$secret" >> ~/secure_vault/secrets.txt
            echo "✅ Secret added successfully!"
            ;;
        2)
            # Update Secret
            echo ""
            read -p "Enter the secret to find: " old_secret
            read -p "Enter the new secret: " new_secret
            
            # Check if the old secret exists
            if grep -q "$old_secret" ~/secure_vault/secrets.txt; then
                sed -i "s/$old_secret/$new_secret/g" ~/secure_vault/secrets.txt
                echo "✅ Secret updated successfully!"
            else
                echo "No match found."
            fi
            ;;
        3)
            # Add Log Entry
            echo ""
            read -p "Enter log message: " log_message
            timestamp=$(date "+%Y-%m-%d %H:%M:%S")
            echo "[$timestamp] $log_message" >> ~/secure_vault/logs.txt
            echo "✅ Log entry added successfully!"
            ;;
        4)
            # Access Keys
            echo ""
            echo "ACCESS DENIED 🚫"
            ;;
        5)
            # Exit
            echo ""
            echo "👋 Exiting Vault Operations. Stay secure!"
            exit 0
            ;;
        *)
            # Invalid option
            echo ""
            echo "❌ Invalid option. Please select 1-5."
            ;;
    esac
done
