all:
	avr-gcc -Os -DF_CPU=16000000UL -mmcu=atmega328p -Wall -Wextra -o blink_pattern_4.elf blink_pattern_4.c
	avr-objcopy -O ihex -R .eeprom blink_pattern_4.elf blink_pattern_4.hex

clean:
	rm -f blink_pattern_4.elf blink_pattern_4.hex
