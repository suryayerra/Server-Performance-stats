#!/usr/bin/env bash

set -euo pipefail

echo "######################"
echo "# System Uptime Info #"
echo "######################"
uptime

echo
echo "###################"
echo "# Total CPU Usage #"
echo "###################"
top -bn1 | grep "%Cpu (s):" | cut -d ',' -f 4 | awk '{print "Usage : " 100-$1 "%"}'

echo
echo "######################"
echo "# Total Memory Usage #"
echo "######################"
free -m | awk '/^Mem:/ {
    total = $2 / 1024
    used  = $3 / 1024
    avail = $7 / 1024
    printf "Total:     %.2f GiB\n", total
    printf "Used:      %.2f GiB (%.2f%%)\n", used, ($3 / $2) * 100
    printf "Available: %.2f GiB (%.2f%%)\n", avail, ($7 / $2) * 100
}'

echo
echo "####################"
echo "# Total Disk Usage #"
echo "####################"

df -P / | awk 'NR==2 {
    usable_total = $3 + $4
    printf "Total: %.2f GiB\n", usable_total / 1048576
    printf "Used:  %.2f GiB (%.2f%%)\n", $3 / 1048576, ($3 / usable_total) * 100
    printf "Free:  %.2f GiB (%.2f%%)\n", $4 / 1048576, ($4 / usable_total) * 100
}'

echo
echo "###################################"
echo "# Top 5 Processes by Memory Usage #"
echo "###################################"
ps -eo user,pid,%mem,comm --sort=-%mem | head -n 6 | column -t

echo
echo "################################"
echo "# Top 5 Processes by CPU Usage #"
echo "################################"
ps -eo user,pid,%cpu,comm --sort=-%cpu | head -n 6 | column -t

