// p_init.c -- processo init: executa o CENARIO escolhido em config.h
#include "config.h"
#include "paginacao.h"
#include "libso.h"

void programa(void)
{
    int a;
    int b;
    int c;

#if CENARIO == 1
    // tres processos do MESMO binario, cada um com seus dados
    a = so_cria_proc(PROG_CONTADOR);
    b = so_cria_proc(PROG_CONTADOR);
    c = so_cria_proc(PROG_CONTADOR);
    so_espera_proc(a);
    so_espera_proc(b);
    so_espera_proc(c);
#endif
#if CENARIO == 2
    // protecao: cada teste termina so o processo culpado
    a = so_cria_proc(PROG_PROTEGE);
    so_espera_proc(a);
    a = so_cria_proc(PROG_FORA);
    so_espera_proc(a);
    a = so_cria_proc(PROG_CODFORA);
    so_espera_proc(a);
    a = so_cria_proc(PROG_CONTADOR);     // o sistema continua vivo
    so_espera_proc(a);
#endif
#if CENARIO == 3
    a = so_cria_proc(PROG_GRANDE);
    so_espera_proc(a);
#endif
#if CENARIO == 4
    a = so_cria_proc(PROG_GRANDE);
    b = so_cria_proc(PROG_GRANDE);
    c = so_cria_proc(PROG_GRANDE);
    so_espera_proc(so_cria_proc(PROG_CONTADOR));
    so_espera_proc(a);
    so_espera_proc(b);
    so_espera_proc(c);
#endif
    imp_char('\n');
}
