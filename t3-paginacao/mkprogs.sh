#!/bin/sh
# mkprogs.sh prog0.bin prog1.bin ... > progs.inc   (gera prog_npag em C)
echo "// progs.inc -- GERADO pelo Makefile (mkprogs.sh): paginas de codigo de cada programa"
echo "int prog_npag(int p)"
echo "{"
i=0
for b in "$@"; do
    echo "    if (p == $i) return $(cat $b.npag);"
    i=$((i + 1))
done
echo "    return 0;"
echo "}"
