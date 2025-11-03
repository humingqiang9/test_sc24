#!/bin/bash

# Script to check system memory usage
echo "Memory Usage Report"
echo "==================="
echo "Date: $(date)"
echo ""
echo "Memory information:"
free -h
echo ""
echo "Memory usage by process:"
ps aux --sort=-%mem | head -10
echo ""
echo "Top 5 memory-consuming processes:"
ps aux --sort=-%mem | awk 'NR>1{print $11, $4, $6, $12}' | head -5