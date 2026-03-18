# Caesar's Cipher in x86-64 Assembly

A command-line Caesar cipher implementation written in x86-64 NASM assembly.

## How it works

Prompts for a string, shifts each alphabetic character forward by **3 positions** (the classic Caesar shift), and prints the encrypted result. Non-alphabetic characters (spaces, punctuation, digits) are passed through unchanged. Wrapping is handled with modulo 26, so `X → A`, `Y → B`, `Z → C`.

## Build

Requires NASM and GCC (for linking against libc).

```sh
nasm -f elf64 ceasarc.asm -o ceasarc.o
gcc ceasarc.o -o ceasarc -no-pie
```

## Usage

```sh
./ceasarc
Enter text to cipher: Hello, World!
Encrypted: Khoor, Zruog!
```

## Details

- Max input length: 256 bytes
- Shift: 3 (hardcoded via `%define SHIFT`)
- Handles both upper and lowercase letters independently
- Uses `fgets` for input to avoid buffer overflows
