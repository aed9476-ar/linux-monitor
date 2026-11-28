#!/bin/bash
set -o pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"
REPORT="$PROJECT_DIR/reports/health-report.txt"
REPORT_DIR="$PROJECT_DIR/reports"


if ! mkdir -p "$REPORT_DIR"; then
    echo "ERROR: Cannot create reports directory."
    exit 1
fi

if ! touch "$REPORT"; then
    echo "ERROR: Cannot write to report file."
    exit 1
fi

if [[ ! -w "$REPORT" ]]; then
    echo "ERROR: Report file is not writable."
    exit 1
fi

if ! DISK_USAGE=$(df -hP); then
    echo "ERROR: Failed to retrieve disk usage."
    exit 1
fi

if ! {



echo "Disk Monitoring Report"
echo "Execution Time: $(date)"
echo "----------------------"

printf '%s\n' "$DISK_USAGE"

echo ""
echo "Disk Usage Warning:"

printf '%s\n' "$DISK_USAGE" | awk 'NR>1 {
    usage=$5
    gsub("%","",usage)
    if (int(usage) >= 80) {
        print "WARNING: " $1 " is using " usage "%"
        found=1
    }
}
END {
    if (!found) {
        print "OK: All filesystems are below 80% usage."
    }
}'

echo ""
echo "Disk monitoring completed."
echo "============================="
echo ""
} | tee -a "$REPORT"; then
    echo "ERROR: Failed to generate or save report."
    exit 1
fi
