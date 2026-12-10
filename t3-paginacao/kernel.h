#ifndef KERNEL_H
#define KERNEL_H

// kernel.h -- interface do mini-SO (T3: paginacao e processos de usuario)

#include "config.h"
#include "paginacao.h"

#define MAX_PROC   16

// Estados do processo
#define PROC_LIVRE      0
#define PROC_PRONTO     1
#define PROC_EXECUTANDO 2
#define PROC_MORTO      3
#define PROC_BLOQUEADO  4

// Motivo do bloqueio
#define BLOQ_NENHUM     0
#define BLOQ_LE         1
#define BLOQ_ESCREVE    2
#define BLOQ_ESPERA     3

// Chamadas de sistema (indice em tabela_syscalls da BIOS)
#define SO_LE           0
#define SO_ESCREVE      1
#define SO_CRIA_PROC    2   // arg = NUMERO DO PROGRAMA (setor no disco), nao mais um endereco
#define SO_MATA_PROC    3
#define SO_ESPERA_PROC  4
#define SO_PID          5
#define N_SYSCALLS      6

// Indices dos registradores dentro do quadro de 16 palavras
#define Q_R0   0
#define Q_SP   6
#define Q_IP   7
#define Q_SR   8
#define Q_PT   12     // s4 = pt (tabela de paginas) quando P=1

#define IE_PRONTO  0
#define IE_BLOQ    1
#define IE_EXEC    2

// PCB. A pilha de trabalho do T2 sumiu: a pilha do processo agora vive na
// pagina de dados dele (espaco virtual proprio).
struct processo_t {
    int pid;
    int estado;
    int motivo;
    int arg;
    int prio;
    int prog;                // numero do programa que ele executa
    int pt;                  // endereco FISICO da tabela de paginas (quadro inteiro)
    int npag;                // paginas de codigo do programa
    int quadro[16];          // copia dos 16 registradores do contexto
};

struct metricas_t {
    int criacao;
    int termino;
    int desde;
    int preempcoes;
    int n_est[3];
    int t_est[3];
    int resp_soma;
    int resp_n;
    int desbloq_em;
    int aguarda_resp;
    int faltas;              // T3: faltas de pagina atendidas (carga por demanda)
    int morte;               // T3: 0 = normal, senao numero da excecao que o matou
};

// ---------------------------------------------------------------
// Rotinas em assembly (ponte.asm). Rotulo gerado pelo mcc: "_f_<nome>".
// Uso EXCLUSIVO do kernel:
// ---------------------------------------------------------------
void console_escreve(int c);
void console_imprime(char *s);
void console_imprime_int(int v);
int  console_pronto_leitura(void);
int  console_pronto_escrita(void);
int  console_le_caractere(void);
int  console_raw_pronto(void);
int  console_raw_le(void);
void para_sistema(void);
int  so_tiques(void);
int  so_cont_console(void);
void ociosa(void);
int  disco_le(int face, int trilha, int setor, int endereco);     // 0 = ok
int  disco_escreve(int face, int trilha, int setor, int endereco);
int  fim_sistema(void);        // primeiro endereco depois de BIOS+ponte+kernel

#endif
