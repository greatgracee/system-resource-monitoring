
#!/bin/bash

# ==========================================
# SYSTEM RESOURCE MONITORING SCRIPT
# Monitors CPU, RAM, DISK and NETWORK
# ==========================================

echo "======================================"
echo "       LINUX SYSTEM RESOURCE MONITOR"
echo "======================================"
echo

# 1. CPU MONITORING
echo "1. CPU USAGE"
echo "--------------------------------------"

read cpu user nice system idle iowait irq softirq steal rest < /proc/stat
total1=$((user + nice + system + idle + iowait + irq + softirq + steal))
idle1=$((idle + iowait))

sleep 1

read cpu user nice system idle iowait irq softirq steal rest < /proc/stat
total2=$((user + nice + system + idle + iowait + irq + softirq + steal))
idle2=$((idle + iowait))

cpu_usage=$(awk -v t1="$total1" -v t2="$total2" \
-v i1="$idle1" -v i2="$idle2" \
'BEGIN {
  if (t2 == t1) print "0.00";
  else printf "%.2f", (1-(i2-i1)/(t2-t1))*100
}')

echo "CPU Usage: $cpu_usage%"
echo

# 2. RAM MONITORING
echo "2. MEMORY (RAM) USAGE"
echo "--------------------------------------"

free -h
echo

# 3. DISK MONITORING
echo "3. STORAGE (DISK) USAGE"
echo "--------------------------------------"

df -h -x tmpfs -x devtmpfs
echo

# 4. NETWORK MONITORING
echo "4. NETWORK TRAFFIC"
echo "--------------------------------------"

awk '
NR > 2 {
    interface = $1
    sub(/:/, "", interface)

    if (interface != "lo") {
        rx += $2
        tx += $10
    }
}
END {
    printf "Total Received: %.2f MB\n", rx/1024/1024
    printf "Total Sent: %.2f MB\n", tx/1024/1024
}
' /proc/net/dev

echo
echo "======================================"
echo "       MONITORING COMPLETED"
echo "======================================"
