#include<stdio.h>
int main(){
    int i = 2, j;
    
    while(i<=10);
    {
        j = 1;
        while(j<=10)  
        {
          printf("%d\n",i*j);
          j++;
        }
      i++;
    }
}