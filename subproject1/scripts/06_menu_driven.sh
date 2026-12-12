#!/bin/bash
# ============================================================
# 06_menu_driven.sh
# Topic: Menu-driven script (combines the earlier scripts)
#
# Ideas used here:
#   - variables                 e.g. demo folder names
#   - functions                 show_menu, create_demo_files, ...
#   - user input                read
#   - conditions                if / case
#   - loop until exit           until [ "$choice" = "0" ]
#   - positional arguments      $1 = choice given on the command line
#                               ${1:-0} = default value if $1 is empty
#   - exit-status checks        if [ $? -ne 0 ]
#   - invalid-input handling    case ... *) message, loop again
#   - safe deletion             confirmation + "must be inside demo folder"
#
# How to run it:
#   Interactive:  ./06_menu_driven.sh          (type a number, 0 exits)
#   Non-interactive examples (great for testing):
#   ./06_menu_driven.sh 1                      (create demo files once)
#   ./06_menu_driven.sh 5                      (backup once)
#   printf '1\n2\n0\n' | ./06_menu_driven.sh   (piped interactive input)
#   ./06_menu_driven.sh 6 ./demo_data/menu_demo/delete_me.txt
# ============================================================

set -u

echo "=== 06 - Menu-Driven Script ==="

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
PROJECT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
cd "$PROJECT_DIR" || { echo "Error: could not cd to $PROJECT_DIR" >&2; exit 1; }

# Variables for our safe test areas (everything stays under subproject1/).
DEMO_DIR="./demo_data/menu_demo"
DEMO_ABS="$PROJECT_DIR/demo_data/menu_demo"
BACKUP_DIR="./backups"
DEFAULT_CHOICE="${1:-0}"   # $1 if given, otherwise 0 (only used in arg mode)

# ---------------- Functions ----------------

show_menu() {
    echo ""
    echo "----- Main Menu -----"
    echo "1) Create demo folder and sample files"
    echo "2) List demo files"
    echo "3) Search a word in demo files (grep)"
    echo "4) Show system info (whoami / date / uptime / df)"
    echo "5) Backup demo folder (tar, date-based name)"
    echo "6) Delete a test file safely (asks for confirmation)"
    echo "7) Permissions demo (chmod + ls -l)"
    echo "0) Exit"
    echo "---------------------"
}

create_demo_files() {
    echo "Creating demo folder and sample files..."
    mkdir -p "$DEMO_DIR/subfolder"
    if [ $? -ne 0 ]; then echo "Error: mkdir failed" >&2; return 1; fi
    printf 'Hello from the menu script.\nLinux is mentioned here.\n' > "$DEMO_DIR/hello.txt"
    printf 'apple\nbanana\napple\n' > "$DEMO_DIR/fruits.txt"
    printf 'Temporary file for safe-delete demo.\n' > "$DEMO_DIR/delete_me.txt"
    printf 'Inner file.\n' > "$DEMO_DIR/subfolder/inner.txt"
    echo "Done. Files:"
    ls -R "$DEMO_DIR"
}

list_demo_files() {
    if [ ! -d "$DEMO_DIR" ]; then
        echo "No demo folder yet. Run option 1 first."
        return 1
    fi
    echo "Files in $DEMO_DIR:"
    ls -R "$DEMO_DIR"
}

search_word() {
    if [ ! -d "$DEMO_DIR" ]; then
        echo "No demo folder yet. Run option 1 first."
        return 1
    fi
    local word="${1:-Linux}"
    echo "Searching for '$word' in $DEMO_DIR ..."
    grep -rn "$word" "$DEMO_DIR"
    local status=$?
    if [ $status -eq 1 ]; then
        echo "(no lines matched '$word')"
    elif [ $status -ne 0 ]; then
        echo "Error: grep failed with exit code $status" >&2
        return 1
    fi
}

show_system_info() {
    echo "whoami : $(whoami)"
    echo "date   : $(date)"
    echo "pwd    : $(pwd)"
    echo "uptime : $(uptime)"
    echo "Disk usage:"
    df -h . | head -n 5
}

backup_demo() {
    if [ ! -d "$DEMO_DIR" ]; then
        echo "No demo folder yet. Run option 1 first."
        return 1
    fi
    mkdir -p "$BACKUP_DIR"
    local archive="$BACKUP_DIR/menu_backup_$(date +%Y%m%d_%H%M%S).tar.gz"
    echo "Backing up $DEMO_DIR to $archive ..."
    tar -czf "$archive" -C "./demo_data" "menu_demo"
    if [ $? -ne 0 ]; then echo "Error: tar backup failed" >&2; return 1; fi
    echo "Backup saved: $archive"
    ls -lh "$archive"
}

