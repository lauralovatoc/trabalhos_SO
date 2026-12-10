// memoria.inc -- gerenciador de quadros fisicos, criacao/destruicao do espaco
// de enderecos de um processo, carga de paginas e reposicao (FIFO / LRU).
//
// NAO e compilado sozinho: e incluido por kernel.c (o mcc nao tem "extern").
//
// Memoria fisica usada: so os quadros 0..127 (enderecos < 64KB), porque
//   - s4 (pt) e um registrador de 16 bits: a tabela de paginas precisa estar
//     abaixo de 64KB;
//   - os registradores de endereco do DMA do disco tem 16 bits (dispositivos.c):
//     o disco so le/escreve em enderecos abaixo de 64KB.
// Mapa: [0, fim_sistema) BIOS+ponte+kernel | pool | [0xE000,0xF000) pilhas do SO
//       | pool (0xF000..0xFFFF, a pilha_sistema cresce para baixo)

// ---------------------------------------------------------- tabela de quadros
// indexada pelo NUMERO DO QUADRO (0..127)
int qd_uso[MAX_QUADROS];       // QD_*
int qd_dono[MAX_QUADROS];      // indice no PCB do dono (-1 = ninguem)
int qd_pag[MAX_QUADROS];       // pagina virtual de CODIGO que ocupa o quadro
int qd_chegada[MAX_QUADROS];   // numero de serie da carga (FIFO: menor = mais antigo)
int qd_cont[MAX_QUADROS];      // contador de envelhecimento (LRU), 0..255

int pool_max = 0;              // quadros que os processos podem ocupar ao mesmo tempo
int quadros_usados = 0;
int quadros_pico = 0;
int serie_carga = 0;

// estatisticas globais
int faltas_total = 0;          // faltas de pagina de codigo atendidas
int substituicoes = 0;         // paginas tiradas de um quadro para reaproveita-lo
int leituras_disco = 0;
int escritas_disco = 0;        // sempre 0: so se substitui codigo (ver faltas.inc)
int mortes_excecao = 0;        // processos terminados por excecao

// O kernel enxerga a memoria fisica diretamente (roda sem paginacao).
// No teste no computador (HOST_TEST) esta funcao e substituida.
#ifndef HOST_TEST
int *fisico(int endereco)
{
    return (int *) endereco;
}
#endif

// ----------------------------------------------------- programas no disco
// progs.inc (gerado pelo Makefile) define prog_npag(p): paginas de codigo do
// programa p. Os binarios ficam em sequencia no disco: o programa p comeca no
// setor (soma das paginas dos anteriores); setor linear s = trilha*18 + setor.
#include "progs.inc"

int prog_setor(int p)
{
    int k;
    int s;
    s = 0;
    for (k = 0; k < p; k++) {
        s = s + prog_npag(k);
    }
    return s;
}

// ------------------------------------------------------------ quadros
void mem_inicia(void)
{
    int f;
    int primeiro;
    int livres;

    primeiro = (fim_sistema() + 511) / 512;
    for (f = 0; f < MAX_QUADROS; f++) {
        qd_uso[f] = QD_SO;
        qd_dono[f] = -1;
        qd_pag[f] = 0;
        qd_chegada[f] = 0;
        qd_cont[f] = 0;
    }
    livres = 0;
    for (f = primeiro; f < QUADRO_PILHAS; f++) {
        qd_uso[f] = QD_LIVRE;
        livres = livres + 1;
    }
    for (f = QUADRO_ALTO; f < MAX_QUADROS; f++) {
        qd_uso[f] = QD_LIVRE;
        livres = livres + 1;
    }
    pool_max = livres;
    if (QUADROS_USUARIO < pool_max) pool_max = QUADROS_USUARIO;
    quadros_usados = 0;
#if DEBUG
    console_imprime("[MEM] 1o quadro livre=");
    console_imprime_int(primeiro);
    console_imprime(" pool=");
    console_imprime_int(pool_max);
    console_escreve('\n');
#endif
}

void zera_quadro(int f)
{
    int *p;
    int k;
    p = fisico(f * 512);
    for (k = 0; k < 256; k++) {
        p[k] = 0;
    }
}

int acha_livre(void)
{
    int f;
    for (f = 0; f < MAX_QUADROS; f++) {
        if (qd_uso[f] == QD_LIVRE) return f;
    }
    return -1;
}

void libera_quadro(int f)
{
    qd_uso[f] = QD_LIVRE;
    qd_dono[f] = -1;
    quadros_usados = quadros_usados - 1;
}

// ------------------------------------------------------------- reposicao
// Candidatos: SO PAGINAS DE CODIGO. Paginas de dados e tabelas de paginas
// ficam fixas na memoria: o Mancha nao guarda o endereco que causou uma falta
// de DADOS, entao uma pagina de dados tirada da memoria nao poderia ser
// trazida de volta (faltas.inc). Como o codigo e so de leitura (tipo 1), o
// conteudo continua integro no disco: descartar basta, nao ha escrita de volta.
int escolhe_vitima(void)
{
    int f;
    int v;
    v = -1;
    for (f = 0; f < MAX_QUADROS; f++) {
        if (qd_uso[f] == QD_CODIGO) {
            if (v < 0) {
                v = f;
            } else {
#if REPOSICAO == 2
                // LRU: menor contador; empate = o mais antigo
                if (qd_cont[f] < qd_cont[v]) {
                    v = f;
                } else if (qd_cont[f] == qd_cont[v] && qd_chegada[f] < qd_chegada[v]) {
                    v = f;
                }
#else
                // FIFO: o mais antigo em uso
                if (qd_chegada[f] < qd_chegada[v]) {
                    v = f;
                }
#endif
            }
        }
    }
    return v;
}

