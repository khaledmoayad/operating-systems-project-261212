# Operating Systems Project

## Linux System Administration, Automation, and Development Environment

# Team and submission information

| Item | Detail |
| --- | --- |
| Team member 1 (name) | Khaled Moayad Rouaa Farag Elsaadany |
| Team member 1 (student ID) | 224101672 |
| Team member 2 (name) | Ismail Ahmed Ismail |
| Team member 2 (student ID) | 224101657 |
| Course | Operating Systems (Project 4) |
| Submission date | 12 December 2026 |
| Operating system | Ubuntu 22.04.5 LTS (Linux 6.8.0, aarch64) |
| GitHub repository | https://github.com/khaledmoayad/operating-systems-project-261212 |

This report documents both subprojects: (1) Linux command-line management and automation with six Bash scripts, and (2) a programming environment and version-control demonstration with example programs in Python, C, C++, Java, and Bash, tracked in Git and pushed to GitHub. Every command and output shown in this report comes from an actual run on Ubuntu; the terminal logs are stored in the repository under subproject1/evidence/, subproject2/evidence/, and evidence/.

# Contents

1. Introduction and environment  |  2. Subproject 1 - Linux command-line management and automation (Scripts 01-06)  |  3. Subproject 2 - Programming environment (Python, C, C++, Java, Bash)  |  4. Git and GitHub (configure, commit, branch, merge, conflict resolution, push/pull/clone)  |  5. Live demonstration checklist  |  6. Requirement-to-evidence summary  |  7. Conclusion  |  Appendices: repository layout and AI-use declaration.

# 1. Introduction and environment

Learning objectives of this project are to manage files, directories, permissions, and users/groups from the terminal; to search and process text with standard commands and pipelines; to write Bash scripts using variables, input, conditions, loops, functions, arguments, and exit statuses; to run interpreted and compiled programs from the terminal; and to use Git and GitHub including branching, merging, and resolving a merge conflict. All work was done in safe, project-private test folders (demo_data/, backups/, output/ inside subproject1/). No system files or other users' files were changed or deleted.

| Tool | Version used (from the terminal) |
| --- | --- |
| Operating system | Ubuntu 22.04.5 LTS, Linux 6.8.0-1068-oracle (aarch64) |
| Bash | GNU bash 5.1.16 |
| Python | Python 3.10.12 (python3) |
| C compiler | gcc 11.4.0 (Ubuntu 11.4.0-1ubuntu1~22.04.3) |
| C++ compiler | g++ 11.4.0 |
| Java | OpenJDK 17.0.21.1 (javac 17.0.21.1) |
| Git | git 2.56.1 |

How to reproduce everything: each subfolder contains a DEMO_COMMANDS.md with the exact commands. The repository README.md also contains a short quick-start for both subprojects.

# 2. Subproject 1 - Linux command-line management and automation

Six executable Bash scripts are in subproject1/scripts/. Common design rules used in all of them: a #!/bin/bash shebang; the script finds its own folder with dirname "$0" so it can be run from anywhere; variables are quoted; the previous command's exit status ($?) is checked after important operations and a clear error message plus a non-zero exit is produced on failure; existing directories/files are reported and reused instead of failing; and deleting is only ever done on hard-coded test files inside the project folder.

## 2.1 Script 01 - Directory and file management (01_directory_management.sh)

Purpose: create a main project directory with at least three subdirectories, create sample files, copy, move and rename files, display the structure, and remove only a designated test file. Both path types are demonstrated: an absolute path ($HOME/os_project_demo, which starts at the home folder and works from anywhere) and a relative path (./demo_data/relative_demo, measured from the current folder).

- mkdir -p creates parents and does not fail if the folder already exists; the script first checks [ -d ... ] and prints 'already exists, reusing it' when appropriate.
- Sample files are written with printf redirection into documents/. Subdirectories created: documents/, pictures/, backup_demo/.
- Copy: cp documents/hello.txt backup_demo/hello_copy.txt. Move: mv notes.txt pictures/moved_notes.txt. Rename: mv moved_notes.txt renamed_notes.txt (moving with a new name is how renaming is done in Linux).
- Structure display: tree if installed, otherwise find + ls -R (tree is not installed on this machine, so the fallback was used and is visible in the evidence log).
- Safe removal: the exact file temp_delete_me.txt is matched with a case statement before rm -f runs; nothing else can be deleted by this script.

