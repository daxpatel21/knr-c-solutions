# K&R C Solutions

I'm working through *The C Programming Language*, 2nd edition, by Brian W.
Kernighan and Dennis M. Ritchie. Each exercise has its own C99 program and
Makefile so you can run it on its own.

**Chapter 1 · A Tutorial Introduction · 9 of 24 exercises complete**

[Run your first program](#quick-start) · [Browse the solutions](#chapter-1) ·
[Build commands](#build-and-run) · [Vim shortcuts](#vim-shortcuts) ·
[Add an exercise](#add-an-exercise)

## Quick start

### 1. Install the tools on Ubuntu

Open a terminal. Git downloads the repository, GCC compiles the C code,
and Make runs the build commands.

```bash
sudo apt update
sudo apt install build-essential git
```

### 2. Download the repository

```bash
git clone https://github.com/daxpatel21/knr-c-solutions.git
cd knr-c-solutions
```

If you already have a copy, open a terminal in the folder containing this README.
Run the remaining commands from that folder.

### 3. Run your first program

```bash
make -s -C ch-01/ex-1-1 run
```

You should see

```text
hello, world
```

The `-C` option tells Make which folder to use. The `-s` option hides the
build commands so you can focus on the program's output.

### 4. Try a program that reads input

Exercise 1-9 turns consecutive spaces into one space. The pipe (`|`) sends
the text from `printf` to the program.

```bash
printf 'hello     world\n' | make -s -C ch-01/ex-1-9 run
```

```text
hello world
```

To type your own input, run `make -s -C ch-01/ex-1-9 run`. Type a line,
press Enter, then press Ctrl+D on an empty line to finish.

## Chapter 1

Try an exercise in the book first, then follow its link to compare approaches.

| Exercise | Topic |
| --- | --- |
| [1-1](ch-01/ex-1-1/src/ex-1-1.c) | Hello, world and [six compiler experiments](ch-01/ex-1-1/src/) |
| [1-2](ch-01/ex-1-2/src/ex-1-2.c) | Unrecognized escape sequences |
| [1-3](ch-01/ex-1-3/src/ex-1-3.c) | Add a heading to a temperature table |
| [1-4](ch-01/ex-1-4/src/ex-1-4.c) | Convert Celsius to Fahrenheit |
| [1-5](ch-01/ex-1-5/src/ex-1-5.c) | Print a temperature table in reverse order |
| [1-6](ch-01/ex-1-6/src/ex-1-6.c) | Check the result of `getchar() != EOF` |
| [1-7](ch-01/ex-1-7/src/ex-1-7.c) | Print the value of `EOF` |
| [1-8](ch-01/ex-1-8/src/ex-1-8.c) | Count spaces, tabs and newlines |
| [1-9](ch-01/ex-1-9/src/ex-1-9.c) | Replace consecutive spaces with one space |

## Build and run

```text
ch-01/                  Chapter 1
├── Makefile            Builds the chapter
└── ex-1-9/             One exercise
    ├── Makefile        Builds and runs this exercise
    ├── src/ex-1-9.c    Source code
    └── bin/ex-1-9      Executable created by Make and ignored by Git
```

| Command | What it does |
| --- | --- |
| `make -C ch-01/ex-1-9` | Compile one exercise |
| `make -C ch-01/ex-1-9 run` | Rebuild if needed and run |
| `make -C ch-01/ex-1-9 clean` | Remove this exercise's generated binaries |
| `make ch-01` | Build Chapter 1 |
| `make all` | Build every chapter |
| `make clean` | Remove generated binaries across all chapters |

The Makefiles use `gcc -Wall -Wextra -Wpedantic -std=c99 -g` to enable warnings
and include debugging information. **Exercise 1-2 intentionally triggers a GCC
warning** about the unknown escape sequence `\c`.

The normal build skips the `exp-*.c` files in Exercise 1-1. Some deliberately
fail to compile. To see GCC's diagnostic for a missing semicolon, run

```bash
make -C ch-01/ex-1-1 TARGET=exp-no-semicolon
```

## Vim shortcuts

Vim and clang-format are optional. Install them on Ubuntu with

```bash
sudo apt install vim clang-format
```

To try the [project shortcuts](scripts/knr.vim) for one session, run

```bash
vim -S scripts/knr.vim -c 'edit ch-01/ex-1-9/src/ex-1-9.c'
```

Press Esc to enter normal mode before using a shortcut.

| Key | Action |
| --- | --- |
| F5 | Save and compile the current C file |
| F6 | Save, compile and run the current C file |
| F4 | Remove all binaries for the current exercise |

To keep the shortcuts, run `realpath scripts/knr.vim` in the terminal.
Add `source ` followed by the printed path to your `~/.vimrc`.
For example, if you cloned into your home directory, use

```vim
source ~/knr-c-solutions/scripts/knr.vim
```

**Before running [setup.sh](scripts/setup.sh)**, review the script. It installs
Ubuntu packages and Vim plugins and overwrites `~/.vimrc` with the bundled
[configuration](.vimrc). Skip it if you want to keep your existing settings.

## Add an exercise

Choose an unused exercise number. For example, to start Chapter 2, Exercise 1,
on your own branch, run

```bash
bash scripts/new-exercise.sh 2 1
vim ch-02/ex-2-1/src/ex-2-1.c
```

The [generator](scripts/new-exercise.sh) creates the Makefiles and a starter
file. Use positive numbers without leading zeros. If the exercise already
exists, open its source directly. The generator leaves existing work alone.

1. Replace the description and author placeholders. Write your solution.
2. Follow the [formatting rules](.clang-format). Use tabs displayed at eight
   columns, a 79-column limit, function braces on a new line and control
   statement braces on the same line.
3. Format the file, run the program and check the output against your own examples.

```bash
clang-format -i ch-02/ex-2-1/src/ex-2-1.c
make -C ch-02/ex-2-1 run
```

4. Add the completed exercise to the chapter index and update the progress count.
   Stage only the relevant files, including the chapter Makefile for a new chapter.

```bash
git add ch-02/Makefile ch-02/ex-2-1/ README.md
git diff --cached
```

5. Review the changes, then commit with a short description. For example,
   `ch01: ex-1-9 — replace consecutive spaces with one space`.

## Contributing

Found a bug? Open an issue with the exercise number, command, input, expected
output and actual output. For a pull request, keep the change focused on one
exercise or tool and explain how you tested it.
