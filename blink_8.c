
#include<avr/io.h>
#include<util/delay.h>
int main()
{
    DDRB=DDRC=DDRD=0xff;
    while (1)
    {
        PORTB=PORTC=PORTD=0xff;
        _delay_ms(300);
        PORTB=PORTC=PORTD=0x00;
        _delay_ms(300);
    }
}