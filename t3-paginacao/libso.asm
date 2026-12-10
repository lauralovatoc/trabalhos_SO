; libso.asm -- chamadas de sistema para programas de usuario (modo usuario,
; trap 7). Montado no FIM de cada programa (cada programa e um modulo isolado:
; as funcoes que ele chama tem que estar no mesmo modulo).
; Convencao do mcc: 1o argumento em (sp+2) logo na entrada.

        .equ    destino_longe = 0x4000   ; pagina 32 de codigo: nunca mapeada

_f_so_le:
        ld      r0, 0
        trap    7
        ret

_f_so_escreve:
        ld      r1, (sp+2)
        ld      r0, 1
        trap    7
        ret

_f_so_cria_proc:                         ; arg = numero do programa
        ld      r1, (sp+2)
        ld      r0, 2
        trap    7
        ret

_f_so_mata_proc:
        ld      r1, (sp+2)
        ld      r0, 3
        trap    7
        ret

_f_so_espera_proc:
        ld      r1, (sp+2)
        ld      r0, 4
        trap    7
        ret

_f_so_pid:
        ld      r0, 5
        trap    7
        ret

; teste: salta para uma pagina de codigo inexistente (busca de instrucao falha)
_f_salta_longe:
        jmp     destino_longe

; marcador de fim do programa (palavra != 0: o Makefile mede o tamanho)
fim_programa:
        .dw     0x7E57