```bash
$ ./01_directory_management.sh
Created: /home/ubuntu/os_project_demo
Created subdirectories: documents/, pictures/, backup_demo/
Copy done: backup_demo/hello_copy.txt
Moved.  Renamed.
Removed: /home/ubuntu/os_project_demo/documents/temp_delete_me.txt
01_directory_management.sh finished successfully.   (exit code 0)
```

## 2.2 Script 02 - Searching and text processing (02_search_text_processing.sh)

Purpose: create sample text files, then use find, grep, head, tail, sort, uniq, and wc - including pipelines - count matches, and save a report file (output/search_report.txt).

- find by extension: find demo_data/text_demo -name "*.txt" (3 files); find by exact name: -name "students.txt". File count: find ... | wc -l.
- grep for a pattern: grep -n "Linux" linux_notes.txt (line numbers), grep -rn "Linux" folder (recursive, with file names), grep -in "sara" (case-insensitive). Matching lines are counted with grep -r ... | wc -l (= 3).
- head -n 2 / tail -n 2 show the first/last lines. sort puts fruit_list.txt in order; sort | uniq -c | sort -nr gives unique values with counts (3 apple, 2 banana, 1 cherry) - sort must come before uniq because uniq only removes neighbouring duplicates.
- wc prints lines/words/characters per file. A pipe passes one command's output as the next command's input, e.g. grep "apple" file | wc -l counts matching lines.
- The grouped output is redirected with { ...; } > output/search_report.txt and then displayed with cat.

```bash
Number of .txt files: 3
Matching lines for 'Linux': 3
      3 apple
      2 banana
      1 cherry
02_search_text_processing.sh finished successfully.   (exit code 0)
```

## 2.3 Script 03 - Permissions and user/group information (03_permissions_user_group.sh)

Purpose: demonstrate chmod on test files only, explain read/write/execute for owner, group, and others, and display user/group information.

| Symbol | Number | Meaning |
| --- | --- | --- |
| r | 4 | read - open/view the file (for a folder: list its contents) |
| w | 2 | write - change the file (for a folder: create/delete files inside) |
| x | 1 | execute - run the file (for a folder: enter it) |
| 644 | rw- r-- r-- | owner read+write; group and others read only (normal text file) |
| 755 | rwx r-x r-x | owner everything; others read+execute (an executable script) |
| 600 | rw- --- --- | owner read+write only (private file) |

- User information shown with whoami (current username), id (user ID and group IDs), groups, who, and users. On this server session who/users print nothing, which the script notes is normal in container/SSH sessions; it does not fail.
- chmod examples, each shown with ls -l before/after: chmod 644 sample.txt; chmod 755 test_script.sh (then ./test_script.sh runs); chmod +x (execute for everyone); chmod u+x after a-x (execute for owner only); chmod 600 private.txt.
- Safety: permissions are changed only under demo_data/permissions_demo/. System files such as /etc/passwd are never touched.

```bash
whoami: ubuntu
-rwxr-xr-x test_script.sh        (755)
-rw------- private.txt           (600)
u+x example: -rwxr--r--
03_permissions_user_group.sh finished successfully.   (exit code 0)
```

## 2.4 Script 04 - System information report (04_system_info.sh)

Purpose: collect system information and save it to a dated report (output/system_info_YYYYMMDD_HHMMSS.txt) so separate runs never overwrite each other. Each command is explained on screen and written into the report by a small heading() helper function.

| Command | What it reports |
| --- | --- |
| whoami | Current username |
| date | Current date and time |
| hostname | Computer name |
| pwd | Current working directory |
| uname -a / uname -r | Kernel and operating-system information / kernel release only |
| uptime | How long the machine has been running, and load average |
| df -h | Disk space usage, human-readable (-h: G/M instead of blocks) |
| free -h | Memory (RAM) usage, human-readable |
| ps aux | All running processes (first 20 lines on screen, full list in the report) |

## 2.5 Script 05 - Automated backup and restore (05_backup_restore.sh)

Purpose: back up a test directory with both tar (compressed archive) and cp (plain copy), using a date-based name so runs do not overwrite each other; list the archive; restore one selected file; and handle a missing source folder correctly.

