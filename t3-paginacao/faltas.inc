// faltas.inc -- excecoes de memoria (interrupcoes 1 a 5) e falta de pagina.
//
// NAO e compilado sozinho: incluido por kernel.c, depois de so_mata().
//
// O Mancha empilha o quadro de 16 palavras do processo interrompido e entra
// aqui (via ponte.asm, excecao_N -> so_excecao). Limitacao do hardware: nao ha
// registrador com o endereco que causou a falta.
//   - falta de BUSCA DE INSTRUCAO: o ip salvo (quadro[Q_IP]) e exatamente o
//     endereco que faltou (a falha ocorre antes de ip avancar);
//   - falta de DADOS: a instrucao ja foi toda lida, entao o ip salvo aponta
//     para a SEGUINTE e o endereco do operando se perdeu. Nao da para repetir
//     o acesso -> toda falta de dados e erro do processo.
//
// Como distinguir as duas, se o hardware nao diz? Numa falta de dados o ip
// salvo cai numa pagina de codigo que JA ESTA presente (a instrucao acabou de
// ser lida de la). Numa falta de codigo a entrada do ip esta ausente (tipo 0).
// Limitacao residual: se a instrucao que falhou nos dados e a ultima da
// pagina, o ip seguinte e o inicio da pagina proxima, possivelmente ausente --
// o SO a trata como falta de codigo (carrega a pagina e segue); o acesso ilegal
// nao e detectado nesse caso raro.

// 1 = falta de codigo atendida (pagina carregada); 0 = nao atendida (erro)
int trata_falta_codigo(int idx, int ip){
    int pag;
    int *pt;
    int e;
    int pid;

#if CARGA_DEMANDA
    pag = (ip >> 9) & 127;
    pt = fisico(tabela_processos[idx].pt);
    e = pt[pag];
    if (((e >> 13) & 7) != 0) return 0;          // codigo presente: foi falta de DADOS
    if (pag >= tabela_processos[idx].npag) return 0;   // pagina alem do programa
    if (carrega_pagina(idx, pag) < 0) return 0;   // sem quadro (ou erro de disco)
    pid = tabela_processos[idx].pid;
    met[pid].faltas = met[pid].faltas + 1;
    faltas_total = faltas_total + 1;
    return 1;
#else
    return 0;
#endif
}

void diagnostico(int num, int ip) {
    console_imprime("[SO] pid ");
    console_imprime_int(tabela_processos[processo_atual].pid);
    console_imprime(" terminado: ");
    if (num == 1) {
        console_imprime("escrita em pagina somente leitura (int 1)");
    } else if (num == 5) {
        console_imprime("pagina ausente/acesso invalido (int 5)");
    } else if (num == 2) {
        console_imprime("instrucao privilegiada (int 2)");
    } else if (num == 3) {
        console_imprime("divisao por zero (int 3)");
    } else {
        console_imprime("instrucao ilegal (int 4)");
    }
    console_imprime(", ip=");
    console_imprime_int(ip);
    console_escreve('\n');
}

// Entrada das interrupcoes 1..5 (ponte.asm). "quadro" = quadro de 16 palavras
// do contexto interrompido, no endereco fixo.
void so_excecao(int num, int *quadro) {
    int ip;
    int pid;

    cont_int[num] = cont_int[num] + 1;

    if (processo_atual < 0) {
        // nao ha processo: a excecao veio do contexto ocioso ou do proprio kernel
        console_imprime("[SO] excecao ");
        console_imprime_int(num);
        console_imprime(" fora de processo: sistema parado\n");
        encerra_sistema("erro interno");
        return;
    }

    so_salva_quadro(quadro);
    ip = quadro[Q_IP];

    if (num == 5) {
        if (trata_falta_codigo(processo_atual, ip)) {
            so_retoma(quadro);       // mesmo processo, mesmo ip: refaz a busca
            return;
        }
    }

    // erro do processo: termina SO ELE (o sistema continua)
    pid = tabela_processos[processo_atual].pid;
#if DEBUG
    diagnostico(num, ip);
#endif
    mortes_excecao = mortes_excecao + 1;
    if (pid > 0 && pid < MAX_PIDS) {
        met[pid].morte = num;
    }
    so_mata(0);
    so_retoma(quadro);
}
