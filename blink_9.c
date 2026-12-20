#include<avr/io.h>
#include<util/delay.h>
#include<stdint.h>
int main(){
    DDRB=DDRC=DDRD=0xff;
    while (1){

    for(uint8_t i=0; i<8;i++){
        PORTB=1<<i;
        PORTC=1<<i;
        PORTD=1<<i;
        _delay_ms(400);

    }
    for (uint8_t i=8; i>0; i--){
        PORTB=(1<<(i-1));
        PORTC=(1<<(i-1));
        PORTD=(1<<(i-1));
        _delay_ms(400);
    }
}
    
}