# T3 — Documentação dos arquivos

## 0. Diretórios

```
mancha/
├── compilador_c/        (mcc)
├── simulador_completo/  (montador, simulador, mob2bin)
├── bios_mancha/         (src/bios.asm)
├── t2-processos/        (T2, intocado)
└── t3-paginacao/                  (T3, T2 com paginação)
    ├── Makefile, config.h, kernel.c, ...
```

## 1. Como as peças se encaixam
Há **dois tipos de código**, compilados separadamente:

1. **O sistema** (BIOS + `ponte.asm` + `kernel.asm` + `dados.asm`), montado num único `sistema.mob`. Roda em modo supervisor, sem paginação.
2. **Os programas de usuário** (`init`, `contador`, `protege`, `fora`, `codfora`, `grande`), cada um montado **sozinho** a partir do endereço 0, transformado em binário achatado e gravado em `disco.img`. O SO os lê do disco ao criar processos.

Fluxo de build: `.c` → (`mcc`) → `.asm` → (`montador`) → `.mob` → (`mob2bin`, via `mkbin.sh`) → `prog_X.bin` → `cat` → `disco.img`. Em paralelo, `mkprogs.sh` gera `progs.inc` (tamanho de cada programa em páginas), que o `kernel.c` inclui.

Fluxo de execução: BIOS inicia → `_kernel_inicio` (ponte) programa relógio/vetor → `inicializa_processos` (kernel) monta o pool de quadros e cria o `init` lendo o programa 0 do disco → `rete` entra no `init` em modo usuário paginado.

## 2. Arquivos do sistema

| arquivo | o que faz |
|---|---|
| `config.h` | Todos os parâmetros: `DEBUG`, `ESCALONADOR` (1 RR / 2 prioridade), `QUANTUM`, `RELOGIO_LIMITE` (20000 instruções por tique), relatório paginado, e os do T3: `CARGA_DEMANDA` (0 = Parte I, 1 = Parte II), `REPOSICAO` (1 FIFO, 2 LRU), `QUADROS_USUARIO` (limite de quadros) e `CENARIO` (o que o `init` executa). |
| `paginacao.h` | Constantes da MMU e da memória: página de 512 B, quadros 0–127 usáveis, formato das entradas (`PTE_CODIGO`, `PTE_DADOS`, `PTE_ACESSO`), 2 páginas de dados por processo, `SR_USUARIO_PAG` (0x4000: S=0, P=1), usos de quadro (`QD_*`) e os números dos programas (`PROG_*`). |
| `kernel.h` | Estados e motivos de bloqueio, números de chamadas de sistema (`SO_CRIA_PROC` agora recebe **número de programa**; novo `SO_PID`), índices do quadro de 16 palavras (`Q_PT` = s4), `struct processo_t` (PCB com `prog`, `pt`, `npag`; sem pilha própria), `struct metricas_t` (com `faltas` e `morte`) e protótipos das rotinas em assembly. |
| `kernel.c` | Núcleo: estado global, tabela de processos, `aloca_processo` (cria espaço de endereços + contexto inicial: `ip=0`, `sp=1024`, `sr=0x4000`, `s4=tabela`), bloqueio/desbloqueio, chamadas de sistema (`so_chamada`), tique do relógio (`so_trata_relogio`, que também envelhece páginas no LRU), `so_mata` (agora devolve os quadros) e `inicializa_processos`. Inclui os `.inc` (o `mcc` não tem `extern`). |
| `memoria.inc` | **Gerenciador de memória.** Tabela de quadros; `mem_inicia` (pool a partir do fim do kernel); `aloca_quadro` (usa vítima se faltar e `CARGA_DEMANDA=1`); `carrega_pagina` (lê 1 setor do disco para um quadro e preenche a entrada tipo 1); `mem_cria_espaco` (tabela vazia + 2 páginas de dados zeradas + código, se não for por demanda); `mem_libera_processo`; `escolhe_vitima` (FIFO ou LRU); `descarta_pagina` (marca a entrada do **dono** como ausente); `mem_envelhece` (LRU). Também define `prog_setor`. |
| `faltas.inc` | **Exceções 1–5.** `so_excecao` é a entrada; `trata_falta_codigo` decide se uma falta é de código legítima (carrega a página) ou erro; qualquer outro caso imprime um diagnóstico (`diagnostico`), registra a morte e chama `so_mata(0)` — só o processo culpado termina. O comentário do topo explica a limitação do Mancha (endereço de falta de dados desconhecido). |
| `escalonador.inc` | Do T2, sem mudanças: fila de prontos, `muda_estado` (ponto único de transição, mantém métricas e prioridade), políticas RR/prioridade, `so_escalona`, contexto ocioso, `so_retoma`. A troca de tabela de páginas é automática porque `s4` viaja no quadro de 16 palavras. |
| `metricas.inc` | Contabilidade em tiques e relatório final compacto. Novo no T3: linha de memória (política, pool, pico), linha `faltas/subst/disco/mortes` e coluna `f` por processo (e `X<n>` se morreu por exceção n). |
| `ponte.asm` | Cola assembly↔C. Rotinas do kernel (console, `para_sistema`, `so_tiques`), **novas**: `disco_le`/`disco_escreve` (convertem argumentos do mcc para r0–r3 da BIOS e devolvem o erro) e `fim_sistema`. Trampolins: `so_syscall_trampolim`, `escalonador_trampolim` (relógio), **`excecao_1..5` → `excecao_comum`** (chamam `so_excecao(num, quadro)`), `so_console_trampolim`. `_kernel_inicio` programa relógio e máscara, instala os handlers das entradas 1–5 do vetor (endereços 8, 16, 24, 32, 40), instala 6 syscalls, chama `inicializa_processos` e faz o primeiro `rete`. |
| `dados.asm` | Só o rótulo `fim_sistema_rotulo`. Montado **por último** para marcar o fim de BIOS+ponte+kernel; o kernel arredonda para quadros e inicia o pool ali. |

