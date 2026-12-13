all:
	avr-gcc -Os -DF_CPU=16000000UL -mmcu=atmega328p -Wall -Wextra -o blink_two.elf blink_two.c
	avr-objcopy -O ihex -R .eeprom blink_two.elf blink_two.hex

clean:
	rm -f blink_two.elf blink_two.hex
