// p_protege.c -- le e depois ESCREVE numa pagina de dados SO DE LEITURA
// (alias criado pelo kernel em memoria.inc, virtual 1024): int 1 -> processo
// terminado. O 'X' nunca deve aparecer.
#include "libso.h"

void programa(void)
{
    int *ro;
    int v;

    ro = (int *) 1024;
    v = *ro;                 // leitura: permitida
    imp_char('R');
    *ro = 1;                 // escrita: int 1
    imp_char('X');
}
