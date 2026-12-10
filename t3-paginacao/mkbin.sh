#!/bin/sh
# mkbin.sh MOB2BIN prog.mob prog.bin
# Converte o .mob num binario achatado cujo tamanho e o MENOR numero inteiro de
# paginas (512 bytes) que contem o programa (ate o ultimo byte != 0, que e o
# marcador de libso.asm). Escreve o numero de paginas em prog.bin.npag.
set -e
M2B="$1"; MOB="$2"; BIN="$3"
"$M2B" "$MOB" 16384 "$BIN.full"
ULTIMO=$(od -An -v -tu1 -w1 "$BIN.full" | awk '$1!=0{n=NR} END{print n+0}')
NPAG=$(( (ULTIMO + 511) / 512 ))
head -c $((NPAG * 512)) "$BIN.full" > "$BIN"
echo "$NPAG" > "$BIN.npag"
rm -f "$BIN.full"
echo "$MOB: $ULTIMO bytes = $NPAG pagina(s) de codigo"
