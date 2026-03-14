/*
 * hello.c — "Hello, World!" for the Commodore 64
 * Compiled with cl65 (cc65 C compiler targeting the C64)
 *
 * The cc65 C library provides conio.h with C64-specific I/O.
 */

#include <stdio.h>
#include <conio.h>  /* C64 console I/O: clrscr, gotoxy, textcolor, etc. */

int main(void)
{
    clrscr();                   /* clear the screen */
    textcolor(COLOR_YELLOW);    /* set text colour */
    bgcolor(COLOR_BLUE);        /* set background colour */

    gotoxy(10, 12);             /* position cursor (col, row) */
    cputs("HELLO, WORLD!");

    gotoxy(8, 14);
    textcolor(COLOR_LIGHTBLUE);
    cputs("PRESS ANY KEY...");

    cgetc();                    /* wait for a keypress */
    return 0;
}
