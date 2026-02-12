#include "graphics.h"

void k_main() 
{
    char *msg = "HYDRA OS: BOOTED SUCCESSFULLY!";
    int i = 0;
    
    while(msg[i] != '\0') {
        draw_char(msg[i], i, 5, 0x04);
        i++;
    }

    while(1);
}