; ===== código gerado por mcc =====
.text
_f_fisico:
	push bp
	ld bp, sp
	ld r0, (bp+4)
	ld sp, bp
	pop bp
	ret
	ld sp, bp
	pop bp
	ret
_f_prog_npag:
	push bp
	ld bp, sp
	ld r0, (bp+4)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L65850341_18
	ld r0, 0
	jmp _L65850341_19
_L65850341_18:
	ld r0, 1
_L65850341_19:
	cmp r0, 0
	jmpc eq, _L65850341_20
	ld r0, 2
	ld sp, bp
	pop bp
	ret
_L65850341_20:
	ld r0, (bp+4)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L65850341_21
	ld r0, 0
	jmp _L65850341_22
_L65850341_21:
	ld r0, 1
_L65850341_22:
	cmp r0, 0
	jmpc eq, _L65850341_23
	ld r0, 2
	ld sp, bp
	pop bp
	ret
_L65850341_23:
	ld r0, (bp+4)
	push r0
	ld r0, 2
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L65850341_24
	ld r0, 0
	jmp _L65850341_25
_L65850341_24:
	ld r0, 1
_L65850341_25:
	cmp r0, 0
	jmpc eq, _L65850341_26
	ld r0, 2
	ld sp, bp
	pop bp
	ret
_L65850341_26:
	ld r0, (bp+4)
	push r0
	ld r0, 3
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L65850341_27
	ld r0, 0
	jmp _L65850341_28
_L65850341_27:
	ld r0, 1
_L65850341_28:
	cmp r0, 0
	jmpc eq, _L65850341_29
	ld r0, 2
	ld sp, bp
	pop bp
	ret
_L65850341_29:
	ld r0, (bp+4)
	push r0
	ld r0, 4
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L65850341_30
	ld r0, 0
	jmp _L65850341_31
_L65850341_30:
	ld r0, 1
_L65850341_31:
	cmp r0, 0
	jmpc eq, _L65850341_32
	ld r0, 2
	ld sp, bp
	pop bp
	ret
_L65850341_32:
	ld r0, (bp+4)
	push r0
	ld r0, 5
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L65850341_33
	ld r0, 0
	jmp _L65850341_34
_L65850341_33:
	ld r0, 1
_L65850341_34:
	cmp r0, 0
	jmpc eq, _L65850341_35
	ld r0, 7
	ld sp, bp
	pop bp
	ret
_L65850341_35:
	ld r0, 0
	ld sp, bp
	pop bp
	ret
	ld sp, bp
	pop bp
	ret
_f_prog_setor:
	push bp
	ld bp, sp
	sub sp, 4
	ld r0, 0
	st r0, (bp+-4)
	ld r0, 0
	st r0, (bp+-2)
_L65850341_41:
	ld r0, (bp+-2)
	push r0
	ld r0, (bp+4)
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L65850341_44
	ld r0, 0
	jmp _L65850341_45
_L65850341_44:
	ld r0, 1
_L65850341_45:
	cmp r0, 0
	jmpc eq, _L65850341_43
	ld r0, (bp+-4)
	push r0
	ld r0, (bp+-2)
	push r0
	call _f_prog_npag
	add sp, 2
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-4)
_L65850341_42:
	ld r0, (bp+-2)
	push r0
	add r0, 1
	st r0, (bp+-2)
	pop r0
	jmp _L65850341_41
_L65850341_43:
	ld r0, (bp+-4)
	ld sp, bp
	pop bp
	ret
	ld sp, bp
	pop bp
	ret
_f_mem_inicia:
	push bp
	ld bp, sp
	sub sp, 6
	call _f_fim_sistema
	push r0
	ld r0, 511
	ld r1, r0
	pop r0
	add r0, r1
	push r0
	ld r0, 512
	ld r1, r0
	pop r0
	div r0, r1
	st r0, (bp+-4)
	ld r0, 0
	st r0, (bp+-2)
_L65850341_64:
	ld r0, (bp+-2)
	push r0
	ld r0, 128
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L65850341_67
	ld r0, 0
	jmp _L65850341_68
_L65850341_67:
	ld r0, 1
_L65850341_68:
	cmp r0, 0
	jmpc eq, _L65850341_66
	ld r0, _g_qd_uso
	push r0
	ld r0, (bp+-2)
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, 1
	pop r1
	st r0, (r1)
	ld r0, _g_qd_dono
	push r0
	ld r0, (bp+-2)
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, 1
	xor r0, -1
	add r0, 1
	pop r1
	st r0, (r1)
	ld r0, _g_qd_pag
	push r0
	ld r0, (bp+-2)
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1)
	ld r0, _g_qd_chegada
	push r0
	ld r0, (bp+-2)
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1)
	ld r0, _g_qd_cont
	push r0
	ld r0, (bp+-2)
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1)
_L65850341_65:
	ld r0, (bp+-2)
	push r0
	add r0, 1
	st r0, (bp+-2)
	pop r0
	jmp _L65850341_64
_L65850341_66:
	ld r0, 0
	st r0, (bp+-6)
	ld r0, (bp+-4)
	st r0, (bp+-2)
_L65850341_69:
	ld r0, (bp+-2)
	push r0
	ld r0, 112
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L65850341_72
	ld r0, 0
	jmp _L65850341_73
_L65850341_72:
	ld r0, 1
_L65850341_73:
	cmp r0, 0
	jmpc eq, _L65850341_71
	ld r0, _g_qd_uso
	push r0
	ld r0, (bp+-2)
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1)
	ld r0, (bp+-6)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-6)
_L65850341_70:
	ld r0, (bp+-2)
	push r0
	add r0, 1
	st r0, (bp+-2)
	pop r0
	jmp _L65850341_69
_L65850341_71:
	ld r0, 120
	st r0, (bp+-2)
_L65850341_74:
	ld r0, (bp+-2)
	push r0
	ld r0, 128
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L65850341_77
	ld r0, 0
	jmp _L65850341_78
_L65850341_77:
	ld r0, 1
_L65850341_78:
	cmp r0, 0
	jmpc eq, _L65850341_76
	ld r0, _g_qd_uso
	push r0
	ld r0, (bp+-2)
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1)
	ld r0, (bp+-6)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-6)
_L65850341_75:
	ld r0, (bp+-2)
	push r0
	add r0, 1
	st r0, (bp+-2)
	pop r0
	jmp _L65850341_74
_L65850341_76:
	ld r0, (bp+-6)
	st r0, (_g_pool_max)
	ld r0, 200
	push r0
	ld r0, (_g_pool_max)
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L65850341_79
	ld r0, 0
	jmp _L65850341_80
_L65850341_79:
	ld r0, 1
_L65850341_80:
	cmp r0, 0
	jmpc eq, _L65850341_81
	ld r0, 200
	st r0, (_g_pool_max)
_L65850341_81:
	ld r0, 0
	st r0, (_g_quadros_usados)
	ld sp, bp
	pop bp
	ret
_f_zera_quadro:
	push bp
	ld bp, sp
	sub sp, 4
	ld r0, (bp+4)
	push r0
	ld r0, 512
	ld r1, r0
	pop r0
	mul r0, r1
	push r0
	call _f_fisico
	add sp, 2
	st r0, (bp+-2)
	ld r0, 0
	st r0, (bp+-4)
_L65850341_87:
	ld r0, (bp+-4)
	push r0
	ld r0, 256
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L65850341_90
	ld r0, 0
	jmp _L65850341_91
_L65850341_90:
	ld r0, 1
_L65850341_91:
	cmp r0, 0
	jmpc eq, _L65850341_89
	ld r0, (bp+-2)
	push r0
	ld r0, (bp+-4)
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1)
_L65850341_88:
	ld r0, (bp+-4)
	push r0
	add r0, 1
	st r0, (bp+-4)
	pop r0
	jmp _L65850341_87
_L65850341_89:
	ld sp, bp
	pop bp
	ret
_f_acha_livre:
	push bp
	ld bp, sp
	sub sp, 2
	ld r0, 0
	st r0, (bp+-2)
_L65850341_100:
	ld r0, (bp+-2)
	push r0
	ld r0, 128
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L65850341_103
	ld r0, 0
	jmp _L65850341_104
_L65850341_103:
	ld r0, 1
_L65850341_104:
	cmp r0, 0
	jmpc eq, _L65850341_102
	ld r0, _g_qd_uso
	push r0
	ld r0, (bp+-2)
	mul r0, 2
	pop r1
	add r1, r0
	ld r0, (r1)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L65850341_105
	ld r0, 0
	jmp _L65850341_106
_L65850341_105:
	ld r0, 1
_L65850341_106:
	cmp r0, 0
	jmpc eq, _L65850341_107
	ld r0, (bp+-2)
	ld sp, bp
	pop bp
	ret
_L65850341_107:
_L65850341_101:
	ld r0, (bp+-2)
	push r0
	add r0, 1
	st r0, (bp+-2)
	pop r0
	jmp _L65850341_100
_L65850341_102:
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld sp, bp
	pop bp
	ret
	ld sp, bp
	pop bp
	ret
_f_libera_quadro:
	push bp
	ld bp, sp
	ld r0, _g_qd_uso
	push r0
	ld r0, (bp+4)
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1)
	ld r0, _g_qd_dono
	push r0
	ld r0, (bp+4)
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, 1
	xor r0, -1
	add r0, 1
	pop r1
	st r0, (r1)
	ld r0, (_g_quadros_usados)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	sub r0, r1
	st r0, (_g_quadros_usados)
	ld sp, bp
	pop bp
	ret
_f_escolhe_vitima:
	push bp
	ld bp, sp
	sub sp, 4
	ld r0, 1
	xor r0, -1
	add r0, 1
	st r0, (bp+-4)
	ld r0, 0
	st r0, (bp+-2)
_L65850341_131:
	ld r0, (bp+-2)
	push r0
	ld r0, 128
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L65850341_134
	ld r0, 0
	jmp _L65850341_135
_L65850341_134:
	ld r0, 1
_L65850341_135:
	cmp r0, 0
	jmpc eq, _L65850341_133
	ld r0, _g_qd_uso
	push r0
	ld r0, (bp+-2)
	mul r0, 2
	pop r1
	add r1, r0
	ld r0, (r1)
	push r0
	ld r0, 4
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L65850341_136
	ld r0, 0
	jmp _L65850341_137
_L65850341_136:
	ld r0, 1
_L65850341_137:
	cmp r0, 0
	jmpc eq, _L65850341_138
	ld r0, (bp+-4)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L65850341_139
	ld r0, 0
	jmp _L65850341_140
_L65850341_139:
	ld r0, 1
_L65850341_140:
	cmp r0, 0
	jmpc eq, _L65850341_141
	ld r0, (bp+-2)
	st r0, (bp+-4)
	jmp _L65850341_142
_L65850341_141:
	ld r0, _g_qd_cont
	push r0
	ld r0, (bp+-2)
	mul r0, 2
	pop r1
	add r1, r0
	ld r0, (r1)
	push r0
	ld r0, _g_qd_cont
	push r0
	ld r0, (bp+-4)
	mul r0, 2
	pop r1
	add r1, r0
	ld r0, (r1)
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L65850341_143
	ld r0, 0
	jmp _L65850341_144
_L65850341_143:
	ld r0, 1
_L65850341_144:
	cmp r0, 0
	jmpc eq, _L65850341_145
	ld r0, (bp+-2)
	st r0, (bp+-4)
	jmp _L65850341_146
_L65850341_145:
	ld r0, _g_qd_cont
	push r0
	ld r0, (bp+-2)
	mul r0, 2
	pop r1
	add r1, r0
	ld r0, (r1)
	push r0
	ld r0, _g_qd_cont
	push r0
	ld r0, (bp+-4)
	mul r0, 2
	pop r1
	add r1, r0
	ld r0, (r1)
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L65850341_149
	ld r0, 0
	jmp _L65850341_150
_L65850341_149:
	ld r0, 1
_L65850341_150:
	cmp r0, 0
	jmpc eq, _L65850341_148
	ld r0, _g_qd_chegada
	push r0
	ld r0, (bp+-2)
	mul r0, 2
	pop r1
	add r1, r0
	ld r0, (r1)
	push r0
	ld r0, _g_qd_chegada
	push r0
	ld r0, (bp+-4)
	mul r0, 2
	pop r1
	add r1, r0
	ld r0, (r1)
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L65850341_151
	ld r0, 0
	jmp _L65850341_152
_L65850341_151:
	ld r0, 1
_L65850341_152:
	cmp r0, 0
	jmpc eq, _L65850341_148
	ld r0, 1
	jmp _L65850341_147
_L65850341_148:
	ld r0, 0
_L65850341_147:
	cmp r0, 0
	jmpc eq, _L65850341_153
	ld r0, (bp+-2)
	st r0, (bp+-4)
_L65850341_153:
_L65850341_146:
_L65850341_142:
_L65850341_138:
_L65850341_132:
	ld r0, (bp+-2)
	push r0
	add r0, 1
	st r0, (bp+-2)
	pop r0
	jmp _L65850341_131
_L65850341_133:
	ld r0, (bp+-4)
	ld sp, bp
	pop bp
	ret
	ld sp, bp
	pop bp
	ret
_f_descarta_pagina:
	push bp
	ld bp, sp
	sub sp, 4
	ld r0, _g_qd_dono
	push r0
	ld r0, (bp+4)
	mul r0, 2
	pop r1
	add r1, r0
	ld r0, (r1)
	st r0, (bp+-2)
	ld r0, _g_tabela_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 48
	pop r1
	add r1, r0
	ld r0, (r1+12)
	push r0
	call _f_fisico
	add sp, 2
	st r0, (bp+-4)
	ld r0, (bp+-4)
	push r0
	ld r0, _g_qd_pag
	push r0
	ld r0, (bp+4)
	mul r0, 2
	pop r1
	add r1, r0
	ld r0, (r1)
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1)
	ld r0, (_g_substituicoes)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (_g_substituicoes)
	ld r0, (bp+4)
	push r0
	call _f_libera_quadro
	add sp, 2
	ld sp, bp
	pop bp
	ret
_f_mem_envelhece:
	push bp
	ld bp, sp
	sub sp, 8
	ld r0, 0
	st r0, (bp+-2)
_L65850341_163:
	ld r0, (bp+-2)
	push r0
	ld r0, 128
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L65850341_166
	ld r0, 0
	jmp _L65850341_167
_L65850341_166:
	ld r0, 1
_L65850341_167:
	cmp r0, 0
	jmpc eq, _L65850341_165
	ld r0, _g_qd_uso
	push r0
	ld r0, (bp+-2)
	mul r0, 2
	pop r1
	add r1, r0
	ld r0, (r1)
	push r0
	ld r0, 4
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L65850341_168
	ld r0, 0
	jmp _L65850341_169
_L65850341_168:
	ld r0, 1
_L65850341_169:
	cmp r0, 0
	jmpc eq, _L65850341_170
	ld r0, _g_tabela_processos
	push r0
	ld r0, _g_qd_dono
	push r0
	ld r0, (bp+-2)
	mul r0, 2
	pop r1
	add r1, r0
	ld r0, (r1)
	mul r0, 48
	pop r1
	add r1, r0
	ld r0, (r1+12)
	push r0
	call _f_fisico
	add sp, 2
	st r0, (bp+-4)
	ld r0, (bp+-4)
	push r0
	ld r0, _g_qd_pag
	push r0
	ld r0, (bp+-2)
	mul r0, 2
	pop r1
	add r1, r0
	ld r0, (r1)
	mul r0, 2
	pop r1
	add r1, r0
	ld r0, (r1)
	st r0, (bp+-6)
	ld r0, _g_qd_cont
	push r0
	ld r0, (bp+-2)
	mul r0, 2
	pop r1
	add r1, r0
	ld r0, (r1)
	push r0
	ld r0, 2
	ld r1, r0
	pop r0
	div r0, r1
	st r0, (bp+-8)
	ld r0, (bp+-6)
	push r0
	ld r0, 8192
	ld r1, r0
	pop r0
	and r0, r1
	cmp r0, 0
	jmpc eq, _L65850341_171
	ld r0, (bp+-4)
	push r0
	ld r0, _g_qd_pag
	push r0
	ld r0, (bp+-2)
	mul r0, 2
	pop r1
	add r1, r0
	ld r0, (r1)
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, (bp+-6)
	push r0
	ld r0, 8192
	ld r1, r0
	pop r0
	sub r0, r1
	pop r1
	st r0, (r1)
	ld r0, (bp+-8)
	push r0
	ld r0, 128
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-8)
_L65850341_171:
	ld r0, _g_qd_cont
	push r0
	ld r0, (bp+-2)
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, (bp+-8)
	pop r1
	st r0, (r1)
