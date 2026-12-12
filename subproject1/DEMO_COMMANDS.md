# Subproject 1 — Demo Commands

Exact commands used to run and test every script. All paths are relative to `subproject1/`
unless an absolute path is shown. Run these from inside `subproject1/` on Ubuntu Linux.

## Setup (once)

```bash
cd /home/ubuntu/.t3/scratch/2026-12-12-project-4-operating-systems-261212-b050fb6e/OS_Project/subproject1
chmod +x scripts/*.sh
ls -l scripts/
```

## 01 — Directory management

```bash
./scripts/01_directory_management.sh
echo "exit code: $?"
ls -R "$HOME/os_project_demo"
ls -R demo_data/relative_demo
```

## 02 — Search and text processing

```bash
./scripts/02_search_text_processing.sh
echo "exit code: $?"
cat output/search_report.txt
find demo_data/text_demo -name "*.txt"
grep -rn "Linux" demo_data/text_demo
wc demo_data/text_demo/*.txt
```

## 03 — Permissions, users and groups

```bash
./scripts/03_permissions_user_group.sh
echo "exit code: $?"
whoami; id; groups; who; users
ls -l demo_data/permissions_demo/
./demo_data/permissions_demo/test_script.sh
```

## 04 — System information

```bash
./scripts/04_system_info.sh
echo "exit code: $?"
ls -lh output/
cat output/system_info_*.txt
```

## 05 — Backup and restore

```bash
./scripts/05_backup_restore.sh
echo "exit code: $?"
ls -lh backups/
tar -tzf backups/backup_*.tar.gz
cat demo_data/restore_demo/backup_source/notes.txt

# Error case: missing source folder must fail with a non-zero exit code
./scripts/05_backup_restore.sh ./demo_data/does_not_exist
echo "missing-source exit code: $?"
```

## 06 — Menu-driven script

Interactive (type numbers, `0` to exit):

```bash
./scripts/06_menu_driven.sh
```

Non-interactive / piped input (used for the evidence logs):

```bash
./scripts/06_menu_driven.sh 1
./scripts/06_menu_driven.sh 2
./scripts/06_menu_driven.sh 3 Linux
./scripts/06_menu_driven.sh 5
printf '1\n2\n3\nLinux\n4\n7\n9\n0\n' | ./scripts/06_menu_driven.sh
printf '1\n6\n./demo_data/menu_demo/delete_me.txt\nYES\n0\n' | ./scripts/06_menu_driven.sh
printf '6\n/etc/passwd\n0\n' | ./scripts/06_menu_driven.sh   # must be refused: outside test dir
./scripts/06_menu_driven.sh 99
echo "invalid-choice-in-arg-mode exit code: $?"
```

## Run everything and capture evidence

```bash
mkdir -p evidence
{
  echo "### 01_directory_management.sh"
  ./scripts/01_directory_management.sh; echo "exit:$?"
  echo "### 02_search_text_processing.sh"
  ./scripts/02_search_text_processing.sh; echo "exit:$?"
  echo "### 03_permissions_user_group.sh"
  ./scripts/03_permissions_user_group.sh; echo "exit:$?"
  echo "### 04_system_info.sh"
  ./scripts/04_system_info.sh; echo "exit:$?"
  echo "### 05_backup_restore.sh"
  ./scripts/05_backup_restore.sh; echo "exit:$?"
  echo "### 05 missing-source error case"
  ./scripts/05_backup_restore.sh ./demo_data/does_not_exist; echo "exit:$?"
  echo "### 06_menu_driven.sh (argument mode)"
  ./scripts/06_menu_driven.sh 1; echo "exit:$?"
  echo "### 06_menu_driven.sh (piped menu)"
  printf '2\n3\nLinux\n9\n0\n' | ./scripts/06_menu_driven.sh; echo "exit:$?"
} 2>&1 | tee evidence/run_all_subproject1.log
```

Individual evidence logs:

```bash
./scripts/01_directory_management.sh 2>&1 | tee evidence/01_directory_management.log
./scripts/02_search_text_processing.sh 2>&1 | tee evidence/02_search_text_processing.log
./scripts/03_permissions_user_group.sh 2>&1 | tee evidence/03_permissions_user_group.log
./scripts/04_system_info.sh 2>&1 | tee evidence/04_system_info.log
./scripts/05_backup_restore.sh 2>&1 | tee evidence/05_backup_restore.log
printf '1\n2\n0\n' | ./scripts/06_menu_driven.sh 2>&1 | tee evidence/06_menu_driven.log
```

Verified by re-running every script and program on Ubuntu (see evidence logs).
