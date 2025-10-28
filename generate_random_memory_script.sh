#!/bin/bash

# Create a random filename with .sh extension
random_filename="memory_check_$(date +%s)_$$.sh"

# Save the memory checking script content to the randomly named file
cat > "$random_filename" << 'EOF'
#!/bin/bash

# Script to check system memory usage
echo "Memory Usage Information:"
echo "========================="
free -h
echo ""
echo "Detailed Memory Information:"
echo "============================"
cat /proc/meminfo | grep -E "MemTotal|MemFree|MemAvailable|Buffers|Cached"
echo ""
echo "Memory Usage Percentage:"
echo "========================"
# Calculate memory usage percentage
total_mem=$(free | awk 'NR==2{print $2}')
used_mem=$(free | awk 'NR==2{print $3}')
mem_percentage=$(awk "BEGIN {printf \"%.2f\", ${used_mem}*100/${total_mem}}")
echo "Memory Usage: ${mem_percentage}%"
EOF

echo "Memory checking script saved to: $random_filename"
chmod +x "$random_filename"