_L65850341_170:
_L65850341_164:
	ld r0, (bp+-2)
	push r0
	add r0, 1
	st r0, (bp+-2)
	pop r0
	jmp _L65850341_163
_L65850341_165:
	ld sp, bp
	pop bp
	ret
_f_aloca_quadro:
	push bp
	ld bp, sp
	sub sp, 2
	ld r0, 1
	xor r0, -1
	add r0, 1
	st r0, (bp+-2)
	ld r0, (_g_quadros_usados)
	push r0
	ld r0, (_g_pool_max)
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L65850341_187
	ld r0, 0
	jmp _L65850341_188
_L65850341_187:
	ld r0, 1
_L65850341_188:
	cmp r0, 0
	jmpc eq, _L65850341_189
	call _f_acha_livre
	st r0, (bp+-2)
_L65850341_189:
	ld r0, (bp+-2)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L65850341_190
	ld r0, 0
	jmp _L65850341_191
_L65850341_190:
	ld r0, 1
_L65850341_191:
	cmp r0, 0
	jmpc eq, _L65850341_192
	call _f_escolhe_vitima
	st r0, (bp+-2)
	ld r0, (bp+-2)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc ge, _L65850341_193
	ld r0, 0
	jmp _L65850341_194
_L65850341_193:
	ld r0, 1
_L65850341_194:
	cmp r0, 0
	jmpc eq, _L65850341_195
	ld r0, (bp+-2)
	push r0
	call _f_descarta_pagina
	add sp, 2
_L65850341_195:
_L65850341_192:
	ld r0, (bp+-2)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L65850341_196
	ld r0, 0
	jmp _L65850341_197
_L65850341_196:
	ld r0, 1
_L65850341_197:
	cmp r0, 0
	jmpc eq, _L65850341_198
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld sp, bp
	pop bp
	ret
_L65850341_198:
	ld r0, _g_qd_uso
	push r0
	ld r0, (bp+-2)
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, (bp+4)
	pop r1
	st r0, (r1)
	ld r0, _g_qd_dono
	push r0
	ld r0, (bp+-2)
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, (bp+6)
	pop r1
	st r0, (r1)
	ld r0, _g_qd_pag
	push r0
	ld r0, (bp+-2)
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, (bp+8)
	pop r1
	st r0, (r1)
	ld r0, (_g_quadros_usados)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (_g_quadros_usados)
	ld r0, (_g_quadros_usados)
	push r0
	ld r0, (_g_quadros_pico)
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc gt, _L65850341_199
	ld r0, 0
	jmp _L65850341_200
_L65850341_199:
	ld r0, 1
_L65850341_200:
	cmp r0, 0
	jmpc eq, _L65850341_201
	ld r0, (_g_quadros_usados)
	st r0, (_g_quadros_pico)
_L65850341_201:
	ld r0, (bp+-2)
	ld sp, bp
	pop bp
	ret
	ld sp, bp
	pop bp
	ret
_f_carrega_pagina:
	push bp
	ld bp, sp
	sub sp, 8
	ld r0, (bp+6)
	push r0
	ld r0, (bp+4)
	push r0
	ld r0, 4
	push r0
	call _f_aloca_quadro
	add sp, 6
	st r0, (bp+-2)
	ld r0, (bp+-2)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L65850341_206
	ld r0, 0
	jmp _L65850341_207
_L65850341_206:
	ld r0, 1
_L65850341_207:
	cmp r0, 0
	jmpc eq, _L65850341_208
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld sp, bp
	pop bp
	ret
_L65850341_208:
	ld r0, _g_tabela_processos
	push r0
	ld r0, (bp+4)
	mul r0, 48
	pop r1
	add r1, r0
	ld r0, (r1+10)
	push r0
	call _f_prog_setor
	add sp, 2
	push r0
	ld r0, (bp+6)
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-6)
	ld r0, (bp+-2)
	push r0
	ld r0, 512
	ld r1, r0
	pop r0
	mul r0, r1
	push r0
	ld r0, (bp+-6)
	push r0
	ld r0, 18
	ld r1, r0
	pop r0
	ld r2, r0
	div r0, r1
	mul r0, r1
	sub r2, r0
	ld r0, r2
	push r0
	ld r0, (bp+-6)
	push r0
	ld r0, 18
	ld r1, r0
	pop r0
	div r0, r1
	push r0
	ld r0, 0
	push r0
	call _f_disco_le
	add sp, 8
	st r0, (bp+-8)
	ld r0, (_g_leituras_disco)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (_g_leituras_disco)
	ld r0, (bp+-8)
	cmp r0, 0
	jmpc eq, _L65850341_209
	ld r0, (bp+-2)
	push r0
	call _f_libera_quadro
	add sp, 2
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld sp, bp
	pop bp
	ret
_L65850341_209:
	ld r0, _g_qd_chegada
	push r0
	ld r0, (bp+-2)
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, (_g_serie_carga)
	pop r1
	st r0, (r1)
	ld r0, (_g_serie_carga)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (_g_serie_carga)
	ld r0, _g_qd_cont
	push r0
	ld r0, (bp+-2)
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, 128
	pop r1
	st r0, (r1)
	ld r0, _g_tabela_processos
	push r0
	ld r0, (bp+4)
	mul r0, 48
	pop r1
	add r1, r0
	ld r0, (r1+12)
	push r0
	call _f_fisico
	add sp, 2
	st r0, (bp+-4)
	ld r0, (bp+-4)
	push r0
	ld r0, (bp+6)
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, 16384
	push r0
	ld r0, (bp+-2)
	ld r1, r0
	pop r0
	add r0, r1
	pop r1
	st r0, (r1)
	ld r0, 0
	ld sp, bp
	pop bp
	ret
	ld sp, bp
	pop bp
	ret
_f_mem_libera_processo:
	push bp
	ld bp, sp
	sub sp, 2
	ld r0, 0
	st r0, (bp+-2)
_L65850341_225:
	ld r0, (bp+-2)
	push r0
	ld r0, 128
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L65850341_228
	ld r0, 0
	jmp _L65850341_229
_L65850341_228:
	ld r0, 1
_L65850341_229:
	cmp r0, 0
	jmpc eq, _L65850341_227
	ld r0, _g_qd_uso
	push r0
	ld r0, (bp+-2)
	mul r0, 2
	pop r1
	add r1, r0
	ld r0, (r1)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc ne, _L65850341_232
	ld r0, 0
	jmp _L65850341_233
_L65850341_232:
	ld r0, 1
_L65850341_233:
	cmp r0, 0
	jmpc eq, _L65850341_231
	ld r0, _g_qd_uso
	push r0
	ld r0, (bp+-2)
	mul r0, 2
	pop r1
	add r1, r0
	ld r0, (r1)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc ne, _L65850341_234
	ld r0, 0
	jmp _L65850341_235
_L65850341_234:
	ld r0, 1
_L65850341_235:
	cmp r0, 0
	jmpc eq, _L65850341_231
	ld r0, 1
	jmp _L65850341_230
_L65850341_231:
	ld r0, 0
_L65850341_230:
	cmp r0, 0
	jmpc eq, _L65850341_236
	ld r0, _g_qd_dono
	push r0
	ld r0, (bp+-2)
	mul r0, 2
	pop r1
	add r1, r0
	ld r0, (r1)
	push r0
	ld r0, (bp+4)
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L65850341_237
	ld r0, 0
	jmp _L65850341_238
_L65850341_237:
	ld r0, 1
_L65850341_238:
	cmp r0, 0
	jmpc eq, _L65850341_239
	ld r0, (bp+-2)
	push r0
	call _f_libera_quadro
	add sp, 2
_L65850341_239:
_L65850341_236:
_L65850341_226:
	ld r0, (bp+-2)
	push r0
	add r0, 1
	st r0, (bp+-2)
	pop r0
	jmp _L65850341_225
_L65850341_227:
	ld r0, _g_tabela_processos
	push r0
	ld r0, (bp+4)
	mul r0, 48
	pop r1
	add r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+12)
	ld sp, bp
	pop bp
	ret
_f_mem_cria_espaco:
	push bp
	ld bp, sp
	sub sp, 10
	ld r0, _g_tabela_processos
	push r0
	ld r0, (bp+4)
	mul r0, 48
	pop r1
	add r1, r0
	ld r0, (r1+10)
	push r0
	call _f_prog_npag
	add sp, 2
	st r0, (bp+-10)
	ld r0, _g_tabela_processos
	push r0
	ld r0, (bp+4)
	mul r0, 48
	pop r1
	add r1, r0
	push r1
	ld r0, (bp+-10)
	pop r1
	st r0, (r1+14)
	ld r0, _g_tabela_processos
	push r0
	ld r0, (bp+4)
	mul r0, 48
	pop r1
	add r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+12)
	ld r0, 0
	push r0
	ld r0, (bp+4)
	push r0
	ld r0, 2
	push r0
	call _f_aloca_quadro
	add sp, 6
	st r0, (bp+-2)
	ld r0, (bp+-2)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L65850341_257
	ld r0, 0
	jmp _L65850341_258
_L65850341_257:
	ld r0, 1
_L65850341_258:
	cmp r0, 0
	jmpc eq, _L65850341_259
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld sp, bp
	pop bp
	ret
_L65850341_259:
	ld r0, (bp+-2)
	push r0
	call _f_zera_quadro
	add sp, 2
	ld r0, _g_tabela_processos
	push r0
	ld r0, (bp+4)
	mul r0, 48
	pop r1
	add r1, r0
	push r1
	ld r0, (bp+-2)
	push r0
	ld r0, 512
	ld r1, r0
	pop r0
	mul r0, r1
	pop r1
	st r0, (r1+12)
	ld r0, (bp+-2)
	push r0
	ld r0, 512
	ld r1, r0
	pop r0
	mul r0, r1
	push r0
	call _f_fisico
	add sp, 2
	st r0, (bp+-8)
	ld r0, 1
	xor r0, -1
	add r0, 1
	st r0, (bp+-6)
	ld r0, 0
	st r0, (bp+-4)
_L65850341_260:
	ld r0, (bp+-4)
	push r0
	ld r0, 2
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L65850341_263
	ld r0, 0
	jmp _L65850341_264
_L65850341_263:
	ld r0, 1
_L65850341_264:
	cmp r0, 0
	jmpc eq, _L65850341_262
	ld r0, (bp+-4)
	push r0
	ld r0, (bp+4)
	push r0
	ld r0, 3
	push r0
	call _f_aloca_quadro
	add sp, 6
	st r0, (bp+-2)
	ld r0, (bp+-2)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L65850341_265
	ld r0, 0
	jmp _L65850341_266
_L65850341_265:
	ld r0, 1
_L65850341_266:
	cmp r0, 0
	jmpc eq, _L65850341_267
	ld r0, (bp+4)
	push r0
	call _f_mem_libera_processo
	add sp, 2
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld sp, bp
	pop bp
	ret
_L65850341_267:
	ld r0, (bp+-2)
	push r0
	call _f_zera_quadro
	add sp, 2
	ld r0, (bp+-8)
	push r0
	ld r0, 128
	push r0
	ld r0, (bp+-4)
	ld r1, r0
	pop r0
	add r0, r1
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, 16384
	xor r0, -1
	add r0, 1
	push r0
	ld r0, (bp+-2)
	ld r1, r0
	pop r0
	add r0, r1
	pop r1
	st r0, (r1)
	ld r0, (bp+-4)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L65850341_268
	ld r0, 0
	jmp _L65850341_269
_L65850341_268:
	ld r0, 1
_L65850341_269:
	cmp r0, 0
	jmpc eq, _L65850341_270
	ld r0, (bp+-2)
	st r0, (bp+-6)
_L65850341_270:
_L65850341_261:
	ld r0, (bp+-4)
	push r0
	add r0, 1
	st r0, (bp+-4)
	pop r0
	jmp _L65850341_260
_L65850341_262:
	ld r0, _g_tabela_processos
	push r0
	ld r0, (bp+4)
	mul r0, 48
	pop r1
	add r1, r0
	ld r0, (r1+10)
	push r0
	ld r0, 2
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L65850341_271
	ld r0, 0
	jmp _L65850341_272
_L65850341_271:
	ld r0, 1
_L65850341_272:
	cmp r0, 0
	jmpc eq, _L65850341_273
	ld r0, (bp+-8)
	push r0
	ld r0, 128
	push r0
	ld r0, 2
	ld r1, r0
	pop r0
	add r0, r1
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, 16384
	push r0
	ld r0, (bp+-6)
	ld r1, r0
	pop r0
	add r0, r1
	pop r1
	st r0, (r1)
_L65850341_273:
	ld r0, 0
	ld sp, bp
	pop bp
	ret
	ld sp, bp
	pop bp
	ret
_f_idx_estado:
	push bp
	ld bp, sp
	ld r0, (bp+4)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L65850341_283
	ld r0, 0
	jmp _L65850341_284
_L65850341_283:
	ld r0, 1
_L65850341_284:
	cmp r0, 0
	jmpc eq, _L65850341_285
	ld r0, 0
	ld sp, bp
	pop bp
	ret
_L65850341_285:
	ld r0, (bp+4)
	push r0
	ld r0, 4
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L65850341_286
	ld r0, 0
	jmp _L65850341_287
_L65850341_286:
	ld r0, 1
_L65850341_287:
	cmp r0, 0
	jmpc eq, _L65850341_288
	ld r0, 1
	ld sp, bp
	pop bp
	ret
_L65850341_288:
	ld r0, (bp+4)
	push r0
	ld r0, 2
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L65850341_289
	ld r0, 0
	jmp _L65850341_290
_L65850341_289:
	ld r0, 1
_L65850341_290:
	cmp r0, 0
	jmpc eq, _L65850341_291
	ld r0, 2
	ld sp, bp
	pop bp
	ret
_L65850341_291:
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld sp, bp
	pop bp
	ret
	ld sp, bp
	pop bp
	ret
_f_met_cria:
	push bp
	ld bp, sp
	sub sp, 2
	ld r0, 0
	st r0, (bp+-2)
_L65850341_297:
	ld r0, (bp+-2)
	push r0
	ld r0, 3
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L65850341_300
	ld r0, 0
	jmp _L65850341_301
_L65850341_300:
	ld r0, 1
_L65850341_301:
	cmp r0, 0
	jmpc eq, _L65850341_299
	ld r0, _g_met
	push r0
	ld r0, (bp+4)
	mul r0, 32
	pop r1
	add r1, r0
	ld r0, r1
	add r0, 8
	push r0
	ld r0, (bp+-2)
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1)
	ld r0, _g_met
	push r0
	ld r0, (bp+4)
	mul r0, 32
	pop r1
	add r1, r0
	ld r0, r1
	add r0, 14
	push r0
	ld r0, (bp+-2)
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1)
_L65850341_298:
	ld r0, (bp+-2)
	push r0
	add r0, 1
	st r0, (bp+-2)
	pop r0
	jmp _L65850341_297
_L65850341_299:
	ld r0, _g_met
	push r0
	ld r0, (bp+4)
	mul r0, 32
	pop r1
	add r1, r0
	push r1
	call _f_so_tiques
	pop r1
	st r0, (r1)
	ld r0, _g_met
	push r0
	ld r0, (bp+4)
	mul r0, 32
	pop r1
	add r1, r0
	push r1
	ld r0, 1
	xor r0, -1
	add r0, 1
	pop r1
	st r0, (r1+2)
	ld r0, _g_met
	push r0
	ld r0, (bp+4)
	mul r0, 32
	pop r1
	add r1, r0
	push r1
	ld r0, _g_met
	push r0
	ld r0, (bp+4)
	mul r0, 32
	pop r1
	add r1, r0
	ld r0, (r1)
	pop r1
	st r0, (r1+4)
	ld r0, _g_met
	push r0
	ld r0, (bp+4)
	mul r0, 32
	pop r1
	add r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+6)
	ld r0, _g_met
	push r0
	ld r0, (bp+4)
	mul r0, 32
	pop r1
	add r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+20)
	ld r0, _g_met
	push r0
	ld r0, (bp+4)
	mul r0, 32
	pop r1
	add r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+22)
	ld r0, _g_met
	push r0
	ld r0, (bp+4)
	mul r0, 32
	pop r1
	add r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+24)
	ld r0, _g_met
	push r0
	ld r0, (bp+4)
	mul r0, 32
	pop r1
	add r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+26)
	ld r0, _g_met
	push r0
	ld r0, (bp+4)
	mul r0, 32
	pop r1
	add r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+28)
	ld r0, _g_met
	push r0
	ld r0, (bp+4)
	mul r0, 32
	pop r1
	add r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+30)
	ld sp, bp
	pop bp
	ret
