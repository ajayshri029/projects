
#include<avr/io.h>
#include<util/delay.h>
#include<stdint.h>

int main()
{
    DDRC |= ((1U<<1)|(1U<<2)|(1U<<3));

    while(1)
    {
    PORTC |= ((1U<<1)|(1U<<2)|(1U<<3));
    _delay_ms(250);
    PORTC &= ~((1U<<1)|(1U<<2)|(1U<<3));
    _delay_ms(250);
    }
}