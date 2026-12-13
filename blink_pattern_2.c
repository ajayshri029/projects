#define F_CPU 16000000UL
#include<avr/io.h>
#include<util/delay.h>

int main()
{
    DDRC=0xff;
    PORTC=0x00;

    unsigned short int i = 0;
    while(1)
    {
         for(i=0;i<6;i++)
        {
        PORTC|=1<<i;
        _delay_ms(300);
        }
        PORTC|=0x00;
    _delay_ms(150); 
}
}