_f_met_fecha_tempos:
	push bp
	ld bp, sp
	sub sp, 8
	call _f_so_tiques
	st r0, (bp+-8)
	ld r0, 0
	st r0, (bp+-2)
_L65850341_319:
	ld r0, (bp+-2)
	push r0
	ld r0, 16
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L65850341_322
	ld r0, 0
	jmp _L65850341_323
_L65850341_322:
	ld r0, 1
_L65850341_323:
	cmp r0, 0
	jmpc eq, _L65850341_321
	ld r0, _g_tabela_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 48
	pop r1
	add r1, r0
	ld r0, (r1+2)
	push r0
	call _f_idx_estado
	add sp, 2
	st r0, (bp+-4)
	ld r0, _g_tabela_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 48
	pop r1
	add r1, r0
	ld r0, (r1)
	st r0, (bp+-6)
	ld r0, (bp+-4)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc ge, _L65850341_328
	ld r0, 0
	jmp _L65850341_329
_L65850341_328:
	ld r0, 1
_L65850341_329:
	cmp r0, 0
	jmpc eq, _L65850341_327
	ld r0, (bp+-6)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc gt, _L65850341_330
	ld r0, 0
	jmp _L65850341_331
_L65850341_330:
	ld r0, 1
_L65850341_331:
	cmp r0, 0
	jmpc eq, _L65850341_327
	ld r0, 1
	jmp _L65850341_326
_L65850341_327:
	ld r0, 0
_L65850341_326:
	cmp r0, 0
	jmpc eq, _L65850341_325
	ld r0, (bp+-6)
	push r0
	ld r0, 32
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L65850341_332
	ld r0, 0
	jmp _L65850341_333
_L65850341_332:
	ld r0, 1
_L65850341_333:
	cmp r0, 0
	jmpc eq, _L65850341_325
	ld r0, 1
	jmp _L65850341_324
_L65850341_325:
	ld r0, 0
_L65850341_324:
	cmp r0, 0
	jmpc eq, _L65850341_334
	ld r0, _g_met
	push r0
	ld r0, (bp+-6)
	mul r0, 32
	pop r1
	add r1, r0
	ld r0, r1
	add r0, 14
	push r0
	ld r0, (bp+-4)
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, _g_met
	push r0
	ld r0, (bp+-6)
	mul r0, 32
	pop r1
	add r1, r0
	ld r0, r1
	add r0, 14
	push r0
	ld r0, (bp+-4)
	mul r0, 2
	pop r1
	add r1, r0
	ld r0, (r1)
	push r0
	ld r0, (bp+-8)
	push r0
	ld r0, _g_met
	push r0
	ld r0, (bp+-6)
	mul r0, 32
	pop r1
	add r1, r0
	ld r0, (r1+4)
	ld r1, r0
	pop r0
	sub r0, r1
	ld r1, r0
	pop r0
	add r0, r1
	pop r1
	st r0, (r1)
	ld r0, _g_met
	push r0
	ld r0, (bp+-6)
	mul r0, 32
	pop r1
	add r1, r0
	push r1
	ld r0, (bp+-8)
	pop r1
	st r0, (r1+4)
_L65850341_334:
_L65850341_320:
	ld r0, (bp+-2)
	push r0
	add r0, 1
	st r0, (bp+-2)
	pop r0
	jmp _L65850341_319
_L65850341_321:
	ld r0, (_g_em_ocioso)
	cmp r0, 0
	jmpc eq, _L65850341_335
	ld r0, (_g_tempo_ocioso)
	push r0
	ld r0, (bp+-8)
	push r0
	ld r0, (_g_ocioso_desde)
	ld r1, r0
	pop r0
	sub r0, r1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (_g_tempo_ocioso)
	ld r0, 0
	st r0, (_g_em_ocioso)
_L65850341_335:
	ld sp, bp
	pop bp
	ret
_f_rel_pausa:
	push bp
	ld bp, sp
	sub sp, 2
	ld r0, 0
	st r0, (bp+-2)
	ld r0, _str65850341_1
	push r0
	call _f_console_imprime
	add sp, 2
_L65850341_344:
	call _f_console_raw_pronto
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L65850341_346
	ld r0, 0
	jmp _L65850341_347
_L65850341_346:
	ld r0, 1
_L65850341_347:
	cmp r0, 0
	jmpc eq, _L65850341_345
	ld r0, (bp+-2)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-2)
	jmp _L65850341_344
_L65850341_345:
_L65850341_348:
	call _f_console_raw_pronto
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc ne, _L65850341_350
	ld r0, 0
	jmp _L65850341_351
_L65850341_350:
	ld r0, 1
_L65850341_351:
	cmp r0, 0
	jmpc eq, _L65850341_349
	call _f_console_raw_le
	st r0, (bp+-2)
	jmp _L65850341_348
_L65850341_349:
	ld r0, 10
	push r0
	call _f_console_escreve
	add sp, 2
	ld sp, bp
	pop bp
	ret
_f_rel_nl:
	push bp
	ld bp, sp
	ld r0, 10
	push r0
	call _f_console_escreve
	add sp, 2
	ld r0, (_g_linhas_pag)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (_g_linhas_pag)
	ld r0, (_g_linhas_pag)
	push r0
	ld r0, 4
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc ge, _L65850341_355
	ld r0, 0
	jmp _L65850341_356
_L65850341_355:
	ld r0, 1
_L65850341_356:
	cmp r0, 0
	jmpc eq, _L65850341_357
	ld r0, 0
	st r0, (_g_linhas_pag)
	call _f_rel_pausa
_L65850341_357:
	ld sp, bp
	pop bp
	ret
_f_rel_num:
	push bp
	ld bp, sp
	ld r0, (bp+4)
	push r0
	call _f_console_imprime
	add sp, 2
	ld r0, (bp+6)
	push r0
	call _f_console_imprime_int
	add sp, 2
	ld sp, bp
	pop bp
	ret
_f_relatorio_final:
	push bp
	ld bp, sp
	sub sp, 4
	ld r0, 0
	st r0, (_g_linhas_pag)
	ld r0, _str65850341_29
	push r0
	call _f_console_imprime
	add sp, 2
	ld r0, 3
	push r0
	ld r0, _str65850341_30
	push r0
	call _f_rel_num
	add sp, 4
	ld r0, (_g_proximo_pid)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	sub r0, r1
	push r0
	ld r0, _str65850341_31
	push r0
	call _f_rel_num
	add sp, 4
	ld r0, (_g_preempcoes_total)
	push r0
	ld r0, _str65850341_32
	push r0
	call _f_rel_num
	add sp, 4
	call _f_rel_nl
	call _f_so_tiques
	push r0
	ld r0, _str65850341_33
	push r0
	call _f_rel_num
	add sp, 4
	ld r0, (_g_tempo_ocioso)
	push r0
	ld r0, _str65850341_34
	push r0
	call _f_rel_num
	add sp, 4
	ld r0, _g_cont_int
	push r0
	ld r0, 10
	mul r0, 2
	pop r1
	add r1, r0
	ld r0, (r1)
	push r0
	ld r0, _str65850341_35
	push r0
	call _f_rel_num
	add sp, 4
	ld r0, _g_cont_int
	push r0
	ld r0, 7
	mul r0, 2
	pop r1
	add r1, r0
	ld r0, (r1)
	push r0
	ld r0, _str65850341_36
	push r0
	call _f_rel_num
	add sp, 4
	call _f_so_cont_console
	push r0
	ld r0, _str65850341_37
	push r0
	call _f_rel_num
	add sp, 4
	call _f_rel_nl
	ld r0, _str65850341_38
	push r0
	call _f_console_imprime
	add sp, 2
	ld r0, _str65850341_39
	push r0
	call _f_console_imprime
	add sp, 2
	ld r0, (_g_pool_max)
	push r0
	ld r0, _str65850341_40
	push r0
	call _f_rel_num
	add sp, 4
	ld r0, (_g_quadros_pico)
	push r0
	ld r0, _str65850341_41
	push r0
	call _f_rel_num
	add sp, 4
	call _f_rel_nl
	ld r0, (_g_faltas_total)
	push r0
	ld r0, _str65850341_42
	push r0
	call _f_rel_num
	add sp, 4
	ld r0, (_g_substituicoes)
	push r0
	ld r0, _str65850341_43
	push r0
	call _f_rel_num
	add sp, 4
	ld r0, (_g_leituras_disco)
	push r0
	ld r0, _str65850341_44
	push r0
	call _f_rel_num
	add sp, 4
	ld r0, (_g_mortes_excecao)
	push r0
	ld r0, _str65850341_45
	push r0
	call _f_rel_num
	add sp, 4
	call _f_rel_nl
	ld r0, _str65850341_46
	push r0
	call _f_console_imprime
	add sp, 2
	call _f_rel_nl
	ld r0, 1
	st r0, (bp+-2)
_L65850341_376:
	ld r0, (bp+-2)
	push r0
	ld r0, (_g_proximo_pid)
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L65850341_379
	ld r0, 0
	jmp _L65850341_380
_L65850341_379:
	ld r0, 1
_L65850341_380:
	cmp r0, 0
	jmpc eq, _L65850341_378
	ld r0, (bp+-2)
	push r0
	ld r0, 32
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L65850341_381
	ld r0, 0
	jmp _L65850341_382
_L65850341_381:
	ld r0, 1
_L65850341_382:
	cmp r0, 0
	jmpc eq, _L65850341_383
	ld r0, (bp+-2)
	push r0
	ld r0, _str65850341_47
	push r0
	call _f_rel_num
	add sp, 4
	ld r0, _g_met
	push r0
	ld r0, (bp+-2)
	mul r0, 32
	pop r1
	add r1, r0
	ld r0, (r1+2)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc ge, _L65850341_384
	ld r0, 0
	jmp _L65850341_385
_L65850341_384:
	ld r0, 1
_L65850341_385:
	cmp r0, 0
	jmpc eq, _L65850341_386
	ld r0, _g_met
	push r0
	ld r0, (bp+-2)
	mul r0, 32
	pop r1
	add r1, r0
	ld r0, (r1+2)
	push r0
	ld r0, _g_met
	push r0
	ld r0, (bp+-2)
	mul r0, 32
	pop r1
	add r1, r0
	ld r0, (r1)
	ld r1, r0
	pop r0
	sub r0, r1
	push r0
	ld r0, _str65850341_48
	push r0
	call _f_rel_num
	add sp, 4
	jmp _L65850341_387
_L65850341_386:
	ld r0, _str65850341_49
	push r0
	call _f_console_imprime
	add sp, 2
_L65850341_387:
	ld r0, _g_met
	push r0
	ld r0, (bp+-2)
	mul r0, 32
	pop r1
	add r1, r0
	ld r0, (r1+6)
	push r0
	ld r0, _str65850341_50
	push r0
	call _f_rel_num
	add sp, 4
	ld r0, 0
	st r0, (bp+-4)
	ld r0, _g_met
	push r0
	ld r0, (bp+-2)
	mul r0, 32
	pop r1
	add r1, r0
	ld r0, (r1+22)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc gt, _L65850341_388
	ld r0, 0
	jmp _L65850341_389
_L65850341_388:
	ld r0, 1
_L65850341_389:
	cmp r0, 0
	jmpc eq, _L65850341_390
	ld r0, _g_met
	push r0
	ld r0, (bp+-2)
	mul r0, 32
	pop r1
	add r1, r0
	ld r0, (r1+20)
	push r0
	ld r0, _g_met
	push r0
	ld r0, (bp+-2)
	mul r0, 32
	pop r1
	add r1, r0
	ld r0, (r1+22)
	ld r1, r0
	pop r0
	div r0, r1
	st r0, (bp+-4)
_L65850341_390:
	ld r0, (bp+-4)
	push r0
	ld r0, _str65850341_51
	push r0
	call _f_rel_num
	add sp, 4
	ld r0, _g_met
	push r0
	ld r0, (bp+-2)
	mul r0, 32
	pop r1
	add r1, r0
	ld r0, (r1+22)
	push r0
	ld r0, _str65850341_52
	push r0
	call _f_rel_num
	add sp, 4
	ld r0, 41
	push r0
	call _f_console_escreve
	add sp, 2
	ld r0, 32
	push r0
	call _f_console_escreve
	add sp, 2
	ld r0, _g_met
	push r0
	ld r0, (bp+-2)
	mul r0, 32
	pop r1
	add r1, r0
	ld r0, r1
	add r0, 8
	push r0
	ld r0, 0
	mul r0, 2
	pop r1
	add r1, r0
	ld r0, (r1)
	push r0
	call _f_console_imprime_int
	add sp, 2
	ld r0, 47
	push r0
	call _f_console_escreve
	add sp, 2
	ld r0, _g_met
	push r0
	ld r0, (bp+-2)
	mul r0, 32
	pop r1
	add r1, r0
	ld r0, r1
	add r0, 8
	push r0
	ld r0, 1
	mul r0, 2
	pop r1
	add r1, r0
	ld r0, (r1)
	push r0
	call _f_console_imprime_int
	add sp, 2
	ld r0, 47
	push r0
	call _f_console_escreve
	add sp, 2
	ld r0, _g_met
	push r0
	ld r0, (bp+-2)
	mul r0, 32
	pop r1
	add r1, r0
	ld r0, r1
	add r0, 8
	push r0
	ld r0, 2
	mul r0, 2
	pop r1
	add r1, r0
	ld r0, (r1)
	push r0
	call _f_console_imprime_int
	add sp, 2
	ld r0, 32
	push r0
	call _f_console_escreve
	add sp, 2
	ld r0, _g_met
	push r0
	ld r0, (bp+-2)
	mul r0, 32
	pop r1
	add r1, r0
	ld r0, r1
	add r0, 14
	push r0
	ld r0, 0
	mul r0, 2
	pop r1
	add r1, r0
	ld r0, (r1)
	push r0
	call _f_console_imprime_int
	add sp, 2
	ld r0, 47
	push r0
	call _f_console_escreve
	add sp, 2
	ld r0, _g_met
	push r0
	ld r0, (bp+-2)
	mul r0, 32
	pop r1
	add r1, r0
	ld r0, r1
	add r0, 14
	push r0
	ld r0, 1
	mul r0, 2
	pop r1
	add r1, r0
	ld r0, (r1)
	push r0
	call _f_console_imprime_int
	add sp, 2
	ld r0, 47
	push r0
	call _f_console_escreve
	add sp, 2
	ld r0, _g_met
	push r0
	ld r0, (bp+-2)
	mul r0, 32
	pop r1
	add r1, r0
	ld r0, r1
	add r0, 14
	push r0
	ld r0, 2
	mul r0, 2
	pop r1
	add r1, r0
	ld r0, (r1)
	push r0
	call _f_console_imprime_int
	add sp, 2
	ld r0, _g_met
	push r0
	ld r0, (bp+-2)
	mul r0, 32
	pop r1
	add r1, r0
	ld r0, (r1+28)
	push r0
	ld r0, _str65850341_53
	push r0
	call _f_rel_num
	add sp, 4
	ld r0, _g_met
	push r0
	ld r0, (bp+-2)
	mul r0, 32
	pop r1
	add r1, r0
	ld r0, (r1+30)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc gt, _L65850341_391
	ld r0, 0
	jmp _L65850341_392
_L65850341_391:
	ld r0, 1
_L65850341_392:
	cmp r0, 0
	jmpc eq, _L65850341_393
	ld r0, _g_met
	push r0
	ld r0, (bp+-2)
	mul r0, 32
	pop r1
	add r1, r0
	ld r0, (r1+30)
	push r0
	ld r0, _str65850341_54
	push r0
	call _f_rel_num
	add sp, 4
