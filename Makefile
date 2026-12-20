all:
	avr-gcc -Os -DF_CPU=16000000UL -mmcu=atmega328p -Wall -Wextra -o blink_9.elf blink_9.c
	avr-objcopy -O ihex -R .eeprom blink_9.elf blink_9.hex

clean:
	rm -f blink_9.elf blink_9.hex
