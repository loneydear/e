# C64 Development Setup

A Commodore 64 development environment using the **cc65** toolchain.

## Requirements

Install cc65 (C compiler + assembler for 6502/65C02):

```bash
# Ubuntu/Debian
sudo apt install cc65

# macOS
brew install cc65

# From source
git clone https://github.com/cc65/cc65.git && cd cc65 && make
```

Optional: Install **VICE** emulator to test your programs:

```bash
# Ubuntu/Debian
sudo apt install vice

# macOS
brew install vice
```

## Project Structure

```
c64/
├── src/
│   ├── hello.asm       # Assembly "Hello, World!"
│   └── hello.c         # C "Hello, World!"
├── Makefile
└── README.md
```

## Build & Run

```bash
# Build all targets
make

# Build only the assembly version
make hello_asm

# Build only the C version
make hello_c

# Run in VICE emulator (requires vice installed)
make run_asm
make run_c

# Clean build artifacts
make clean
```

## Output Files

- `build/hello_asm.prg` — compiled from assembly
- `build/hello_c.prg`   — compiled from C

`.prg` files can be loaded directly into VICE or a real C64.

## Key cc65 Tools

| Tool     | Purpose                              |
|----------|--------------------------------------|
| `ca65`   | Assembler (6502 assembly → object)   |
| `cl65`   | C compiler + linker (one-step build) |
| `ld65`   | Linker                               |
| `da65`   | Disassembler                         |

## Resources

- [cc65 documentation](https://cc65.github.io/doc/)
- [C64 Wiki](https://www.c64-wiki.com/)
- [6502 instruction set](https://www.6502.org/tutorials/6502opcodes.html)
- [C64 memory map](https://sta.c64.org/cbm64mem.html)
