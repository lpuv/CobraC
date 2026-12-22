# CobraC

a personal project to try to build a working C compiler in Python

It follows the book [Writing a C Compiler](https://nostarch.com/writing-c-compiler)
by Nora Sandler and is tested against the book's
[test suite](https://github.com/nlsandler/writing-a-c-compiler-tests). There are
no Python dependencies. `gcc` handles preprocessing, assembling and linking.

## Status

Chapters 1 and 2 work end to end. Chapter 3 is in progress.

| Feature | Status |
| --- | --- |
| `int main(void)` returning an integer constant | works |
| Unary operators `-` and `~`, parentheses | works |
| Binary operators `+ - * / %` | parsed and lowered to TACKY, no assembly yet |

A program is currently a single function containing a single `return` statement.

## Requirements

- x86-64 Linux
- `gcc`
- [uv](https://docs.astral.sh/uv/)
- Python 3.14 or later (uv will download one if needed)

## Usage

```sh
git clone --recurse-submodules https://github.com/lpuv/CobraC
cd CobraC
uv venv
```

Given `example.c`:

```c
int main(void) {
    return ~(-43);
}
```

run the compiler from the repo root. The executable is written next to the
source file, without the extension:

```sh
./main.py example.c
./example
echo $?  # 42
```

These flags stop after a given stage, without producing an executable:

| Flag | Stops after |
| --- | --- |
| `--lex` | lexing |
| `--parse` | parsing |
| `--tacky` | TACKY generation |
| `--codegen` | assembly generation, before anything is written |

`--verbose` prints the output of each stage as it runs.

## How it works

| File | Job |
| --- | --- |
| `main.py` | command line driver, calls `gcc` and runs the stages in order |
| `lexer.py` | source text to tokens |
| `parser.py` | tokens to an AST, with precedence climbing for binary operators |
| `tacky.py` | AST to TACKY, the book's three-address intermediate representation |
| `codegen.py` | TACKY to an assembly tree, then assigns stack slots and fixes up invalid instructions |
| `emit.py` | assembly tree to x86-64 assembly text |

## Tests

The test suite is a git submodule. If you cloned without it, run
`git submodule update --init` first.

```sh
./test.sh
```

This runs the finished chapters in full, and the chapter in progress up to the
last stage that works. To run it before every push:

```sh
chmod +x .githooks/pre-push
git config core.hooksPath .githooks
```
