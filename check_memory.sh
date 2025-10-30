#!/bin/bash

# Script to check system memory usage and save to a randomly named .sh file

# Function to generate random filename
generate_random_filename() {
    local random_name="memory_check_$(date +%s%N | cut -b10-15).sh"
    echo "$random_name"
}

# Get memory usage information
get_memory_info() {
    echo "# Memory Usage Information - Generated on $(date)"
    echo "# =========================================="
    echo ""
    echo "# Memory details (in KB):"
    free -k
    echo ""
    echo "# Memory details (in human-readable format):"
    free -h
    echo ""
    echo "# Detailed memory information from /proc/meminfo:"
    cat /proc/meminfo
}

# Generate random filename
random_filename=$(generate_random_filename)

# Get memory information and save to the randomly named file
get_memory_info > "$random_filename"

echo "Memory usage information has been saved to: $random_filename"
echo "File content preview:"
echo "===================="
head -20 "$random_filename"