safe_delete_file() {
    # $1 = file the user wants to delete
    # Rules:
    #   1. Refuse empty input.
    #   2. Refuse anything outside the demo folder.
    #   3. Ask for confirmation before rm.
    local target="${1:-}"

    if [ -z "$target" ]; then
        echo "Refusing: no file name given (empty input)." >&2
        return 1
    fi

    # Make the target absolute so we can check where it really is.
    case "$target" in
        /*) ABS_TARGET="$target" ;;
        *)  ABS_TARGET="$PROJECT_DIR/${target#./}" ;;
    esac

    case "$ABS_TARGET" in
        "$DEMO_ABS"/*)
            echo "Target is inside the demo folder: $ABS_TARGET"
            ;;
        *)
            echo "Refusing to delete '$target': it is outside the test folder $DEMO_ABS" >&2
            return 1
            ;;
    esac

    if [ ! -f "$ABS_TARGET" ]; then
        echo "Error: '$target' is not an existing file. Nothing deleted." >&2
        return 1
    fi

    local answer=""
    printf 'Type YES (capitals) to delete %s : ' "$ABS_TARGET"
    # If stdin is at EOF (e.g. non-interactive run), read fails -> treat as "no".
    read -r answer || answer=""
    if [ "$answer" = "YES" ]; then
        rm "$ABS_TARGET"
        if [ $? -ne 0 ]; then echo "Error: rm failed" >&2; return 1; fi
        echo "Deleted: $ABS_TARGET"
    else
        echo "Not deleted. Confirmation was not YES."
    fi
}

permissions_demo() {
    if [ ! -d "$DEMO_DIR" ]; then
        echo "No demo folder yet. Run option 1 first."
        return 1
    fi
    echo "Before:"; ls -l "$DEMO_DIR/hello.txt"
    chmod 644 "$DEMO_DIR/hello.txt"
    if [ $? -ne 0 ]; then echo "Error: chmod failed" >&2; return 1; fi
    echo "After chmod 644:"; ls -l "$DEMO_DIR/hello.txt"
}

run_choice() {
    # Run one menu choice. $1 = choice, $2 = optional extra argument
    # (word to search, or file to delete). Returns non-zero on failure.
    local choice="$1"
    local extra="${2:-}"
    case "$choice" in
        1) create_demo_files ;;
        2) list_demo_files ;;
        3) search_word "$extra" ;;
        4) show_system_info ;;
        5) backup_demo ;;
        6) safe_delete_file "$extra" ;;
        7) permissions_demo ;;
        0) echo "Goodbye!" ;;
        *)
            echo "Invalid choice: '$choice'. Please enter a number from the menu." >&2
            return 1
            ;;
    esac
}

# ---------------- Main logic ----------------

if [ "$#" -ge 1 ] && [ -n "${1:-}" ]; then
    # Non-interactive mode: a choice was passed as $1.
    # ${2:-} is the optional extra argument (search word / file to delete).
    echo "Non-interactive mode: running choice '${1}' once."
    if [ "${1}" = "6" ] && [ -z "${2:-}" ]; then
        # Deleting needs a file name: default to our safe delete_me.txt
        run_choice "$1" "$DEMO_DIR/delete_me.txt"
    else
        run_choice "$1" "${2:-}"
    fi
    exit $?
fi

# Interactive mode: loop until the user chooses 0.
choice=""
until [ "$choice" = "0" ]; do
    show_menu
    printf 'Enter your choice: '
    # If input ends (EOF), break instead of looping forever.
    if ! read -r choice; then
        echo ""
        echo "No more input. Exiting."
        break
    fi

    case "$choice" in
        1|2|4|5|7)
            run_choice "$choice"
            ;;
        3)
            printf 'Word to search (default Linux): '
            read -r word || word=""
            if [ -z "$word" ]; then word="Linux"; fi
            run_choice 3 "$word"
            ;;
        6)
            printf 'File to delete (inside demo folder): '
            read -r file_to_delete || file_to_delete=""
            run_choice 6 "$file_to_delete"
            ;;
        0)
            echo "Goodbye!"
            ;;
        "")
            echo "Invalid choice: empty input. Please enter a number from the menu."
            ;;
        *)
            echo "Invalid choice: '$choice'. Please enter a number from the menu."
            ;;
    esac
done

echo "06_menu_driven.sh finished."
exit 0