## 3. Arquivos dos programas de usuário

| arquivo | o que faz |
|---|---|
| `crt0.asm` | Primeiro arquivo de todo programa (fica no endereço virtual 0). Chama `programa()`; se ela retornar, faz `SO_MATA_PROC` de si mesmo. |
| `libso.asm` | Chamadas de sistema em modo usuário (`trap 7`): `so_le`, `so_escreve`, `so_cria_proc`, `so_mata_proc`, `so_espera_proc`, `so_pid`; `salta_longe` (teste: `jmp 0x4000`, página inexistente); marcador final `0x7E57`, usado pelo Makefile para medir o tamanho do programa. |
| `libso.h` | Protótipos para os programas em C. Avisa: sem globais nem strings. |
| `util.c` | `imp_char`, `imp_int`, `trabalha(n)` (consome CPU). Entra no fim de cada programa. |
| `p_init.c` | Processo init: executa o `CENARIO` escolhido (1: três `contador`; 2: testes de proteção; 3: um `grande`; 4: três `grande` + `contador`). Quando termina, o sistema encerra e imprime o relatório. |
| `p_contador.c` | Mesmo binário em vários processos: cada um incrementa um contador na **sua** página de dados (endereço virtual 0) e imprime `[pid:contagem]` 6 vezes. Prova o isolamento. |
| `p_protege.c` | Lê e depois escreve numa página **só de leitura** (alias criado pelo kernel em `mem_cria_espaco`, endereço virtual 1024) → int 1. |
| `p_fora.c` | Lê a página de dados 5 (não mapeada, endereço 2560) → int 5. |
| `p_codfora.c` | Chama `salta_longe()` → falta de busca de instrução em página inexistente → int 5. |
| `p_grande.c`, `g_a.c`…`g_d.c` | Programa de 6 páginas de código (`main` na pág. 0, `ga`…`gd` nas págs. 1–4, `util`+`libso` na 5). Três fases com conjuntos de trabalho diferentes, para diferenciar FIFO de LRU. |
| `align1.asm`…`align5.asm` | Apenas `.org 512`, `.org 1024`, … : empurram cada módulo para o início de uma página. |

## 4. Arquivos de build e documentos

| arquivo | o que faz |
|---|---|
| `Makefile` | Compila e monta cada programa isolado, gera os `.bin`, `progs.inc`, `disco.img`, `kernel.asm` e `sistema.mob`; `make run` roda o simulador com `-D disco.img`. |
| `mkbin.sh` | Chama `mob2bin` e corta o binário no menor número de páginas que contém o programa; grava a contagem em `prog_X.bin.npag`. |
| `mkprogs.sh` | Gera `progs.inc` (função C `prog_npag(p)`) a partir dos `.npag`. |
| `TUTORIAL.md` | Como compilar, rodar cada cenário e ler o relatório. |
| `RELATORIO.md` | Relatório do trabalho, com tabelas para preencher. |

## 5. Como cada requisito do enunciado foi atendido

**Parte I (carga completa e isolamento)**
- *Binários isolados, sem endereço de carga fixo*: cada programa é montado a partir do 0; o mesmo `.bin` serve a qualquer processo.
- *Convenção no disco*: binários em sequência; `prog_npag(p)` (gerado) e `prog_setor(p)` (soma dos anteriores); setor linear s = face 0, trilha s/18, setor s%18.
- *`SO_CRIA_PROC`*: `aloca_processo` → `mem_cria_espaco` → tabela vazia (1 quadro), páginas de dados, todo o código via `disco_le`, entradas tipo 1 (código) e tipo 3 (dados, a partir da 128), `sr=0x4000`, `s4=pt`. Se faltar memória, nada fica alocado e a chamada devolve −1.
- *Gerenciador de quadros*: vetor `qd_*` (descontados SO, pilhas e BIOS).
- *`SO_MATA_PROC`*: `mem_libera_processo` devolve **todos** os quadros, inclusive o da tabela.
- *Handler da int 5* (e 1–4): vetor sobrescrito em `_kernel_inicio`; processo terminado com diagnóstico usando o `ip` salvo.
- *Proteção*: cenário 2. *Mesmo binário, vários processos*: cenário 1.

**Parte II (demanda, só código)**: `CARGA_DEMANDA=1` deixa as entradas de código com tipo 0; a primeira busca (`ip=0`) falta; `trata_falta_codigo` verifica entrada ausente e `pag < npag`, lê o setor e retoma no mesmo `ip`.

**Parte III**: FIFO e LRU por envelhecimento (`mem_envelhece`, a cada tique, lendo e zerando o bit de acesso); descarte de código sem escrita; entrada do **dono** marcada ausente; faltas por processo (`met[pid].faltas`); limite `QUADROS_USUARIO`; métricas no relatório.

## 6. Limitações conhecidas (úteis para a apresentação)
1. Quadros só até 127 (16 bits em `s4` e no DMA do disco).
2. Dados e tabelas de páginas nunca saem da memória (endereço de falta de dados é desconhecido) — logo, nunca há escrita de volta no disco.
3. Falta de dados com instrução no fim da página pode ser confundida com falta de código.
4. Programas de usuário sem globais/strings.
5. Disco síncrono: cada falta para a máquina inteira por 20 passos.
6. O LRU tem resolução de 1 tique (páginas usadas no mesmo tique empatam; desempata o mais antigo).
