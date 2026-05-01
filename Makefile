CC = arm-none-eabi-gcc
OBJCOPY = arm-none-eabi-objcopy

CFLAGS = \
  -mcpu=cortex-m33 \
  -mthumb \
  -mfpu=fpv5-sp-d16 \
  -mfloat-abi=hard \
  -ffreestanding \
  -nostdlib \
  -Wall \
  -Wextra \
  -O2

LDFLAGS = \
  -T linker.ld \
  -nostdlib \
  -Wl,-Map=main.map

OBJS = startup.o main.o fib.o fadd.o

all: main.elf main.bin

main.elf: $(OBJS)
	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^

%.o: %.S
	$(CC) $(CFLAGS) -c -o $@ $<

main.bin: main.elf
	$(OBJCOPY) -O binary $< $@

run: main.elf
	qemu-system-arm \
	  -machine mps2-an505 \
	  -cpu cortex-m33 \
	  -m 16M \
	  -nographic \
	  -monitor none \
	  -kernel main.elf

clean:
	rm -f *.o *.elf *.bin *.map
