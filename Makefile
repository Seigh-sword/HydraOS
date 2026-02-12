AS = nasm
CC = gcc
LD = ld

ASFLAGS = -f elf32
CFLAGS = -m32 -ffreestanding -fno-stack-protector -nostdlib -fno-builtin
LDFLAGS = -m elf_i386 -T link.ld

SRCDIR = src
OBJS = boot.o kernel.o graphics.o

all: hydraos.bin

hydraos.bin: $(OBJS)
	$(LD) $(LDFLAGS) -o hydraos.bin $(OBJS)

boot.o: $(SRCDIR)/boot.asm
	$(AS) $(ASFLAGS) $(SRCDIR)/boot.asm -o boot.o

kernel.o: $(SRCDIR)/kernel.c
	$(CC) $(CFLAGS) -I$(SRCDIR) -c $(SRCDIR)/kernel.c -o kernel.o

graphics.o: $(SRCDIR)/graphics.c
	$(CC) $(CFLAGS) -I$(SRCDIR) -c $(SRCDIR)/graphics.c -o graphics.o

clean:
	rm -f *.o hydraos.bin