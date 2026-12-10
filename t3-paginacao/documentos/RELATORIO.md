# T3 — Paginação e processos de usuário

## 1. Visão geral
Cada processo tem um espaço virtual próprio começando em 0, mapeado por uma tabela de páginas (256 entradas × 2 bytes = 1 quadro). O mesmo binário de programa serve a qualquer processo; o isolamento vem da tabela. Acessos fora das páginas atribuídas geram a interrupção 5 e escrita em página só de leitura gera a 1; o SO termina **só** o processo culpado.

## 2. Decisões de projeto
- **Memória física usável: quadros 0–127 (< 64 KB).** `s4` (pt) tem 16 bits e o DMA do disco só tem 16 bits de endereço (`dispositivos.c`). O pool começa no primeiro quadro após o kernel (`fim_sistema_rotulo` em `dados.asm`, montado por último) e vai até o quadro 111; os quadros 112–119 (pilhas) ficam fora; 120–127 voltam ao pool.
- **Binários no disco:** gravados em sequência (`disco.img`), cada um arredondado a páginas de 512 B; `progs.inc` (gerado) dá `prog_npag(p)`; o setor linear s é face 0, trilha s/18, setor s%18. `SO_CRIA_PROC` recebe o **número do programa**.
- **Espaço do processo:** código nas entradas 0..N−1 (tipo 1); dados nas entradas 128 e 129 (tipo 3, 1 KB, zerados); `sp` inicial = 1024 (topo); `ip` = 0; `sr` = 0x4000 (S=0, P=1); `s4` = endereço da tabela. Como `s4` já faz parte do quadro de 16 palavras, o escalonador do T2 não mudou.
- **Programas de usuário** são módulos isolados: `crt0.asm` (chama `programa()`), o C, `util.c` e `libso.asm` (chamadas de sistema). Não usam globais nem strings.
- **Gerenciador de quadros:** tabela por quadro (`qd_uso`, `qd_dono`, `qd_pag`, `qd_chegada`, `qd_cont`). `SO_MATA_PROC` devolve todos os quadros e destrói a tabela.
- **Faltas (`faltas.inc`):** numa falta de busca, `ip` salvo = endereço que faltou. Numa falta de dados o endereço se perde. Distinção: se a entrada de código do `ip` salvo está presente, foi dado ⇒ erro. Limitação residual: falta de dados cuja instrução é a última de uma página (documentada no código).
- **Reposição só de páginas de código** (tipo 1, íntegras no disco ⇒ descarte sem escrita). Dados e tabelas ficam fixos: uma página de dados removida não poderia ser trazida de volta (endereço da falta desconhecido). Por isso o caminho "tipo 3 ⇒ escrever no disco" do enunciado nunca é exercitado (`escritas_disco = 0`).
- **LRU por envelhecimento:** a cada tique, `cont = cont/2 + (acessada ? 128 : 0)`, lendo e zerando o bit de acesso da entrada do dono. FIFO: menor `qd_chegada`.
- **Disco síncrono:** a leitura de uma página bloqueia a máquina (como a BIOS).

## 3. Verificação da proteção e do isolamento (Parte I, `CARGA_DEMANDA 0`)
| teste | esperado | observado |
|---|---|---|
| escrita em página RO (`protege`, pid 2) | int 1, só ele morre | `X1`, retorno 1 tique, sistema continua |
| acesso a dado além das páginas (`fora`, pid 3) | int 5, só ele morre | `X5`, retorno 2 tiques |
| salto para código inexistente (`codfora`, pid 4) | int 5, só ele morre | `X5`, retorno 1 tique |
| processo seguinte (`contador`, pid 5) | roda normalmente | terminou (retorno 16) — o sistema não travou |
| mesmo binário ×3 (cenário 1) | 3 processos independentes | pids 2, 3 e 4 executaram o mesmo `contador`, 6 vezes cada, `mortes=0` |

Cenário 1: `criados=4 preempc=16 total=55 pool=75 pico=20 disco=8` — carga completa lê 2 páginas do `init` e 2 de cada `contador` (8 leituras), e o pico de 20 quadros = 4 processos × 3 quadros fixos + 8 de código.
Cenário 2: `criados=5 mortes=3 total=23 pico=10 disco=10`, com os três `X` esperados e nenhum outro processo afetado.

