#define F_CPU 16000000ul
#include<avr/io.h>
#include<util/delay.h>

int main(){
    DDRC=0Xff;
    
    while(1){
            PORTC=0XFF;
            _delay_ms(300);
            PORTC=0X00;
            _delay_ms(300);
    }

}