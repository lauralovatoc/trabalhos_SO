#ifndef PAGINACAO_H
#define PAGINACAO_H

// paginacao.h -- constantes da MMU do Mancha e da memoria do SO (T3)

#define TAM_PAGINA     512     // bytes = 1 quadro = 1 setor de disco
#define MAX_QUADROS    128     // so os quadros 0..127 (enderecos < 64KB) servem:
                               //  - s4 (pt) tem 16 bits
                               //  - o DMA do disco tem 16 bits de endereco
#define QUADRO_PILHAS  112     // 0xE000/512: a partir daqui ficam as pilhas do SO
#define QUADRO_ALTO    120     // 0xF000/512: livre de novo (pilha_sistema cresce p/ baixo)

// Tabela de paginas: 256 entradas de 16 bits
//   0..127   -> paginas de CODIGO (busca de instrucao)
//   128..255 -> paginas de DADOS
// entrada = (tipo<<14) | (acesso<<13) | quadro
//   tipo 0 ausente, 1 so leitura, 2 leitura/escrita limpa, 3 modificada
// PTE = page table entry (entrada da tabela de paginas)
#define ENT_DADOS      128
#define PTE_CODIGO     16384    // 0x4000: tipo 1, acesso 0
#define PTE_DADOS      (-16384) // 0xC000: tipo 3 (decimal: o mcc le literais em 16 bits)
#define PTE_ACESSO     8192     // 0x2000: bit de acesso
#define PTE_QUADRO     8191     // 0x1FFF: numero do quadro

// sr de um processo de usuario paginado: S=0, P=1, I=0, D=0 (bit P = 0x4000)
#define SR_USUARIO_PAG 16384

// area de dados fixa de cada processo: N_PAG_DADOS paginas; a pilha comeca
// no topo (sp = N_PAG_DADOS*512) e cresce para baixo; os dados "globais" do
// programa ficam no comeco (endereco virtual 0)
#define N_PAG_DADOS    2

// usos de um quadro fisico
#define QD_LIVRE   0
#define QD_SO      1    // kernel, BIOS, pilhas: fora do pool
#define QD_PT      2    // tabela de paginas de um processo (fixa)
#define QD_DADO    3    // pagina de dados (fixa: ver faltas.inc, por que)
#define QD_CODIGO  4    // pagina de codigo (a unica que pode ser substituida)

// disco: 18 setores por trilha, face 0, programas gravados em sequencia
#define SETORES_TRILHA 18

// numeros dos programas (ordem de PROGS no Makefile = setores no disco)
#define PROG_INIT      0
#define PROG_CONTADOR  1
#define PROG_PROTEGE   2
#define PROG_FORA      3
#define PROG_CODFORA   4
#define PROG_GRANDE    5
#define PROG_N         6

#endif
