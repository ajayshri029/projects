#include<stdio.h>
int main(){
       int a=0x1a;
       int b=0x2b;
    
       printf("or operation %x\n",(a|b));
       printf("or operation %d\n",(a|b));
       printf("and operation %x\n",(a&b));
       printf("and operation %d\n",(a&b));
}