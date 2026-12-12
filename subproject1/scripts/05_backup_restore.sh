#!/bin/bash
# ============================================================
# 05_backup_restore.sh
# Topic: Backup and restore
#
# What this script does:
#   - Creates a small test folder with sample files (if needed)
#   - Backs it up with tar into backups/ (date-based name)
#   - Also makes a plain cp copy in backups/
#   - Lists what is inside the archive (tar -tzf)
#   - Restores ONE selected file from the archive to prove restore works
#   - Checks exit codes ($?) after every important command
#   - If the source folder is missing: error message + exit code 1
#
# Optional argument:
#   ./05_backup_restore.sh [source_dir]
#   With no argument it uses ./demo_data/backup_source
#   With an argument it backs up that folder instead.
#   (Passing a missing folder is a good way to see the error handling.)
#
# tar flags:
#   -c = create archive    -z = gzip compress    -f = file name
#   -t = list archive      -x = extract (restore)
# ============================================================

set -u

echo "=== 05 - Backup and Restore ==="

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
PROJECT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
cd "$PROJECT_DIR" || { echo "Error: could not cd to $PROJECT_DIR" >&2; exit 1; }

# Positional argument $1 with a default value.
# ${1:-default} means: use $1 if given, otherwise use the default.
SOURCE_DIR="${1:-./demo_data/backup_source}"
BACKUP_DIR="./backups"
RESTORE_DIR="./demo_data/restore_demo"
DATE_STAMP="$(date +%Y%m%d_%H%M%S)"

echo "Source folder : $SOURCE_DIR"
echo "Backup folder : $BACKUP_DIR"

# --- Create the default test data if we are using the default source ---
if [ "$SOURCE_DIR" = "./demo_data/backup_source" ]; then
    mkdir -p "$SOURCE_DIR/subfolder"
    if [ $? -ne 0 ]; then echo "Error: could not create $SOURCE_DIR" >&2; exit 1; fi
    printf 'Important notes for backup demo.\nLine two.\n' > "$SOURCE_DIR/notes.txt"
    printf 'Second file.\n' > "$SOURCE_DIR/data.txt"
    printf 'File inside a subfolder.\n' > "$SOURCE_DIR/subfolder/inner.txt"
    echo "Test source files ready in $SOURCE_DIR"
fi

# --- Missing source check (required behaviour) ---
if [ ! -d "$SOURCE_DIR" ]; then
    echo "Error: source directory '$SOURCE_DIR' does not exist. Nothing to back up." >&2
    echo "Hint: run without arguments to create/use the default test folder." >&2
    exit 1
fi

mkdir -p "$BACKUP_DIR"
if [ $? -ne 0 ]; then echo "Error: could not create $BACKUP_DIR" >&2; exit 1; fi

# tar needs a parent folder + base name, e.g.:
#   tar -czf backups/backup_DATE.tar.gz -C demo_data backup_source
SOURCE_PARENT="$(dirname "$SOURCE_DIR")"
SOURCE_BASE="$(basename "$SOURCE_DIR")"
ARCHIVE_FILE="$BACKUP_DIR/backup_${DATE_STAMP}.tar.gz"

# --- 1. Backup with tar ---
echo ""
echo "Creating tar backup: $ARCHIVE_FILE"
tar -czf "$ARCHIVE_FILE" -C "$SOURCE_PARENT" "$SOURCE_BASE"
STATUS=$?
if [ $STATUS -ne 0 ]; then
    echo "Error: tar backup failed (exit code $STATUS)" >&2
    exit 1
fi
echo "Backup succeeded (exit code $STATUS)."

# --- 2. Backup with cp (plain copy, no compression) ---
CP_DEST="$BACKUP_DIR/backup_copy_${DATE_STAMP}"
echo ""
echo "Copying with cp to: $CP_DEST"
cp -r "$SOURCE_DIR" "$CP_DEST"
STATUS=$?
if [ $STATUS -ne 0 ]; then
    echo "Error: cp backup failed (exit code $STATUS)" >&2
    exit 1
fi
echo "cp backup succeeded (exit code $STATUS)."

echo ""
echo "Backups folder now contains:"
ls -lh "$BACKUP_DIR"

# --- 3. Show what is inside the tar archive ---
echo ""
echo "Contents of $ARCHIVE_FILE (tar -tzf):"
tar -tzf "$ARCHIVE_FILE"
if [ $? -ne 0 ]; then echo "Error: could not list archive" >&2; exit 1; fi

# --- 4. Restore one selected file ---
echo ""
echo "Restoring selected file 'notes.txt' into $RESTORE_DIR ..."
mkdir -p "$RESTORE_DIR"
tar -xzf "$ARCHIVE_FILE" -C "$RESTORE_DIR" "$SOURCE_BASE/notes.txt"
STATUS=$?
if [ $STATUS -ne 0 ]; then
    echo "Error: restore failed (exit code $STATUS)" >&2
    exit 1
fi
echo "Restore succeeded (exit code $STATUS)."

echo ""
echo "Restored files:"
find "$RESTORE_DIR" -type f | sort
echo ""
echo "Content of restored notes.txt:"
cat "$RESTORE_DIR/$SOURCE_BASE/notes.txt"

echo ""
echo "05_backup_restore.sh finished successfully."
exit 0
