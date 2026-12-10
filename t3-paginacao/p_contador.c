// p_contador.c -- o MESMO binario roda em varios processos; cada um conta na
// sua propria pagina de dados (endereco virtual 0) e imprime [pid:contagem]
#include "libso.h"

void programa(void)
{
    int *cont;
    int meu;
    int k;

    cont = (int *) 0;
    meu = so_pid();
    for (k = 0; k < 6; k++) {
        *cont = *cont + 1;
        imp_char('[');
        imp_int(meu);
        imp_char(':');
        imp_int(*cont);
        imp_char(']');
        trabalha(1500);
    }
}
