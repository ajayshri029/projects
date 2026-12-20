#define F_CPU 16000000UL
#include<avr/io.h>
#include<util/delay.h>
int main(){
    DDRB = 0xff;
    DDRD = 0xff;
    {
        while(1){
            PORTB = 0X0FF;
            PORTD = 0XFF;
            _delay_ms(300);
            PORTB=0x00;
            PORTD = 0X00;
            _delay_ms(300);
            
        
    }
}