# Caesar's Cipher in x86-64 Assembly

Caesar cipher implementation written in x86-64 NASM assembly.
Super fast.

## Build

```sh
nasm -f elf64 caesar.asm -o caesar.o
gcc caesar.o -o caesar -no-pie
./caesar
```

## Details

- Max input length: 256 bytes
- Shift: 3 (hardcoded via `%define SHIFT`)
- Handles both upper and lowercase letters independently
- Uses `fgets` for input to avoid buffer overflows
