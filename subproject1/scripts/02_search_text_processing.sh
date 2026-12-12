#!/bin/bash
# ============================================================
# 02_search_text_processing.sh
# Topic: Searching files and processing text
#
# What this script does:
#   - Creates sample text files
#   - Finds files by name and by extension (find)
#   - Searches for a word/pattern inside files (grep)
#   - Shows first/last lines (head / tail)
#   - Sorts, removes duplicates (sort / uniq)
#   - Counts words/lines (wc)
#   - Uses pipes ( | ) to pass output from one command to the next
#   - Counts matching files and matching lines
#   - Saves a report to output/search_report.txt
# Pipe idea:  command1 | command2
#   The output of command1 becomes the input of command2.
# ============================================================

set -u

echo "=== 02 - Search and Text Processing ==="

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
PROJECT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
cd "$PROJECT_DIR" || { echo "Error: could not cd to $PROJECT_DIR" >&2; exit 1; }

DEMO_DIR="./demo_data/text_demo"
OUTPUT_DIR="./output"
REPORT_FILE="$OUTPUT_DIR/search_report.txt"

mkdir -p "$DEMO_DIR" "$OUTPUT_DIR"
if [ $? -ne 0 ]; then echo "Error: mkdir failed" >&2; exit 1; fi

# --- 1. Create sample text files ---
printf 'Linux is an operating system.\nThe Linux kernel is open source.\nUsers run commands in a shell.\nLinux loves text files.\n' \
    > "$DEMO_DIR/linux_notes.txt"

printf 'apple\nbanana\napple\ncherry\nbanana\napple\n' \
    > "$DEMO_DIR/fruit_list.txt"

printf 'Student names:\nSara\nOmar\nSara\nLaila\nOmar\nKhaled\n' \
    > "$DEMO_DIR/students.txt"

printf 'This is not a text file.\nIt has a different extension.\n' \
    > "$DEMO_DIR/readme.md"

echo "Sample files created in $DEMO_DIR:"
ls -l "$DEMO_DIR"

# --- 2. Find files by name / extension ---
echo ""
echo "--- find: all .txt files ---"
find "$DEMO_DIR" -name "*.txt" | sort
echo "--- find: a file named exactly students.txt ---"
find "$DEMO_DIR" -name "students.txt"

# Count matching files: pipe find output into wc -l
FILE_COUNT=$(find "$DEMO_DIR" -name "*.txt" | wc -l)
echo "Number of .txt files: $FILE_COUNT"

# --- 3. Grep for a word / pattern ---
echo ""
echo "--- grep: lines containing 'Linux' (with file name and line number) ---"
grep -n "Linux" "$DEMO_DIR/linux_notes.txt"
if [ $? -ne 0 ]; then echo "Note: grep found nothing (exit code 1)" >&2; fi

echo ""
echo "--- grep -r: search recursively in the whole folder ---"
grep -rn "Linux" "$DEMO_DIR"

echo ""
echo "--- grep -i: case-insensitive search for 'sara' ---"
grep -in "sara" "$DEMO_DIR/students.txt" || echo "(no match)"

# Count matching lines: pipe grep into wc -l (more readable than grep -c here)
LINE_COUNT=$(grep -r "Linux" "$DEMO_DIR" | wc -l)
echo "Matching lines for 'Linux': $LINE_COUNT"

# --- 4. head / tail / sort / uniq / wc ---
echo ""
echo "--- head: first 2 lines of linux_notes.txt ---"
head -n 2 "$DEMO_DIR/linux_notes.txt"

echo ""
echo "--- tail: last 2 lines of linux_notes.txt ---"
tail -n 2 "$DEMO_DIR/linux_notes.txt"

echo ""
echo "--- sort: fruit_list.txt in alphabetical order ---"
sort "$DEMO_DIR/fruit_list.txt"

echo ""
echo "--- sort | uniq -c: unique items with counts ---"
# sort first (uniq only removes neighbours that are identical),
# then uniq -c counts each group, then sort -nr puts biggest first.
sort "$DEMO_DIR/fruit_list.txt" | uniq -c | sort -nr

echo ""
echo "--- wc: lines / words / characters in each .txt file ---"
wc "$DEMO_DIR"/*.txt

echo ""
echo "--- pipe example: count lines containing 'apple' ---"
grep "apple" "$DEMO_DIR/fruit_list.txt" | wc -l

# --- 5. Save a report file ---
echo ""
echo "Saving report to $REPORT_FILE ..."
{
    echo "Search and Text Processing Report"
    echo "Date: $(date)"
    echo ""
    echo "Files found (*.txt):"
    find "$DEMO_DIR" -name "*.txt" | sort
    echo ""
    echo "Number of .txt files: $FILE_COUNT"
    echo ""
    echo "Lines matching 'Linux':"
    grep -rn "Linux" "$DEMO_DIR" || echo "(none)"
    echo ""
    echo "Matching lines count: $LINE_COUNT"
    echo ""
    echo "Word counts (wc):"
    wc "$DEMO_DIR"/*.txt
    echo ""
    echo "Unique fruits with counts (sort | uniq -c | sort -nr):"
    sort "$DEMO_DIR/fruit_list.txt" | uniq -c | sort -nr
} > "$REPORT_FILE"

if [ $? -ne 0 ]; then echo "Error: could not write $REPORT_FILE" >&2; exit 1; fi
echo "Report saved. Contents:"
cat "$REPORT_FILE"

echo ""
echo "02_search_text_processing.sh finished successfully."
exit 0
