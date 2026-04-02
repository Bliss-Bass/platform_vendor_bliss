
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <ctype.h>

int main(int argc, char *argv[])
{
    char *msg = "Bliss Bass - Test Build - Not for production";
    char *hex = "0123456789abcdef";
    int i;

    for (i = 0; i < strlen(msg); i++) {
        int ch = 255 - msg[i];
        printf("%c%c", hex[ch >> 4], hex[ch & 0xf]);
    }
    printf("%%%d", 40);
    printf("\n");
    return 0;
}
