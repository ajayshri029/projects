
#include<avr/io.h>
int main(){

    DDRC&=~(1<<PC0);
    DDRC|=(1<<PC1);
    PORTC|=(1<<PC0);

    while(1){
    if((PINC & (1<<PC0)) == 0){
        PORTC|=(1<<PC1);
    }
    else{
        PORTC&=~(1<<PC1);
    }
}
}