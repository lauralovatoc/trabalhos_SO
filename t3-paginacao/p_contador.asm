; ===== código gerado por mcc =====
.text
_f_programa:
	push bp
	ld bp, sp
	sub sp, 6
	ld r0, 0
	st r0, (bp+-2)
	call _f_so_pid
	st r0, (bp+-4)
	ld r0, 0
	st r0, (bp+-6)
_L654c0340_5:
	ld r0, (bp+-6)
	push r0
	ld r0, 6
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L654c0340_8
	ld r0, 0
	jmp _L654c0340_9
_L654c0340_8:
	ld r0, 1
_L654c0340_9:
	cmp r0, 0
	jmpc eq, _L654c0340_7
	ld r0, (bp+-2)
	ld r1, r0
	push r1
	ld r0, (bp+-2)
	ld r1, r0
	ld r0, (r1)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	pop r1
	st r0, (r1)
	ld r0, 91
	push r0
	call _f_imp_char
	add sp, 2
	ld r0, (bp+-4)
	push r0
	call _f_imp_int
	add sp, 2
	ld r0, 58
	push r0
	call _f_imp_char
	add sp, 2
	ld r0, (bp+-2)
	ld r1, r0
	ld r0, (r1)
	push r0
	call _f_imp_int
	add sp, 2
	ld r0, 93
	push r0
	call _f_imp_char
	add sp, 2
	ld r0, 1500
	push r0
	call _f_trabalha
	add sp, 2
_L654c0340_6:
	ld r0, (bp+-6)
	push r0
	add r0, 1
	st r0, (bp+-6)
	pop r0
	jmp _L654c0340_5
_L654c0340_7:
	ld sp, bp
	pop bp
	ret

.data

; ----- literais de string -----
