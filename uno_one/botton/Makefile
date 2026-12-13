all:
	avr-gcc -Os -DF_CPU=16000000UL -mmcu=atmega328p -Wall -Wextra -o botton_inc.elf botton_inc.c
	avr-objcopy -O ihex -R .eeprom botton_inc.elf botton_inc.hex

clean:
	rm -f botton_inc.elf botton_inc.hex