_L65850341_393:
	call _f_rel_nl
_L65850341_383:
_L65850341_377:
	ld r0, (bp+-2)
	push r0
	add r0, 1
	st r0, (bp+-2)
	pop r0
	jmp _L65850341_376
_L65850341_378:
	ld r0, _str65850341_55
	push r0
	call _f_console_imprime
	add sp, 2
	ld r0, 10
	push r0
	call _f_console_escreve
	add sp, 2
	ld sp, bp
	pop bp
	ret
_f_fila_entra:
	push bp
	ld bp, sp
	ld r0, _g_fila
	push r0
	ld r0, (_g_fila_n)
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, (bp+4)
	pop r1
	st r0, (r1)
	ld r0, (_g_fila_n)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (_g_fila_n)
	ld sp, bp
	pop bp
	ret
_f_fila_remove:
	push bp
	ld bp, sp
	sub sp, 4
	ld r0, 1
	xor r0, -1
	add r0, 1
	st r0, (bp+-4)
	ld r0, 0
	st r0, (bp+-2)
_L65850341_414:
	ld r0, (bp+-2)
	push r0
	ld r0, (_g_fila_n)
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L65850341_417
	ld r0, 0
	jmp _L65850341_418
_L65850341_417:
	ld r0, 1
_L65850341_418:
	cmp r0, 0
	jmpc eq, _L65850341_416
	ld r0, _g_fila
	push r0
	ld r0, (bp+-2)
	mul r0, 2
	pop r1
	add r1, r0
	ld r0, (r1)
	push r0
	ld r0, (bp+4)
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L65850341_421
	ld r0, 0
	jmp _L65850341_422
_L65850341_421:
	ld r0, 1
_L65850341_422:
	cmp r0, 0
	jmpc eq, _L65850341_420
	ld r0, (bp+-4)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L65850341_423
	ld r0, 0
	jmp _L65850341_424
_L65850341_423:
	ld r0, 1
_L65850341_424:
	cmp r0, 0
	jmpc eq, _L65850341_420
	ld r0, 1
	jmp _L65850341_419
_L65850341_420:
	ld r0, 0
_L65850341_419:
	cmp r0, 0
	jmpc eq, _L65850341_425
	ld r0, (bp+-2)
	st r0, (bp+-4)
_L65850341_425:
_L65850341_415:
	ld r0, (bp+-2)
	push r0
	add r0, 1
	st r0, (bp+-2)
	pop r0
	jmp _L65850341_414
_L65850341_416:
	ld r0, (bp+-4)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L65850341_426
	ld r0, 0
	jmp _L65850341_427
_L65850341_426:
	ld r0, 1
_L65850341_427:
	cmp r0, 0
	jmpc eq, _L65850341_428
	ld sp, bp
	pop bp
	ret
_L65850341_428:
	ld r0, (bp+-4)
	st r0, (bp+-2)
_L65850341_429:
	ld r0, (bp+-2)
	push r0
	ld r0, (_g_fila_n)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	sub r0, r1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L65850341_432
	ld r0, 0
	jmp _L65850341_433
_L65850341_432:
	ld r0, 1
_L65850341_433:
	cmp r0, 0
	jmpc eq, _L65850341_431
	ld r0, _g_fila
	push r0
	ld r0, (bp+-2)
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, _g_fila
	push r0
	ld r0, (bp+-2)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	mul r0, 2
	pop r1
	add r1, r0
	ld r0, (r1)
	pop r1
	st r0, (r1)
_L65850341_430:
	ld r0, (bp+-2)
	push r0
	add r0, 1
	st r0, (bp+-2)
	pop r0
	jmp _L65850341_429
_L65850341_431:
	ld r0, (_g_fila_n)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	sub r0, r1
	st r0, (_g_fila_n)
	ld sp, bp
	pop bp
	ret
_f_muda_estado:
	push bp
	ld bp, sp
	sub sp, 12
	ld r0, _g_tabela_processos
	push r0
	ld r0, (bp+4)
	mul r0, 48
	pop r1
	add r1, r0
	ld r0, (r1+2)
	st r0, (bp+-2)
	ld r0, (bp+-2)
	push r0
	ld r0, (bp+6)
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L65850341_491
	ld r0, 0
	jmp _L65850341_492
_L65850341_491:
	ld r0, 1
_L65850341_492:
	cmp r0, 0
	jmpc eq, _L65850341_493
	ld sp, bp
	pop bp
	ret
_L65850341_493:
	ld r0, _g_tabela_processos
	push r0
	ld r0, (bp+4)
	mul r0, 48
	pop r1
	add r1, r0
	ld r0, (r1)
	st r0, (bp+-4)
	call _f_so_tiques
	st r0, (bp+-6)
	ld r0, 0
	st r0, (bp+-12)
	ld r0, (bp+-4)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc gt, _L65850341_496
	ld r0, 0
	jmp _L65850341_497
_L65850341_496:
	ld r0, 1
_L65850341_497:
	cmp r0, 0
	jmpc eq, _L65850341_495
	ld r0, (bp+-4)
	push r0
	ld r0, 32
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L65850341_498
	ld r0, 0
	jmp _L65850341_499
_L65850341_498:
	ld r0, 1
_L65850341_499:
	cmp r0, 0
	jmpc eq, _L65850341_495
	ld r0, 1
	jmp _L65850341_494
_L65850341_495:
	ld r0, 0
_L65850341_494:
	cmp r0, 0
	jmpc eq, _L65850341_500
	ld r0, 1
	st r0, (bp+-12)
_L65850341_500:
	ld r0, (bp+-12)
	cmp r0, 0
	jmpc eq, _L65850341_501
	ld r0, (bp+-2)
	push r0
	call _f_idx_estado
	add sp, 2
	st r0, (bp+-8)
	ld r0, (bp+-8)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc ge, _L65850341_502
	ld r0, 0
	jmp _L65850341_503
_L65850341_502:
	ld r0, 1
_L65850341_503:
	cmp r0, 0
	jmpc eq, _L65850341_504
	ld r0, _g_met
	push r0
	ld r0, (bp+-4)
	mul r0, 32
	pop r1
	add r1, r0
	ld r0, r1
	add r0, 14
	push r0
	ld r0, (bp+-8)
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, _g_met
	push r0
	ld r0, (bp+-4)
	mul r0, 32
	pop r1
	add r1, r0
	ld r0, r1
	add r0, 14
	push r0
	ld r0, (bp+-8)
	mul r0, 2
	pop r1
	add r1, r0
	ld r0, (r1)
	push r0
	ld r0, (bp+-6)
	push r0
	ld r0, _g_met
	push r0
	ld r0, (bp+-4)
	mul r0, 32
	pop r1
	add r1, r0
	ld r0, (r1+4)
	ld r1, r0
	pop r0
	sub r0, r1
	ld r1, r0
	pop r0
	add r0, r1
	pop r1
	st r0, (r1)
_L65850341_504:
	ld r0, (bp+6)
	push r0
	call _f_idx_estado
	add sp, 2
	st r0, (bp+-8)
	ld r0, (bp+-8)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc ge, _L65850341_505
	ld r0, 0
	jmp _L65850341_506
_L65850341_505:
	ld r0, 1
_L65850341_506:
	cmp r0, 0
	jmpc eq, _L65850341_507
	ld r0, _g_met
	push r0
	ld r0, (bp+-4)
	mul r0, 32
	pop r1
	add r1, r0
	ld r0, r1
	add r0, 8
	push r0
	ld r0, (bp+-8)
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, _g_met
	push r0
	ld r0, (bp+-4)
	mul r0, 32
	pop r1
	add r1, r0
	ld r0, r1
	add r0, 8
	push r0
	ld r0, (bp+-8)
	mul r0, 2
	pop r1
	add r1, r0
	ld r0, (r1)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	pop r1
	st r0, (r1)
_L65850341_507:
	ld r0, _g_met
	push r0
	ld r0, (bp+-4)
	mul r0, 32
	pop r1
	add r1, r0
	push r1
	ld r0, (bp+-6)
	pop r1
	st r0, (r1+4)
	ld r0, (bp+-2)
	push r0
	ld r0, 4
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L65850341_510
	ld r0, 0
	jmp _L65850341_511
_L65850341_510:
	ld r0, 1
_L65850341_511:
	cmp r0, 0
	jmpc eq, _L65850341_509
	ld r0, (bp+6)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L65850341_512
	ld r0, 0
	jmp _L65850341_513
_L65850341_512:
	ld r0, 1
_L65850341_513:
	cmp r0, 0
	jmpc eq, _L65850341_509
	ld r0, 1
	jmp _L65850341_508
_L65850341_509:
	ld r0, 0
_L65850341_508:
	cmp r0, 0
	jmpc eq, _L65850341_514
	ld r0, _g_met
	push r0
	ld r0, (bp+-4)
	mul r0, 32
	pop r1
	add r1, r0
	push r1
	ld r0, 1
	pop r1
	st r0, (r1+26)
	ld r0, _g_met
	push r0
	ld r0, (bp+-4)
	mul r0, 32
	pop r1
	add r1, r0
	push r1
	ld r0, (bp+-6)
	pop r1
	st r0, (r1+24)
_L65850341_514:
	ld r0, (bp+-2)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L65850341_517
	ld r0, 0
	jmp _L65850341_518
_L65850341_517:
	ld r0, 1
_L65850341_518:
	cmp r0, 0
	jmpc eq, _L65850341_516
	ld r0, (bp+6)
	push r0
	ld r0, 2
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L65850341_519
	ld r0, 0
	jmp _L65850341_520
_L65850341_519:
	ld r0, 1
_L65850341_520:
	cmp r0, 0
	jmpc eq, _L65850341_516
	ld r0, 1
	jmp _L65850341_515
_L65850341_516:
	ld r0, 0
_L65850341_515:
	cmp r0, 0
	jmpc eq, _L65850341_521
	ld r0, _g_met
	push r0
	ld r0, (bp+-4)
	mul r0, 32
	pop r1
	add r1, r0
	ld r0, (r1+26)
	cmp r0, 0
	jmpc eq, _L65850341_522
	ld r0, _g_met
	push r0
	ld r0, (bp+-4)
	mul r0, 32
	pop r1
	add r1, r0
	push r1
	ld r0, _g_met
	push r0
	ld r0, (bp+-4)
	mul r0, 32
	pop r1
	add r1, r0
	ld r0, (r1+20)
	push r0
	ld r0, (bp+-6)
	push r0
	ld r0, _g_met
	push r0
	ld r0, (bp+-4)
	mul r0, 32
	pop r1
	add r1, r0
	ld r0, (r1+24)
	ld r1, r0
	pop r0
	sub r0, r1
	ld r1, r0
	pop r0
	add r0, r1
	pop r1
	st r0, (r1+20)
	ld r0, _g_met
	push r0
	ld r0, (bp+-4)
	mul r0, 32
	pop r1
	add r1, r0
	push r1
	ld r0, _g_met
	push r0
	ld r0, (bp+-4)
	mul r0, 32
	pop r1
	add r1, r0
	ld r0, (r1+22)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	pop r1
	st r0, (r1+22)
	ld r0, _g_met
	push r0
	ld r0, (bp+-4)
	mul r0, 32
	pop r1
	add r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+26)
_L65850341_522:
_L65850341_521:
	ld r0, (bp+6)
	push r0
	ld r0, 3
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L65850341_523
	ld r0, 0
	jmp _L65850341_524
_L65850341_523:
	ld r0, 1
_L65850341_524:
	cmp r0, 0
	jmpc eq, _L65850341_525
	ld r0, _g_met
	push r0
	ld r0, (bp+-4)
	mul r0, 32
	pop r1
	add r1, r0
	push r1
	ld r0, (bp+-6)
	pop r1
	st r0, (r1+2)
_L65850341_525:
_L65850341_501:
	ld r0, (bp+-2)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L65850341_526
	ld r0, 0
	jmp _L65850341_527
_L65850341_526:
	ld r0, 1
_L65850341_527:
	cmp r0, 0
	jmpc eq, _L65850341_528
	ld r0, (bp+4)
	push r0
	call _f_fila_remove
	add sp, 2
_L65850341_528:
	ld r0, (bp+-2)
	push r0
	ld r0, 2
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L65850341_529
	ld r0, 0
	jmp _L65850341_530
_L65850341_529:
	ld r0, 1
_L65850341_530:
	cmp r0, 0
	jmpc eq, _L65850341_531
	ld r0, (bp+6)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L65850341_534
	ld r0, 0
	jmp _L65850341_535
_L65850341_534:
	ld r0, 1
_L65850341_535:
	cmp r0, 0
	jmpc ne, _L65850341_533
	ld r0, (bp+6)
	push r0
	ld r0, 4
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L65850341_536
	ld r0, 0
	jmp _L65850341_537
_L65850341_536:
	ld r0, 1
_L65850341_537:
	cmp r0, 0
	jmpc ne, _L65850341_533
	ld r0, 0
	jmp _L65850341_532
_L65850341_533:
	ld r0, 1
_L65850341_532:
	cmp r0, 0
	jmpc eq, _L65850341_538
	ld r0, 3
	push r0
	ld r0, (_g_quantum_restante)
	ld r1, r0
	pop r0
	sub r0, r1
	st r0, (bp+-10)
	ld r0, (bp+-10)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L65850341_539
	ld r0, 0
	jmp _L65850341_540
_L65850341_539:
	ld r0, 1
_L65850341_540:
	cmp r0, 0
	jmpc eq, _L65850341_541
	ld r0, 0
	st r0, (bp+-10)
_L65850341_541:
	ld r0, (bp+-10)
	push r0
	ld r0, 3
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc gt, _L65850341_542
	ld r0, 0
	jmp _L65850341_543
_L65850341_542:
	ld r0, 1
_L65850341_543:
	cmp r0, 0
	jmpc eq, _L65850341_544
	ld r0, 3
	st r0, (bp+-10)
_L65850341_544:
	ld r0, _g_tabela_processos
	push r0
	ld r0, (bp+4)
	mul r0, 48
	pop r1
	add r1, r0
	push r1
	ld r0, _g_tabela_processos
	push r0
	ld r0, (bp+4)
	mul r0, 48
	pop r1
	add r1, r0
	ld r0, (r1+8)
	push r0
	ld r0, 1000
	push r0
	ld r0, (bp+-10)
	ld r1, r0
	pop r0
	mul r0, r1
	push r0
	ld r0, 3
	ld r1, r0
	pop r0
	div r0, r1
	ld r1, r0
	pop r0
	add r0, r1
	push r0
	ld r0, 2
	ld r1, r0
	pop r0
	div r0, r1
	pop r1
	st r0, (r1+8)
_L65850341_538:
_L65850341_531:
	ld r0, _g_tabela_processos
	push r0
	ld r0, (bp+4)
	mul r0, 48
	pop r1
	add r1, r0
	push r1
	ld r0, (bp+6)
	pop r1
	st r0, (r1+2)
	ld r0, (bp+6)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L65850341_545
	ld r0, 0
	jmp _L65850341_546
_L65850341_545:
	ld r0, 1
_L65850341_546:
	cmp r0, 0
	jmpc eq, _L65850341_547
	ld r0, (bp+4)
	push r0
	call _f_fila_entra
	add sp, 2
_L65850341_547:
	ld sp, bp
	pop bp
	ret
_f_escolhe_proximo:
	push bp
	ld bp, sp
	sub sp, 6
	ld r0, (_g_fila_n)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L65850341_551
	ld r0, 0
	jmp _L65850341_552
_L65850341_551:
	ld r0, 1
_L65850341_552:
	cmp r0, 0
	jmpc eq, _L65850341_553
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld sp, bp
	pop bp
	ret
_L65850341_553:
	ld r0, _g_fila
	push r0
	ld r0, 0
	mul r0, 2
	pop r1
	add r1, r0
	ld r0, (r1)
	st r0, (bp+-4)
	ld r0, (bp+-4)
	ld sp, bp
	pop bp
	ret
	ld sp, bp
	pop bp
	ret
_f_so_escalona:
	push bp
	ld bp, sp
	sub sp, 4
	ld r0, (_g_processo_atual)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc ge, _L65850341_564
	ld r0, 0
	jmp _L65850341_565
