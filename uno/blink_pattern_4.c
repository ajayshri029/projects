#include<stdint.h>
#include<avr/io.h>
#include<util/delay.h>

int main()
{
    DDRC|=(0xff);
    PORTC|=(0x00);
    while(1)
    {
        for(uint8_t i =0;i<6;i++){
            PORTC|=1U<<i;
        _delay_ms(300);
        }
        for(uint8_t i=6 ;i>0;i--){
        PORTC&=~(1U<<i);
        _delay_ms(300);
        }
    }
}