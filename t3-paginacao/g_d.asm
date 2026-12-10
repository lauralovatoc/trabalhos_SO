; ===== código gerado por mcc =====
.text
_f_gd:
	push bp
	ld bp, sp
	ld r0, 500
	push r0
	call _f_trabalha
	add sp, 2
	ld sp, bp
	pop bp
	ret

.data

; ----- literais de string -----
