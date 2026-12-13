#define F_CPU 16000000UL
#include <avr/io.h>
#include <util/delay.h>
#include <stdint.h>

// Segment bit patterns for Common Cathode (gfedcba -> PD6..PD0)
// Mirrored bit patterns (swaps b<->f and c<->e)
const uint8_t seg_digits[10] = {
    0b00111111, // 0
    0b00110000, // 1 (lights f, e -> appears on right side after swap)
    0b01101101, // 2 (displays as 2 instead of 5)
    0b01111001, // 3 (displays as 3 instead of E)
    0b01110010, // 4
    0b01011011, // 5 (displays as 5 instead of 2)
    0b01011111, // 6
    0b00110001, // 7
    0b01111111, // 8
    0b01111011  // 9
};


int main(void) {
    // Configure PD0..PD6 (Pins 0..6) as OUTPUTS for segments a..g
    DDRD |= 0x7F;

    // Configure A0 (PC0) and A1 (PC1) as INPUTS with internal pull-ups
    DDRC &= ~(1 << PC0);
    PORTC |= (1 << PC0);

    uint8_t count = 0;
    PORTD = (PORTD & 0x80) | seg_digits[count]; // Display initial 0

    while (1) {
        // Check Increment Button on A0 (PC0)
        if ((PINC & (1 << PC0)) == 0) {
            _delay_ms(20);                      // Debounce delay
            if ((PINC & (1 << PC0)) == 0) {     // Confirm still pressed
                count = ((count + 1) % 10);       // Increment 0..9 wrap-around
                PORTD = (PORTD & 0x80) | seg_digits[count];
                while ((PINC & (1 << PC0)) == 0); // Wait for button release
            }
        }
        }
    
    return 0;
}
