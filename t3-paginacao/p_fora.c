// p_fora.c -- acessa dados alem das paginas atribuidas (pagina 5): int 5 ->
// processo terminado, sistema continua.
#include "libso.h"

void programa(void)
{
    int *p;
    int v;

    imp_char('F');
    p = (int *) 2560;        // pagina de dados 5: nao mapeada
    v = *p;
    imp_char('X');
}
