void draw_char(unsigned char c, int x, int y, int color) 
{
    unsigned short* terminal_buffer = (unsigned short*)0xB8000;
    int index = y * 80 + x;
    terminal_buffer[index] = (unsigned short)c | (unsigned short)color << 8;
}

void draw_pixel(int x, int y, int color) 
{
}