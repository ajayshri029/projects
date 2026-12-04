for uno with linux, use the following commands
avr-gcc -Os -mmcu=atmega328p -o sample_1.elf sample_1.c,
 avr-objcopy -O ihex -R .eeprom sample_1.elf sample_1.hex
