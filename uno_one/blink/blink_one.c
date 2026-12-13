
#include<avr/io.h>
#include<stdint.h>

#define Fifty_k 999999
int main(){
    DDRC|=1<<1;

    while(1){
        PINC|=(1<<1);
        for(uint32_t i=0;i<=Fifty_k;i++){}
        PINC&=~(1<<1);
            for(uint32_t i=0;i<=Fifty_k;i++){}
    }
}