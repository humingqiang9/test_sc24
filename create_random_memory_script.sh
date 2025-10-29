#!/bin/bash

# Generate a random filename with .sh extension
random_filename="memory_check_$(openssl rand -hex 8).sh"

# Create the script with memory checking commands
cat > "$random_filename" << 'EOF'
#!/bin/bash

# Script to check system memory usage
echo "Memory Usage Information:"
echo "========================="
free -h
echo ""
echo "Detailed Memory Information:"
echo "============================"
cat /proc/meminfo
echo ""
echo "Memory usage by processes (top 10 memory consuming processes):"
echo "============================================================"
ps aux --sort=-%mem | head -11
EOF

# Make the generated script executable
chmod +x "$random_filename"

echo "Memory check script created: $random_filename"