- Optional positional argument ${1:-./demo_data/backup_source} selects the source folder (default: the test folder the script itself creates).
- tar flags: -c create, -z gzip-compress, -f archive file, -t list contents, -x extract (restore). Example: tar -czf backups/backup_20261212_100645.tar.gz -C demo_data backup_source; archive listed with tar -tzf.
- Restore of one file: tar -xzf archive -C demo_data/restore_demo backup_source/notes.txt, then cat shows the restored content ('Important notes for backup demo. / Line two.').
- Exit statuses: STATUS=$? is captured and checked after tar and cp; success/failure is printed. Missing source: running ./05_backup_restore.sh ./demo_data/does_not_exist prints an error and exits with code 1 (expected behaviour, recorded in the evidence log).

```bash
Backup succeeded (exit code 0).
Restore succeeded (exit code 0).
Error: source directory './demo_data/does_not_exist' does not exist.  (exit code 1, expected)
```

## 2.6 Script 06 - Menu-driven script (06_menu_driven.sh)

Purpose: combine the earlier tasks behind a menu. Features required by the brief are all present: variables; user input (read); conditions (if/case); a loop (until the user chooses 0); functions (show_menu, create_demo_files, search_word, show_system_info, backup_demo, permissions_demo, safe_delete_file, run_choice); positional arguments ($1 = menu choice, $2 = search word or file to delete, ${1:-0} default); and exit-status checks with useful messages.

- Menu options: 1 create demo files, 2 list files, 3 search a word (grep), 4 system info, 5 backup (tar, date-based name), 6 safe delete, 7 permissions demo, 0 exit.
- Invalid input: an unknown choice prints 'Invalid choice ... Please enter a number from the menu.' and the loop continues; empty input and end-of-input (EOF) are also handled so the script never loops forever.
- Two run modes: interactive (type numbers) and non-interactive (./06_menu_driven.sh 1, or piped input such as printf '1\n2\n0\n' | ./06_menu_driven.sh), which makes it testable and demonstrable.
- Accidental-deletion prevention in option 6: empty input is refused; the target is made absolute and must be inside the menu demo folder or deletion is refused (trying /etc/passwd is refused with an explanation); the file must exist; and the user must type YES in capitals before rm runs. This is the script's protection against overwriting/deleting the wrong file.

```bash
$ printf '1\n3\nLinux\n9\n0\n' | ./06_menu_driven.sh
... option 1 creates files, option 3 finds 'Linux' lines ...
Enter your choice: Invalid choice: '9'. Please enter a number from the menu.
06_menu_driven.sh finished.   (exit code 0)
```

# 3. Subproject 2 - Programming environment

## 3.1 Interpreted versus compiled languages

In an interpreted language an interpreter program reads and runs the source file directly; there is no separate compile step and no executable file is produced. In a compiled language a compiler first translates the whole source into a machine-code executable, and that executable is what runs. Java is a middle case: javac compiles the source to bytecode (.class file), and then the Java Virtual Machine (JVM) runs the bytecode.

| Program | Kind | Tool used here | Build output |
| --- | --- | --- | --- |
| Python (main.py) | Interpreted | python3 interpreter | none - source runs as-is |
| Bash (script.sh) | Interpreted (shell script) | bash | none - chmod +x only makes the file runnable |
| C (main.c) | Compiled | gcc compiler | executable ./main (machine code) |
| C++ (main.cpp) | Compiled | g++ compiler | executable ./main (machine code) |
| Java (Main.java) | Compiled to bytecode | javac, then java (JVM) | Main.class (bytecode) |

## 3.2 The five example programs (same task in every language)

To compare the languages fairly, every program does the same small job: a 'Student Grade Average Calculator' for student Ahmed with marks 85, 70, 60, 90, 75. It adds the marks in a loop, divides by the count, and prints Pass if the average is 50 or more. The Bash version additionally prints a greeting with whoami and date and accepts marks as command-line arguments ($@).

```bash
python3 main.py                                  # interpreted
Student Grade Average Calculator
Name: Ahmed
Marks: [85, 70, 60, 90, 75]
Average: 76.00
Result: Pass

gcc main.c -o main && ./main                       # compiled (C)
g++ main.cpp -o main && ./main                   # compiled (C++)
javac Main.java && java Main                     # bytecode + JVM (Java)
all three print: Average: 76.00, Result: Pass

bash script.sh 85 70 60 90 75                    # interpreted (Bash)
Hello, ubuntu!  /  Today is: ...
Average: 76
Result: Pass
```

