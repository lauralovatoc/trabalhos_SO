; ===== código gerado por mcc =====
.text
_f_programa:
	push bp
	ld bp, sp
	sub sp, 4
	ld r0, 1024
	st r0, (bp+-2)
	ld r0, (bp+-2)
	ld r1, r0
	ld r0, (r1)
	st r0, (bp+-4)
	ld r0, 82
	push r0
	call _f_imp_char
	add sp, 2
	ld r0, (bp+-2)
	ld r1, r0
	push r1
	ld r0, 1
	pop r1
	st r0, (r1)
	ld r0, 88
	push r0
	call _f_imp_char
	add sp, 2
	ld sp, bp
	pop bp
	ret

.data

; ----- literais de string -----
