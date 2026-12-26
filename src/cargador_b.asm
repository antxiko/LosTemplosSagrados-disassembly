; ==========================================================================
; LOS TEMPLOS SAGRADOS - MSX (Dinamic) - el cargador rapido de la segunda parte
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0d500


; ======================================================================
; CODIGO 0xd500..0xd6f3  (499 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL CARGADOR =====
; BLOAD lo arranca. Busca la RAM, lee de la cinta cuatro bloques con el formato y la velocidad que tenian los del Spectrum, y salta al juego.
; ----------------------------------------------------------------------
carga_el_juego:
	di			;d500
	ld hl,0d705h		;d501   ; el programa que busca la RAM
	ld de,09000h		;d504   ; a 0x9000
	ld bc,00091h		;d507
	ldir		;d50a   ; copia 145 bytes
	call 09000h		;d50c
	ld a,(0e03fh)		;d50f   ; las ranuras con toda la RAM
	out (0a8h),a		;d512
	ld a,(0e03eh)		;d514   ; y las subranuras
	ld (0ffffh),a		;d517
	ld ix,04000h		;d51a   ; la pantalla, a donde esta en el Spectrum
	ld de,01b00h		;d51e   ; 6.912 bytes
	call lee_un_bloque		;d521   ; la lee
	ld hl,04000h		;d524   ; y la pasa a la VRAM
	ld b,018h		;d527   ; 24 filas
	ld c,020h		;d529   ; de 32 columnas
	call pinta_la_pantalla		;d52b   ; pasa C columnas y B filas de la pantalla del Spectrum que hay en HL a la VRAM
	ld ix,00100h		;d52e   ; la base de datos
	ld de,05647h		;d532   ; cuanto ocupa
	call lee_un_bloque		;d535   ; DE bytes a IX
	ld ix,077d4h		;d538   ; los dibujos. MAL: es la direccion de los de la primera parte. Estos van en 0x833C, y asi el juego no los encuentra
	ld de,02cc4h		;d53c   ; cuanto ocupan
	call lee_un_bloque		;d53f   ; DE bytes a IX
	ld ix,0b000h		;d542   ; el interprete
	ld de,02167h		;d546   ; cuanto ocupa
	call lee_un_bloque		;d549   ; DE bytes a IX
	ld a,(0e03fh)		;d54c   ; las ranuras con toda la RAM
	ld (0b009h),a		;d54f
	ld a,(0e040h)		;d552   ; y las del BASIC
	ld (0b008h),a		;d555
	ld a,(0e03eh)		;d558   ; las subranuras
	ld b,a			;d55b
	ld (0ffffh),a		;d55c   ; se queda escrito?
	ld a,(0ffffh)		;d55f
	cp b			;d562
	jr z,al_juego		;d563   ; si: hay ranura ampliada
	ld hl,00000h		;d565   ; en 0xD025, que es el im 2 del interprete, dos nop
	ld (0d025h),hl		;d568
	ld hl,0009fh		;d56b   ; en 0x0038, un salto a 0x009F
	ld (00039h),hl		;d56e
	ld a,0c3h		;d571
	ld (00038h),a		;d573
	ld a,0c9h		;d576   ; donde hay un ret
	ld (0009fh),a		;d578
al_juego:
	jp 0b000h		;d57b
lee_un_bloque:		; DE bytes a IX. Como la rutina de la ROM del Spectrum, con el oido en el PSG
	xor a			;d57e   ; la marca de los bloques: cero
	scf			;d57f   ; leer, no comprobar
	di			;d580
	ld hl,acaba_el_bloque		;d581   ; al volver, 0xD632
	push hl			;d584
	push af			;d585
	ld a,007h		;d586   ; el registro 7 del PSG
	out (0a0h),a		;d588   ; el registro del PSG
	ld a,03fh		;d58a
	out (0a1h),a		;d58c   ; su valor
	ld a,008h		;d58e   ; arranca el motor
	out (0abh),a		;d590
	ld a,00eh		;d592   ; el registro 14, por donde entra la cinta
	out (0a0h),a		;d594   ; el registro del PSG
	pop af			;d596
	inc d			;d597   ; aparta la marca y el acarreo
	ex af,af'			;d598
	dec d			;d599
	di			;d59a
	ld a,005h		;d59b   ; el color del borde
	ld c,a			;d59d
	cp a			;d59e
busca_el_tono:
	call un_cambio		;d59f   ; busca un cambio
	jr nc,busca_el_tono		;d5a2
	ld hl,00415h		;d5a4   ; espera un poco
busca_el_tono_1:
	djnz busca_el_tono_1		;d5a7
	dec hl			;d5a9
	ld a,h			;d5aa
	or l			;d5ab
	jr nz,busca_el_tono_1		;d5ac
	call dos_cambios		;d5ae   ; dos cambios mas
	jr nc,busca_el_tono		;d5b1
oye_el_tono:
	ld b,09ch		;d5b3   ; 256 pulsos largos seguidos
	call dos_cambios		;d5b5
	jr nc,busca_el_tono		;d5b8
	ld a,0c6h		;d5ba
	cp b			;d5bc
	jr nc,busca_el_tono		;d5bd
	inc h			;d5bf
	jr nz,oye_el_tono		;d5c0
espera_el_corte:
	ld b,0c9h		;d5c2   ; y dos cortos: el final del tono
	call un_cambio		;d5c4   ; cuenta en B lo que tarda en cambiar la senal
	jr nc,busca_el_tono		;d5c7
	ld a,b			;d5c9
	cp 0d4h		;d5ca
	jr nc,espera_el_corte		;d5cc
	call un_cambio		;d5ce   ; cuenta en B lo que tarda en cambiar la senal
	ret nc			;d5d1
	ld h,000h		;d5d2   ; la suma de comprobacion
	ld b,0b0h		;d5d4
	jr un_byte		;d5d6
guarda_el_byte:
	ex af,af'			;d5d8
	jr nz,mira_la_marca		;d5d9
	ld (ix+000h),l		;d5db   ; a la memoria
	jr otro_byte		;d5de
mira_la_marca:
	rr c		;d5e0
	xor l			;d5e2   ; no es la que se esperaba?
	ret nz			;d5e3
	ld a,c			;d5e4
	rla			;d5e5
	ld c,a			;d5e6
	inc de			;d5e7
	jr cuenta_uno		;d5e8
otro_byte:
	inc ix		;d5ea
cuenta_uno:
	dec de			;d5ec
	ex af,af'			;d5ed
	ld b,0b2h		;d5ee
un_byte:
	ld l,001h		;d5f0   ; un uno que avisa cuando salgan los ocho bits
un_bit:
	call dos_cambios		;d5f2   ; dos cambios
	ret nc			;d5f5
	ld a,0cbh		;d5f6   ; largo o corto?
	cp b			;d5f8
	rl l		;d5f9
	ld b,0b0h		;d5fb
	jp nc,un_bit		;d5fd
	ld a,h			;d600   ; lo suma
	xor l			;d601
	ld h,a			;d602
	ld a,d			;d603   ; quedan?
	or e			;d604
	jr nz,guarda_el_byte		;d605
	ld a,h			;d607   ; la suma tiene que dar cero
	cp 001h		;d608
	ret			;d60a
dos_cambios:
	call un_cambio		;d60b   ; cuenta en B lo que tarda en cambiar la senal
	ret nc			;d60e
un_cambio:		; Cuenta en B lo que tarda en cambiar la senal
	ld a,016h		;d60f   ; una espera
un_cambio_1:
	dec a			;d611
	jr nz,un_cambio_1		;d612
	and a			;d614
mira_la_cinta:
	inc b			;d615
	nop			;d616
	ret z			;d617
	ld a,000h		;d618
	in a,(0a2h)		;d61a   ; el bit 7 del registro 14
	cpl			;d61c
	xor c			;d61d
	and 080h		;d61e
	jp z,mira_la_cinta		;d620
	ld a,c			;d623
	cpl			;d624
	ld c,a			;d625
	ld a,r		;d626   ; un color al azar
	and 00fh		;d628
	out (099h),a		;d62a   ; para el borde
	ld a,087h		;d62c
	out (099h),a		;d62e   ; la direccion de la VRAM
	scf			;d630
	ret			;d631
acaba_el_bloque:
	ld e,013h		;d632
	ld a,009h		;d634   ; para el motor
	out (0abh),a		;d636
	ld a,001h		;d638   ; el borde, negro
	out (099h),a		;d63a   ; la direccion de la VRAM
	ld a,087h		;d63c
	out (099h),a		;d63e   ; la direccion de la VRAM
	ret			;d640
pinta_la_pantalla:		; Pasa C columnas y B filas de la pantalla del Spectrum que hay en HL a la VRAM
	push hl			;d641
	res 7,h		;d642   ; la direccion de los puntos
	ld a,l			;d644
	srl a		;d645
	srl a		;d647
	srl a		;d649
	srl a		;d64b
	srl a		;d64d
	or h			;d64f
	ld (0d6f3h),hl		;d650
	pop hl			;d653
	or 040h		;d654   ; para escribir
	ld d,a			;d656
	ld a,l			;d657
	and 01fh		;d658
	sla a		;d65a
	sla a		;d65c
	sla a		;d65e
	push hl			;d660
	push bc			;d661
	ld e,a			;d662
	push de			;d663
una_fila:
	out (099h),a		;d664   ; la direccion de la VRAM
	ld a,d			;d666
	out (099h),a		;d667   ; la direccion de la VRAM
	push bc			;d669
	push de			;d66a
	push hl			;d66b
una_casilla:
	push hl			;d66c
	ld e,008h		;d66d
una_linea:
	ld a,(hl)			;d66f
	out (098h),a		;d670   ; a la VRAM
	inc h			;d672   ; la linea de abajo
	dec e			;d673
	jr nz,una_linea		;d674
	pop hl			;d676
	inc l			;d677
	dec c			;d678
	jr nz,una_casilla		;d679
	pop hl			;d67b
	ld a,l			;d67c
	cp 0e0h		;d67d   ; la ultima fila del tercio?
	jr nc,otro_tercio		;d67f
	ld de,00020h		;d681   ; la fila siguiente
	add hl,de			;d684
	jr fila_hecha		;d685
otro_tercio:
	ld a,h			;d687
	add a,008h		;d688
	ld h,a			;d68a
	ld a,l			;d68b
	and 01fh		;d68c
	ld l,a			;d68e
fila_hecha:
	pop de			;d68f
	pop bc			;d690
	inc d			;d691
	ld a,e			;d692
	dec b			;d693
	jr nz,una_fila		;d694
	pop de			;d696
	pop bc			;d697
	pop hl			;d698
	ld a,d			;d699
	or 020h		;d69a   ; los colores, 0x2000 mas arriba
	ld d,a			;d69c
	push bc			;d69d
	push de			;d69e
	ld b,000h		;d69f
	ld a,(0d6f3h)		;d6a1
	ld c,a			;d6a4
	ld a,(0d6f4h)		;d6a5
	ld l,a			;d6a8
	ld h,000h		;d6a9
	add hl,hl			;d6ab
	add hl,hl			;d6ac
	add hl,hl			;d6ad
	add hl,hl			;d6ae
	add hl,hl			;d6af
	add hl,bc			;d6b0
	ld a,h			;d6b1
	or 058h		;d6b2   ; los del Spectrum, en 0x5800
	ld h,a			;d6b4
	pop de			;d6b5
	pop bc			;d6b6
una_fila_de_colores:
	push bc			;d6b7
	push hl			;d6b8
	ld a,e			;d6b9
	out (099h),a		;d6ba   ; la direccion de la VRAM
	ld a,d			;d6bc
	out (099h),a		;d6bd   ; la direccion de la VRAM
un_color:
	ld a,(hl)			;d6bf
	push af			;d6c0
	and 007h		;d6c1   ; la tinta
	exx			;d6c3
	ld l,a			;d6c4
	ld h,000h		;d6c5
	ld de,0d6f5h		;d6c7   ; su color del MSX
	add hl,de			;d6ca
	ld c,(hl)			;d6cb
	pop af			;d6cc
	rrca			;d6cd
	rrca			;d6ce
	rrca			;d6cf   ; el papel
	and 007h		;d6d0
	ld l,a			;d6d2
	ld h,000h		;d6d3
	ld de,0d6fdh		;d6d5   ; el suyo
	add hl,de			;d6d8
	ld a,(hl)			;d6d9
	or c			;d6da
	ld b,008h		;d6db   ; ocho lineas
ocho_lineas:
	out (098h),a		;d6dd   ; a la VRAM
	nop			;d6df
	nop			;d6e0
	djnz ocho_lineas		;d6e1
	exx			;d6e3
	inc hl			;d6e4
	dec c			;d6e5
	jr nz,un_color		;d6e6
	pop hl			;d6e8
	ld bc,00020h		;d6e9
	add hl,bc			;d6ec
	pop bc			;d6ed   ; 256 bytes mas alla
	inc d			;d6ee
	dec b			;d6ef
	jr nz,una_fila_de_colores		;d6f0
	ret			;d6f2

; ----------------------------------------------------------------------
; DATOS donde_empieza: La direccion de la pantalla, sin el bit alto
;   0xd6f3..0xd6f5  (2 bytes)
DATA_donde_empieza:
	defw 00000h	; d6f3

; ----------------------------------------------------------------------
; DATOS tintas_msx: Los ocho colores del Spectrum, para la tinta: 1, 4, 6, 13,
;   2, 7, 10 y 15
;   0xd6f5..0xd6fd  (8 bytes)
DATA_tintas_msx:
	defb 010h,040h,060h,0d0h,020h,070h,0a0h,0f0h	; d6f5  .@`. p..

; ----------------------------------------------------------------------
; DATOS papeles_msx: Y para el papel
;   0xd6fd..0xd705  (8 bytes)
DATA_papeles_msx:
	defb 001h,004h,006h,00dh,002h,007h,00ah,00fh	; d6fd  ........