## 4. Experimentos (Partes II e III) — cenário 3 (init + 1 `grande`)
O `grande` tem 6 páginas de código e o `init` 2. Cada processo fixa 3 quadros (tabela + 2 de dados): 6 quadros fixos, então o limite N deixa N−6 quadros para código. `DEBUG 0`, RR, q=3, relógio de 20000 instruções.

Parte II (sem limite): 8 faltas (2 do init + 6 do grande, uma por página), `subst=0`, `disco=8`.

| QUADROS_USUARIO | FIFO faltas | FIFO subst | FIFO total (tiques) | LRU faltas | LRU subst | LRU total (tiques) |
|---|---|---|---|---|---|---|
| 200 (sem limite) | 8 | 0 | 99 | 8 | 0 | 133 |
| 14 | 8 | 0 | 99 | 8 | 0 | 133 |
| 12 | 10 | 2 | 99 | 10 | 2 | 133 |
| 11 | 101 | 94 | 133 | 55 | 48 | 155 |
| 10 | 110 | 104 | 137 | 103 | 97 | 179 |
| 9 | 295 | 290 | 205 | 236 | 231 | 243 |
| 8 | 441 | 437 | 258 | 297 | 293 | 271 |
| 7 | 601 | 598 | 315 | 603 | 600 | 416 |

**Limite 6 (medido): o sistema não conclui.** FIFO e LRU deram o mesmo resultado: `faltas=2 subst=2 mortes=1`, `init` morto por `X5` aos 2 tiques e o `grande` (p2) criado mas nunca executado (`vivo`). Sequência: o `init` carrega suas 2 páginas de código; ao criar o `grande`, os 3 quadros fixos dele só cabem descartando as 2 páginas do `init` (`subst=2`, página de **outro** processo); quando o `init` volta da chamada de sistema não há nenhum quadro de código para refazer a busca, a falta é ilegítima e ele é terminado.
**Limite mínimo que conclui: 7** (6 fixos + 1 quadro de código): os dois processos terminam, mas com ≈600 faltas. **Limite prático: 12** (fixos + 6 de código), só 2 faltas além do mínimo de 8.

## 5. Experimentos — cenário 4 (init + 3 `grande` + `contador`, concorrentes)
Fixos = 15 quadros (5 processos × 3). `DEBUG 0`, RR, q=3. Código sem limite: 22 faltas (2 + 6 + 6 + 6 + 2).

| QUADROS_USUARIO | FIFO faltas | FIFO subst | FIFO total | FIFO preempc | LRU faltas | LRU subst | LRU total | LRU preempc |
|---|---|---|---|---|---|---|---|---|
| 200 | 22 | 0 | 317 | 103 | 22 | 0 | 464 | 152 |
| 30 | 65 | 43 | 334 | 110 | 49 | 27 | 474 | 155 |
| 24 | 427 | 410 | 476 | 157 | 501 | 480 | 716 | 236 |
| 20 | 959 | 942 | 679 | 224 | 1686 | 1670 | 1338 | 442 |
| 18 | 999 | 981 | 691 | 228 | 1766 | 1752 | 1350 | 447 |
| 17 | 1019 | 1001 | 696 | 228 | 1830 | 1816 | 1367 | 452 |
| 16 | 1309 | 1295 | 801 | 264 | 2124 | 2112 | 1497 | 496 |

Todos os limites medidos (até 16 = 15 fixos + 1 de código) concluíram com os 5 processos criados e `mortes=0`. O limite 15 não foi medido; pelo caso do cenário 3 (limite 6), o esperado é que o `init` morra por falta de quadro de código. **Limite mínimo medido que conclui: 16**.

## 6. Análise
**Cenário 3 (um processo pesado)**
- **Sem pressão (≥ 14):** cada página é carregada uma vez (8 faltas) e FIFO = LRU, pois nunca há vítima.
- **Quebra entre 12 e 11:** o `grande` usa no pico 6 páginas (a fase 3 chama `main`, `ga`…`gd` e `util`). Com 6 quadros de código (limite 12) o conjunto de trabalho cabe e só as 2 páginas do `init` (já ocioso) são trocadas. Com 5 (limite 11) a fase 3 varre 6 páginas ciclicamente com 5 quadros e as faltas saltam de 10 para 55–101. O limite crítico é o tamanho do conjunto de trabalho.
- **FIFO × LRU em faltas:** o LRU faz menos faltas nos limites 11 a 8 (55 × 101, 103 × 110, 236 × 295, 297 × 441; 33% a menos em 8). Em 7 empatam (≈600): com 1 quadro de código qualquer política erra a cada troca de página.