// tira a pagina de codigo que ocupa o quadro f: marca a entrada ausente na
// tabela do dono (NAO necessariamente o processo que causou a falta atual)
void descarta_pagina(int f)
{
    int dono;
    int *pt;
    dono = qd_dono[f];
    pt = fisico(tabela_processos[dono].pt);
    pt[qd_pag[f]] = 0;                       // tipo 0 = ausente
    substituicoes = substituicoes + 1;
#if DEBUG
    console_imprime("[MEM] subst quadro ");
    console_imprime_int(f);
    console_imprime(" (pid ");
    console_imprime_int(tabela_processos[dono].pid);
    console_imprime(" pag ");
    console_imprime_int(qd_pag[f]);
    console_imprime(")\n");
#endif
    libera_quadro(f);
}

// envelhecimento (LRU): a cada tique, cada quadro de codigo desloca o contador
// 1 bit a direita e soma 128 se a pagina foi usada desde a ultima verificacao
// (bit de acesso da entrada, ligado pela CPU; aqui ele e lido e zerado)
void mem_envelhece(void)
{
    int f;
    int *pt;
    int e;
    int c;
    for (f = 0; f < MAX_QUADROS; f++) {
        if (qd_uso[f] == QD_CODIGO) {
            pt = fisico(tabela_processos[qd_dono[f]].pt);
            e = pt[qd_pag[f]];
            c = qd_cont[f] / 2;
            if (e & PTE_ACESSO) {
                pt[qd_pag[f]] = e - PTE_ACESSO;
                c = c + 128;
            }
            qd_cont[f] = c;
        }
    }
}

// ------------------------------------------------------- alocar um quadro
// Devolve o numero do quadro (ja marcado como usado) ou -1.
int aloca_quadro(int uso, int dono, int pag)
{
    int f;
    f = -1;
    if (quadros_usados < pool_max) {
        f = acha_livre();
    }
#if CARGA_DEMANDA
    if (f < 0) {
        f = escolhe_vitima();
        if (f >= 0) {
            descarta_pagina(f);
        }
    }
#endif
    if (f < 0) return -1;
    qd_uso[f] = uso;
    qd_dono[f] = dono;
    qd_pag[f] = pag;
    quadros_usados = quadros_usados + 1;
    if (quadros_usados > quadros_pico) quadros_pico = quadros_usados;
    return f;
}

// le a pagina de codigo "pag" do programa do processo idx para um quadro
// novo e preenche a entrada da tabela. 0 = ok, -1 = sem quadro / erro de disco
int carrega_pagina(int idx, int pag)
{
    int f;
    int *pt;
    int s;
    int erro;

    f = aloca_quadro(QD_CODIGO, idx, pag);
    if (f < 0) return -1;
    s = prog_setor(tabela_processos[idx].prog) + pag;
    erro = disco_le(0, s / SETORES_TRILHA, s % SETORES_TRILHA, f * 512);
    leituras_disco = leituras_disco + 1;
    if (erro) {
        libera_quadro(f);
        return -1;
    }
    qd_chegada[f] = serie_carga;
    serie_carga = serie_carga + 1;
    qd_cont[f] = 128;            // acabou de ser usada
    pt = fisico(tabela_processos[idx].pt);
    pt[pag] = PTE_CODIGO + f;    // tipo 1 (so leitura), acesso 0
    return 0;
}

// devolve ao gerenciador TODOS os quadros do processo (tabela de paginas
// incluida: destruir a tabela e devolver o quadro dela)
void mem_libera_processo(int idx)
{
    int f;
    for (f = 0; f < MAX_QUADROS; f++) {
        if (qd_uso[f] != QD_LIVRE && qd_uso[f] != QD_SO) {
            if (qd_dono[f] == idx) {
                libera_quadro(f);
            }
        }
    }
    tabela_processos[idx].pt = 0;
}

// Monta o espaco de enderecos do processo idx (que ja tem .prog): tabela de
// paginas vazia, area de dados (zerada) e, sem carga por demanda, todo o codigo.
// 0 = ok; -1 = faltou memoria (nada fica alocado).
int mem_cria_espaco(int idx)
{
    int f;
    int k;
    int fd0;
    int *pt;
    int npag;

    npag = prog_npag(tabela_processos[idx].prog);
    tabela_processos[idx].npag = npag;
    tabela_processos[idx].pt = 0;

    f = aloca_quadro(QD_PT, idx, 0);
    if (f < 0) return -1;
    zera_quadro(f);                    // todas as entradas: tipo 0 (ausente)
    tabela_processos[idx].pt = f * 512;
    pt = fisico(f * 512);

    fd0 = -1;
    for (k = 0; k < N_PAG_DADOS; k++) {
        f = aloca_quadro(QD_DADO, idx, k);
        if (f < 0) {
            mem_libera_processo(idx);
            return -1;
        }
        zera_quadro(f);
        pt[ENT_DADOS + k] = PTE_DADOS + f;
        if (k == 0) fd0 = f;
    }

    // programa de teste de protecao: uma pagina de dados EXTRA, que e um
    // alias SO DE LEITURA (tipo 1) da primeira pagina de dados
    if (tabela_processos[idx].prog == PROG_PROTEGE) {
        pt[ENT_DADOS + N_PAG_DADOS] = PTE_CODIGO + fd0;
    }

#if !CARGA_DEMANDA
    for (k = 0; k < npag; k++) {
        if (carrega_pagina(idx, k) < 0) {
            mem_libera_processo(idx);
            return -1;
        }
    }
#endif
    return 0;
}
