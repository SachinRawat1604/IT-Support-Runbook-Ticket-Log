#!/bin/bash
# net_check.sh - Verifies LAN IP, Gateway, Internet, and DNS resolution

echo "=========================================="
echo "   NETWORK DIAGNOSTICS - $(date)"
echo "=========================================="

# 1. Local IP Address
echo -e "\n[1] Local IP Address(es):"
hostname -I 2>/dev/null || ip addr show | grep "inet "

# 2. Default Gateway Check
GATEWAY=$(ip route | grep default | awk '{print $3}' | head -n 1)
echo -e "\n[2] Default Gateway Check ($GATEWAY):"
if [ -n "$GATEWAY" ] && ping -c 2 "$GATEWAY" >/dev/null 2>&1; then
    echo "OK: Default gateway ($GATEWAY) is reachable."
else
    echo "FAIL: Cannot reach default gateway. Check LAN/Wi-Fi link."
fi

# 3. External Internet Connectivity (IP Ping)
echo -e "\n[3] External Connectivity Check (8.8.8.8):"
if ping -c 2 8.8.8.8 >/dev/null 2>&1; then
    echo "OK: External internet routing is active."
else
    echo "FAIL: No external internet connectivity."
fi

# 4. DNS Resolution Check
echo -e "\n[4] DNS Resolution Check (google.com):"
if nslookup google.com >/dev/null 2>&1 || getent hosts google.com >/dev/null 2>&1; then
    echo "OK: DNS resolution is working properly."
else
    echo "FAIL: DNS lookup failed. Check /etc/resolv.conf or DNS settings."
fi

echo -e "\n=========================================="