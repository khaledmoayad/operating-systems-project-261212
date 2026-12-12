#!/bin/bash
# ============================================================
# 01_directory_management.sh
# Topic: Directory management in Linux
#
# What this script does:
#   - Creates a main directory and subdirectories
#   - Uses an ABSOLUTE path (starts with $HOME, e.g. $HOME/os_project_demo)
#   - Uses a RELATIVE path (starts with ./, relative to where we are now)
#   - Creates sample files, copies, moves, and renames files
#   - Displays the folder structure
#   - Removes ONLY the test files it created (safe deletion)
#
# Absolute path: always starts from the root ( / ) or $HOME.
#                It works the same from any folder.
# Relative path: starts from the current folder ( ./ ).
#                Example: ./demo_data/relative_demo
# ============================================================

set -u

echo "=== 01 - Directory Management ==="

# --- Find the subproject1 folder so the script works from anywhere ---
# dirname "$0"  = folder this script lives in (scripts/)
# cd .../..     = go up one level to subproject1/
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
PROJECT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"

# Work inside subproject1/ so relative paths are safe and predictable.
cd "$PROJECT_DIR" || {
    echo "Error: could not change to $PROJECT_DIR" >&2
    exit 1
}
echo "Current folder (pwd): $(pwd)"

# --- Define the two main demo folders ---
ABS_MAIN="$HOME/os_project_demo"          # absolute path example
REL_MAIN="./demo_data/relative_demo"      # relative path example

# Safety: never continue if a variable is empty.
if [ -z "$ABS_MAIN" ] || [ -z "$REL_MAIN" ]; then
    echo "Error: folder variable is empty. Stopping." >&2
    exit 1
fi

# --- 1. Create main directory + subdirectories ---
# We check first so we can report "already exists" clearly.
if [ -d "$ABS_MAIN" ]; then
    echo "Note: $ABS_MAIN already exists, reusing it."
else
    mkdir -p "$ABS_MAIN"
    if [ $? -ne 0 ]; then
        echo "Error: failed to create $ABS_MAIN" >&2
        exit 1
    fi
    echo "Created: $ABS_MAIN"
fi

# mkdir -p creates parents too and does not fail if the folder exists.
mkdir -p "$ABS_MAIN/documents" "$ABS_MAIN/pictures" "$ABS_MAIN/backup_demo"
if [ $? -ne 0 ]; then
    echo "Error: failed to create subdirectories in $ABS_MAIN" >&2
    exit 1
fi
echo "Created subdirectories: documents/, pictures/, backup_demo/"

# Relative path version (inside subproject1/demo_data/)
if [ -d "$REL_MAIN" ]; then
    echo "Note: $REL_MAIN already exists, reusing it."
else
    mkdir -p "$REL_MAIN/documents" "$REL_MAIN/pictures" "$REL_MAIN/backup_demo"
    if [ $? -ne 0 ]; then
        echo "Error: failed to create $REL_MAIN" >&2
        exit 1
    fi
    echo "Created (relative path): $REL_MAIN"
fi

# --- 2. Create sample files ---
echo ""
echo "Creating sample files..."

printf 'Hello from os_project_demo.\nThis is a sample text file.\nLinux is an operating system.\n' \
    > "$ABS_MAIN/documents/hello.txt"
if [ $? -ne 0 ]; then echo "Error: could not create hello.txt" >&2; exit 1; fi

printf 'Notes: substitution example.\nLine two.\n' \
    > "$ABS_MAIN/documents/notes.txt"

printf 'Temporary test file - safe to delete.\n' \
    > "$ABS_MAIN/documents/temp_delete_me.txt"

# Same sample in the relative-path folder.
printf 'Hello from the relative demo folder.\n' \
    > "$REL_MAIN/documents/hello_relative.txt"

echo "Sample files created in documents/"

# --- 3. Copy a file (cp) ---
echo ""
echo "Copying hello.txt to backup_demo/ ..."
cp "$ABS_MAIN/documents/hello.txt" "$ABS_MAIN/backup_demo/hello_copy.txt"
if [ $? -ne 0 ]; then echo "Error: cp failed" >&2; exit 1; fi
echo "Copy done: backup_demo/hello_copy.txt"

# --- 4. Move a file (mv), then rename a file (mv again) ---
echo "Moving notes.txt into pictures/ (as a move example) ..."
mv "$ABS_MAIN/documents/notes.txt" "$ABS_MAIN/pictures/moved_notes.txt"
if [ $? -ne 0 ]; then echo "Error: mv failed" >&2; exit 1; fi
echo "Moved."

echo "Renaming moved_notes.txt to renamed_notes.txt ..."
mv "$ABS_MAIN/pictures/moved_notes.txt" "$ABS_MAIN/pictures/renamed_notes.txt"
if [ $? -ne 0 ]; then echo "Error: rename failed" >&2; exit 1; fi
echo "Renamed."

# --- 5. Display the structure ---
echo ""
echo "Folder structure of $ABS_MAIN:"
if command -v tree >/dev/null 2>&1; then
    tree "$ABS_MAIN"
else
    echo "(tree is not installed, using find + ls -R instead)"
    find "$ABS_MAIN" | sort
    echo ""
    ls -R "$ABS_MAIN"
fi

echo ""
echo "Folder structure of $REL_MAIN (relative path):"
ls -R "$REL_MAIN"

# --- 6. Remove ONLY designated test files ---
# Safety: hard-code the exact files. Never use rm on a variable that
# could be empty or '/', and check the folder before deleting.
echo ""
echo "Removing only the designated test file temp_delete_me.txt ..."
TEST_FILE_TO_REMOVE="$ABS_MAIN/documents/temp_delete_me.txt"

case "$TEST_FILE_TO_REMOVE" in
    "$ABS_MAIN/documents/temp_delete_me.txt")
        rm -f "$TEST_FILE_TO_REMOVE"
        if [ $? -ne 0 ]; then echo "Error: rm failed" >&2; exit 1; fi
        echo "Removed: $TEST_FILE_TO_REMOVE"
        ;;
    *)
        echo "Refusing to delete unexpected path: $TEST_FILE_TO_REMOVE" >&2
        exit 1
        ;;
esac

echo ""
echo "Final contents:"
ls -R "$ABS_MAIN"
echo ""
echo "01_directory_management.sh finished successfully."
exit 0