```bash
# Extra checks recorded in the evidence log
./script.sh 40 45 30     -> Average: 38, Result: Fail   (the Fail branch works)
file main                -> ELF executable (C/C++ build output verified, then removed)
file Main.class          -> Java bytecode, version 61.0 (verified, then removed)
```

Two differences worth explaining in the demo: (1) Bash prints 76 instead of 76.00 because Bash arithmetic is integer-only by default ($((total / count))). (2) Python prints the marks as a list [85, 70, 60, 90, 75]. Compiled outputs (main, Main.class) were removed after capturing evidence to keep the submission clean; .gitignore excludes them anyway, and the documented commands rebuild them. The full compile-and-run session is in subproject2/evidence/run_all_programs.log, and subproject2/README_PROGRAMS.md explains interpreted vs compiled with the exact commands.

# 4. Git and GitHub

## 4.1 Local repository: configure, init, status, add, commit, log

Git was configured for this environment with git config user.name / user.email. git init created the repository. Three ideas are worth remembering: the working directory is where files are edited; the staging area (index) is where 'git add' stages the changes selected for the next commit; and the commit history is the permanent, labelled record of snapshots. The full recorded session is in evidence/git_history.log.

```bash
git init -b main
git config user.name "Khaled Moayad"
git config user.email "94354651+khaledmoayad@users.noreply.github.com"
git add subproject1 && git commit -m "Add Subproject 1: six Bash scripts for Linux administration tasks"
git add subproject2 && git commit -m "Add Subproject 2: grade calculator in Python, C, C++, Java and Bash"
```

## 4.2 Tracking and reviewing changes (git status / git diff)

After editing a tracked file, git status shows it as modified and git diff shows exactly which lines changed, before anything is staged or committed. This was demonstrated by appending a verification note to subproject1/DEMO_COMMANDS.md, reviewing the diff, then staging and committing it with a meaningful message ('Document verified re-run of all scripts and programs').

## 4.3 GitHub remote: push, pull, clone

The local repository is connected to the remote GitHub repository with git remote add origin. The local repository is the copy on this machine where day-to-day commits are made; the remote repository is the shared copy on GitHub that backups the work and lets collaborators fetch it. Authentication uses the GitHub CLI credential helper already configured on this machine - no password or token is written in any source file or in this report.

```bash
Remote: https://github.com/khaledmoayad/operating-systems-project-261212.git
git push -u origin main          # first push, sets tracking
git push origin conflict-demo   # push of the second branch
git clone https://github.com/khaledmoayad/operating-systems-project-261212.git         # fresh copy - tested below
git pull                         # already up to date
```

Clone test actually performed: the repository was cloned into a separate empty folder, git log showed the same history, and a Subproject 1 script plus the compiled C program were run successfully from the clone - proving the pushed code works stand-alone. The temporary clone was then deleted.

## 4.4 Branching, merging, and resolving a merge conflict

A branch (conflict-demo) was created from main, the same line of README.md ('Project status: ...') was changed on the branch to 'Under instructor review' and committed, while main was changed to 'Ready for demonstration' and committed. When the branch was merged back into main, Git could not decide that line automatically because both sides changed the same line from the same original ('Draft') - that is a merge conflict (combined exit code 1). Git marks the file with <<<<<<< HEAD / ======= / >>>>>>> conflict-demo markers showing both versions.

```bash
$ git merge conflict-demo
CONFLICT (content): Merge conflict in README.md
Automatic merge failed; fix conflicts and then commit the result.

<<<<<<< HEAD
Project status: Ready for demonstration
=======
Project status: Under instructor review
>>>>>>> conflict-demo
```

Resolution: the conflict markers were removed by hand and the line was rewritten to keep both meanings - 'Project status: Ready for demonstration (pending instructor review)' - then git add + git commit completed the merge commit (b7efa4e). Nothing was lost because both branch commits remain in history:

```bash
$ git log --oneline --graph --all
*   b7efa4e Merge conflict-demo branch and resolve status line conflict
|\
| * 8cd99e9 Update project status to under instructor review
* | 2f1f4b9 Update project status to ready for demonstration
|/
* 86f1531 Add project README with layout and quick start
* 9901977 Document verified re-run ...
* f8f334f Add Subproject 2: grade calculator ...
* 0f74b41 Add Subproject 1: six Bash scripts ...
```

# 5. Live demonstration checklist (in order)