_L65850341_564:
	ld r0, 1
_L65850341_565:
	cmp r0, 0
	jmpc eq, _L65850341_566
	ld r0, _g_tabela_processos
	push r0
	ld r0, (_g_processo_atual)
	mul r0, 48
	pop r1
	add r1, r0
	ld r0, (r1+2)
	push r0
	ld r0, 2
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L65850341_567
	ld r0, 0
	jmp _L65850341_568
_L65850341_567:
	ld r0, 1
_L65850341_568:
	cmp r0, 0
	jmpc eq, _L65850341_569
	ld sp, bp
	pop bp
	ret
_L65850341_569:
_L65850341_566:
	call _f_escolhe_proximo
	st r0, (bp+-2)
	ld r0, (bp+-2)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L65850341_570
	ld r0, 0
	jmp _L65850341_571
_L65850341_570:
	ld r0, 1
_L65850341_571:
	cmp r0, 0
	jmpc eq, _L65850341_572
	ld r0, 1
	xor r0, -1
	add r0, 1
	st r0, (_g_processo_atual)
	ld sp, bp
	pop bp
	ret
_L65850341_572:
	call _f_so_tiques
	st r0, (bp+-4)
	ld r0, (_g_em_ocioso)
	cmp r0, 0
	jmpc eq, _L65850341_573
	ld r0, (_g_tempo_ocioso)
	push r0
	ld r0, (bp+-4)
	push r0
	ld r0, (_g_ocioso_desde)
	ld r1, r0
	pop r0
	sub r0, r1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (_g_tempo_ocioso)
	ld r0, 0
	st r0, (_g_em_ocioso)
_L65850341_573:
	ld r0, (bp+-2)
	st r0, (_g_processo_atual)
	ld r0, 2
	push r0
	ld r0, (bp+-2)
	push r0
	call _f_muda_estado
	add sp, 4
	ld r0, 3
	st r0, (_g_quantum_restante)
	ld sp, bp
	pop bp
	ret
_f_carrega_ocioso:
	push bp
	ld bp, sp
	sub sp, 4
	ld r0, 0
	st r0, (bp+-2)
_L65850341_579:
	ld r0, (bp+-2)
	push r0
	ld r0, 16
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L65850341_582
	ld r0, 0
	jmp _L65850341_583
_L65850341_582:
	ld r0, 1
_L65850341_583:
	cmp r0, 0
	jmpc eq, _L65850341_581
	ld r0, (bp+4)
	push r0
	ld r0, (bp+-2)
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1)
_L65850341_580:
	ld r0, (bp+-2)
	push r0
	add r0, 1
	st r0, (bp+-2)
	pop r0
	jmp _L65850341_579
_L65850341_581:
	ld r0, _f_ociosa
	st r0, (bp+-4)
	ld r0, (bp+4)
	push r0
	ld r0, 6
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, _g_pilha_ociosa
	push r0
	ld r0, 3
	mul r0, 2
	pop r1
	add r1, r0
	ld r0, r1
	pop r1
	st r0, (r1)
	ld r0, (bp+4)
	push r0
	ld r0, 7
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, (bp+-4)
	pop r1
	st r0, (r1)
	ld r0, (bp+4)
	push r0
	ld r0, 8
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1)
	ld sp, bp
	pop bp
	ret
_f_so_retoma:
	push bp
	ld bp, sp
	call _f_so_escalona
	ld r0, (_g_processo_atual)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L65850341_593
	ld r0, 0
	jmp _L65850341_594
_L65850341_593:
	ld r0, 1
_L65850341_594:
	cmp r0, 0
	jmpc eq, _L65850341_595
	call _f_ha_bloqueado_es
	cmp r0, 0
	jmpc eq, _L65850341_596
	ld r0, (_g_em_ocioso)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L65850341_597
	ld r0, 0
	jmp _L65850341_598
_L65850341_597:
	ld r0, 1
_L65850341_598:
	cmp r0, 0
	jmpc eq, _L65850341_599
	ld r0, 1
	st r0, (_g_em_ocioso)
	call _f_so_tiques
	st r0, (_g_ocioso_desde)
_L65850341_599:
	ld r0, (bp+4)
	push r0
	call _f_carrega_ocioso
	add sp, 2
	ld sp, bp
	pop bp
	ret
_L65850341_596:
	call _f_ha_bloqueado
	cmp r0, 0
	jmpc eq, _L65850341_600
	ld r0, _str65850341_58
	push r0
	call _f_encerra_sistema
	add sp, 2
	jmp _L65850341_601
_L65850341_600:
	ld r0, _str65850341_59
	push r0
	call _f_encerra_sistema
	add sp, 2
_L65850341_601:
	ld sp, bp
	pop bp
	ret
_L65850341_595:
	ld r0, (bp+4)
	push r0
	call _f_so_recupera_quadro
	add sp, 2
	ld sp, bp
	pop bp
	ret
_f_log_pid:
	push bp
	ld bp, sp
	ld sp, bp
	pop bp
	ret
_f_encerra_sistema:
	push bp
	ld bp, sp
	ld r0, 10
	push r0
	call _f_console_escreve
	add sp, 2
	ld r0, _str65850341_61
	push r0
	call _f_console_imprime
	add sp, 2
	ld r0, (bp+4)
	push r0
	call _f_console_imprime
	add sp, 2
	ld r0, 10
	push r0
	call _f_console_escreve
	add sp, 2
	call _f_met_fecha_tempos
	call _f_relatorio_final
	call _f_para_sistema
	ld sp, bp
	pop bp
	ret
_f_busca_indice_pid:
	push bp
	ld bp, sp
	sub sp, 2
	ld r0, 0
	st r0, (bp+-2)
_L65850341_619:
	ld r0, (bp+-2)
	push r0
	ld r0, 16
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L65850341_622
	ld r0, 0
	jmp _L65850341_623
_L65850341_622:
	ld r0, 1
_L65850341_623:
	cmp r0, 0
	jmpc eq, _L65850341_621
	ld r0, _g_tabela_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 48
	pop r1
	add r1, r0
	ld r0, (r1)
	push r0
	ld r0, (bp+4)
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L65850341_624
	ld r0, 0
	jmp _L65850341_625
_L65850341_624:
	ld r0, 1
_L65850341_625:
	cmp r0, 0
	jmpc eq, _L65850341_626
	ld r0, _g_tabela_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 48
	pop r1
	add r1, r0
	ld r0, (r1+2)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L65850341_627
	ld r0, 0
	jmp _L65850341_628
_L65850341_627:
	ld r0, 1
_L65850341_628:
	cmp r0, 0
	jmpc eq, _L65850341_629
	ld r0, (bp+-2)
	ld sp, bp
	pop bp
	ret
_L65850341_629:
	ld r0, _g_tabela_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 48
	pop r1
	add r1, r0
	ld r0, (r1+2)
	push r0
	ld r0, 2
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L65850341_630
	ld r0, 0
	jmp _L65850341_631
_L65850341_630:
	ld r0, 1
_L65850341_631:
	cmp r0, 0
	jmpc eq, _L65850341_632
	ld r0, (bp+-2)
	ld sp, bp
	pop bp
	ret
_L65850341_632:
	ld r0, _g_tabela_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 48
	pop r1
	add r1, r0
	ld r0, (r1+2)
	push r0
	ld r0, 4
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L65850341_633
	ld r0, 0
	jmp _L65850341_634
_L65850341_633:
	ld r0, 1
_L65850341_634:
	cmp r0, 0
	jmpc eq, _L65850341_635
	ld r0, (bp+-2)
	ld sp, bp
	pop bp
	ret
_L65850341_635:
_L65850341_626:
_L65850341_620:
	ld r0, (bp+-2)
	push r0
	add r0, 1
	st r0, (bp+-2)
	pop r0
	jmp _L65850341_619
_L65850341_621:
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld sp, bp
	pop bp
	ret
	ld sp, bp
	pop bp
	ret
_f_aloca_processo:
	push bp
	ld bp, sp
	sub sp, 8
	ld r0, (_g_proximo_pid)
	push r0
	ld r0, 32
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc ge, _L65850341_665
	ld r0, 0
	jmp _L65850341_666
_L65850341_665:
	ld r0, 1
_L65850341_666:
	cmp r0, 0
	jmpc eq, _L65850341_667
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld sp, bp
	pop bp
	ret
_L65850341_667:
	ld r0, 1
	xor r0, -1
	add r0, 1
	st r0, (bp+-8)
	ld r0, 0
	st r0, (bp+-2)
_L65850341_668:
	ld r0, (bp+-2)
	push r0
	ld r0, 16
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L65850341_671
	ld r0, 0
	jmp _L65850341_672
_L65850341_671:
	ld r0, 1
_L65850341_672:
	cmp r0, 0
	jmpc eq, _L65850341_670
	ld r0, (bp+-8)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L65850341_673
	ld r0, 0
	jmp _L65850341_674
_L65850341_673:
	ld r0, 1
_L65850341_674:
	cmp r0, 0
	jmpc eq, _L65850341_675
	ld r0, _g_tabela_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 48
	pop r1
	add r1, r0
	ld r0, (r1+2)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L65850341_678
	ld r0, 0
	jmp _L65850341_679
_L65850341_678:
	ld r0, 1
_L65850341_679:
	cmp r0, 0
	jmpc ne, _L65850341_677
	ld r0, _g_tabela_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 48
	pop r1
	add r1, r0
	ld r0, (r1+2)
	push r0
	ld r0, 3
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L65850341_680
	ld r0, 0
	jmp _L65850341_681
_L65850341_680:
	ld r0, 1
_L65850341_681:
	cmp r0, 0
	jmpc ne, _L65850341_677
	ld r0, 0
	jmp _L65850341_676
_L65850341_677:
	ld r0, 1
_L65850341_676:
	cmp r0, 0
	jmpc eq, _L65850341_682
	ld r0, (bp+-2)
	st r0, (bp+-8)
_L65850341_682:
_L65850341_675:
_L65850341_669:
	ld r0, (bp+-2)
	push r0
	add r0, 1
	st r0, (bp+-2)
	pop r0
	jmp _L65850341_668
_L65850341_670:
	ld r0, (bp+-8)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L65850341_683
	ld r0, 0
	jmp _L65850341_684
_L65850341_683:
	ld r0, 1
_L65850341_684:
	cmp r0, 0
	jmpc eq, _L65850341_685
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld sp, bp
	pop bp
	ret
_L65850341_685:
	ld r0, (bp+-8)
	st r0, (bp+-2)
	ld r0, _g_tabela_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 48
	pop r1
	add r1, r0
	push r1
	ld r0, (bp+4)
	pop r1
	st r0, (r1+10)
	ld r0, (bp+-2)
	push r0
	call _f_mem_cria_espaco
	add sp, 2
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L65850341_686
	ld r0, 0
	jmp _L65850341_687
_L65850341_686:
	ld r0, 1
_L65850341_687:
	cmp r0, 0
	jmpc eq, _L65850341_688
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld sp, bp
	pop bp
	ret
_L65850341_688:
	ld r0, (_g_proximo_pid)
	st r0, (bp+-6)
	ld r0, (_g_proximo_pid)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (_g_proximo_pid)
	ld r0, _g_tabela_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 48
	pop r1
	add r1, r0
	push r1
	ld r0, (bp+-6)
	pop r1
	st r0, (r1)
	ld r0, _g_tabela_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 48
	pop r1
	add r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+4)
	ld r0, _g_tabela_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 48
	pop r1
	add r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+6)
	ld r0, _g_tabela_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 48
	pop r1
	add r1, r0
	push r1
	ld r0, 500
	pop r1
	st r0, (r1+8)
	ld r0, 0
	st r0, (bp+-4)
_L65850341_689:
	ld r0, (bp+-4)
	push r0
	ld r0, 16
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L65850341_692
	ld r0, 0
	jmp _L65850341_693
_L65850341_692:
	ld r0, 1
_L65850341_693:
	cmp r0, 0
	jmpc eq, _L65850341_691
	ld r0, _g_tabela_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 48
	pop r1
	add r1, r0
	ld r0, r1
	add r0, 16
	push r0
	ld r0, (bp+-4)
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1)
_L65850341_690:
	ld r0, (bp+-4)
	push r0
	add r0, 1
	st r0, (bp+-4)
	pop r0
	jmp _L65850341_689
_L65850341_691:
	ld r0, _g_tabela_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 48
	pop r1
	add r1, r0
	ld r0, r1
	add r0, 16
	push r0
	ld r0, 6
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, 2
	push r0
	ld r0, 512
	ld r1, r0
	pop r0
	mul r0, r1
	pop r1
	st r0, (r1)
	ld r0, _g_tabela_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 48
	pop r1
	add r1, r0
	ld r0, r1
	add r0, 16
	push r0
	ld r0, 7
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1)
	ld r0, _g_tabela_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 48
	pop r1
	add r1, r0
	ld r0, r1
	add r0, 16
	push r0
	ld r0, 8
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, 16384
	pop r1
	st r0, (r1)
	ld r0, _g_tabela_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 48
	pop r1
	add r1, r0
	ld r0, r1
	add r0, 16
	push r0
	ld r0, 12
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, _g_tabela_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 48
	pop r1
	add r1, r0
	ld r0, (r1+12)
	pop r1
	st r0, (r1)
	ld r0, (bp+-6)
	push r0
	call _f_met_cria
	add sp, 2
	ld r0, 1
	push r0
	ld r0, (bp+-2)
	push r0
	call _f_muda_estado
	add sp, 4
	ld r0, (bp+-2)
	ld sp, bp
	pop bp
	ret
	ld sp, bp
	pop bp
	ret
_f_so_salva_quadro:
	push bp
	ld bp, sp
	sub sp, 2
	ld r0, (_g_processo_atual)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L65850341_702
	ld r0, 0
	jmp _L65850341_703
_L65850341_702:
	ld r0, 1
_L65850341_703:
	cmp r0, 0
	jmpc eq, _L65850341_704
	ld sp, bp
	pop bp
	ret
_L65850341_704:
	ld r0, 0
	st r0, (bp+-2)
_L65850341_705:
	ld r0, (bp+-2)
	push r0
	ld r0, 16
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L65850341_708
	ld r0, 0
	jmp _L65850341_709
_L65850341_708:
	ld r0, 1
_L65850341_709:
	cmp r0, 0
	jmpc eq, _L65850341_707
	ld r0, _g_tabela_processos
	push r0
	ld r0, (_g_processo_atual)
	mul r0, 48
	pop r1
	add r1, r0
	ld r0, r1
	add r0, 16
	push r0
	ld r0, (bp+-2)
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, (bp+4)
	push r0
	ld r0, (bp+-2)
	mul r0, 2
	pop r1
	add r1, r0
	ld r0, (r1)
	pop r1
	st r0, (r1)
_L65850341_706:
	ld r0, (bp+-2)
	push r0
	add r0, 1
	st r0, (bp+-2)
	pop r0
	jmp _L65850341_705
_L65850341_707:
	ld sp, bp
	pop bp
	ret
_f_so_recupera_quadro:
	push bp
	ld bp, sp
	sub sp, 2
	ld r0, (_g_processo_atual)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L65850341_718
	ld r0, 0
	jmp _L65850341_719
_L65850341_718:
	ld r0, 1
_L65850341_719:
	cmp r0, 0
	jmpc eq, _L65850341_720
	ld sp, bp
	pop bp
	ret
_L65850341_720:
	ld r0, 0
	st r0, (bp+-2)
_L65850341_721:
	ld r0, (bp+-2)
	push r0
	ld r0, 16
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L65850341_724
	ld r0, 0
	jmp _L65850341_725
_L65850341_724:
	ld r0, 1
_L65850341_725:
	cmp r0, 0
	jmpc eq, _L65850341_723
	ld r0, (bp+4)
	push r0
	ld r0, (bp+-2)
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, _g_tabela_processos
	push r0
	ld r0, (_g_processo_atual)
	mul r0, 48
	pop r1
	add r1, r0
	ld r0, r1
	add r0, 16
	push r0
	ld r0, (bp+-2)
	mul r0, 2
	pop r1
	add r1, r0
	ld r0, (r1)
	pop r1
	st r0, (r1)
