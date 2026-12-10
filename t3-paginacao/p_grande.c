// p_grande.c -- programa de VARIAS paginas de codigo (Partes II/III).
// Layout (Makefile, .org entre os modulos): pagina 0 = este arquivo,
// 1 = g_a, 2 = g_b, 3 = g_c, 4 = g_d, 5.. = util + libso.
// Tres fases com conjuntos de trabalho diferentes: a e b / c e d / todas.
#include "libso.h"

void ga(void);
void gb(void);
void gc(void);
void gd(void);

void programa(void)
{
    int r;
    int i;

    for (r = 0; r < 3; r++) {
        for (i = 0; i < 8; i++) {
            ga();
            gb();
        }
        imp_char('1');
        for (i = 0; i < 8; i++) {
            gc();
            gd();
        }
        imp_char('2');
        for (i = 0; i < 4; i++) {
            ga();
            gb();
            gc();
            gd();
        }
        imp_char('3');
    }
}
