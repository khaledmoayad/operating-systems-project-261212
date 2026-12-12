# Operating Systems Project — Linux System Administration, Automation, and Development Environment

Project status: Ready for demonstration (pending instructor review)

Ubuntu Linux project with two subprojects:

1. **Subproject 1 — Linux command-line management and automation** (`subproject1/`)
   Six Bash scripts covering directory/file management, searching and text
   processing, permissions and user/group information, a system information
   report, automated backup/restore, and a menu-driven script.
2. **Subproject 2 — Programming environment and version control** (`subproject2/`)
   The same small program (student grade average calculator) written in
   Python, C, C++, Java, and Bash, compiled/run from the terminal, plus Git
   and GitHub history in this repository.

## Repository layout

```
OS_Project/
├── README.md                  <- this file
├── .gitignore
├── report/                    <- final report (DOCX + PDF + Markdown source)
├── evidence/                  <- Git history / branch / merge / push evidence
├── subproject1/
│   ├── scripts/               <- 01 .. 06 Bash scripts (executable)
│   ├── evidence/              <- real terminal logs of every script run
│   └── DEMO_COMMANDS.md       <- exact commands to redo each demonstration
└── subproject2/
    ├── programs/              <- python/, c/, cpp/, java/, bash/ sources
    ├── evidence/              <- real compile/run log for all 5 programs
    └── README_PROGRAMS.md     <- interpreted vs compiled explanation
```

Generated test data (`demo_data/`, `backups/`, `output/`, compiled binaries,
`.class` files) is created by the scripts/programs when they run and is
excluded from Git via `.gitignore` — it is not part of the submission.

## Quick start (Ubuntu)

Subproject 1 — run the six scripts in order:

```bash
cd subproject1/scripts
chmod +x *.sh
./01_directory_management.sh
./02_search_text_processing.sh
./03_permissions_user_group.sh
./04_system_info.sh
./05_backup_restore.sh
./06_menu_driven.sh 1        # or just ./06_menu_driven.sh for the interactive menu
```

Subproject 2 — compile and run each program:

```bash
cd subproject2/programs/python && python3 main.py
cd ../c    && gcc main.c -o main && ./main
cd ../cpp  && g++ main.cpp -o main && ./main
cd ../java && javac Main.java && java Main
cd ../bash && bash script.sh 85 70 60 90 75
```

Expected result for every program: student *Ahmed*, marks 85 70 60 90 75,
average 76.00 (Bash prints 76 — Bash arithmetic is integer-only), **Pass**.

## GitHub

Remote repository: https://github.com/khaledmoayad/operating-systems-project-261212

```bash
git clone https://github.com/khaledmoayad/operating-systems-project-261212.git
```

See `report/` for the full explanation of every script, command, and the
Git branching / merging / conflict-resolution demonstration, and
`evidence/git_history.log` for the recorded terminal session.
