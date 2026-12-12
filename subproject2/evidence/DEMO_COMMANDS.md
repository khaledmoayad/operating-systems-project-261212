# Subproject 2 — Demo Commands (exact commands, in order)

Run these from the `subproject2/` folder. Full real terminal output
of every command below is saved in `run_all_programs.log` in this
same `evidence/` folder.

Sample data in every program: student **Ahmed**, marks **85 70 60 90 75**,
average **76.00**, result **Pass** (pass mark ≥ 50).

## 1. Python — interpreted (no compile step)

```bash
cd programs/python
python3 main.py
```

## 2. C — compiled with gcc

```bash
cd programs/c
gcc main.c -o main
./main
```

## 3. C++ — compiled with g++

```bash
cd programs/cpp
g++ main.cpp -o main
./main
```

## 4. Java — javac makes bytecode (.class), the JVM runs it

```bash
cd programs/java
javac Main.java
java Main
```

## 5. Bash — interpreted script

```bash
cd programs/bash
bash script.sh
chmod +x script.sh
./script.sh
./script.sh 85 70 60 90 75
```

Optional extra check (shows the Fail branch and argument handling):

```bash
./script.sh 40 45 30
```

## Expected output

Python, C, C++ and Java all print:

```
Student Grade Average Calculator
Name: Ahmed
Marks: 85 70 60 90 75
Average: 76.00
Result: Pass
```

(Python prints the marks as `[85, 70, 60, 90, 75]`.)

Bash prints the same idea plus a greeting, username and date, with a
whole-number average (`Average: 76` — Bash arithmetic is integer-only):

```
Student Grade Average Calculator
Hello, ubuntu!
Today is: Sat Dec 12 10:05:50 UTC 2026
Name: Ahmed
Marks: 85 70 60 90 75
Average: 76
Result: Pass
```

## Notes

- **Interpreted** (Python, Bash): run the source file directly with
  its interpreter (`python3`, `bash`). No executable is produced.
- **Compiled** (C, C++): compile first (`gcc` / `g++`) to a native
  executable named `main`, then run `./main`.
- **Java**: `javac` compiles `Main.java` to bytecode in `Main.class`;
  `java Main` runs that bytecode on the JVM. `Main.class` is *not* a
  native executable.
- Build outputs (`main`, `Main.class`) were removed after the
  evidence log was captured to keep the submission clean; rebuild
  them any time with the commands above. See `../README_PROGRAMS.md`.