_L65850341_722:
	ld r0, (bp+-2)
	push r0
	add r0, 1
	st r0, (bp+-2)
	pop r0
	jmp _L65850341_721
_L65850341_723:
	ld sp, bp
	pop bp
	ret
_f_so_bloqueia:
	push bp
	ld bp, sp
	ld r0, 4
	push r0
	ld r0, (_g_processo_atual)
	push r0
	call _f_muda_estado
	add sp, 4
	ld r0, _g_tabela_processos
	push r0
	ld r0, (_g_processo_atual)
	mul r0, 48
	pop r1
	add r1, r0
	push r1
	ld r0, (bp+4)
	pop r1
	st r0, (r1+4)
	ld r0, _g_tabela_processos
	push r0
	ld r0, (_g_processo_atual)
	mul r0, 48
	pop r1
	add r1, r0
	push r1
	ld r0, (bp+6)
	pop r1
	st r0, (r1+6)
	ld sp, bp
	pop bp
	ret
_f_so_desbloqueia:
	push bp
	ld bp, sp
	ld r0, _g_tabela_processos
	push r0
	ld r0, (bp+4)
	mul r0, 48
	pop r1
	add r1, r0
	ld r0, r1
	add r0, 16
	push r0
	ld r0, 0
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, (bp+6)
	pop r1
	st r0, (r1)
	ld r0, _g_tabela_processos
	push r0
	ld r0, (bp+4)
	mul r0, 48
	pop r1
	add r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+4)
	ld r0, 1
	push r0
	ld r0, (bp+4)
	push r0
	call _f_muda_estado
	add sp, 4
	ld sp, bp
	pop bp
	ret
_f_ha_bloqueado:
	push bp
	ld bp, sp
	sub sp, 2
	ld r0, 0
	st r0, (bp+-2)
_L65850341_734:
	ld r0, (bp+-2)
	push r0
	ld r0, 16
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L65850341_737
	ld r0, 0
	jmp _L65850341_738
_L65850341_737:
	ld r0, 1
_L65850341_738:
	cmp r0, 0
	jmpc eq, _L65850341_736
	ld r0, _g_tabela_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 48
	pop r1
	add r1, r0
	ld r0, (r1+2)
	push r0
	ld r0, 4
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L65850341_739
	ld r0, 0
	jmp _L65850341_740
_L65850341_739:
	ld r0, 1
_L65850341_740:
	cmp r0, 0
	jmpc eq, _L65850341_741
	ld r0, 1
	ld sp, bp
	pop bp
	ret
_L65850341_741:
_L65850341_735:
	ld r0, (bp+-2)
	push r0
	add r0, 1
	st r0, (bp+-2)
	pop r0
	jmp _L65850341_734
_L65850341_736:
	ld r0, 0
	ld sp, bp
	pop bp
	ret
	ld sp, bp
	pop bp
	ret
_f_ha_bloqueado_es:
	push bp
	ld bp, sp
	sub sp, 2
	ld r0, 0
	st r0, (bp+-2)
_L65850341_756:
	ld r0, (bp+-2)
	push r0
	ld r0, 16
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L65850341_759
	ld r0, 0
	jmp _L65850341_760
_L65850341_759:
	ld r0, 1
_L65850341_760:
	cmp r0, 0
	jmpc eq, _L65850341_758
	ld r0, _g_tabela_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 48
	pop r1
	add r1, r0
	ld r0, (r1+2)
	push r0
	ld r0, 4
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L65850341_761
	ld r0, 0
	jmp _L65850341_762
_L65850341_761:
	ld r0, 1
_L65850341_762:
	cmp r0, 0
	jmpc eq, _L65850341_763
	ld r0, _g_tabela_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 48
	pop r1
	add r1, r0
	ld r0, (r1+4)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L65850341_764
	ld r0, 0
	jmp _L65850341_765
_L65850341_764:
	ld r0, 1
_L65850341_765:
	cmp r0, 0
	jmpc eq, _L65850341_766
	ld r0, 1
	ld sp, bp
	pop bp
	ret
_L65850341_766:
	ld r0, _g_tabela_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 48
	pop r1
	add r1, r0
	ld r0, (r1+4)
	push r0
	ld r0, 2
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L65850341_767
	ld r0, 0
	jmp _L65850341_768
_L65850341_767:
	ld r0, 1
_L65850341_768:
	cmp r0, 0
	jmpc eq, _L65850341_769
	ld r0, 1
	ld sp, bp
	pop bp
	ret
_L65850341_769:
_L65850341_763:
_L65850341_757:
	ld r0, (bp+-2)
	push r0
	add r0, 1
	st r0, (bp+-2)
	pop r0
	jmp _L65850341_756
_L65850341_758:
	ld r0, 0
	ld sp, bp
	pop bp
	ret
	ld sp, bp
	pop bp
	ret
_f_trata_pendencias:
	push bp
	ld bp, sp
	sub sp, 2
	ld r0, 0
	st r0, (bp+-2)
_L65850341_787:
	ld r0, (bp+-2)
	push r0
	ld r0, 16
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L65850341_790
	ld r0, 0
	jmp _L65850341_791
_L65850341_790:
	ld r0, 1
_L65850341_791:
	cmp r0, 0
	jmpc eq, _L65850341_789
	ld r0, _g_tabela_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 48
	pop r1
	add r1, r0
	ld r0, (r1+2)
	push r0
	ld r0, 4
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L65850341_792
	ld r0, 0
	jmp _L65850341_793
_L65850341_792:
	ld r0, 1
_L65850341_793:
	cmp r0, 0
	jmpc eq, _L65850341_794
	ld r0, _g_tabela_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 48
	pop r1
	add r1, r0
	ld r0, (r1+4)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L65850341_795
	ld r0, 0
	jmp _L65850341_796
_L65850341_795:
	ld r0, 1
_L65850341_796:
	cmp r0, 0
	jmpc eq, _L65850341_797
	call _f_console_pronto_leitura
	cmp r0, 0
	jmpc eq, _L65850341_798
	call _f_console_le_caractere
	push r0
	ld r0, (bp+-2)
	push r0
	call _f_so_desbloqueia
	add sp, 4
_L65850341_798:
	jmp _L65850341_799
_L65850341_797:
	ld r0, _g_tabela_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 48
	pop r1
	add r1, r0
	ld r0, (r1+4)
	push r0
	ld r0, 2
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L65850341_800
	ld r0, 0
	jmp _L65850341_801
_L65850341_800:
	ld r0, 1
_L65850341_801:
	cmp r0, 0
	jmpc eq, _L65850341_802
	call _f_console_pronto_escrita
	cmp r0, 0
	jmpc eq, _L65850341_803
	ld r0, _g_tabela_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 48
	pop r1
	add r1, r0
	ld r0, (r1+6)
	push r0
	call _f_console_escreve
	add sp, 2
	ld r0, 0
	push r0
	ld r0, (bp+-2)
	push r0
	call _f_so_desbloqueia
	add sp, 4
_L65850341_803:
_L65850341_802:
_L65850341_799:
_L65850341_794:
_L65850341_788:
	ld r0, (bp+-2)
	push r0
	add r0, 1
	st r0, (bp+-2)
	pop r0
	jmp _L65850341_787
_L65850341_789:
	ld sp, bp
	pop bp
	ret
_f_so_cria:
	push bp
	ld bp, sp
	sub sp, 2
	ld r0, (bp+4)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L65850341_813
	ld r0, 0
	jmp _L65850341_814
_L65850341_813:
	ld r0, 1
_L65850341_814:
	cmp r0, 0
	jmpc eq, _L65850341_815
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld sp, bp
	pop bp
	ret
_L65850341_815:
	ld r0, (bp+4)
	push r0
	ld r0, 6
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc ge, _L65850341_816
	ld r0, 0
	jmp _L65850341_817
_L65850341_816:
	ld r0, 1
_L65850341_817:
	cmp r0, 0
	jmpc eq, _L65850341_818
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld sp, bp
	pop bp
	ret
_L65850341_818:
	ld r0, (bp+4)
	push r0
	call _f_aloca_processo
	add sp, 2
	st r0, (bp+-2)
	ld r0, (bp+-2)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L65850341_819
	ld r0, 0
	jmp _L65850341_820
_L65850341_819:
	ld r0, 1
_L65850341_820:
	cmp r0, 0
	jmpc eq, _L65850341_821
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld sp, bp
	pop bp
	ret
_L65850341_821:
	ld r0, _g_tabela_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 48
	pop r1
	add r1, r0
	ld r0, (r1)
	push r0
	ld r0, _str65850341_63
	push r0
	call _f_log_pid
	add sp, 4
	ld r0, _g_tabela_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 48
	pop r1
	add r1, r0
	ld r0, (r1)
	ld sp, bp
	pop bp
	ret
	ld sp, bp
	pop bp
	ret
_f_acorda_esperando:
	push bp
	ld bp, sp
	sub sp, 2
	ld r0, 0
	st r0, (bp+-2)
_L65850341_836:
	ld r0, (bp+-2)
	push r0
	ld r0, 16
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L65850341_839
	ld r0, 0
	jmp _L65850341_840
_L65850341_839:
	ld r0, 1
_L65850341_840:
	cmp r0, 0
	jmpc eq, _L65850341_838
	ld r0, _g_tabela_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 48
	pop r1
	add r1, r0
	ld r0, (r1+2)
	push r0
	ld r0, 4
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L65850341_841
	ld r0, 0
	jmp _L65850341_842
_L65850341_841:
	ld r0, 1
_L65850341_842:
	cmp r0, 0
	jmpc eq, _L65850341_843
	ld r0, _g_tabela_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 48
	pop r1
	add r1, r0
	ld r0, (r1+4)
	push r0
	ld r0, 3
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L65850341_844
	ld r0, 0
	jmp _L65850341_845
_L65850341_844:
	ld r0, 1
_L65850341_845:
	cmp r0, 0
	jmpc eq, _L65850341_846
	ld r0, _g_tabela_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 48
	pop r1
	add r1, r0
	ld r0, (r1+6)
	push r0
	ld r0, (bp+4)
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L65850341_847
	ld r0, 0
	jmp _L65850341_848
_L65850341_847:
	ld r0, 1
_L65850341_848:
	cmp r0, 0
	jmpc eq, _L65850341_849
	ld r0, 0
	push r0
	ld r0, (bp+-2)
	push r0
	call _f_so_desbloqueia
	add sp, 4
_L65850341_849:
_L65850341_846:
_L65850341_843:
_L65850341_837:
	ld r0, (bp+-2)
	push r0
	add r0, 1
	st r0, (bp+-2)
	pop r0
	jmp _L65850341_836
_L65850341_838:
	ld sp, bp
	pop bp
	ret
_f_so_mata:
	push bp
	ld bp, sp
	sub sp, 4
	ld r0, (bp+4)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L65850341_860
	ld r0, 0
	jmp _L65850341_861
_L65850341_860:
	ld r0, 1
_L65850341_861:
	cmp r0, 0
	jmpc eq, _L65850341_862
	ld r0, (_g_processo_atual)
	st r0, (bp+-2)
	jmp _L65850341_863
_L65850341_862:
	ld r0, (bp+4)
	push r0
	call _f_busca_indice_pid
	add sp, 2
	st r0, (bp+-2)
_L65850341_863:
	ld r0, (bp+-2)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L65850341_864
	ld r0, 0
	jmp _L65850341_865
_L65850341_864:
	ld r0, 1
_L65850341_865:
	cmp r0, 0
	jmpc eq, _L65850341_866
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld sp, bp
	pop bp
	ret
_L65850341_866:
	ld r0, _g_tabela_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 48
	pop r1
	add r1, r0
	ld r0, (r1)
	st r0, (bp+-4)
	ld r0, _g_tabela_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 48
	pop r1
	add r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+4)
	ld r0, 3
	push r0
	ld r0, (bp+-2)
	push r0
	call _f_muda_estado
	add sp, 4
	ld r0, (bp+-2)
	push r0
	call _f_mem_libera_processo
	add sp, 2
	ld r0, (bp+-4)
	push r0
	ld r0, _str65850341_66
	push r0
	call _f_log_pid
	add sp, 4
	ld r0, (bp+-4)
	push r0
	call _f_acorda_esperando
	add sp, 2
	ld r0, (bp+-4)
	push r0
	ld r0, (_g_pid_init)
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L65850341_867
	ld r0, 0
	jmp _L65850341_868
_L65850341_867:
	ld r0, 1
_L65850341_868:
	cmp r0, 0
	jmpc eq, _L65850341_869
	ld r0, _str65850341_67
	push r0
	call _f_encerra_sistema
	add sp, 2
_L65850341_869:
	ld r0, 0
	ld sp, bp
	pop bp
	ret
	ld sp, bp
	pop bp
	ret
_f_so_espera:
	push bp
	ld bp, sp
	ld r0, (bp+4)
	push r0
	ld r0, _g_tabela_processos
	push r0
	ld r0, (_g_processo_atual)
	mul r0, 48
	pop r1
	add r1, r0
	ld r0, (r1)
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L65850341_876
	ld r0, 0
	jmp _L65850341_877
_L65850341_876:
	ld r0, 1
_L65850341_877:
	cmp r0, 0
	jmpc eq, _L65850341_878
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld sp, bp
	pop bp
	ret
_L65850341_878:
	ld r0, (bp+4)
	push r0
	call _f_busca_indice_pid
	add sp, 2
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L65850341_879
	ld r0, 0
	jmp _L65850341_880
_L65850341_879:
	ld r0, 1
_L65850341_880:
	cmp r0, 0
	jmpc eq, _L65850341_881
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld sp, bp
	pop bp
	ret
_L65850341_881:
	ld r0, (bp+4)
	push r0
	ld r0, 3
	push r0
	call _f_so_bloqueia
	add sp, 4
	ld r0, 1
	ld sp, bp
	pop bp
	ret
	ld sp, bp
	pop bp
	ret
_f_trata_falta_codigo:
	push bp
	ld bp, sp
	sub sp, 8
	ld r0, (bp+6)
	push r0
	ld r0, 9
	ld r1, r0
	pop r0
	shr r0, r1
	push r0
	ld r0, 127
	ld r1, r0
	pop r0
	and r0, r1
	st r0, (bp+-2)
	ld r0, _g_tabela_processos
	push r0
	ld r0, (bp+4)
	mul r0, 48
	pop r1
	add r1, r0
	ld r0, (r1+12)
	push r0
	call _f_fisico
	add sp, 2
	st r0, (bp+-4)
	ld r0, (bp+-4)
	push r0
	ld r0, (bp+-2)
	mul r0, 2
	pop r1
	add r1, r0
	ld r0, (r1)
	st r0, (bp+-6)
	ld r0, (bp+-6)
	push r0
	ld r0, 13
	ld r1, r0
	pop r0
	shr r0, r1
	push r0
	ld r0, 7
	ld r1, r0
	pop r0
	and r0, r1
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc ne, _L65850341_891
	ld r0, 0
	jmp _L65850341_892
_L65850341_891:
	ld r0, 1
_L65850341_892:
	cmp r0, 0
	jmpc eq, _L65850341_893
	ld r0, 0
	ld sp, bp
	pop bp
	ret
_L65850341_893:
	ld r0, (bp+-2)
	push r0
	ld r0, _g_tabela_processos
	push r0
	ld r0, (bp+4)
	mul r0, 48
	pop r1
	add r1, r0
	ld r0, (r1+14)
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc ge, _L65850341_894
	ld r0, 0
	jmp _L65850341_895
_L65850341_894:
	ld r0, 1
_L65850341_895:
	cmp r0, 0
	jmpc eq, _L65850341_896
	ld r0, 0
	ld sp, bp
	pop bp
	ret
_L65850341_896:
	ld r0, (bp+-2)
	push r0
	ld r0, (bp+4)
	push r0
	call _f_carrega_pagina
	add sp, 4
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L65850341_897
	ld r0, 0
	jmp _L65850341_898
_L65850341_897:
	ld r0, 1
_L65850341_898:
	cmp r0, 0
	jmpc eq, _L65850341_899
	ld r0, 0
	ld sp, bp
	pop bp
	ret
