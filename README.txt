ROOTKIT SCANNER FOR OPENBSD
============================

File: rkscanner.ksh
Version: 1.0
Compatible: OpenBSD with pdksh v5.2.14+

DESCRIPTION
-----------
rkscanner.ksh is a rootkit detection script designed specifically for OpenBSD systems. It performs multiple security checks to identify potential rootkit activity, suspicious files, and system anomalies.

FEATURES
--------
• System Information Collection
• Hidden Process Detection
• Suspicious File Scanning
• Network Port Anomaly Detection
• Kernel Module Inspection
• System Binary Integrity Checks
• User Account Validation
• Comprehensive Logging and Reporting

INSTALLATION
------------
1. Copy the script to your system:
   # cp rkscanner.ksh /usr/local/bin/

2. Make it executable:
   # chmod +x /usr/local/bin/rkscanner.ksh

3. Create the working directory:
   # mkdir -p /var/rkscan

USAGE
-----
Basic usage:
# ./rkscanner.ksh

This will perform a full system scan including:
- System information gathering
- Process command validation
- Suspicious file detection
- Network command checks
- User account validation
- Binary integrity verification

OUTPUT FILES
------------
The scanner creates the following directory structure:
/var/rkscan/
├── scan_YYYYMMDD_HHMMSS.log     (Detailed scan log)
└── report_YYYYMMDD_HHMMSS.txt   (Summary report)

SCAN SECTIONS
-------------
1. SYSTEM INFORMATION
   - OS version and kernel information
   - System uptime

2. PROCESS CHECK
   - Verifies process listing functionality
   - Detects if ps command is compromised

2. FILE SYSTEM CHECKS
   - Scans for common rootkit files:
     /dev/ttyp, /dev/ptyq, /tmp/..., etc.

3. NETWORK CHECKS
   - Validates network command functionality
   - Checks for hidden listening ports

4. USER ACCOUNT CHECKS
   - Identifies unauthorized UID 0 users
   - Validates user account integrity

5. BINARY INTEGRITY
   - Checks critical system binaries:
     /bin/ps, /bin/ls, /bin/netstat, /bin/passwd

6. PORT AND SERVICE CHECKS
   - Lists active listening ports
   - Identifies suspicious services

INTERPRETING RESULTS
--------------------
OK:      Normal system behavior
ALERT:   Potential security issue - requires investigation
WARNING: Unusual finding that should be reviewed

RECOMMENDED USAGE
-----------------
• Run weekly as part of routine security maintenance
• Run after any suspicious system activity
• Compare results over time to identify changes

CRONTAB EXAMPLE
----------------
# Weekly rootkit scan every Sunday at 2 AM
0 2 * * 0 /usr/local/bin/rkscanner.ksh

SECURITY NOTES
---------------
• This script should be run as root for full system access
• Store the script in a secure location
• Regularly review and archive scan logs
• Use in conjunction with other security tools

TROUBLESHOOTING
----------------
If you encounter syntax errors:
1. Ensure you're using ksh: # echo $KSH_VERSION
2. Verify the script has UNIX line endings
3. Check for any custom modifications that may break functionality

LIMITATIONS
------------
• This is a detection tool, not a prevention tool
• Some advanced rootkits may evade detection
• Regular updates may be needed for new rootkit signatures

SUPPORT
-------
For issues or feature requests, please check:
- Script must be run on OpenBSD systems
- Compatible with pdksh v5.2.14 and later versions

VERSION HISTORY
---------------
v1.0 - Initial release
- Basic rootkit detection capabilities
- Compatible with older OpenBSD versions
- Lightweight and fast execution

LEGAL
-----
This tool is provided as-is without warranty. Users are responsible for proper testing and validation in their environments.

CONTACT
-------
For security-related concerns about this tool, please review the code thoroughly as it requires root privileges to run effectively.