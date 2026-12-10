# T3 — como compilar e rodar

Pasta: `mancha/t3-paginacao/`.

```
make clean; make        # gera sistema.mob e disco.img; mostra quantas páginas cada programa ocupa
make run                # simulador -D disco.img sistema.mob
```
Se o seu simulador usar outra sintaxe para montar o disco, o importante é: `sistema.mob` como programa e `disco.img` na unidade 0.
No fim do `make` aparecem linhas como `prog_grande.mob: 2890 bytes = 6 pagina(s)`. Se algum programa passar de 512 B por módulo na página alinhada, o montador acusa erro em `.org` (módulo `grande`): veja "Problemas".

## Cenários (config.h → `CENARIO`)
| CENARIO | o que roda | o que esperar |
|---|---|---|
| 1 | 3 processos do **mesmo binário** `contador` | `[2:1][3:1][4:1][2:2]...` cada um conta 1..6 sozinho (dados isolados) |
| 2 | `protege`, `fora`, `codfora`, depois `contador` | 3 mensagens `[SO] pid N terminado: ...` (int 1, int 5, int 5) e o sistema segue vivo; sem `X` na saída |
| 3 | um `grande` (6 págs. de código) | com `CARGA_DEMANDA 1`: faltas no relatório |
| 4 | 3 × `grande` + `contador` | pressão de memória (Parte III) |

Troque o define e rode `make clean; make run` (o `clean` é necessário porque os programas dependem do config).

## Parâmetros da Parte II/III
- `CARGA_DEMANDA 0` = Parte I (carga completa). `1` = Parte II (código por demanda).
- `REPOSICAO 1` FIFO, `2` LRU. `QUADROS_USUARIO N` limita os quadros (tabelas + dados + código).
- Cada processo fixa 3 quadros (1 tabela + 2 dados). O restante é código substituível.
- Para medir: `DEBUG 0` (sem mensagens `[MEM]`), `PAGINA_LINHAS` como preferir.

## Relatório final (linhas novas)
```
demanda LRU pool=9 pico=9        <- política, quadros disponíveis, máximo usado
faltas=14 subst=11 disco=14 mortes=0
pid ... falt                      <- "f14" = faltas do processo; "X5" = morto pela int 5
```
`disco` conta setores lidos (inclui a carga completa da Parte I). `mortes` = processos terminados por exceção.

## Problemas
- `.org` com erro no `grande`: a função de uma página passou de 512 B; reduza o código em `p_grande.c`/`g_*.c`.
- Programa de usuário **não pode usar variáveis globais nem strings** (ficam na área de código, só de leitura e invisível a acessos de dados).
- `sem memoria para o init`: o código do kernel cresceu demais; veja `[MEM] 1o quadro livre=` (deve ser < 112).
