

#include<avr/io.h>
#include<stdint.h>
void delay(void);

int main()
{ 
    DDRC|=(1<<1|1<<2);

    while(1){
    PINC|=(1<<1|1<<2);
    delay();
    PINC&=~(1<<1|1<<2);
    delay();
    }
}
void delay(void){
    volatile uint32_t count = 2000000UL;
    while(count--){
}
}