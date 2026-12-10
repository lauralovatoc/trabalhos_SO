; ===== código gerado por mcc =====
.text
_f_programa:
	push bp
	ld bp, sp
	sub sp, 6
	ld r0, 5
	push r0
	call _f_so_cria_proc
	add sp, 2
	st r0, (bp+-2)
	ld r0, 5
	push r0
	call _f_so_cria_proc
	add sp, 2
	st r0, (bp+-4)
	ld r0, 5
	push r0
	call _f_so_cria_proc
	add sp, 2
	st r0, (bp+-6)
	ld r0, 1
	push r0
	call _f_so_cria_proc
	add sp, 2
	push r0
	call _f_so_espera_proc
	add sp, 2
	ld r0, (bp+-2)
	push r0
	call _f_so_espera_proc
	add sp, 2
	ld r0, (bp+-4)
	push r0
	call _f_so_espera_proc
	add sp, 2
	ld r0, (bp+-6)
	push r0
	call _f_so_espera_proc
	add sp, 2
	ld r0, 10
	push r0
	call _f_imp_char
	add sp, 2
	ld sp, bp
	pop bp
	ret

.data

; ----- literais de string -----