_L65850341_899:
	ld r0, _g_tabela_processos
	push r0
	ld r0, (bp+4)
	mul r0, 48
	pop r1
	add r1, r0
	ld r0, (r1)
	st r0, (bp+-8)
	ld r0, _g_met
	push r0
	ld r0, (bp+-8)
	mul r0, 32
	pop r1
	add r1, r0
	push r1
	ld r0, _g_met
	push r0
	ld r0, (bp+-8)
	mul r0, 32
	pop r1
	add r1, r0
	ld r0, (r1+28)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	pop r1
	st r0, (r1+28)
	ld r0, (_g_faltas_total)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (_g_faltas_total)
	ld r0, 1
	ld sp, bp
	pop bp
	ret
	ld sp, bp
	pop bp
	ret
_f_diagnostico:
	push bp
	ld bp, sp
	ld r0, _str65850341_76
	push r0
	call _f_console_imprime
	add sp, 2
	ld r0, _g_tabela_processos
	push r0
	ld r0, (_g_processo_atual)
	mul r0, 48
	pop r1
	add r1, r0
	ld r0, (r1)
	push r0
	call _f_console_imprime_int
	add sp, 2
	ld r0, _str65850341_77
	push r0
	call _f_console_imprime
	add sp, 2
	ld r0, (bp+4)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L65850341_916
	ld r0, 0
	jmp _L65850341_917
_L65850341_916:
	ld r0, 1
_L65850341_917:
	cmp r0, 0
	jmpc eq, _L65850341_918
	ld r0, _str65850341_78
	push r0
	call _f_console_imprime
	add sp, 2
	jmp _L65850341_919
_L65850341_918:
	ld r0, (bp+4)
	push r0
	ld r0, 5
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L65850341_920
	ld r0, 0
	jmp _L65850341_921
_L65850341_920:
	ld r0, 1
_L65850341_921:
	cmp r0, 0
	jmpc eq, _L65850341_922
	ld r0, _str65850341_79
	push r0
	call _f_console_imprime
	add sp, 2
	jmp _L65850341_923
_L65850341_922:
	ld r0, (bp+4)
	push r0
	ld r0, 2
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L65850341_924
	ld r0, 0
	jmp _L65850341_925
_L65850341_924:
	ld r0, 1
_L65850341_925:
	cmp r0, 0
	jmpc eq, _L65850341_926
	ld r0, _str65850341_80
	push r0
	call _f_console_imprime
	add sp, 2
	jmp _L65850341_927
_L65850341_926:
	ld r0, (bp+4)
	push r0
	ld r0, 3
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L65850341_928
	ld r0, 0
	jmp _L65850341_929
_L65850341_928:
	ld r0, 1
_L65850341_929:
	cmp r0, 0
	jmpc eq, _L65850341_930
	ld r0, _str65850341_81
	push r0
	call _f_console_imprime
	add sp, 2
	jmp _L65850341_931
_L65850341_930:
	ld r0, _str65850341_82
	push r0
	call _f_console_imprime
	add sp, 2
_L65850341_931:
_L65850341_927:
_L65850341_923:
_L65850341_919:
	ld r0, _str65850341_83
	push r0
	call _f_console_imprime
	add sp, 2
	ld r0, (bp+6)
	push r0
	call _f_console_imprime_int
	add sp, 2
	ld r0, 10
	push r0
	call _f_console_escreve
	add sp, 2
	ld sp, bp
	pop bp
	ret
_f_so_excecao:
	push bp
	ld bp, sp
	sub sp, 4
	ld r0, _g_cont_int
	push r0
	ld r0, (bp+4)
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, _g_cont_int
	push r0
	ld r0, (bp+4)
	mul r0, 2
	pop r1
	add r1, r0
	ld r0, (r1)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	pop r1
	st r0, (r1)
	ld r0, (_g_processo_atual)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L65850341_946
	ld r0, 0
	jmp _L65850341_947
_L65850341_946:
	ld r0, 1
_L65850341_947:
	cmp r0, 0
	jmpc eq, _L65850341_948
	ld r0, _str65850341_87
	push r0
	call _f_console_imprime
	add sp, 2
	ld r0, (bp+4)
	push r0
	call _f_console_imprime_int
	add sp, 2
	ld r0, _str65850341_88
	push r0
	call _f_console_imprime
	add sp, 2
	ld r0, _str65850341_89
	push r0
	call _f_encerra_sistema
	add sp, 2
	ld sp, bp
	pop bp
	ret
_L65850341_948:
	ld r0, (bp+6)
	push r0
	call _f_so_salva_quadro
	add sp, 2
	ld r0, (bp+6)
	push r0
	ld r0, 7
	mul r0, 2
	pop r1
	add r1, r0
	ld r0, (r1)
	st r0, (bp+-2)
	ld r0, (bp+4)
	push r0
	ld r0, 5
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L65850341_949
	ld r0, 0
	jmp _L65850341_950
_L65850341_949:
	ld r0, 1
_L65850341_950:
	cmp r0, 0
	jmpc eq, _L65850341_951
	ld r0, (bp+-2)
	push r0
	ld r0, (_g_processo_atual)
	push r0
	call _f_trata_falta_codigo
	add sp, 4
	cmp r0, 0
	jmpc eq, _L65850341_952
	ld r0, (bp+6)
	push r0
	call _f_so_retoma
	add sp, 2
	ld sp, bp
	pop bp
	ret
_L65850341_952:
_L65850341_951:
	ld r0, _g_tabela_processos
	push r0
	ld r0, (_g_processo_atual)
	mul r0, 48
	pop r1
	add r1, r0
	ld r0, (r1)
	st r0, (bp+-4)
	ld r0, (_g_mortes_excecao)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (_g_mortes_excecao)
	ld r0, (bp+-4)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc gt, _L65850341_955
	ld r0, 0
	jmp _L65850341_956
_L65850341_955:
	ld r0, 1
_L65850341_956:
	cmp r0, 0
	jmpc eq, _L65850341_954
	ld r0, (bp+-4)
	push r0
	ld r0, 32
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L65850341_957
	ld r0, 0
	jmp _L65850341_958
_L65850341_957:
	ld r0, 1
_L65850341_958:
	cmp r0, 0
	jmpc eq, _L65850341_954
	ld r0, 1
	jmp _L65850341_953
_L65850341_954:
	ld r0, 0
_L65850341_953:
	cmp r0, 0
	jmpc eq, _L65850341_959
	ld r0, _g_met
	push r0
	ld r0, (bp+-4)
	mul r0, 32
	pop r1
	add r1, r0
	push r1
	ld r0, (bp+4)
	pop r1
	st r0, (r1+30)
_L65850341_959:
	ld r0, 0
	push r0
	call _f_so_mata
	add sp, 2
	ld r0, (bp+6)
	push r0
	call _f_so_retoma
	add sp, 2
	ld sp, bp
	pop bp
	ret
_f_so_chamada:
	push bp
	ld bp, sp
	sub sp, 2
	ld r0, 1
	xor r0, -1
	add r0, 1
	st r0, (bp+-2)
	ld r0, _g_cont_int
	push r0
	ld r0, 7
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, _g_cont_int
	push r0
	ld r0, 7
	mul r0, 2
	pop r1
	add r1, r0
	ld r0, (r1)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	pop r1
	st r0, (r1)
	ld r0, (bp+12)
	push r0
	call _f_so_salva_quadro
	add sp, 2
	ld r0, (bp+4)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L65850341_993
	ld r0, 0
	jmp _L65850341_994
_L65850341_993:
	ld r0, 1
_L65850341_994:
	cmp r0, 0
	jmpc eq, _L65850341_995
	call _f_console_pronto_leitura
	cmp r0, 0
	jmpc eq, _L65850341_996
	call _f_console_le_caractere
	st r0, (bp+-2)
	jmp _L65850341_997
_L65850341_996:
	ld r0, 0
	push r0
	ld r0, 1
	push r0
	call _f_so_bloqueia
	add sp, 4
_L65850341_997:
	jmp _L65850341_998
_L65850341_995:
	ld r0, (bp+4)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L65850341_999
	ld r0, 0
	jmp _L65850341_1000
_L65850341_999:
	ld r0, 1
_L65850341_1000:
	cmp r0, 0
	jmpc eq, _L65850341_1001
	call _f_console_pronto_escrita
	cmp r0, 0
	jmpc eq, _L65850341_1002
	ld r0, (bp+6)
	push r0
	call _f_console_escreve
	add sp, 2
	ld r0, 0
	st r0, (bp+-2)
	jmp _L65850341_1003
_L65850341_1002:
	ld r0, (bp+6)
	push r0
	ld r0, 2
	push r0
	call _f_so_bloqueia
	add sp, 4
_L65850341_1003:
	jmp _L65850341_1004
_L65850341_1001:
	ld r0, (bp+4)
	push r0
	ld r0, 2
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L65850341_1005
	ld r0, 0
	jmp _L65850341_1006
_L65850341_1005:
	ld r0, 1
_L65850341_1006:
	cmp r0, 0
	jmpc eq, _L65850341_1007
	ld r0, (bp+6)
	push r0
	call _f_so_cria
	add sp, 2
	st r0, (bp+-2)
	jmp _L65850341_1008
_L65850341_1007:
	ld r0, (bp+4)
	push r0
	ld r0, 3
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L65850341_1009
	ld r0, 0
	jmp _L65850341_1010
_L65850341_1009:
	ld r0, 1
_L65850341_1010:
	cmp r0, 0
	jmpc eq, _L65850341_1011
	ld r0, (bp+6)
	push r0
	call _f_so_mata
	add sp, 2
	st r0, (bp+-2)
	jmp _L65850341_1012
_L65850341_1011:
	ld r0, (bp+4)
	push r0
	ld r0, 4
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L65850341_1013
	ld r0, 0
	jmp _L65850341_1014
_L65850341_1013:
	ld r0, 1
_L65850341_1014:
	cmp r0, 0
	jmpc eq, _L65850341_1015
	ld r0, (bp+6)
	push r0
	call _f_so_espera
	add sp, 2
	st r0, (bp+-2)
	ld r0, (bp+-2)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc gt, _L65850341_1016
	ld r0, 0
	jmp _L65850341_1017
_L65850341_1016:
	ld r0, 1
_L65850341_1017:
	cmp r0, 0
	jmpc eq, _L65850341_1018
	ld r0, 0
	st r0, (bp+-2)
_L65850341_1018:
	jmp _L65850341_1019
_L65850341_1015:
	ld r0, (bp+4)
	push r0
	ld r0, 5
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L65850341_1020
	ld r0, 0
	jmp _L65850341_1021
_L65850341_1020:
	ld r0, 1
_L65850341_1021:
	cmp r0, 0
	jmpc eq, _L65850341_1022
	ld r0, _g_tabela_processos
	push r0
	ld r0, (_g_processo_atual)
	mul r0, 48
	pop r1
	add r1, r0
	ld r0, (r1)
	st r0, (bp+-2)
_L65850341_1022:
_L65850341_1019:
_L65850341_1012:
_L65850341_1008:
_L65850341_1004:
_L65850341_998:
	ld r0, _g_tabela_processos
	push r0
	ld r0, (_g_processo_atual)
	mul r0, 48
	pop r1
	add r1, r0
	ld r0, (r1+2)
	push r0
	ld r0, 2
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L65850341_1023
	ld r0, 0
	jmp _L65850341_1024
_L65850341_1023:
	ld r0, 1
_L65850341_1024:
	cmp r0, 0
	jmpc eq, _L65850341_1025
	ld r0, _g_tabela_processos
	push r0
	ld r0, (_g_processo_atual)
	mul r0, 48
	pop r1
	add r1, r0
	ld r0, r1
	add r0, 16
	push r0
	ld r0, 0
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, (bp+-2)
	pop r1
	st r0, (r1)
_L65850341_1025:
	call _f_trata_pendencias
	ld r0, (bp+12)
	push r0
	call _f_so_retoma
	add sp, 2
	ld r0, (bp+12)
	push r0
	ld r0, 0
	mul r0, 2
	pop r1
	add r1, r0
	ld r0, (r1)
	ld sp, bp
	pop bp
	ret
	ld sp, bp
	pop bp
	ret
_f_so_trata_relogio:
	push bp
	ld bp, sp
	sub sp, 4
	ld r0, _g_cont_int
	push r0
	ld r0, 10
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, _g_cont_int
	push r0
	ld r0, 10
	mul r0, 2
	pop r1
	add r1, r0
	ld r0, (r1)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	pop r1
	st r0, (r1)
	call _f_mem_envelhece
	ld r0, (_g_processo_atual)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc ge, _L65850341_1053
	ld r0, 0
	jmp _L65850341_1054
_L65850341_1053:
	ld r0, 1
_L65850341_1054:
	cmp r0, 0
	jmpc eq, _L65850341_1055
	ld r0, (bp+4)
	push r0
	call _f_so_salva_quadro
	add sp, 2
	ld r0, (_g_quantum_restante)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	sub r0, r1
	st r0, (_g_quantum_restante)
_L65850341_1055:
	call _f_trata_pendencias
	ld r0, (_g_processo_atual)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc ge, _L65850341_1056
	ld r0, 0
	jmp _L65850341_1057
_L65850341_1056:
	ld r0, 1
_L65850341_1057:
	cmp r0, 0
	jmpc eq, _L65850341_1058
	ld r0, _g_tabela_processos
	push r0
	ld r0, (_g_processo_atual)
	mul r0, 48
	pop r1
	add r1, r0
	ld r0, (r1+2)
	push r0
	ld r0, 2
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L65850341_1061
	ld r0, 0
	jmp _L65850341_1062
_L65850341_1061:
	ld r0, 1
_L65850341_1062:
	cmp r0, 0
	jmpc eq, _L65850341_1060
	ld r0, (_g_quantum_restante)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc le, _L65850341_1063
	ld r0, 0
	jmp _L65850341_1064
_L65850341_1063:
	ld r0, 1
_L65850341_1064:
	cmp r0, 0
	jmpc eq, _L65850341_1060
	ld r0, 1
	jmp _L65850341_1059
_L65850341_1060:
	ld r0, 0
_L65850341_1059:
	cmp r0, 0
	jmpc eq, _L65850341_1065
	ld r0, (_g_fila_n)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc gt, _L65850341_1066
	ld r0, 0
	jmp _L65850341_1067
_L65850341_1066:
	ld r0, 1
_L65850341_1067:
	cmp r0, 0
	jmpc eq, _L65850341_1068
	ld r0, (_g_processo_atual)
	st r0, (bp+-2)
	ld r0, _g_tabela_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 48
	pop r1
	add r1, r0
	ld r0, (r1)
	st r0, (bp+-4)
	ld r0, 1
	push r0
	ld r0, (bp+-2)
	push r0
	call _f_muda_estado
	add sp, 4
	call _f_so_escalona
	ld r0, (_g_processo_atual)
	push r0
	ld r0, (bp+-2)
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc ne, _L65850341_1069
	ld r0, 0
	jmp _L65850341_1070
_L65850341_1069:
	ld r0, 1
_L65850341_1070:
	cmp r0, 0
	jmpc eq, _L65850341_1071
	ld r0, (_g_preempcoes_total)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (_g_preempcoes_total)
	ld r0, (bp+-4)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc gt, _L65850341_1074
	ld r0, 0
	jmp _L65850341_1075
_L65850341_1074:
	ld r0, 1
_L65850341_1075:
	cmp r0, 0
	jmpc eq, _L65850341_1073
	ld r0, (bp+-4)
	push r0
	ld r0, 32
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L65850341_1076
	ld r0, 0
	jmp _L65850341_1077
_L65850341_1076:
	ld r0, 1
_L65850341_1077:
	cmp r0, 0
	jmpc eq, _L65850341_1073
	ld r0, 1
	jmp _L65850341_1072
_L65850341_1073:
	ld r0, 0
_L65850341_1072:
	cmp r0, 0
	jmpc eq, _L65850341_1078
	ld r0, _g_met
	push r0
	ld r0, (bp+-4)
	mul r0, 32
	pop r1
	add r1, r0
	push r1
	ld r0, _g_met
	push r0
	ld r0, (bp+-4)
	mul r0, 32
	pop r1
	add r1, r0
	ld r0, (r1+6)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	pop r1
	st r0, (r1+6)
_L65850341_1078:
_L65850341_1071:
	jmp _L65850341_1079
_L65850341_1068:
	ld r0, 3
	st r0, (_g_quantum_restante)
