#include<stdio.h>
#include<avr/io.h>
#include<util/delay.h>
int main(){
    DDRB= 0xff;
    DDRD|=((1<<PD6)|(1<<PD7));
    while (1)
    {
        PORTD|=((1<<PD6)|(1<<PD7));
        _delay_ms(300);
        PORTD&=~((1<<PD6)|(1<<PD7));
        _delay_ms(300);
        
    }
}