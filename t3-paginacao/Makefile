# Rode "make" dentro de mancha/t3-paginacao.
# Layout esperado:
#   mancha/compilador_c/bin/mcc
#   mancha/simulador_completo/bin/{montador,simulador,mob2bin}
#   mancha/bios_mancha/src/bios.asm
MCC       = ../compilador_c/bin/mcc
MONTADOR  = ../simulador_completo/bin/montador
MOB2BIN   = ../simulador_completo/bin/mob2bin
SIMULADOR = ../simulador_completo/bin/simulador
BIOS      = ../bios_mancha/src/bios.asm

# ordem = numero do programa (paginacao.h) = ordem no disco
PROGS = init contador protege fora codfora grande

# cada programa e um modulo montado SOZINHO, comecando no endereco virtual 0
# (crt0.asm primeiro; util e libso no fim). O "grande" tem as funcoes g_a..g_d
# cada uma no inicio de uma pagina (align*.asm = .org).
MOD_init    = crt0.asm p_init.asm util.asm libso.asm
MOD_contador= crt0.asm p_contador.asm util.asm libso.asm
MOD_protege = crt0.asm p_protege.asm util.asm libso.asm
MOD_fora    = crt0.asm p_fora.asm util.asm libso.asm
MOD_codfora = crt0.asm p_codfora.asm util.asm libso.asm
MOD_grande  = crt0.asm p_grande.asm align1.asm g_a.asm align2.asm g_b.asm \
              align3.asm g_c.asm align4.asm g_d.asm align5.asm util.asm libso.asm

BINS = $(addsuffix .bin,$(addprefix prog_,$(PROGS)))

all: sistema.mob disco.img

%.asm: %.c libso.h config.h paginacao.h
	$(MCC) $< -o $@

define PROG
prog_$(1).mob: $$(MOD_$(1))
	$$(MONTADOR) $$(MOD_$(1)) -o $$@
endef
$(foreach p,$(PROGS),$(eval $(call PROG,$(p))))

prog_%.bin: prog_%.mob mkbin.sh
	./mkbin.sh $(MOB2BIN) $< $@

progs.inc: $(BINS) mkprogs.sh
	./mkprogs.sh $(BINS) > $@

disco.img: $(BINS)
	cat $(BINS) > $@

kernel.asm: kernel.c kernel.h config.h paginacao.h memoria.inc metricas.inc escalonador.inc faltas.inc progs.inc
	$(MCC) kernel.c -o kernel.asm

# dados.asm por ULTIMO: marca o fim do sistema (fim_sistema_rotulo)
sistema.mob: $(BIOS) ponte.asm kernel.asm dados.asm
	$(MONTADOR) $(BIOS) ponte.asm kernel.asm dados.asm -o sistema.mob

run: all
	$(SIMULADOR) -D disco.img sistema.mob

clean:
	rm -f *.mob *.bin *.npag *.full disco.img progs.inc kernel.asm \
	      p_*.asm g_*.asm util.asm

.PRECIOUS: %.asm
.PHONY: all run clean
