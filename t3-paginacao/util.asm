; ===== código gerado por mcc =====
.text
_f_imp_char:
	push bp
	ld bp, sp
	ld r0, (bp+4)
	push r0
	call _f_so_escreve
	add sp, 2
	ld sp, bp
	pop bp
	ret
_f_imp_int:
	push bp
	ld bp, sp
	sub sp, 14
	ld r0, 0
	st r0, (bp+-14)
	ld r0, (bp+4)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L65470340_11
	ld r0, 0
	jmp _L65470340_12
_L65470340_11:
	ld r0, 1
_L65470340_12:
	cmp r0, 0
	jmpc eq, _L65470340_13
	ld r0, 48
	push r0
	call _f_so_escreve
	add sp, 2
	ld sp, bp
	pop bp
	ret
_L65470340_13:
_L65470340_14:
	ld r0, (bp+4)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc gt, _L65470340_16
	ld r0, 0
	jmp _L65470340_17
_L65470340_16:
	ld r0, 1
_L65470340_17:
	cmp r0, 0
	jmpc eq, _L65470340_15
	ld r0, bp
	add r0, -12
	push r0
	ld r0, (bp+-14)
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, (bp+4)
	push r0
	ld r0, 10
	ld r1, r0
	pop r0
	ld r2, r0
	div r0, r1
	mul r0, r1
	sub r2, r0
	ld r0, r2
	pop r1
	st r0, (r1)
	ld r0, (bp+-14)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-14)
	ld r0, (bp+4)
	push r0
	ld r0, 10
	ld r1, r0
	pop r0
	div r0, r1
	st r0, (bp+4)
	jmp _L65470340_14
_L65470340_15:
_L65470340_18:
	ld r0, (bp+-14)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc gt, _L65470340_20
	ld r0, 0
	jmp _L65470340_21
_L65470340_20:
	ld r0, 1
_L65470340_21:
	cmp r0, 0
	jmpc eq, _L65470340_19
	ld r0, (bp+-14)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	sub r0, r1
	st r0, (bp+-14)
	ld r0, 48
	push r0
	ld r0, bp
	add r0, -12
	push r0
	ld r0, (bp+-14)
	mul r0, 2
	pop r1
	add r1, r0
	ld r0, (r1)
	ld r1, r0
	pop r0
	add r0, r1
	push r0
	call _f_so_escreve
	add sp, 2
	jmp _L65470340_18
_L65470340_19:
	ld sp, bp
	pop bp
	ret
_f_trabalha:
	push bp
	ld bp, sp
	sub sp, 4
	ld r0, 0
	st r0, (bp+-4)
	ld r0, 0
	st r0, (bp+-2)
_L65470340_27:
	ld r0, (bp+-2)
	push r0
	ld r0, (bp+4)
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L65470340_30
	ld r0, 0
	jmp _L65470340_31
_L65470340_30:
	ld r0, 1
_L65470340_31:
	cmp r0, 0
	jmpc eq, _L65470340_29
	ld r0, (bp+-4)
	push r0
	ld r0, (bp+-2)
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-4)
_L65470340_28:
	ld r0, (bp+-2)
	push r0
	add r0, 1
	st r0, (bp+-2)
	pop r0
	jmp _L65470340_27
_L65470340_29:
	ld sp, bp
	pop bp
	ret

.data

; ----- literais de string -----
