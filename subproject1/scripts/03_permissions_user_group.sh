#!/bin/bash
# ============================================================
# 03_permissions_user_group.sh
# Topic: Permissions, users and groups
#
# Permission idea (read=4, write=2, execute=1):
#   r = read       (4)   can open / view the file
#   w = write      (2)   can change the file
#   x = execute    (1)   can run it (for programs) / enter it (for folders)
#
# Every file has 3 groups of permissions:
#   owner  (u = user)    the person who owns the file
#   group  (g = group)   everyone in the file's group
#   others (o = others)  everyone else
#
# Common examples:
#   644 = rw- r-- r--   owner can read+write, group/others only read
#   755 = rwx r-x r-x   owner can do everything, others can read+run
#   600 = rw- --- ---   only the owner can read+write
#
#   chmod u+x file   = add execute for the owner only
#   chmod +x file    = add execute for everyone
#
# SAFETY: only change permissions on OUR test files in demo_data/.
# Never chmod system files such as /etc/passwd.
# ============================================================

set -u

echo "=== 03 - Permissions, Users and Groups ==="

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
PROJECT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
cd "$PROJECT_DIR" || { echo "Error: could not cd to $PROJECT_DIR" >&2; exit 1; }

DEMO_DIR="./demo_data/permissions_demo"
mkdir -p "$DEMO_DIR"
if [ $? -ne 0 ]; then echo "Error: mkdir failed" >&2; exit 1; fi

# --- 1. Who am I? ---
echo ""
echo "--- Current user information ---"
echo -n "whoami  (my username): "; whoami
echo -n "id      (user id + group ids): "; id
echo -n "groups  (my groups): "; groups
echo "who     (who is logged in):"
who || echo "(who returned nothing - normal in containers/SSH sessions)"
echo "users   (usernames logged in):"
users || echo "(users returned nothing - normal in containers/SSH sessions)"

# --- 2. Create test files ---
echo ""
echo "Creating test files in $DEMO_DIR ..."
printf 'This file is for permission practice.\n' > "$DEMO_DIR/sample.txt"
printf '#!/bin/bash\necho "I am a tiny test script."\n' > "$DEMO_DIR/test_script.sh"
echo "Created: sample.txt, test_script.sh"

check_chmod() {
    # Small helper: run one chmod example and report success/failure.
    # $1 = mode/option, $2 = file
    echo ""
    echo "chmod $1 $2"
    chmod "$1" "$2"
    if [ $? -ne 0 ]; then
        echo "Error: chmod $1 $2 failed" >&2
        exit 1
    fi
    ls -l "$2"
}

# --- 3. Show BEFORE, change, show AFTER ---
echo ""
echo "--- BEFORE any chmod ---"
ls -l "$DEMO_DIR"

echo ""
echo "--- Example 1: chmod 644 (rw- r-- r--) - a normal text file ---"
check_chmod 644 "$DEMO_DIR/sample.txt"

echo ""
echo "--- Example 2: chmod 755 (rwx r-x r-x) - an executable script ---"
check_chmod 755 "$DEMO_DIR/test_script.sh"

echo ""
echo "--- Example 3: chmod +x - add execute for everyone ---"
chmod +x "$DEMO_DIR/sample.txt"
if [ $? -ne 0 ]; then echo "Error: chmod +x failed" >&2; exit 1; fi
ls -l "$DEMO_DIR/sample.txt"

echo ""
echo "--- Example 4: chmod u+x - add execute for the owner only ---"
# First remove x from the owner side with a-x, then add back only u+x,
# so the difference is easy to see in ls -l.
chmod a-x "$DEMO_DIR/sample.txt"
chmod u+x "$DEMO_DIR/sample.txt"
if [ $? -ne 0 ]; then echo "Error: chmod u+x failed" >&2; exit 1; fi
ls -l "$DEMO_DIR/sample.txt"

echo ""
echo "--- Example 5: chmod 600 (rw- --- ---) - private file ---"
printf 'Private notes.\n' > "$DEMO_DIR/private.txt"
check_chmod 600 "$DEMO_DIR/private.txt"

# Restore readable demo state at the end.
chmod 644 "$DEMO_DIR/sample.txt"
chmod 755 "$DEMO_DIR/test_script.sh"

echo ""
echo "--- AFTER all chmod examples ---"
ls -l "$DEMO_DIR"

echo ""
echo "How to read ls -l, example: -rwxr-xr--"
echo "  first char '-' = regular file (d = directory)"
echo "  next 3 chars   = owner permissions  (rwx)"
echo "  next 3 chars   = group permissions  (r-x)"
echo "  last 3 chars   = others permissions (r--)"
echo ""
echo "Try running the script file now (it has +x):"
"$DEMO_DIR/test_script.sh"

echo ""
echo "03_permissions_user_group.sh finished successfully."
exit 0
