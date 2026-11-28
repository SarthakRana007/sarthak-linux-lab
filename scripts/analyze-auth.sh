#!/usr/bin/env bash   

set -euo pipefail 
 #analyze-auth.sh: report failed SSH logins from auth.log
#3a: usage() prints the help text 
#3b: default values (threshold, log file)
#3c: read the arguments (--threshold, --file, -h)
#3d: check the values (number? file readable?)
#3e: placeholder: say what would be analyzed

usage() {
	cat << EOF

Usage: analyze-auth.sh [--threshold N] [--file PATH]
  --threshold N   flag IPs with N or more failures (default: 5)
  --file PATH     log file to read (default: /var/log/auth.log)
  -h, --help      show this help
Exit codes: 0 = OK, 1 = bad arguments, 2 = log file missing or unreadable
EOF
}

usage


