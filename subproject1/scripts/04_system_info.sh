#!/bin/bash
# ============================================================
# 04_system_info.sh
# Topic: System information commands
#
# What this script does:
#   - Runs common "tell me about this system" commands
#   - Explains each command in echo messages and comments
#   - Saves everything into a dated report file in output/
#
# Commands used:
#   whoami    -> current username
#   date      -> current date and time
#   hostname  -> computer name
#   pwd       -> folder we are currently in
#   uname     -> kernel / operating-system information
#   uptime    -> how long the machine has been on + load
#   df -h     -> disk space (human-readable: G, M, ...)
#   free -h   -> memory (RAM) usage (human-readable)
#   ps aux    -> all running processes
# ============================================================

set -u

echo "=== 04 - System Information ==="

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
PROJECT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
cd "$PROJECT_DIR" || { echo "Error: could not cd to $PROJECT_DIR" >&2; exit 1; }

OUTPUT_DIR="./output"
mkdir -p "$OUTPUT_DIR"
if [ $? -ne 0 ]; then echo "Error: mkdir failed" >&2; exit 1; fi

# Dated report name, e.g. system_info_20261212_143000.txt
# The date stamp means each run creates a new report instead of overwriting.
REPORT_FILE="$OUTPUT_DIR/system_info_$(date +%Y%m%d_%H%M%S).txt"
echo "Report will be saved to: $REPORT_FILE"

# Helper: print a heading to the terminal AND into the report file.
# "$@" = all words after the function name.
heading() {
    echo ""
    echo "--- $* ---"
    echo "" >> "$REPORT_FILE"
    echo "--- $* ---" >> "$REPORT_FILE"
}

# Start a fresh report file for this run.
printf 'System Information Report\nGenerated: %s\n' "$(date)" > "$REPORT_FILE"
if [ $? -ne 0 ]; then echo "Error: could not create $REPORT_FILE" >&2; exit 1; fi

# Each block below: explain with echo, run the command on screen,
# then run it again into the report file with >> (append).

heading "whoami - current username"
whoami
whoami >> "$REPORT_FILE"

heading "date - current date and time"
date
date >> "$REPORT_FILE"

heading "hostname - computer name"
hostname
hostname >> "$REPORT_FILE"

heading "pwd - current working directory"
pwd
pwd >> "$REPORT_FILE"

heading "uname -a - kernel and OS info (all)"
uname -a
uname -a >> "$REPORT_FILE"

heading "uname -r - kernel release/version only"
uname -r
uname -r >> "$REPORT_FILE"

heading "uptime - how long the system has been running"
uptime
uptime >> "$REPORT_FILE"

heading "df -h - disk space, human-readable"
df -h
df -h >> "$REPORT_FILE"

heading "free -h - memory (RAM), human-readable"
if command -v free >/dev/null 2>&1; then
    free -h
    free -h >> "$REPORT_FILE"
else
    echo "(free command not found on this system)"
    echo "(free command not found on this system)" >> "$REPORT_FILE"
fi

heading "ps aux - all running processes (first 20 lines on screen, all in report)"
ps aux | head -n 20
ps aux >> "$REPORT_FILE"

heading "End of report"
echo "Saved full report to: $REPORT_FILE"
ls -lh "$REPORT_FILE"

echo ""
echo "04_system_info.sh finished successfully."
exit 0
