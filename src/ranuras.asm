; ==========================================================================
; LOS TEMPLOS SAGRADOS - MSX (Dinamic) - busca donde esta la RAM; el cargador lo copia aqui
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x09000


; ======================================================================
; CODIGO 0x9000..0x9091  (145 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== BUSCA LA RAM =====
; El cargador lo copia aqui y lo llama. Busca en que ranura hay RAM para las paginas 0 y 1 y apunta tres
; direcciones: las ranuras del BASIC (0xE040), las de toda la RAM (0xE03F) y las subranuras (0xE03E). Sabe de ranuras ampliadas.
; ----------------------------------------------------------------------
busca_ram:
	di			;9000
	in a,(0a8h)		;9001   ; las ranuras de ahora
	ld b,a			;9003
	ex af,af'			;9004   ; las guarda en A'
	ld a,b			;9005
	and 030h		;9006   ; la de la pagina 2, que no se toca
	ld b,a			;9008
	in a,(0a8h)		;9009
	and 0f0h		;900b   ; las paginas 0 y 1, en la ranura 0
	dec a			;900d
	ld hl,00000h		;900e   ; una direccion de la pagina 0
prueba_pagina0:
	inc a			;9011   ; la ranura siguiente
	out (0a8h),a		;9012
	ld c,a			;9014
	ld a,(hl)			;9015   ; le da la vuelta a un byte
	cpl			;9016
	ld (hl),a			;9017
	cp (hl)			;9018   ; cambia?
	ld a,c			;9019
	jr z,busca_pagina1		;901a   ; si: hay RAM
	ld e,000h		;901c   ; la subranura
prueba_sub0:
	ld a,c			;901e
	rrca			;901f   ; esa ranura, en la pagina 3
	rrca			;9020
	and 0c0h		;9021
	or b			;9023   ; con la de siempre en la 2
	out (0a8h),a		;9024
	ld a,(0ffffh)		;9026   ; el registro de subranuras se lee al reves
	cpl			;9029
	and 0f0h		;902a   ; la subranura, para las paginas 0 y 1
	or e			;902c
	ld (0ffffh),a		;902d
	ld a,c			;9030
	out (0a8h),a		;9031   ; vuelve a la configuracion de prueba
	ld a,(hl)			;9033   ; y prueba otra vez
	cpl			;9034
	ld (hl),a			;9035
	cp (hl)			;9036
	ld a,c			;9037
	jr z,busca_pagina1		;9038   ; aqui si
	inc e			;903a   ; la siguiente
	ld a,e			;903b
	cp 004h		;903c   ; cuatro
	jr nz,prueba_sub0		;903e
	ld a,c			;9040   ; ninguna: otra ranura
	jr prueba_pagina0		;9041
busca_pagina1:
	sub 004h		;9043   ; para empezar en la misma ranura
	ld hl,04000h		;9045   ; una direccion de la pagina 1
prueba_pagina1:
	add a,004h		;9048   ; la ranura siguiente
	out (0a8h),a		;904a
	ld c,a			;904c
	ld a,(hl)			;904d   ; le da la vuelta a un byte
	cpl			;904e
	ld (hl),a			;904f
	cp (hl)			;9050   ; cambia?
	ld a,c			;9051
	jr z,apunta		;9052   ; si: hay RAM
	ld e,000h		;9054   ; la subranura
prueba_sub1:
	ld a,c			;9056
	rrca			;9057   ; esa ranura, en la pagina 3
	rrca			;9058
	rrca			;9059
	rrca			;905a
	and 0c0h		;905b
	or b			;905d   ; con la de siempre en la 2
	out (0a8h),a		;905e
	ld a,(0ffffh)		;9060
	cpl			;9063
	and 0f3h		;9064   ; la subranura, para la pagina 1
	or e			;9066
	ld (0ffffh),a		;9067
	ld a,c			;906a
	out (0a8h),a		;906b   ; vuelve a la configuracion de prueba
	ld a,(hl)			;906d
	cpl			;906e
	ld (hl),a			;906f
	cp (hl)			;9070
	ld a,c			;9071
	jr z,apunta		;9072   ; aqui si
	ld a,e			;9074
	add a,004h		;9075   ; de cuatro en cuatro: son los bits 2 y 3
	ld e,a			;9077
	cp 010h		;9078   ; cuatro
	jr nz,prueba_sub1		;907a
	ld a,c			;907c   ; ninguna: otra ranura
	jr prueba_pagina1		;907d
apunta:
	ex af,af'			;907f   ; las del BASIC
	ld (0e040h),a		;9080   ; las guarda
	out (0a8h),a		;9083   ; vuelve a ellas
	ex af,af'			;9085
	ld (0e03fh),a		;9086   ; las de toda la RAM
	ld a,(0ffffh)		;9089
	cpl			;908c
	ld (0e03eh),a		;908d   ; y las subranuras
	ret			;9090

; ----------------------------------------------------------------------
; DATOS sobran: Once bytes que no se copian
;   0x9091..0x909c  (11 bytes)
DATA_sobran:
	defb 003h,089h,003h,089h,003h,089h,003h,089h,003h,089h,003h	; 9091  ...........
