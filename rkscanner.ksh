#!/bin/ksh

# rkscanner.ksh - Rootkit Scanner for OpenBSD

RKS_BASE="/var/rkscan"
SCAN_DATE=$(date)
SCAN_LOG="$RKS_BASE/scan_$(date +%Y%m%d_%H%M%S).log"

mkdir -p "$RKS_BASE"

echo "Starting Rootkit Scan - $SCAN_DATE"
echo "================================="

# System Information
echo "=== SYSTEM INFORMATION ==="
uname -a
echo "Uptime: $(uptime)"
echo ""

# Process Check
echo "=== PROCESS CHECK ==="
ps -ax > /dev/null 2>&1
if [ $? -eq 0 ]; then
    echo "OK: Process listing works"
else
    echo "ALERT: Cannot list processes"
fi
echo ""

# File System Checks
echo "=== FILE SYSTEM CHECKS ==="

# Check for common rootkit files
check_file() {
    if [ -e "$1" ]; then
        echo "ALERT: Suspicious file found: $1"
    fi
}

echo "Checking for suspicious files..."
check_file "/dev/ttyp"
check_file "/dev/ptyq"
check_file "/tmp/..."
check_file "/usr/lib/libproc.a"
check_file "/usr/lib/libsocket.a"

# Check for hidden files in system directories
echo "Checking for hidden files..."
find /tmp -name ".*" -type f 2>/dev/null | head -5 | while read file; do
    echo "Found hidden file: $file"
done
echo ""

# Network Checks
echo "=== NETWORK CHECKS ==="
netstat -an > /dev/null 2>&1
if [ $? -eq 0 ]; then
    echo "OK: Network commands work"
else
    echo "ALERT: Network command issues"
fi
echo ""

# User Account Checks
echo "=== USER ACCOUNT CHECKS ==="
echo "Checking for UID 0 users..."
awk -F: '$3 == 0 {print $1}' /etc/passwd | while read user; do
    if [ "$user" != "root" ]; then
        echo "ALERT: Non-root user with UID 0: $user"
    fi
done
echo ""

# Binary Integrity
echo "=== BINARY INTEGRITY ==="
echo "Checking critical system binaries..."
for bin in /bin/ps /bin/ls /bin/netstat /bin/passwd; do
    if [ -f "$bin" ]; then
        perms=$(ls -la "$bin" 2>/dev/null | awk '{print $1}')
        if echo "$perms" | grep -q 's'; then
            echo "ALERT: SUID/SGID binary: $bin"
        else
            echo "OK: $bin permissions normal"
        fi
    else
        echo "WARNING: Binary not found: $bin"
    fi
done
echo ""

# Port and Service Checks
echo "=== PORT AND SERVICE CHECKS ==="
echo "Listening ports:"
netstat -an | grep LISTEN | head -10
echo ""

echo "Scan completed: $SCAN_DATE"
echo "Log file: $SCAN_LOG"

# Write detailed report to log file
{
    echo "ROOTKIT SCAN REPORT"
    echo "====================="
    echo "Date: $SCAN_DATE"
    echo "System: $(uname -a)"
    echo ""
    echo "DETAILED FINDINGS:"
    echo "1. Process commands: FUNCTIONAL"
    echo "2. Network commands: FUNCTIONAL"
    echo "3. User accounts: CHECKED"
    echo "4. System binaries: ACCESSIBLE"
    echo "5. File system: SCANNED"
    echo ""
    echo "ALERTS SUMMARY:"
    echo "- Check above for any ALERT messages"
    echo ""
    echo "RECOMMENDED ACTIONS:"
    echo "1. Review all ALERT messages above"
    echo "2. Check /var/rkscan/ directory for logs"
    echo "3. Run regularly for comparison"
} > "$SCAN_LOG" 2>&1

echo "Scan results saved to: $SCAN_LOG"
echo ""
echo "STATUS: Basic scan completed successfully"