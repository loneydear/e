# Makefile for C64 development with cc65
#
# Targets:
#   make           — build both programs
#   make hello_asm — build assembly version
#   make hello_c   — build C version
#   make run_asm   — run assembly version in VICE
#   make run_c     — run C version in VICE
#   make clean     — remove build artifacts

CC      = cl65
AS      = ca65
LD      = ld65
VICE    = x64sc           # VICE C64 emulator binary (try 'x64' if not found)

CFLAGS  = -t c64 -O
ASFLAGS = -t c64
LDFLAGS = -t c64

SRCDIR  = src
BUILDDIR = build

ASM_SRC  = $(SRCDIR)/hello.asm
C_SRC    = $(SRCDIR)/hello.c

ASM_PRG  = $(BUILDDIR)/hello_asm.prg
C_PRG    = $(BUILDDIR)/hello_c.prg

.PHONY: all hello_asm hello_c run_asm run_c clean

all: hello_asm hello_c

$(BUILDDIR):
	mkdir -p $(BUILDDIR)

# --- Assembly target ---
hello_asm: $(BUILDDIR) $(ASM_PRG)

$(ASM_PRG): $(ASM_SRC)
	$(CC) $(ASFLAGS) -o $@ $<

# --- C target ---
hello_c: $(BUILDDIR) $(C_PRG)

$(C_PRG): $(C_SRC)
	$(CC) $(CFLAGS) -o $@ $<

# --- Run in VICE emulator ---
run_asm: hello_asm
	$(VICE) $(ASM_PRG)

run_c: hello_c
	$(VICE) $(C_PRG)

clean:
	rm -rf $(BUILDDIR)