**Cenário 4 (vários processos concorrentes) — o resultado se inverte**
- **A pressão começa entre 30 e 24.** Três `grande` têm 3 × 6 = 18 páginas de código ativas; com limite 30 há 15 quadros para código e as faltas sobem de 22 para 49–65; com 24 (9 quadros) caem na região de thrashing (427–501 faltas).
- **Aqui o FIFO faz menos faltas que o LRU nos limites ≤ 24** (427 × 501, 959 × 1686, 999 × 1766, 1019 × 1830, 1309 × 2124); só em 30 o LRU ganha (49 × 65). A causa provável é a combinação do escalonador com o envelhecimento: com round-robin (quantum de 3 tiques) cada processo fica 2 quantos (≥ 6 tiques) sem executar; o contador de 8 bits de suas páginas é dividido por 2 a cada tique e chega perto de zero, então o LRU escolhe justamente as páginas do processo que vai executar a seguir. O acesso cíclico entre processos é o pior caso conhecido do LRU, e a resolução de 1 bit por tique (empate resolvido pelo mais antigo) não ajuda. O FIFO, sem essa "memória", sofre menos nesse padrão.
- **Custo por falta e tempo total:** FIFO: de 317 a 801 tiques para 1287 faltas a mais ≈ 0,38 tique por falta (mesma ordem de 0,36 do cenário 3). O LRU soma o custo do envelhecimento: sem nenhuma substituição (limite 200) leva 464 contra 317 tiques (+46%, maior que os +34% do cenário 3 porque há 37 quadros de código residentes para percorrer). Mesmo descontando esse custo, o LRU só empata/ganha em 30 (≈324 × 334 tiques) e perde de 24 para baixo (≈490 × 476 e muito mais depois). O desconto é uma estimativa linear e superestima o custo quando há poucos quadros de código.
- **Preempções:** crescem com as faltas (103 → 264 no FIFO, 152 → 496 no LRU), porque cada falta consome tempo de CPU e faz o processo gastar o quantum com menos trabalho útil.

**Conclusões:** (1) o limite mínimo é "quadros fixos + 1", mas a execução só é razoável com quadros de código ≥ conjunto de trabalho (12 no cenário 3; entre 24 e 30 no cenário 4); (2) abaixo disso o tempo cresce rápido (cenário 4: 317 → 801 tiques no FIFO, 464 → 1497 no LRU); (3) o LRU só supera o FIFO em faltas quando o padrão de acesso é de um processo com localidade por fase (cenário 3); com vários processos em round-robin e quantum longo em relação à resolução do envelhecimento, o FIFO foi melhor; (4) o envelhecimento tem custo fixo por tique, que deve entrar na conta da comparação.

## 7. Observações e limitações encontradas nos testes
- **Contagem de chamadas de sistema nos limites mais baixos.** No cenário 4 o esperado é `sys=72` (4 criações + 4 esperas + 1 `\n` + 1 saída do `init`; 9 impressões + saída em cada `grande`; `so_pid` + 30 impressões + saída no `contador`). Apareceu 72 em quase todas as execuções, mas `sys=69` (LRU 18) e `sys=60` (FIFO 16 e LRU 16). Todos os processos terminaram sem exceção, então algumas instruções foram executadas de forma incorreta sem derrubar o processo. Hipótese (não confirmada): o Mancha, numa falta de busca do **operando imediato**, salva o `ip` já avançado para a segunda palavra da instrução; ao retomar nesse `ip` essa palavra é decodificada como instrução. Isso só ocorre se uma instrução de 2 palavras cruzar a fronteira entre páginas e a página seguinte tiver sido descartada, o que é frequente só com 1 a 3 quadros de código. O `grande` não é afetado (cada módulo cabe numa página, com `.org`), mas `init` e `contador` (2 páginas, `util` cruzando a fronteira) podem ser. Correção proposta: montar todos os programas como `crt0 + programa | .org 512 | util + libso`, para que nenhuma instrução cruze páginas. Não foi aplicada, para que o código entregue seja o mesmo que gerou as medições; as conclusões acima não dependem dela (as faltas dos `grande` somam como esperado), mas as medições com 1–3 quadros de código devem ser lidas com essa ressalva.
- O teste de limite 7 do cenário 3 em LRU foi o de número 19 do arquivo anterior (rótulo "FIFO 7" era erro de digitação).
- Consistência verificada: tempo P+B+E = retorno em todos os processos; faltas por processo somam o total; `disco` = `faltas` na carga por demanda.
