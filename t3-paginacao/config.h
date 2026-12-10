#ifndef CONFIG_H
#define CONFIG_H

// config.h -- parametros do SO (T3) num lugar so. Mude aqui, rode "make clean; make".

// 1 = o kernel imprime "[SO] criado/morto pid N" e diagnosticos (desligue nas medicoes)
#define DEBUG 0

// 1 = o sistema termina (e imprime o relatorio) quando o init morre
#define INIT_MORRE_ENCERRA 1

// Escalonador: 1 = round-robin, 2 = prioridade (como no T2)
#define ESCALONADOR 1

// Quantum, em tiques do relogio (no maximo 30)
#define QUANTUM 3

// 1 tique = RELOGIO_LIMITE instrucoes. No T3 o tique do relogio tambem
// faz o envelhecimento das paginas (LRU), entao o periodo e maior que no T2.
#define RELOGIO_LIMITE 20000

#define MAX_PIDS 32

// Relatorio paginado (a janela da console do simulador e pequena)
#define RELATORIO_PAGINADO 1
#define PAGINA_LINHAS 4

// ------------------------------------------------------------------ T3
// Parte I  : CARGA_DEMANDA 0 -- o programa inteiro e carregado na criacao.
// Parte II : CARGA_DEMANDA 1 -- paginas de CODIGO entram so quando faltam.
#define CARGA_DEMANDA 1

// Parte III: politica de escolha da vitima (so vale com CARGA_DEMANDA 1)
//   1 = FIFO (o quadro de codigo mais antigo)
//   2 = LRU por envelhecimento (menor contador)
#define REPOSICAO 2

// Limite artificial de quadros disponiveis aos processos de usuario
// (tabelas de paginas + dados + codigo). O pool real e ~80 quadros; este
// valor so tem efeito se for MENOR que o pool.
#define QUADROS_USUARIO 200

// Cenario executado pelo processo init (p_init.c):
//   1 = tres processos do MESMO binario (isolamento, Parte I)
//   2 = testes de protecao (escrita em pagina RO, acesso fora, salto fora)
//   3 = um processo "grande" (varias paginas de codigo, Partes II/III)
//   4 = tres "grande" + um contador, concorrentes (pressao de memoria)
#define CENARIO 4

#endif
