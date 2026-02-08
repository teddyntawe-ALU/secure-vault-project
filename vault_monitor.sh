#!/bin/bash

echo "🔍 VAULT SECURITY MONITOR"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

# Initialize report file
report_file=~/secure_vault/vault_report.txt
echo "VAULT SECURITY REPORT" > $report_file
echo "Generated on: $(date)" >> $report_file
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" >> $report_file
echo "" >> $report_file

# Flag to track if any security risks found
security_risk=false

# Loop through each file in secure_vault
for file in ~/secure_vault/*; do
    # Skip the report file itself
    if [[ "$(basename $file)" == "vault_report.txt" ]]; then
        continue
    fi
    
    # Get file information
    filename=$(basename $file)
    size=$(stat -c%s "$file")
    modified=$(stat -c%y "$file" | cut -d'.' -f1)
    permissions=$(stat -c%a "$file")
    
    # Display to screen
    echo "📄 File: $filename"
    echo "   Size: $size bytes"
    echo "   Last Modified: $modified"
    echo "   Permissions: $permissions"
    
    # Write to report
    echo "File: $filename" >> $report_file
    echo "Size: $size bytes" >> $report_file
    echo "Last Modified: $modified" >> $report_file
    echo "Permissions: $permissions" >> $report_file
    
    # Check for security risk (permissions more open than 644)
    if [[ $permissions -gt 644 ]]; then
        echo "   ⚠️ SECURITY RISK DETECTED" | tee -a $report_file
        security_risk=true
    fi
    
    echo "" | tee -a $report_file
done

# Summary
if [[ $security_risk == true ]]; then
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" | tee -a $report_file
    echo "⚠️ WARNING: Security risks detected in vault!" | tee -a $report_file
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" | tee -a $report_file
fi

echo ""
echo "✅ Security report created: $report_file"
