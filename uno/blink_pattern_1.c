#define F_CPU 16000000UL
#include<avr/io.h>
#include<util/delay.h>

int main()
{
    DDRC = 0XFF;

    unsigned short int i;
while(1){
    PORTC = 0x00;
    for(i=0;i<6;i++){
        PORTC = 1<<i;
        _delay_ms(300);
    }
}
}