- git log --oneline --graph --all  (show the history, branch and merge)
- cd subproject1/scripts && ./01_directory_management.sh && ./02_search_text_processing.sh (show find/grep/sort|uniq|wc and output/search_report.txt)
- Walk through 03 output: ls -l before/after chmod 644/755/600; whoami; id; groups.
- ./04_system_info.sh then cat the new output/system_info_*.txt report.
- ./05_backup_restore.sh (tar + cp backup, restore notes.txt), then ./05_backup_restore.sh ./demo_data/does_not_exist (error + exit 1).
- ./06_menu_driven.sh interactively: 1, 3 (search Linux), 9 (invalid), 6 (try deleting /etc/passwd - refused; then delete the demo file with YES), 0. Or: printf '1\n2\n0\n' | ./06_menu_driven.sh.
- cd subproject2/programs: python3 main.py; gcc main.c -o main && ./main; g++ main.cpp -o main && ./main; javac Main.java && java Main; bash script.sh 85 70 60 90 75; ./script.sh 40 45 30 (Fail).
- Show the GitHub page in a browser: file listing, both branches (main, conflict-demo), and the commit list.
- Be ready to explain: absolute vs relative paths, rwx numbers, tar flags, interpreted vs compiled vs bytecode, $? exit statuses, and how the merge conflict happened and was resolved.

# 6. Requirement-to-evidence summary

