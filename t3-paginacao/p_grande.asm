; ===== código gerado por mcc =====
.text
_f_programa:
	push bp
	ld bp, sp
	sub sp, 4
	ld r0, 0
	st r0, (bp+-2)
_L65680340_20:
	ld r0, (bp+-2)
	push r0
	ld r0, 3
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L65680340_23
	ld r0, 0
	jmp _L65680340_24
_L65680340_23:
	ld r0, 1
_L65680340_24:
	cmp r0, 0
	jmpc eq, _L65680340_22
	ld r0, 0
	st r0, (bp+-4)
_L65680340_25:
	ld r0, (bp+-4)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L65680340_28
	ld r0, 0
	jmp _L65680340_29
_L65680340_28:
	ld r0, 1
_L65680340_29:
	cmp r0, 0
	jmpc eq, _L65680340_27
	call _f_ga
	call _f_gb
_L65680340_26:
	ld r0, (bp+-4)
	push r0
	add r0, 1
	st r0, (bp+-4)
	pop r0
	jmp _L65680340_25
_L65680340_27:
	ld r0, 49
	push r0
	call _f_imp_char
	add sp, 2
	ld r0, 0
	st r0, (bp+-4)
_L65680340_30:
	ld r0, (bp+-4)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L65680340_33
	ld r0, 0
	jmp _L65680340_34
_L65680340_33:
	ld r0, 1
_L65680340_34:
	cmp r0, 0
	jmpc eq, _L65680340_32
	call _f_gc
	call _f_gd
_L65680340_31:
	ld r0, (bp+-4)
	push r0
	add r0, 1
	st r0, (bp+-4)
	pop r0
	jmp _L65680340_30
_L65680340_32:
	ld r0, 50
	push r0
	call _f_imp_char
	add sp, 2
	ld r0, 0
	st r0, (bp+-4)
_L65680340_35:
	ld r0, (bp+-4)
	push r0
	ld r0, 4
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L65680340_38
	ld r0, 0
	jmp _L65680340_39
_L65680340_38:
	ld r0, 1
_L65680340_39:
	cmp r0, 0
	jmpc eq, _L65680340_37
	call _f_ga
	call _f_gb
	call _f_gc
	call _f_gd
_L65680340_36:
	ld r0, (bp+-4)
	push r0
	add r0, 1
	st r0, (bp+-4)
	pop r0
	jmp _L65680340_35
_L65680340_37:
	ld r0, 51
	push r0
	call _f_imp_char
	add sp, 2
_L65680340_21:
	ld r0, (bp+-2)
	push r0
	add r0, 1
	st r0, (bp+-2)
	pop r0
	jmp _L65680340_20
_L65680340_22:
	ld sp, bp
	pop bp
	ret

.data

; ----- literais de string -----
