# Subproject 2 — Programming Environment: The Same Program in 5 Languages

**Theme (identical in every language): Student Grade Average Calculator**

Every program uses the same sample student so students can compare the
languages directly:

```
Name: Ahmed
Marks: 85 70 60 90 75        (sum = 380)
Average: 76.00               (380 / 5)
Result: Pass                 (pass mark = 50 or more)
```

The Bash version also accepts marks typed on the command line
(see below), so its average is printed as a whole number (`76`) —
Bash only does whole-number arithmetic by default. That difference
is itself a useful teaching point.

| Folder | Language | File | Type |
|---|---|---|---|
| `programs/python/` | Python | `main.py` | Interpreted |
| `programs/c/` | C | `main.c` | Compiled |
| `programs/cpp/` | C++ | `main.cpp` | Compiled |
| `programs/java/` | Java | `Main.java` | Compiled to bytecode, run on the JVM |
| `programs/bash/` | Bash (shell script) | `script.sh` | Interpreted |

---

## 1. Interpreted vs compiled languages

Think of it as two ways of getting from human-readable source code
what the computer's processor can actually run.

### Compiled languages (C, C++)

1. **You compile first.** A program called a *compiler* reads the
   whole source file and translates it into machine code — the
   binary instructions this specific computer/processor understands.
2. **The result is an executable file** (here called `main`).
   You run that file directly: `./main`.
3. **Advantages:** the executable usually runs fast, and many errors
   (wrong syntax, wrong types) are caught at compile time, before
   anything runs.
4. **Costs:** you must re-compile after every change, and the
   executable only works on the same kind of machine it was compiled
   for.

### Interpreted languages (Python, Bash)

1. **No compile step.** An *interpreter* program reads your source
   file and follows its instructions as it goes, line by line.
2. **There is no executable file.** You run the source file itself,
   handing it to the interpreter: `python3 main.py`, `bash script.sh`.
3. **Advantages:** quick to start, easy to edit and re-run, and the
   same source works anywhere the interpreter is installed.
4. **Costs:** usually a bit slower, and some errors only appear when
   execution actually reaches that line.

### Java: the middle ground (compiled to bytecode)

Java is compiled, but **not** to machine code:

1. `javac` compiles `Main.java` into **bytecode**, saved in `Main.class`.
   Bytecode is *not* machine code — the processor cannot run it directly.
2. The `java` command starts the **Java Virtual Machine (JVM)**, which
   reads the bytecode and runs it (the JVM translates/optimises it for
   the current machine as it goes).
3. Because the `.class` bytecode is machine-independent, the same
   compiled file runs on any machine with a JVM. That is the idea
   behind Java's slogan "write once, run anywhere".

### Summary table

| Language | Compiler / interpreter used here | You run… | Build output |
|---|---|---|---|
| Python | `python3` interpreter (no compiler step) | the source: `main.py` | none |
| C | `gcc` compiler | the executable: `main` | `main` (ELF machine-code executable) |
| C++ | `g++` compiler | the executable: `main` | `main` (ELF machine-code executable) |
| Java | `javac` compiler → bytecode; `java` + JVM to run | the bytecode class: `Main` | `Main.class` (bytecode, **not** a native executable) |
| Bash | `bash` interpreter (the shell itself) | the script: `script.sh` | none |

> **Source vs executable vs bytecode — the three file kinds in this project**
> - **Source** — the human-written text you edit: `main.py`, `main.c`,
>   `main.cpp`, `Main.java`, `script.sh`.
> - **Executable** — machine code produced by a native compiler (gcc/g++),
>   ready for the processor to run directly: `programs/c/main`,
>   `programs/cpp/main`. Only works on this kind of machine.
> - **Bytecode** — produced by `javac`, meant for a virtual machine,
>   not for the processor directly: `Main.class`. Portable to any
>   machine with a JVM.

---

## 2. Exact commands to compile and run each program