_L65850341_1079:
_L65850341_1065:
_L65850341_1058:
	ld r0, (bp+4)
	push r0
	call _f_so_retoma
	add sp, 2
	ld sp, bp
	pop bp
	ret
_f_inicializa_processos:
	push bp
	ld bp, sp
	sub sp, 4
	ld r0, 0
	st r0, (bp+-2)
_L65850341_1088:
	ld r0, (bp+-2)
	push r0
	ld r0, 16
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L65850341_1091
	ld r0, 0
	jmp _L65850341_1092
_L65850341_1091:
	ld r0, 1
_L65850341_1092:
	cmp r0, 0
	jmpc eq, _L65850341_1090
	ld r0, _g_tabela_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 48
	pop r1
	add r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+2)
	ld r0, _g_tabela_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 48
	pop r1
	add r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+4)
	ld r0, _g_tabela_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 48
	pop r1
	add r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1)
	ld r0, _g_tabela_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 48
	pop r1
	add r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+12)
_L65850341_1089:
	ld r0, (bp+-2)
	push r0
	add r0, 1
	st r0, (bp+-2)
	pop r0
	jmp _L65850341_1088
_L65850341_1090:
	ld r0, 1
	xor r0, -1
	add r0, 1
	st r0, (_g_processo_atual)
	ld r0, 0
	st r0, (_g_fila_n)
	ld r0, _str65850341_93
	push r0
	call _f_console_imprime
	add sp, 2
	call _f_mem_inicia
	ld r0, 0
	push r0
	call _f_aloca_processo
	add sp, 2
	st r0, (bp+-4)
	ld r0, (bp+-4)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L65850341_1093
	ld r0, 0
	jmp _L65850341_1094
_L65850341_1093:
	ld r0, 1
_L65850341_1094:
	cmp r0, 0
	jmpc eq, _L65850341_1095
	ld r0, _str65850341_94
	push r0
	call _f_console_imprime
	add sp, 2
	call _f_para_sistema
_L65850341_1095:
	ld r0, _g_tabela_processos
	push r0
	ld r0, (bp+-4)
	mul r0, 48
	pop r1
	add r1, r0
	ld r0, (r1)
	st r0, (_g_pid_init)
	ld r0, (_g_pid_init)
	push r0
	ld r0, _str65850341_95
	push r0
	call _f_log_pid
	add sp, 4
	call _f_so_escalona
	ld r0, (bp+4)
	push r0
	call _f_so_recupera_quadro
	add sp, 2
	ld sp, bp
	pop bp
	ret

.data
_g_tabela_processos:
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
_g_proximo_pid:
	.dw 1
_g_processo_atual:
	.dw -1
_g_pid_init:
	.dw 0
_g_quantum_restante:
	.dw 0
_g_fila:
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
_g_fila_n:
	.dw 0
_g_met:
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
_g_cont_int:
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
_g_preempcoes_total:
	.dw 0
_g_tempo_ocioso:
	.dw 0
_g_em_ocioso:
	.dw 0
_g_ocioso_desde:
	.dw 0
_g_linhas_pag:
	.dw 0
_g_pilha_ociosa:
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
_g_relogio_limite:
	.dw 20000
_g_qd_uso:
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
_g_qd_dono:
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
_g_qd_pag:
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
_g_qd_chegada:
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
_g_qd_cont:
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
_g_pool_max:
	.dw 0
_g_quadros_usados:
	.dw 0
_g_quadros_pico:
	.dw 0
_g_serie_carga:
	.dw 0
_g_faltas_total:
	.dw 0
_g_substituicoes:
	.dw 0
_g_leituras_disco:
	.dw 0
_g_escritas_disco:
	.dw 0
_g_mortes_excecao:
	.dw 0

; ----- literais de string -----
_str65850341_0:
	.db 45, 45, 32, 69, 60, 101, 110, 116, 101, 114, 62, 32, 99, 111, 110, 116, 105, 110, 117, 97, 32, 45, 45, 0
_str65850341_1:
	.db 45, 45, 32, 69, 60, 101, 110, 116, 101, 114, 62, 32, 99, 111, 110, 116, 105, 110, 117, 97, 32, 45, 45, 0
_str65850341_2:
	.db 82, 79, 85, 78, 68, 45, 82, 79, 66, 73, 78, 0
_str65850341_3:
	.db 32, 113, 61, 0
_str65850341_4:
	.db 32, 99, 114, 105, 97, 100, 111, 115, 61, 0
_str65850341_5:
	.db 32, 112, 114, 101, 101, 109, 112, 99, 61, 0
_str65850341_6:
	.db 116, 111, 116, 97, 108, 61, 0
_str65850341_7:
	.db 32, 111, 99, 105, 111, 115, 111, 61, 0
_str65850341_8:
	.db 32, 124, 32, 105, 110, 116, 32, 114, 101, 108, 61, 0
_str65850341_9:
	.db 32, 115, 121, 115, 61, 0
_str65850341_10:
	.db 32, 99, 111, 110, 61, 0
_str65850341_11:
	.db 100, 101, 109, 97, 110, 100, 97, 32, 0
_str65850341_12:
	.db 76, 82, 85, 0
_str65850341_13:
	.db 32, 112, 111, 111, 108, 61, 0
_str65850341_14:
	.db 32, 112, 105, 99, 111, 61, 0
_str65850341_15:
	.db 102, 97, 108, 116, 97, 115, 61, 0
_str65850341_16:
	.db 32, 115, 117, 98, 115, 116, 61, 0
_str65850341_17:
	.db 32, 100, 105, 115, 99, 111, 61, 0
_str65850341_18:
	.db 32, 109, 111, 114, 116, 101, 115, 61, 0
_str65850341_19:
	.db 112, 105, 100, 32, 114, 101, 116, 32, 112, 114, 101, 32, 114, 101, 115, 112, 40, 110, 41, 32, 101, 110, 116, 32, 80, 47, 66, 47, 69, 32, 116, 101, 109, 112, 111, 32, 80, 47, 66, 47, 69, 32, 102, 97, 108, 116, 0
_str65850341_20:
	.db 112, 0
_str65850341_21:
	.db 32, 0
_str65850341_22:
	.db 32, 118, 105, 118, 111, 0
_str65850341_23:
	.db 32, 0
_str65850341_24:
	.db 32, 0
_str65850341_25:
	.db 40, 0
_str65850341_26:
	.db 32, 102, 0
_str65850341_27:
	.db 32, 88, 0
_str65850341_28:
	.db 61, 61, 61, 32, 70, 73, 77, 32, 61, 61, 61, 0
_str65850341_29:
	.db 82, 79, 85, 78, 68, 45, 82, 79, 66, 73, 78, 0
_str65850341_30:
	.db 32, 113, 61, 0
_str65850341_31:
	.db 32, 99, 114, 105, 97, 100, 111, 115, 61, 0
_str65850341_32:
	.db 32, 112, 114, 101, 101, 109, 112, 99, 61, 0
_str65850341_33:
	.db 116, 111, 116, 97, 108, 61, 0
_str65850341_34:
	.db 32, 111, 99, 105, 111, 115, 111, 61, 0
_str65850341_35:
	.db 32, 124, 32, 105, 110, 116, 32, 114, 101, 108, 61, 0
_str65850341_36:
	.db 32, 115, 121, 115, 61, 0
_str65850341_37:
	.db 32, 99, 111, 110, 61, 0
_str65850341_38:
	.db 100, 101, 109, 97, 110, 100, 97, 32, 0
_str65850341_39:
	.db 76, 82, 85, 0
_str65850341_40:
	.db 32, 112, 111, 111, 108, 61, 0
_str65850341_41:
	.db 32, 112, 105, 99, 111, 61, 0
_str65850341_42:
	.db 102, 97, 108, 116, 97, 115, 61, 0
_str65850341_43:
	.db 32, 115, 117, 98, 115, 116, 61, 0
_str65850341_44:
	.db 32, 100, 105, 115, 99, 111, 61, 0
_str65850341_45:
	.db 32, 109, 111, 114, 116, 101, 115, 61, 0
_str65850341_46:
	.db 112, 105, 100, 32, 114, 101, 116, 32, 112, 114, 101, 32, 114, 101, 115, 112, 40, 110, 41, 32, 101, 110, 116, 32, 80, 47, 66, 47, 69, 32, 116, 101, 109, 112, 111, 32, 80, 47, 66, 47, 69, 32, 102, 97, 108, 116, 0
_str65850341_47:
	.db 112, 0
_str65850341_48:
	.db 32, 0
_str65850341_49:
	.db 32, 118, 105, 118, 111, 0
_str65850341_50:
	.db 32, 0
_str65850341_51:
	.db 32, 0
_str65850341_52:
	.db 40, 0
_str65850341_53:
	.db 32, 102, 0
_str65850341_54:
	.db 32, 88, 0
_str65850341_55:
	.db 61, 61, 61, 32, 70, 73, 77, 32, 61, 61, 61, 0
_str65850341_56:
	.db 100, 101, 97, 100, 108, 111, 99, 107, 58, 32, 116, 111, 100, 111, 115, 32, 101, 115, 112, 101, 114, 97, 110, 100, 111, 32, 117, 110, 115, 32, 97, 111, 115, 32, 111, 117, 116, 114, 111, 115, 0
_str65850341_57:
	.db 110, 101, 110, 104, 117, 109, 32, 112, 114, 111, 99, 101, 115, 115, 111, 32, 114, 101, 115, 116, 97, 110, 116, 101, 58, 32, 102, 105, 109, 0
_str65850341_58:
	.db 100, 101, 97, 100, 108, 111, 99, 107, 58, 32, 116, 111, 100, 111, 115, 32, 101, 115, 112, 101, 114, 97, 110, 100, 111, 32, 117, 110, 115, 32, 97, 111, 115, 32, 111, 117, 116, 114, 111, 115, 0
_str65850341_59:
	.db 110, 101, 110, 104, 117, 109, 32, 112, 114, 111, 99, 101, 115, 115, 111, 32, 114, 101, 115, 116, 97, 110, 116, 101, 58, 32, 102, 105, 109, 0
_str65850341_60:
	.db 91, 83, 79, 93, 32, 0
_str65850341_61:
	.db 91, 83, 79, 93, 32, 0
_str65850341_62:
	.db 99, 114, 105, 97, 100, 111, 32, 112, 105, 100, 32, 0
_str65850341_63:
	.db 99, 114, 105, 97, 100, 111, 32, 112, 105, 100, 32, 0
_str65850341_64:
	.db 109, 111, 114, 116, 111, 32, 112, 105, 100, 32, 0
_str65850341_65:
	.db 105, 110, 105, 116, 32, 109, 111, 114, 114, 101, 117, 58, 32, 102, 105, 109, 0
_str65850341_66:
	.db 109, 111, 114, 116, 111, 32, 112, 105, 100, 32, 0
_str65850341_67:
	.db 105, 110, 105, 116, 32, 109, 111, 114, 114, 101, 117, 58, 32, 102, 105, 109, 0
_str65850341_68:
	.db 91, 83, 79, 93, 32, 112, 105, 100, 32, 0
_str65850341_69:
	.db 32, 116, 101, 114, 109, 105, 110, 97, 100, 111, 58, 32, 0
_str65850341_70:
	.db 101, 115, 99, 114, 105, 116, 97, 32, 101, 109, 32, 112, 97, 103, 105, 110, 97, 32, 115, 111, 109, 101, 110, 116, 101, 32, 108, 101, 105, 116, 117, 114, 97, 32, 40, 105, 110, 116, 32, 49, 41, 0
_str65850341_71:
	.db 112, 97, 103, 105, 110, 97, 32, 97, 117, 115, 101, 110, 116, 101, 47, 97, 99, 101, 115, 115, 111, 32, 105, 110, 118, 97, 108, 105, 100, 111, 32, 40, 105, 110, 116, 32, 53, 41, 0
_str65850341_72:
	.db 105, 110, 115, 116, 114, 117, 99, 97, 111, 32, 112, 114, 105, 118, 105, 108, 101, 103, 105, 97, 100, 97, 32, 40, 105, 110, 116, 32, 50, 41, 0
_str65850341_73:
	.db 100, 105, 118, 105, 115, 97, 111, 32, 112, 111, 114, 32, 122, 101, 114, 111, 32, 40, 105, 110, 116, 32, 51, 41, 0
_str65850341_74:
	.db 105, 110, 115, 116, 114, 117, 99, 97, 111, 32, 105, 108, 101, 103, 97, 108, 32, 40, 105, 110, 116, 32, 52, 41, 0
_str65850341_75:
	.db 44, 32, 105, 112, 61, 0
_str65850341_76:
	.db 91, 83, 79, 93, 32, 112, 105, 100, 32, 0
_str65850341_77:
	.db 32, 116, 101, 114, 109, 105, 110, 97, 100, 111, 58, 32, 0
_str65850341_78:
	.db 101, 115, 99, 114, 105, 116, 97, 32, 101, 109, 32, 112, 97, 103, 105, 110, 97, 32, 115, 111, 109, 101, 110, 116, 101, 32, 108, 101, 105, 116, 117, 114, 97, 32, 40, 105, 110, 116, 32, 49, 41, 0
_str65850341_79:
	.db 112, 97, 103, 105, 110, 97, 32, 97, 117, 115, 101, 110, 116, 101, 47, 97, 99, 101, 115, 115, 111, 32, 105, 110, 118, 97, 108, 105, 100, 111, 32, 40, 105, 110, 116, 32, 53, 41, 0
_str65850341_80:
	.db 105, 110, 115, 116, 114, 117, 99, 97, 111, 32, 112, 114, 105, 118, 105, 108, 101, 103, 105, 97, 100, 97, 32, 40, 105, 110, 116, 32, 50, 41, 0
_str65850341_81:
	.db 100, 105, 118, 105, 115, 97, 111, 32, 112, 111, 114, 32, 122, 101, 114, 111, 32, 40, 105, 110, 116, 32, 51, 41, 0
_str65850341_82:
	.db 105, 110, 115, 116, 114, 117, 99, 97, 111, 32, 105, 108, 101, 103, 97, 108, 32, 40, 105, 110, 116, 32, 52, 41, 0
_str65850341_83:
	.db 44, 32, 105, 112, 61, 0
_str65850341_84:
	.db 91, 83, 79, 93, 32, 101, 120, 99, 101, 99, 97, 111, 32, 0
_str65850341_85:
	.db 32, 102, 111, 114, 97, 32, 100, 101, 32, 112, 114, 111, 99, 101, 115, 115, 111, 58, 32, 115, 105, 115, 116, 101, 109, 97, 32, 112, 97, 114, 97, 100, 111, 10, 0
_str65850341_86:
	.db 101, 114, 114, 111, 32, 105, 110, 116, 101, 114, 110, 111, 0
_str65850341_87:
	.db 91, 83, 79, 93, 32, 101, 120, 99, 101, 99, 97, 111, 32, 0
_str65850341_88:
	.db 32, 102, 111, 114, 97, 32, 100, 101, 32, 112, 114, 111, 99, 101, 115, 115, 111, 58, 32, 115, 105, 115, 116, 101, 109, 97, 32, 112, 97, 114, 97, 100, 111, 10, 0
_str65850341_89:
	.db 101, 114, 114, 111, 32, 105, 110, 116, 101, 114, 110, 111, 0
_str65850341_90:
	.db 91, 83, 79, 93, 32, 98, 111, 111, 116, 32, 40, 84, 51, 41, 10, 0
_str65850341_91:
	.db 91, 83, 79, 93, 32, 115, 101, 109, 32, 109, 101, 109, 111, 114, 105, 97, 32, 112, 97, 114, 97, 32, 111, 32, 105, 110, 105, 116, 10, 0
_str65850341_92:
	.db 99, 114, 105, 97, 100, 111, 32, 112, 105, 100, 32, 0
_str65850341_93:
	.db 91, 83, 79, 93, 32, 98, 111, 111, 116, 32, 40, 84, 51, 41, 10, 0
_str65850341_94:
	.db 91, 83, 79, 93, 32, 115, 101, 109, 32, 109, 101, 109, 111, 114, 105, 97, 32, 112, 97, 114, 97, 32, 111, 32, 105, 110, 105, 116, 10, 0
_str65850341_95:
	.db 99, 114, 105, 97, 100, 111, 32, 112, 105, 100, 32, 0