| Brief requirement | Where it is / evidence |
| --- | --- |
| Dir/file management script; absolute + relative; exists handling | Script 01; subproject1/evidence/01_directory_management.log |
| find, grep, head, tail, sort, uniq, wc, pipes, counts, report file | Script 02; evidence/02 log + output/search_report.txt |
| chmod demo, rwx explanation, user/group info, safe test files | Script 03; evidence/03 log |
| System info script (whoami/date/hostname/pwd/df/free/ps) saved to file | Script 04; evidence/04 log + output/system_info_*.txt |
| Date-based backup (tar/cp), restore, missing-source handling, $? | Script 05; evidence/05 log; backups/ generated on run |
| Menu script: input, conditions, loops, functions, arguments, exit codes, safe delete | Script 06; evidence/06 log (interactive piped run + invalid-arg run) |
| Python, C, C++, Java, Bash programs run from terminal | subproject2/programs/*; evidence/run_all_programs.log |
| Interpreted vs compiled explanation | Section 3.1 of this report + subproject2/README_PROGRAMS.md |
| Git config, init, status/add/commit/log, diff | Section 4.1-4.2; evidence/git_history.log |
| GitHub remote, push, pull, clone | Section 4.3; evidence/git_history.log (clone re-run test) |
| Branch, merge, resolved conflict | Section 4.4; git graph; conflict-demo branch on GitHub |
| At least six Bash scripts, safe test dirs only | subproject1/scripts/01-06 (all chmod +x, committed mode 100755) |

# 7. Conclusion

The project shows the full path from raw terminal commands to small, reusable automation: six Bash scripts cover everyday administration (files, search, permissions, system reports, backups, and a safe menu tool), the same algorithm in five languages makes the interpreted/compiled/bytecode distinction concrete, and a real GitHub repository with branches, a merge, and a resolved conflict demonstrates collaborative version control. Known limits encountered and handled: the tree command is not installed (Script 01 falls back to find/ls -R), who/users can be empty in server sessions, Bash arithmetic is integer-only, and ps output is long (screen shows the first 20 lines, the report file has all of it). All outputs in this report were regenerated by actually running the submitted code on Ubuntu 22.04 (fresh clean run for Subproject 1 and a compile-and-run pass for Subproject 2, plus a run from a fresh GitHub clone).

# Appendix A - Repository layout

```bash
OS_Project/
  README.md                     quick start + layout
  .gitignore                    generated data & build outputs excluded
  evidence/git_history.log      recorded Git/GitHub terminal session
  report/                       this report (DOCX, PDF, Markdown) + screenshots/
  subproject1/
    scripts/01..06_*.sh         the six Bash scripts (executable)
    evidence/*.log              one real run log per script + combined log
    DEMO_COMMANDS.md            exact commands per script
  subproject2/
    programs/{python,c,cpp,java,bash}/   the five example programs
    evidence/run_all_programs.log        real compile+run log
    README_PROGRAMS.md          interpreted vs compiled, exact commands
GitHub: https://github.com/khaledmoayad/operating-systems-project-261212
```

# Appendix B - Screenshot evidence (real terminal captures)

The screenshots below are real captures of a Tilix terminal window on Ubuntu (14 December 2026) taken while the submitted scripts and programs were actually running. They are not diagrams and not AI-generated images; they complement the full text logs in subproject1/evidence/, subproject2/evidence/, and evidence/git_history.log. Longer outputs scroll, so each shot shows the final screenful of its run, ending with the script's success message where applicable.

![Figure 1 - Script 01: directory/file management (absolute + relative paths, copy/move/rename, safe removal).](screenshots/01_directory_management.png)

*Figure 1 - Script 01: directory/file management (absolute + relative paths, copy/move/rename, safe removal).*

![Figure 2 - Script 02: search/text processing and the saved search_report.txt (find/grep/sort/uniq/wc with pipes).](screenshots/02_search_text.png)

*Figure 2 - Script 02: search/text processing and the saved search_report.txt (find/grep/sort/uniq/wc with pipes).*

![Figure 3 - Script 03: chmod examples (644/755/+x/u+x/600) shown with ls -l before and after.](screenshots/03_permissions.png)

*Figure 3 - Script 03: chmod examples (644/755/+x/u+x/600) shown with ls -l before and after.*

![Figure 4 - Script 04 system information (whoami/date/hostname/pwd/uname/uptime/df/free), then Script 05 with a missing source folder (error message, exit code 1).](screenshots/04_system_info_and_backup_error_case.png)

*Figure 4 - Script 04 system information (whoami/date/hostname/pwd/uname/uptime/df/free), then Script 05 with a missing source folder (error message, exit code 1).*

![Figure 5 - Script 05: successful date-based tar + cp backup and restore of notes.txt.](screenshots/05_backup_restore.png)

*Figure 5 - Script 05: successful date-based tar + cp backup and restore of notes.txt.*

![Figure 6 - Subproject 2: Python, C (gcc), C++ (g++), Java (javac + JVM), and Bash programs - all compile/run and print Average 76 / Pass, plus the Bash Fail branch.](screenshots/06_all_five_programs.png)

*Figure 6 - Subproject 2: Python, C (gcc), C++ (g++), Java (javac + JVM), and Bash programs - all compile/run and print Average 76 / Pass, plus the Bash Fail branch.*

![Figure 7 - Git: status, log --oneline --graph --all (merge shown), branches, and the GitHub remote.](screenshots/07_git_history.png)

*Figure 7 - Git: status, log --oneline --graph --all (merge shown), branches, and the GitHub remote.*

Note on Figure 7: it was captured just before the screenshots folder itself was committed, which is why git status in that shot lists report/screenshots/ as untracked. The commit that adds the screenshots is the newest commit on main after it.

# Appendix C - AI-use declaration (mandatory)

| Declaration item | Team response |
| --- | --- |
| Did you use any LLM or AI tool? (Yes/No) | Yes |
| If yes, list the tools used. | OpenCode coding assistant using the Muse Ember LLM (via T3 Code); Ubuntu terminal tools (bash, gcc, g++, javac, python3, git, gh) |
| Did an AI tool generate any code or project content? (Yes/No) | Yes - draft Bash scripts, draft example programs, README/report drafts |
| Did the team review, understand, test, and modify AI-generated material? (Yes/No) | Yes, with the duty stated below: all code was executed and re-run from a clean state and from a fresh clone; both students must read through the scripts (DEMO_COMMANDS.md walkthrough) and be able to explain and modify any part before the live demo |

| No. | LLM / AI tool | How was it used? | Relevant chat history |
| --- | --- | --- | --- |
| 1 | OpenCode (Muse Ember LLM) | Explained concepts, drafted the six Bash scripts and the five example programs, ran them on Ubuntu to produce the evidence logs, drafted this report, performed the Git branch/merge/conflict steps on the terminal for team review. No passwords/tokens were placed in files. | T3 Code thread for this project, 12 Dec 2026 (available to the team on request) |

Student responsibility note: AI assistance does not transfer responsibility. We confirm the declaration above is accurate and understand we must be able to explain, reproduce, and modify the submitted work; screenshots/logs in this submission are real terminal outputs, not AI-generated images.

| Student name | Student ID | Signature | Date |
| --- | --- | --- | --- |
| Khaled Moayad Rouaa Farag Elsaadany | 224101672 |  |  |
| Ismail Ahmed Ismail | 224101657 |  |  |
