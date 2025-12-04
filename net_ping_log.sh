#!/usr/bin/env bash

# Simple ping logger: logs basic stats to a CSV file

TARGET="1.1.1.1"
LOGFILE="$HOME/net_ping_log.csv"

# Create header if file does not exist
if [ ! -f "$LOGFILE" ]; then
    echo "timestamp,target,packet_loss_pct,avg_ms,mdev_ms" >> "$LOGFILE"
fi

# Run a short ping
OUT=$(ping -q -c 5 "$TARGET")

# Extract packet loss (e.g. "0%")
LOSS=$(echo "$OUT" | grep "packet loss" | awk '{print $6}' | tr -d '%')

# Extract rtt line (e.g. "rtt min/avg/max/mdev = 6.583/7.388/14.320/0.560 ms")
RTT_LINE=$(echo "$OUT" | grep "rtt" | awk -F' = ' '{print $2}')

# avg is field 2, mdev is field 4 in "min/avg/max/mdev"
AVG=$(echo "$RTT_LINE" | awk -F'/' '{print $2}')
MDEV=$(echo "$RTT_LINE" | awk -F'/' '{print $4}')

# Append one line to CSV
echo "$(date -Iseconds),$TARGET,$LOSS,$AVG,$MDEV" >> "$LOGFILE"
