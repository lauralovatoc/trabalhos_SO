// libso.h -- interface dos programas de usuario (implementada em libso.asm e util.c).
// Programas de usuario NAO podem usar variaveis globais nem literais de string:
// elas ficam na area de CODIGO (so leitura, e invisivel a acessos de dados).
// Use variaveis locais, e a pagina de dados (endereco virtual 0 em diante).
int  so_le(void);
int  so_escreve(int c);
int  so_cria_proc(int prog);     // prog = numero do programa (paginacao.h)
int  so_mata_proc(int pid);      // 0 = o proprio
int  so_espera_proc(int pid);
int  so_pid(void);
void salta_longe(void);          // teste: busca de instrucao em pagina inexistente
void imp_char(int c);
void imp_int(int v);
void trabalha(int n);            // consome CPU: ~n iteracoes