All commands are run from inside the program's own folder.
(Real terminal output for every command below is in
`evidence/run_all_programs.log`.)

### Python — interpreted (`programs/python/main.py`)

```bash
cd programs/python
python3 main.py
```

That is all: the `python3` interpreter reads `main.py` and runs it.
No executable is created.

### C — compiled with gcc (`programs/c/main.c`)

```bash
cd programs/c
gcc main.c -o main
./main
```

`gcc main.c -o main` compiles the source and names the executable
`main`. `./main` runs it (the `./` is needed because Linux does not
run programs from the current folder by name alone).

### C++ — compiled with g++ (`programs/cpp/main.cpp`)

```bash
cd programs/cpp
g++ main.cpp -o main
./main
```

Same pattern as C, using the C++ compiler `g++`.

### Java — javac to bytecode, then the JVM (`programs/java/Main.java`)

```bash
cd programs/java
javac Main.java
java Main
```

`javac Main.java` creates `Main.class` (bytecode).
`java Main` starts the JVM, which loads `Main.class` and runs it.
Note: you pass the **class name** `Main`, not the file name
`Main.class`. The class name inside the file must match the file
name (`Main` in `Main.java`).

### Bash — interpreted script (`programs/bash/script.sh`)

```bash
cd programs/bash
bash script.sh
```

To run it directly as `./script.sh`, first give the file permission
to execute:

```bash
chmod +x script.sh
./script.sh
```

The Bash script also takes marks as command-line arguments. With no
arguments it uses Ahmed's sample marks (`85 70 60 90 75`); with
arguments it averages yours and prints a greeting, `whoami`
(the logged-in username) and `date` (current date/time):

```bash
./script.sh 80 90 70
```

---

## 3. Expected output (all five programs, same sample marks)

```
Student Grade Average Calculator
Name: Ahmed
Marks: 85 70 60 90 75
Average: 76.00
Result: Pass
```

Differences to point out in class:

- **Python** prints the marks as a list: `[85, 70, 60, 90, 75]`.
- **Bash** prints `Average: 76` (whole number — Bash arithmetic is
  integer-only by default) and, in the real terminal output, also
  prints `Hello, <username>!` and today's date.
- **Java** compiles to `Main.class` bytecode; there is no native
  executable to run.

---

## 4. Build outputs — what was kept and what was removed

**Decision: compiled outputs were removed after capturing evidence,
to keep the submission clean.**

During the recorded run (`evidence/run_all_programs.log`) the
following build outputs were created and verified with `ls`/`file`:

- `programs/c/main` — ELF 64-bit ARM executable (gcc output)
- `programs/cpp/main` — ELF 64-bit ARM executable (g++ output)
- `programs/java/Main.class` — compiled Java bytecode, version 61.0 (javac output)

After the log was captured, `programs/c/main`, `programs/cpp/main`
and `programs/java/Main.class` were **deleted**. They are build
outputs, not source, and can be rebuilt at any time with the exact
commands in section 2 above. Python and Bash create no build output.

---

## 5. Files in this subproject

```
subproject2/
├── README_PROGRAMS.md          <- this file
├── evidence/
│   ├── DEMO_COMMANDS.md        <- exact commands, for presenting live
│   └── run_all_programs.log    <- real terminal log (compile + run + output)
└── programs/
    ├── python/main.py          <- interpreted
    ├── c/main.c                <- compiled with gcc
    ├── cpp/main.cpp            <- compiled with g++
    ├── java/Main.java          <- compiled by javac to bytecode, run on JVM
    └── bash/script.sh          <- interpreted shell script (chmod +x applied)
```

Tool versions used for the recorded run (also in the log header):
Python 3.10.12, gcc/g++ 11.4.0, OpenJDK 17.0.21.1 (`javac`/`java`),
GNU bash 5.1.16, on Ubuntu Linux (aarch64).
