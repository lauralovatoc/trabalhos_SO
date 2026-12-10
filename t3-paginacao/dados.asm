; dados.asm -- montado POR ULTIMO (depois de kernel.asm). O montador junta os
; .asm de uma chamada num modulo so, com contador de endereco unico: este
; rotulo marca o fim de BIOS+ponte+kernel. O kernel arredonda para cima, em
; quadros, e comeca o pool de quadros dos processos dali (memoria.inc).
fim_sistema_rotulo:
        .dw     0
