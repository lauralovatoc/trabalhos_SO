// util.c -- rotinas de uso geral dos programas de usuario (montado em cada um)
#include "libso.h"

void imp_char(int c)
{
    so_escreve(c);
}

void imp_int(int v)
{
    int d[6];
    int n;
    n = 0;
    if (v == 0) {
        so_escreve('0');
        return;
    }
    while (v > 0) {
        d[n] = v % 10;
        n = n + 1;
        v = v / 10;
    }
    while (n > 0) {
        n = n - 1;
        so_escreve('0' + d[n]);
    }
}

void trabalha(int n)
{
    int i;
    int s;
    s = 0;
    for (i = 0; i < n; i++) {
        s = s + i;
    }
}
