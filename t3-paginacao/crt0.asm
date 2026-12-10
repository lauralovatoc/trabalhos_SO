; crt0.asm -- primeiro arquivo de TODO programa de usuario: fica no endereco
; virtual 0 (onde o SO poe ip). Chama programa() e, se ela retornar, pede
; SO_MATA_PROC de si mesmo.
_inicio:
        call    _f_programa
        ld      r0, 3                   ; SO_MATA_PROC
        ld      r1, 0                   ; pid 0 = eu mesmo
        trap    7
_inicio_laco:
        jmp     _inicio_laco
