; ===== código gerado por mcc =====
.text
_f_programa:
	push bp
	ld bp, sp
	ld r0, 67
	push r0
	call _f_imp_char
	add sp, 2
	call _f_salta_longe
	ld r0, 88
	push r0
	call _f_imp_char
	add sp, 2
	ld sp, bp
	pop bp
	ret

.data

; ----- literais de string -----
