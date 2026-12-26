; ==========================================================================
; LOS TEMPLOS SAGRADOS - MSX (Dinamic) - el interprete DAAD, igual en las dos partes
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0b000


; ----------------------------------------------------------------------
; Direcciones que solo aparecen como VALOR -en un `ld`, no en
; un salto-: son punteros que el codigo se pasa o numeros que
; casualmente coinciden con una direccion. No hay nada que
; trazar en ellas; el equ existe para que el listado ensamble.
; ----------------------------------------------------------------------
lbfcch:	equ 0x0bfcc

; ======================================================================
; CODIGO 0xb000..0xb003  (3 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL INTERPRETE DAAD =====
; No sabe nada de Los Templos Sagrados: es el mismo, byte a byte, en las dos partes. Lee la base de datos que hay en 0x0100 (src/aventura_a.asm y
; aventura_b.asm) y los dibujos, cuya cabecera esta en 0xAFEF. IX apunta siempre a las marcas (0xD167): (ix+n) es la marca n, y por debajo de cero van sus
; variables. Es para la version 2 de DAAD: el turno, la descripcion y las cuentas atras estan en el proceso 0 de cada base de datos.
; ----------------------------------------------------------------------
empieza:
	jp arranca		;b000   ; se ejecuta una vez

; ----------------------------------------------------------------------
; DATOS cuanto_ocupa: 0x2167: lo que mide el interprete
;   0xb003..0xb005  (2 bytes)
DATA_cuanto_ocupa:
	defw 02167h	; b003

; ----------------------------------------------------------------------
; DATOS sin_uso: Tres bytes a 255
;   0xb005..0xb008  (3 bytes)
DATA_sin_uso:
	defb 0ffh,0ffh,0ffh	; b005

; ----------------------------------------------------------------------
; DATOS ranuras_guardadas: Las ranuras con la BIOS y con toda la RAM. Las pone
;   el cargador
;   0xb008..0xb00a  (2 bytes)
DATA_ranuras_guardadas:
	defb 0f0h,0ffh	; b008

; ======================================================================
; CODIGO 0xb00a..0xb00b  (1 bytes)
; ======================================================================


rutina_externa:		; La orden EXTERN llama aqui. Un ret, salvo que la base de datos traiga una rutina: el arranque pone entonces un salto
	ret			;b00a

; ----------------------------------------------------------------------
; DATOS sin_uso_2: El sitio de la direccion del salto
;   0xb00b..0xb00d  (2 bytes)
DATA_sin_uso_2:
	defb 000h,000h	; b00b

; ======================================================================
; CODIGO 0xb00d..0xb011  (4 bytes)
; ======================================================================


rutina_de_sonido:		; Lo mismo para la orden SFX: escribe una letra por la impresora
	jp a_la_impresora		;b00d   ; una letra que no sea de las de control
rutina_de_la_interrupcion:		; Y para las interrupciones. En este juego es un ret
	ret			;b010

; ----------------------------------------------------------------------
; DATOS dato_de_la_interrupcion: Lo que lleva HL al llamarla
;   0xb011..0xb013  (2 bytes)
DATA_dato_de_la_interrupcion:
	defb 000h,000h	; b011

; ======================================================================
; CODIGO 0xb013..0xb02b  (24 bytes)
; ======================================================================


entradas_para_fuera:		; Desde aqui, siete saltos fijos para las rutinas de fuera. Nadie los usa en este juego
	jp a_la_impresora_1		;b013
entradas_para_fuera_1:
	jp fin_del_texto_1		;b016
entradas_para_fuera_2:
	jp pon_ventana		;b019   ; la ventana A
entradas_para_fuera_3:
	jp escribe_letra		;b01c   ; la letra A
entradas_para_fuera_4:
	jp suelta_la_palabra		;b01f   ; escribe la palabra que estaba esperando
entradas_para_fuera_5:
	jp lee_tecla		;b022   ; espera una tecla
entradas_para_fuera_6:
	jp lee_tecla_o_tiempo		;b025
entradas_para_fuera_7:
	jp error_d		;b028   ; el error D del juego

; ----------------------------------------------------------------------
; DATOS colores_basic: El borde y la tinta con que se deja el BASIC
;   0xb02b..0xb02d  (2 bytes)
DATA_colores_basic:
	defb 001h,00fh	; b02b

; ======================================================================
; CODIGO 0xb02d..0xb0ad  (128 bytes)
; ======================================================================


error_d:		; El error D del juego: quita lo que haya en la pila, apunta donde ha sido y se vuelve. Sale como "Game Error" y un numero
	set 0,(ix-001h)		;b02d   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	pop hl			;b031
	dec hl			;b032
	dec hl			;b033
	dec hl			;b034
	dec hl			;b035   ; donde empiezan los datos de la partida
	ld (0d0a6h),hl		;b036   ; guarda donde estaba el error
	ld a,d			;b039
sale_con_error:
	ld (0d069h),a		;b03a   ; con que error
	ld ix,0d167h		;b03d   ; donde empiezan los datos de la partida
	res 6,(ix-001h)		;b041   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	ld a,(0d06dh)		;b045   ; con que error
	or a			;b048
	jr nz,sale_con_error_1		;b049
	ld a,008h		;b04b   ; a la ventana 8
	call pon_ventana		;b04d   ; la ventana A
	call borra_la_ventana		;b050   ; borra la ventana entera
sale_con_error_1:
	call di_el_error		;b053   ; escribe "BREAK", "I/O Error" o "Game Error"
	call suelta_la_palabra		;b056   ; suelta lo que quede por escribir
	call lee_tecla		;b059   ; espera una tecla
otra_partida:		; Vuelve al principio
	res 2,(ix-001h)		;b05c   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	call olvida_la_palabra		;b060   ; vacia la palabra pendiente
	ld hl,0cfcfh		;b063   ; la linea que escribe el jugador
	ld (hl),00dh		;b066   ; la linea, vacia
	ld (0d048h),hl		;b068   ; guarda donde esta el cursor en la linea
	ld (ix-007h),078h		;b06b   ; 120 letras por linea
	ld hl,(0d06ch)		;b06f   ; a donde volver si hay un error; 0, al principio
	ld a,h			;b072
	or a			;b073   ; 0: no hay a donde volver, a empezar
	jp z,al_principio		;b074
	jp (hl)			;b077
di_el_error:		; Escribe "BREAK", "I/O Error" o "Game Error"
	call salto_de_linea		;b078   ; escribe un salto de linea
	ld a,(0d069h)		;b07b   ; el error
	ld hl,0b0beh		;b07e
	bit 0,(ix-001h)		;b081   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	jr nz,di_el_error_1		;b085
	ld hl,0b0adh		;b087
	cp 065h		;b08a   ; 101: se corto la cinta
	jr z,di_el_error_2		;b08c
	ld hl,0b0b3h		;b08e
	cp 066h		;b091   ; 102: la cinta va mal
	jr z,di_el_error_2		;b093
	ld hl,0b0b7h		;b095
di_el_error_1:
	ld e,a			;b098
	push de			;b099
	call escribe_texto		;b09a   ; el texto de HL
	pop de			;b09d
	call escribe_byte		;b09e   ; el numero E
	bit 0,(ix-001h)		;b0a1   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	res 0,(ix-001h)		;b0a5   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	ret			;b0a9
di_el_error_2:
	jp escribe_texto		;b0aa   ; el texto de HL

; ----------------------------------------------------------------------
; DATOS textos_de_error: "BREAK", "I/O Error " y "Game Error ", con los bits
;   al reves
;   0xb0ad..0xb0ca  (29 bytes)
DATA_textos_de_error:
	defb 0bdh,0adh,0bah,0beh,0b4h,0f5h	; b0ad
	defb 0b6h,0d0h,0b0h,0dfh,0bah	; b0b3
	defb 08dh,08dh,090h,08dh,0dfh,0f5h,0b8h	; b0b8
	defb 09eh,092h,09ah,0dfh,0bah,08dh,08dh,090h,08dh,0dfh,0f5h	; b0bf  ...........

; ======================================================================
; CODIGO 0xb0ca..0xb78c  (1730 bytes)
; ======================================================================


al_principio:		; Pantalla, ventanas y marcas, como al arrancar
	ld sp,(0d06ah)		;b0ca   ; la pila al arrancar
	call con_la_bios		;b0ce   ; la pila del principio
	ld a,002h		;b0d1   ; 2: seria para SCREEN 2, pero la llamada no esta
	call 0005fh		;b0d3   ; BIOS CHGMOD - Switches to given screen mode
	ld a,(0b02bh)		;b0d6   ; el fondo y la tinta
	ld (0f3ebh),a		;b0d9   ; los tres colores: borde, fondo y tinta
	ld (0f3eah),a		;b0dc
	ld a,(0b02ch)		;b0df   ; la tinta
	ld (0f3e9h),a		;b0e2
	call 00062h		;b0e5   ; BIOS CHGCLR - Changes the screen colors | CHGCLR
	call con_toda_la_ram		;b0e8   ; toda la RAM
	ld de,0d0bbh		;b0eb
	ld a,008h		;b0ee
al_principio_1:
	ld hl,0d0abh		;b0f0   ; las fichas de las ventanas
	ld bc,00010h		;b0f3   ; las nueve primeras ventanas, como la novena
	ldir		;b0f6   ; copia 16 bytes
	dec a			;b0f8
	jr nz,al_principio_1		;b0f9
	ld (0d14dh),a		;b0fb   ; guarda la ventana puesta
	ld de,0d14eh		;b0fe   ; la ficha de la ventana puesta
	ld hl,0d0abh		;b101   ; las fichas de las ventanas
	ld bc,00010h		;b104
	ldir		;b107   ; copia 16 bytes
	ld a,(0d152h)		;b109   ; los colores de la ventana
	ld e,a			;b10c
	ld d,000h		;b10d
	ld (0d050h),de		;b10f   ; guarda el color y su mascara
marcas_a_cero:
	ld hl,0d167h		;b113   ; las marcas
	push hl			;b116
	pop ix		;b117   ; IX, a las marcas para todo el juego
	xor a			;b119
	ld b,a			;b11a
marcas_a_cero_1:
	ld (hl),a			;b11b   ; 256 marcas a cero
	inc hl			;b11c
	djnz marcas_a_cero_1		;b11d
	set 7,(ix+01dh)		;b11f   ; la marca 29: hay dibujos
	call proceso_0		;b123   ; el proceso 0 hace todo lo demas
	jp nz,otra_partida		;b126   ; otra vez
	call con_la_bios		;b129   ; las ranuras del BASIC
	rst 0			;b12c   ; un reset: END con un "no", o EXIT 0
proceso_0:		; Ejecuta el proceso 0 desde el principio
	ld (0d0a2h),sp		;b12d   ; la pila: EXIT, RESTART y END vuelven a ella de golpe
vuelve_a_empezar:
	xor a			;b131
	ld (0d0a5h),a		;b132   ; cual
	call sitio_del_proceso		;b135   ; donde empieza
	xor a			;b138
	push af			;b139   ; un cero en la pila: aqui se acaba
	ld (0d0a8h),a		;b13a   ; sin DOALL
	ld (0d0a4h),a		;b13d   ; el primero
fila_siguiente:		; La fila siguiente del proceso: verbo, nombre y donde estan sus ordenes
	xor a			;b140
	cp (hl)			;b141   ; un cero: se acabo el proceso
	jr nz,mira_verbo		;b142
se_acaba_el_proceso:		; Vuelve al que lo llamo, o a DOALL
	pop de			;b144   ; el proceso que llamo
	ld a,d			;b145
	or a			;b146
	jr z,fin_de_procesos		;b147   ; cero: no lo llamo nadie
	pop hl			;b149   ; la fila y la orden donde estaba
	pop bc			;b14a
	jp doall_siguiente		;b14b   ; el objeto siguiente de los que hay en ese sitio
fin_de_procesos:
	ld hl,0d0a4h		;b14e   ; cuantos procesos hay abiertos
	cp (hl)			;b151
	ret z			;b152
	ld a,e			;b153
	ld (0d0a5h),a		;b154   ; guarda el proceso de ahora
	dec (hl)			;b157   ; uno menos abierto
	pop bc			;b158
	pop hl			;b159   ; y a la fila siguiente
	jr orden_siguiente		;b15a   ; ejecuta la orden de
mira_verbo:
	ld a,(hl)			;b15c   ; el verbo de la fila
	inc hl			;b15d
	cp 0ffh		;b15e   ; 255: vale cualquiera
	jr z,mira_verbo_1		;b160   ; cualquiera
	cp (ix+021h)		;b162   ; la marca 33: el verbo
	jr nz,mira_nombre_1		;b165   ; es el que se ha escrito?
mira_verbo_1:
	ld a,(hl)			;b167   ; el nombre
	cp 0ffh		;b168   ; cualquiera
	jr z,fila_que_si		;b16a
mira_nombre:
	cp (ix+022h)		;b16c   ; es el que se ha escrito?
	jr z,fila_que_si		;b16f
mira_nombre_1:
	inc hl			;b171   ; los tres bytes que quedan
fila_que_no_es:
	inc hl			;b172
	inc hl			;b173   ; los tres bytes que quedan
	jp fila_siguiente		;b174   ; la fila siguiente del proceso
fila_que_si:
	inc hl			;b177
	ld c,(hl)			;b178   ; donde estan sus ordenes
	inc hl			;b179
	ld b,(hl)			;b17a   ; BC, sus ordenes
	inc hl			;b17b
orden_siguiente:		; Ejecuta la orden de (BC): busca su rutina en la tabla 0xB78C
	ld a,(bc)			;b17c
	cp 0ffh		;b17d   ; 255: se acabaron las ordenes
	jr z,fila_siguiente		;b17f
	ld (0d162h),a		;b181   ; la orden, con su bit 7
	push hl			;b184   ; donde va la fila
	ld d,000h		;b185
	sla a		;b187   ; quita el bit 7 y multiplica por dos
	ld e,a			;b189
	inc bc			;b18a
	ld a,(bc)			;b18b   ; el parametro
	ld hl,0b78ch		;b18c
	add hl,de			;b18f
	ld e,(hl)			;b190
	inc hl			;b191   ; la rutina
	ld d,(hl)			;b192
	push de			;b193   ; y se mete en la pila para saltar con el ret
	ld d,000h		;b194
	ld e,a			;b196
	bit 7,(ix-005h)		;b197   ; lleva el bit 7? el parametro es una marca
	jr z,orden_siguiente_1		;b19b   ; la marca que dice el parametro
	ld hl,0d167h		;b19d   ; la marca que dice el parametro
	add hl,de			;b1a0
	ld a,(hl)			;b1a1
	ld e,a			;b1a2
orden_siguiente_1:
	ld hl,0d267h		;b1a3   ; donde esta el objeto A
	add hl,de			;b1a6
	push hl			;b1a7
	ld hl,0d167h		;b1a8   ; y la marca A
	add hl,de			;b1ab
	pop de			;b1ac
	ret			;b1ad   ; salta a la rutina

; ----------------------------------------------------------------------
; ===== LAS ORDENES =====
; A, el primer parametro (ya leido de la marca si la orden lleva el bit 7); HL, la marca A; DE, donde esta el objeto A. Las que preguntan siguen
; en 0xB215 si es que si y en 0xB1C1 si es que no; las que hacen algo acaban en 0xB456, o en 0xB457 si no llevan parametro.
; ----------------------------------------------------------------------
o_at:		; Cierta si se esta en la localidad A
	cp (ix+026h)		;b1ae   ; salta a la rutina
	jr z,cierta_salta_uno		;b1b1
	jr condicion_falsa		;b1b3   ; no se cumple
o_notat:		; Cierta si no
	cp (ix+026h)		;b1b5   ; la 38: la localidad
	jr nz,cierta_salta_uno		;b1b8
	jr condicion_falsa		;b1ba   ; no se cumple
o_atgt:		; Cierta si la localidad es mayor
	cp (ix+026h)		;b1bc   ; la 38: la localidad
	jr c,cierta_salta_uno		;b1bf
condicion_falsa:		; No se cumple: a la fila siguiente
	pop hl			;b1c1
	jp fila_siguiente		;b1c2   ; la fila siguiente del proceso
o_atlt:		; Cierta si es menor
	cp (ix+026h)		;b1c5   ; la 38: la localidad
	jr c,condicion_falsa		;b1c8
	jr z,condicion_falsa		;b1ca
	jr cierta_salta_uno		;b1cc
o_present:		; Cierta si el objeto esta aqui o encima
	ld a,(de)			;b1ce   ; donde esta
	cp (ix+026h)		;b1cf   ; la 38: la localidad
	jr z,cierta_salta_uno		;b1d2
	cp 0fdh		;b1d4   ; encima o puesto
	jr nc,cierta_salta_uno		;b1d6   ; encima o puesto
	jr condicion_falsa		;b1d8
o_absent:		; Cierta si no
	ld a,(de)			;b1da   ; donde esta
	cp (ix+026h)		;b1db   ; la 38: la localidad
	jr z,condicion_falsa		;b1de
	cp 0fdh		;b1e0   ; encima o puesto
	jr nc,condicion_falsa		;b1e2   ; encima o puesto
	jr cierta_salta_uno		;b1e4
o_worn:		; Cierta si va puesto
	ld a,(de)			;b1e6
	cp 0fdh		;b1e7
	jr z,cierta_salta_uno		;b1e9
	jr condicion_falsa		;b1eb
o_notworn:		; Cierta si no
	ld a,(de)			;b1ed
	cp 0fdh		;b1ee
	jr nz,cierta_salta_uno		;b1f0
	jr condicion_falsa		;b1f2
o_carried:		; Cierta si se lleva encima
	ld a,(de)			;b1f4
	cp 0feh		;b1f5   ; 254: encima
	jr nz,condicion_falsa		;b1f7
	jr cierta_salta_uno		;b1f9
o_notcarr:		; Cierta si no
	ld a,(de)			;b1fb
	cp 0feh		;b1fc   ; 254: encima
	jr z,condicion_falsa		;b1fe
	jr cierta_salta_uno		;b200
o_chance:		; Cierta A veces de cada cien
	call al_azar		;b202   ; menor que el numero al azar?
	cp h			;b205
	jr nc,cierta_salta_uno		;b206   ; no ha tocado
	jr condicion_falsa		;b208
o_zero:		; Cierta si la marca vale 0
	ld a,(hl)			;b20a
	or a			;b20b
	jr nz,condicion_falsa		;b20c
	jr cierta_salta_uno		;b20e
o_notzero:		; Cierta si no
	ld a,(hl)			;b210
	or a			;b211
	jr z,condicion_falsa		;b212
cierta_salta_uno:
	inc bc			;b214
condicion_cierta:		; Se cumple: la orden siguiente
	pop hl			;b215
	jp orden_siguiente		;b216   ; ejecuta la orden de
o_eq:		; Cierta si la marca vale eso
	inc bc			;b219
	ld a,(bc)			;b21a
o_eq_1:
	cp (hl)			;b21b
	jr nz,condicion_falsa		;b21c
	jr cierta_salta_uno		;b21e
o_same:		; Cierta si las dos marcas son iguales
	call segunda_marca		;b220   ; la marca del segundo parametro
	jr o_eq_1		;b223
o_noteq:		; Cierta si no lo vale
	inc bc			;b225
	ld a,(bc)			;b226
o_noteq_1:
	cp (hl)			;b227
	jr z,condicion_falsa		;b228   ; no se cumple
	jr cierta_salta_uno		;b22a
o_notsame:		; Cierta si son distintas
	call segunda_marca		;b22c   ; la marca del segundo parametro
	jr o_noteq_1		;b22f
o_smaller:		; Cierta si la primera marca es menor que la segunda
	call segunda_marca		;b231   ; la marca del segundo parametro
	jr o_gt_1		;b234
o_gt:		; Cierta si vale mas
	inc bc			;b236
	ld a,(bc)			;b237
o_gt_1:
	cp (hl)			;b238   ; menor que la marca?
	jr c,cierta_salta_uno		;b239
	jr condicion_falsa		;b23b   ; no se cumple
o_bigger:		; Cierta si la primera marca es mayor que la segunda
	call segunda_marca		;b23d   ; la marca del segundo parametro
	jr o_lt_1		;b240
o_lt:		; Cierta si vale menos
	inc bc			;b242
	ld a,(bc)			;b243
o_lt_1:
	cp (hl)			;b244   ; cuanto vale
	jp c,condicion_falsa		;b245   ; si es mayor, no
	jp z,condicion_falsa		;b248   ; y si es igual, tampoco
	jp cierta_salta_uno		;b24b
o_adject1:
	cp (ix+023h)		;b24e   ; la 35: su adjetivo
o_adject1_1:
	jr z,cierta_salta_uno		;b251
	jp condicion_falsa		;b253   ; no se cumple
o_adverb:
	cp (ix+024h)		;b256   ; la 36: el adverbio
	jr o_adject1_1		;b259
o_prep:
	cp (ix+02bh)		;b25b   ; la 43: la preposicion
	jr o_adject1_1		;b25e
o_noun2:
	cp (ix+02ch)		;b260   ; la 44: el segundo nombre
	jr o_adject1_1		;b263
o_adject2:
	cp (ix+02dh)		;b265   ; la 45: su adjetivo
	jr o_adject1_1		;b268
o_quit:		; Pregunta si se quiere dejar
	ld l,00ch		;b26a   ; la pregunta
	push bc			;b26c
	call edita_linea		;b26d   ; lo escrito
	pop bc			;b270
	ld a,(hl)			;b271   ; la primera letra
	ld l,01eh		;b272   ; la "S" de si
	call sitio_del_sistema		;b274   ; la primera letra
	cpl			;b277
	cp (hl)			;b278
	jp nz,condicion_falsa		;b279   ; no es la "S"
	jp orden_hecha_0		;b27c   ; sin el
o_end:		; Se acaba: otra partida, o al BASIC
	ld l,00dh		;b27f   ; "vas a jugar otra vez?"
	call edita_linea		;b281   ; pide una linea al jugador, con el mensaje L
	ld a,(hl)			;b284
	ld l,01fh		;b285   ; la "N"
	call sitio_del_sistema		;b287   ; el mensaje del sistema L
	cpl			;b28a
	sub (hl)			;b28b   ; es la "N"?
	jr z,o_exit		;b28c   ; si: se sale
	xor a			;b28e
	ld (0d18dh),a		;b28f   ; a la localidad 0
o_restart:		; Vuelve al principio del proceso 0
	ld sp,(0d0a2h)		;b292   ; la pila, de golpe
	jp vuelve_a_empezar		;b296
o_exit:		; Sale del proceso 0: con cero se apaga el juego, y con otra cosa empieza otra partida
	ld sp,(0d0a2h)		;b299   ; la pila del proceso
	or a			;b29d   ; cero, o no
	ret			;b29e
dice_y_acaba:		; El mensaje del sistema L, y se acaba
	res 2,(ix-001h)		;b29f   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
dice_y_acaba_1:
	call mensaje_del_sistema		;b2a3   ; el mensaje del sistema L
o_done:		; Acaba el proceso
	pop hl			;b2a6
	set 4,(ix-001h)		;b2a7   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	jp se_acaba_el_proceso		;b2ab   ; vuelve al que lo llamo, o a DOALL
o_ok:		; "Vale", y acaba
	ld l,00fh		;b2ae
	jr dice_y_acaba_1		;b2b0
o_anykey:		; Llama a lo que ha dejado en 0xC862 el ultimo fichero de la cinta: "pulsa una tecla" y borra la ventana
	push bc			;b2b2
	call pulsa_una_tecla		;b2b3   ; el parche: 0xC862 en la primera parte, 0xC3A9 en la segunda
	pop bc			;b2b6
	jp orden_hecha_0		;b2b7   ; sin el
o_extern:		; Llama a la rutina que traiga la base de datos. Dos parametros
	inc bc			;b2ba   ; el segundo parametro
	call rutina_externa		;b2bb   ; la orden EXTERN llama aqui
	jp orden_hecha		;b2be   ; con un parametro
o_sfx:		; Igual, con la del sonido
	inc bc			;b2c1
	call rutina_de_sonido		;b2c2   ; lo mismo para la orden SFX
	jp orden_hecha		;b2c5   ; con un parametro
o_cls:		; Borra la ventana
	push bc			;b2c8
	call limpia_ventana		;b2c9   ; borra la ventana y lleva el cursor arriba
	pop bc			;b2cc
	jp orden_hecha_0		;b2cd   ; sin el
o_dropall:		; Deja todo
	ld (ix+001h),000h		;b2d0   ; cuantos objetos se llevan
	ld hl,0d267h		;b2d4   ; donde esta cada objeto
o_dropall_1:
	ld a,(hl)			;b2d7
	cp 0ffh		;b2d8   ; 255: no hay mas objetos
	jp z,orden_hecha_0		;b2da
	cp 0fdh		;b2dd   ; puesto o encima
	jr c,o_dropall_2		;b2df   ; puesto o encima
	ld a,(0d18dh)		;b2e1   ; aqui
	ld (hl),a			;b2e4
o_dropall_2:
	inc hl			;b2e5   ; el siguiente
	jr o_dropall_1		;b2e6
o_autog:		; Coge lo que nombra la orden
	push bc			;b2e8   ; el siguiente
	ld a,(0d18dh)		;b2e9   ; la localidad
	ld bc,0fefdh		;b2ec   ; primero aqui, luego encima y luego puesto
	call busca_en_dos_sitios_2		;b2ef
	pop bc			;b2f2
	ld l,01ah		;b2f3   ; "No esta a tu alcance"
	jp z,no_lo_tienes		;b2f5   ; "no hay de eso"
	dec bc			;b2f8
o_get:		; Coge el objeto A
	call este_es_el_objeto		;b2f9   ; apunta en las marcas 51 a 57 el objeto y lo que se sabe de el
	ld a,(de)			;b2fc
	ld l,019h		;b2fd   ; "Ya tienes"
	cp 0fdh		;b2ff   ; ya lo tienes
	jr nc,dice_y_sigue_2		;b301
	inc l			;b303
	cp (ix+026h)		;b304   ; ya no esta aqui
	jr nz,no_lo_tienes_2		;b307
mira_lo_que_pesa:		; Mira si se puede con el
	ld a,(0d19ah)		;b309   ; lo que pesa
	call peso_de_objeto		;b30c   ; con lo que lleve dentro
	call peso_que_llevas		;b30f   ; y lo que ya se lleva
	ld l,02bh		;b312   ; "pesa demasiado"
	add a,h			;b314   ; no puedes con tanto peso
	jr c,no_lo_tienes_2		;b315   ; mas de 255
	ld hl,0d19bh		;b317   ; ya pesa mas de 255
	cp (hl)			;b31a
	jr z,coge_si_cabe		;b31b   ; mira si cabe
	ld l,02bh		;b31d
	jr nc,no_lo_tienes_2		;b31f   ; pasa de lo que se aguanta
coge_si_cabe:		; Mira si cabe
	ld l,024h		;b321   ; "Coges"
	ld h,01bh		;b323   ; y "Imposible llevar mas trastos"
coge_si_cabe_1:
	push hl			;b325
	ld a,(0d168h)		;b326   ; cuantos llevas
	ld hl,0d18ch		;b329   ; cuantos objetos caben
	cp (hl)			;b32c   ; ya no te caben mas
	jr nc,dice_y_sigue_1		;b32d
	ex de,hl			;b32f
	ld (hl),0feh		;b330   ; encima
	inc (ix+001h)		;b332   ; uno mas
	pop hl			;b335
dice_y_sigue:		; Dice el mensaje L y sigue
	call mensaje_del_sistema		;b336   ; "has cogido"
	jp orden_hecha		;b339   ; con un parametro
dice_y_sigue_1:
	pop hl			;b33c
	ld l,h			;b33d
	ld a,(0d0a8h)		;b33e   ; hay un DOALL en marcha?
	or a			;b341
	jp z,dice_y_acaba		;b342   ; no: no hay que pararlo
	ld a,(00103h)		;b345   ; hace que el DOALL acabe
	ld (0d0a8h),a		;b348   ; el tope, y no hay mas
dice_y_sigue_2:
	jp dice_y_acaba		;b34b   ; el mensaje del sistema L, y se acaba
o_autod:		; Deja lo que nombra la orden
	call busca_lo_que_llevas		;b34e   ; busca el objeto entre lo que llevas
	jr z,no_lo_tienes		;b351
	dec bc			;b353
o_drop:		; Deja el objeto A
	call este_es_el_objeto		;b354   ; apunta en las marcas 51 a 57 el objeto y lo que se sabe de el
	ld a,(de)			;b357
	cp 0fdh		;b358   ; puesto?
	ld l,018h		;b35a   ; "No puedes. Llevas"
	jr z,dice_y_sigue_2		;b35c
	ld l,031h		;b35e   ; "No tienes"
	cp (ix+026h)		;b360   ; esta en el suelo?
	jr z,dice_y_sigue_2		;b363
	ld l,01ch		;b365   ; "si no lo tienes"
	cp 0feh		;b367
	jr nz,dice_y_sigue_2		;b369   ; no lo tienes
	ld a,(0d18dh)		;b36b   ; aqui se queda
	ld (de),a			;b36e
	dec (ix+001h)		;b36f   ; uno menos
	ld l,027h		;b372   ; "Dejas"
	jr dice_y_sigue		;b374
o_autor:		; Se quita lo que nombra la orden
	push bc			;b376
	ld a,0fdh		;b377
	ld b,0feh		;b379
	call busca_en_dos_sitios_1		;b37b
	pop bc			;b37e
	dec bc			;b37f
	jr nz,o_remove_1		;b380
	ld l,017h		;b382   ; "No lo llevas puesto"
no_lo_tienes:
	jr c,no_lo_tienes_2		;b384
no_lo_tienes_1:
	ld l,008h		;b386
no_lo_tienes_2:
	jp dice_y_acaba		;b388   ; el mensaje del sistema L, y se acaba
o_remove:		; Se quita el objeto A
	call este_es_el_objeto		;b38b   ; apunta en las marcas 51 a 57 el objeto y lo que se sabe de el
o_remove_1:
	ld a,(de)			;b38e
	ld l,032h		;b38f   ; "no lo llevas"
	cp 0feh		;b391
	jr z,no_lo_tienes_2		;b393
	cp (ix+026h)		;b395   ; la 38: la localidad
	jr z,no_lo_tienes_2		;b398
	ld l,017h		;b39a   ; "No lo llevas puesto"
	cp 0fdh		;b39c
	jr nz,no_lo_tienes_2		;b39e
	call se_puede_poner		;b3a0   ; C, el objeto se puede poner
	inc l			;b3a3   ; "No puedes quitarte"
	jr nc,no_lo_tienes_2		;b3a4   ; se puede quitar?
	ld l,026h		;b3a6   ; "Te quitas"
	ld h,02ah		;b3a8   ; "te has puesto"
	jp coge_si_cabe_1		;b3aa   ; y si no caben, "tienes las manos llenas"
o_autow:		; Se pone lo que nombra la orden
	push bc			;b3ad
	ld b,0fdh		;b3ae   ; puesto?
	call busca_en_dos_sitios		;b3b0   ; busca el objeto que nombra la orden, por orden de sitios
	pop bc			;b3b3
	ld l,01ch		;b3b4   ; "si no lo tienes"
	jr z,no_lo_tienes		;b3b6   ; "no lo tienes"
	dec bc			;b3b8
o_wear:		; Se pone el objeto A
	call este_es_el_objeto		;b3b9   ; apunta en las marcas 51 a 57 el objeto y lo que se sabe de el
	ld a,(de)			;b3bc
	ld l,031h		;b3bd   ; "No tienes"
	cp (ix+026h)		;b3bf   ; la 38: la localidad
	jr z,no_lo_tienes_2		;b3c2
	ld l,01dh		;b3c4   ; "Ya llevas" puesto
	cp 0fdh		;b3c6
	jr z,no_lo_tienes_2		;b3c8
	dec l			;b3ca   ; "si no lo tienes"
	jr c,no_lo_tienes_2		;b3cb
	call se_puede_poner		;b3cd   ; se puede poner?
	jr nc,no_lo_tienes_2		;b3d0
	ex de,hl			;b3d2   ; se puede quitar?
	ld (hl),0fdh		;b3d3   ; puesto
	dec (ix+001h)		;b3d5   ; cuantos objetos se llevan
	ld l,025h		;b3d8   ; "Te pones"
	jp dice_y_sigue		;b3da   ; dice el mensaje L y sigue
o_pause:		; Espera A interrupciones, o una tecla
	ld e,a			;b3dd   ; "te has quitado"
	ld d,000h		;b3de
	push bc			;b3e0   ; guarda por donde va
	call espera_DE		;b3e1   ; DE interrupciones, o una tecla
	pop bc			;b3e4
	jr orden_hecha		;b3e5   ; con un parametro
o_goto:		; Va a la localidad A
	ld (0d18dh),a		;b3e7   ; guarda la localidad
	jr orden_hecha		;b3ea   ; con un parametro
o_desc:		; Escribe el texto de la localidad A
	ld de,(0010eh)		;b3ec   ; las localidades
	ld hl,00104h		;b3f0   ; cuantas hay
	jr o_sysmess_1		;b3f3
o_message:		; El mensaje A, con un salto detras
	set 6,(ix-001h)		;b3f5   ; con un salto detras
o_mes:		; El mensaje A
	ld de,(00110h)		;b3f9   ; los mensajes
	ld hl,00105h		;b3fd   ; cuantos mensajes hay
	jr o_sysmess_1		;b400
o_sysmess:		; El mensaje del sistema A
	ld de,(00112h)		;b402   ; los mensajes del sistema
	ld hl,00106h		;b406   ; cuantos mensajes del sistema hay
o_sysmess_1:
	cp (hl)			;b409   ; no hay tantos
	jr nc,escribe_el_texto_n_1		;b40a
	ex de,hl			;b40c
escribe_el_texto_n:		; Escribe el texto A de la tabla HL
	ld d,000h		;b40d
	ld e,a			;b40f   ; dos bytes por texto
	add hl,de			;b410
	add hl,de			;b411
	ld e,(hl)			;b412
	inc hl			;b413
	ld d,(hl)			;b414
	ex de,hl			;b415
	call escribe_texto		;b416   ; escribe
	jr orden_hecha		;b419   ; con un parametro
escribe_el_texto_n_1:
	ld d,007h		;b41b
	jp error_d		;b41d   ; el error D del juego
o_destroy:		; El objeto, a ninguna parte
	call este_es_el_objeto		;b420   ; apunta en las marcas 51 a 57 el objeto y lo que se sabe de el
	ex de,hl			;b423
	ld a,(hl)			;b424
	cp 0feh		;b425
	ld (hl),0fch		;b427   ; 252: en ninguna parte
o_destroy_1:
	jr nz,orden_hecha		;b429   ; con un parametro
	dec (ix+001h)		;b42b   ; cuantos objetos se llevan
	jr orden_hecha		;b42e   ; con un parametro
o_create:		; El objeto, aqui
	call este_es_el_objeto		;b430   ; apunta en las marcas 51 a 57 el objeto y lo que se sabe de el
	ld a,(de)			;b433
	cp 0feh		;b434
	ld a,(0d18dh)		;b436   ; aqui
	ld (de),a			;b439
	jr o_destroy_1		;b43a
o_swap:		; Cambia de sitio dos objetos
	inc bc			;b43c   ; el segundo
	ld a,(bc)			;b43d
	call este_es_el_objeto		;b43e   ; su sitio
	ld l,a			;b441
	ld h,000h		;b442
	ld a,(de)			;b444   ; su sitio
	push de			;b445
	ld de,0d267h		;b446   ; donde esta cada objeto
	add hl,de			;b449
	ld d,(hl)			;b44a
	ld (hl),a			;b44b   ; el del primero
	pop hl			;b44c
	ld (hl),d			;b44d
	jr orden_hecha		;b44e   ; cambia uno por otro
o_set:		; La marca, a 255
	ld (hl),0ffh		;b450
	jr orden_hecha		;b452   ; con un parametro
o_clear:		; La marca, a 0
	ld (hl),000h		;b454
orden_hecha:		; Con un parametro: lo salta
	inc bc			;b456
orden_hecha_0:		; Sin el
	pop hl			;b457
	set 4,(ix-001h)		;b458   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	jp orden_siguiente		;b45c   ; ejecuta la orden de
o_plus:		; Suma a la marca
	inc bc			;b45f
	ld d,a			;b460
	ld a,(bc)			;b461
o_plus_1:
	add a,(hl)			;b462
	jr nc,marca_nueva		;b463   ; pone E en la marca A
	ld a,0ffh		;b465   ; el tope es 255
	jr marca_nueva		;b467   ; pone E en la marca A
o_minus:		; Resta de la marca
	inc bc			;b469
	ld a,(bc)			;b46a
o_minus_1:
	ld d,a			;b46b
	ld a,(hl)			;b46c
	sub d			;b46d
	jr nc,o_minus_2		;b46e   ; y el suelo, cero
	xor a			;b470
o_minus_2:
	ld (hl),a			;b471
	jr orden_hecha		;b472
o_copybf:		; Una marca en otra, al reves que COPYFF
	inc bc			;b474
	push af			;b475   ; guarda la primera
	ld a,(bc)			;b476
	push hl			;b477
	ld e,a			;b478
	ld d,000h		;b479
	ld hl,0d167h		;b47b   ; las marcas
	add hl,de			;b47e
	ld e,(hl)			;b47f   ; lo que vale la segunda
	pop hl			;b480
	pop af			;b481
	jr marca_nueva_1		;b482   ; y se guarda en la primera
o_let:		; Pone la marca
	inc bc			;b484
	ld d,a			;b485
	ld a,(bc)			;b486
marca_nueva:		; Pone E en la marca A; si es la 38, mira que la localidad exista
	ld e,a			;b487
	ld a,d			;b488
marca_nueva_1:
	cp 026h		;b489   ; la marca 38 es la localidad
	jr nz,marca_nueva_2		;b48b
	ld a,(00104h)		;b48d   ; cuantas localidades hay
	cp e			;b490
	ld d,001h		;b491
	jp c,error_d		;b493   ; no existe
	jp z,error_d		;b496
marca_nueva_2:
	ld (hl),e			;b499
	jr orden_hecha		;b49a
o_newline:		; Un salto de linea
	call salto_de_linea		;b49c   ; escribe un salto de linea
	jr orden_hecha_0		;b49f
o_dprint:		; El numero de dos bytes que hay en las marcas A y A+1
	ld e,(hl)			;b4a1   ; la baja y la alta
	inc hl			;b4a2
	ld d,(hl)			;b4a3
	call escribe_numero		;b4a4   ; el numero DE
	jr orden_hecha		;b4a7
o_print:		; El numero de la marca A
	ld e,(hl)			;b4a9
	call escribe_byte		;b4aa   ; el numero E
	jr orden_hecha		;b4ad
o_isat:		; Cierta si el objeto esta en ese sitio
	inc bc			;b4af
	ex de,hl			;b4b0
	ld a,(bc)			;b4b1
	call o_255_es_aqui		;b4b2   ; un 255 quiere decir la localidad donde se esta
	cp (hl)			;b4b5
	jp nz,condicion_falsa		;b4b6
	jp cierta_salta_uno		;b4b9
o_isnotat:		; Cierta si no
	inc bc			;b4bc
	ex de,hl			;b4bd
	ld a,(bc)			;b4be
	call o_255_es_aqui		;b4bf   ; un 255 quiere decir la localidad donde se esta
	cp (hl)			;b4c2
	jp nz,cierta_salta_uno		;b4c3
	jp condicion_falsa		;b4c6   ; no se cumple
o_place:		; Lleva el objeto A al sitio del segundo parametro
	call este_es_el_objeto		;b4c9   ; el objeto
	inc bc			;b4cc
	ex de,hl			;b4cd
	ld a,(bc)			;b4ce
	call o_255_es_aqui		;b4cf   ; un 255 quiere decir la localidad donde se esta
	push af			;b4d2
	ld a,(hl)			;b4d3
	jr o_copyoo_3		;b4d4
o_puto:
	call o_255_es_aqui		;b4d6   ; un 255 quiere decir la localidad donde se esta
	push af			;b4d9
	ld a,(0d19ah)		;b4da   ; el ultimo nombrado
	jr o_copyoo_2		;b4dd
o_copyfo:		; Un objeto, a donde diga una marca
	ld a,(hl)			;b4df
	cp 0ffh		;b4e0
	jr nz,o_copyoo_1		;b4e2
	ld d,002h		;b4e4
	jp error_d		;b4e6   ; el error D del juego
o_copyoo:		; Un objeto, a donde este otro
	ld a,(de)			;b4e9   ; el sitio del primero
o_copyoo_1:
	push af			;b4ea
	inc bc			;b4eb   ; el segundo
	ld a,(bc)			;b4ec
	call este_es_el_objeto		;b4ed   ; apunta en las marcas 51 a 57 el objeto y lo que se sabe de el
o_copyoo_2:
	call donde_esta		;b4f0   ; donde esta el objeto A
o_copyoo_3:
	cp 0feh		;b4f3   ; se llevaba?
	jr nz,o_copyoo_4		;b4f5   ; se llevaba?
	dec (ix+001h)		;b4f7   ; uno menos
o_copyoo_4:
	pop af			;b4fa   ; uno menos
	cp 0feh		;b4fb   ; 252 a 255: los que se llevan encima
	jr nz,o_copyoo_5		;b4fd
	inc (ix+001h)		;b4ff   ; uno mas
o_copyoo_5:
	ld (hl),a			;b502
	jp orden_hecha		;b503   ; con un parametro
o_copyff:		; Una marca, en otra
	ex de,hl			;b506
o_copyof:		; Donde esta el objeto, a una marca
	call segunda_marca_1		;b507
	jp marca_nueva		;b50a   ; pone E en la marca A
segunda_marca:		; La marca del segundo parametro
	ex de,hl			;b50d
segunda_marca_1:
	inc bc			;b50e
	ld a,(bc)			;b50f   ; el segundo parametro
	push bc			;b510
	ld c,a			;b511
	ld b,000h		;b512
	ld hl,0d167h		;b514   ; las marcas
	add hl,bc			;b517
	ld a,(de)			;b518   ; donde esta el primero
	ld e,a			;b519   ; donde esta el primero
	ld d,c			;b51a
	pop bc			;b51b
	ret			;b51c
o_add:		; Suma una marca a otra
	call segunda_marca		;b51d   ; la marca del segundo parametro
	jp o_plus_1		;b520
o_sub:		; Resta una marca de otra
	call segunda_marca		;b523   ; la marca del segundo parametro
	jp o_minus_1		;b526
o_listobj:		; Lista lo que hay aqui
	ld d,(ix+026h)		;b529   ; la 38: la localidad
	set 1,(ix-001h)		;b52c   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	call lista_objetos		;b530   ; "Aqui hay
	jp orden_hecha_0		;b533   ; sin el
o_parse:		; Con 0 pide una orden al jugador; con otra cosa, lee lo que se le ha dicho a otro personaje
	push bc			;b536
	or a			;b537   ; 0: la del jugador
	jr nz,o_parse_1		;b538
	call lee_orden		;b53a   ; pide una orden
	jr o_parse_2		;b53d
o_parse_1:
	call lee_entre_comillas		;b53f   ; lo que va entre comillas
o_parse_2:
	pop bc			;b542
	jp c,cierta_salta_uno		;b543   ; no se entiende: se sigue con la orden siguiente
	set 4,(ix-001h)		;b546   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	jp condicion_falsa		;b54a   ; no se cumple
o_listat:		; Lista lo que hay en el sitio A
	call o_255_es_aqui		;b54d   ; un 255 quiere decir la localidad donde se esta
	ld d,a			;b550
	res 1,(ix-001h)		;b551   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	call lista_objetos		;b555   ; "Aqui hay
	jp orden_hecha		;b558   ; con un parametro
o_process:		; Ejecuta el proceso A y vuelve
	inc bc			;b55b
	ld hl,00107h		;b55c   ; cuantos procesos hay
	cp (hl)			;b55f
	jr nc,o_process_1		;b560   ; no hay tantos
	or a			;b562   ; el proceso 0 no se puede llamar
	jr z,o_process_1		;b563
	call sitio_del_proceso		;b565   ; donde empieza
	push af			;b568   ; cual
	ld a,(0d0a4h)		;b569   ; cuantos procesos hay abiertos
	inc a			;b56c   ; uno mas abierto
	ld (0d0a4h),a		;b56d   ; guarda cuantos procesos hay abiertos
	cp 00ah		;b570   ; diez procesos, uno dentro de otro, como mucho
	jp z,error_3		;b572
	pop af			;b575
	push bc			;b576   ; por donde iba, y el proceso de antes
	ld de,(0d0a5h)		;b577   ; el proceso de ahora
	ld d,000h		;b57b
	push de			;b57d
	ld (0d0a5h),a		;b57e   ; el de ahora
	res 4,(ix-001h)		;b581   ; todavia no se ha hecho nada
	jp fila_siguiente		;b585   ; la fila siguiente del proceso
o_process_1:
	ld d,006h		;b588   ; error 6: no existe
	jp error_d		;b58a   ; el error D del juego
error_3:
	pop af			;b58d
	ld d,003h		;b58e   ; error 3: demasiados
	jp error_d		;b590   ; el error D del juego
o_redo:		; El mismo proceso, desde el principio
	pop hl			;b593
	ld a,(0d0a5h)		;b594   ; el de ahora
	call sitio_del_proceso		;b597   ; donde empieza el proceso A
	jp fila_siguiente		;b59a   ; la fila siguiente del proceso
o_time:
	ld (0d197h),a		;b59d   ; guarda el tiempo para escribir
	inc bc			;b5a0
	ld a,(bc)			;b5a1
	ld e,a			;b5a2
	ld d,0f8h		;b5a3
	jr junta_bits		;b5a5
o_mouse:		; Las dos del raton y los graficos: no hacen nada, y se saltan dos parametros
	inc bc			;b5a7
	jp orden_hecha		;b5a8   ; con un parametro
o_ability:
	ld (0d18ch),a		;b5ab   ; guarda cuantos objetos caben
	inc bc			;b5ae
	ld a,(bc)			;b5af
	ld (0d19bh),a		;b5b0   ; guarda la fuerza
	jp orden_hecha		;b5b3   ; con un parametro
o_input:
	ld (0d190h),a		;b5b6   ; guarda la ventana donde se escribe
	inc bc			;b5b9
	ld a,(bc)			;b5ba
	rlca			;b5bb
	rlca			;b5bc
	rlca			;b5bd
	ld e,a			;b5be
	ld d,0c7h		;b5bf
junta_bits:
	ld a,(0d198h)		;b5c1   ; como se cuenta el tiempo
	xor e			;b5c4
	and d			;b5c5
	xor e			;b5c6
	ld (0d198h),a		;b5c7   ; guarda como se cuenta el tiempo
	jp orden_hecha		;b5ca   ; con un parametro
o_newtext:		; Olvida lo que quede de la frase
	res 2,(ix-001h)		;b5cd   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	jp orden_hecha_0		;b5d1   ; sin el
o_doall:		; Repite la orden con cada objeto de un sitio
	call o_255_es_aqui		;b5d4   ; un 255 quiere decir la localidad donde se esta
	ld (0d199h),a		;b5d7   ; guarda el sitio del DOALL
	ld a,(0d0a8h)		;b5da   ; el objeto de DOALL; 0, no hay
	or a			;b5dd   ; un DOALL dentro de otro: error
	ld d,004h		;b5de
	jp nz,error_d		;b5e0
	pop hl			;b5e3
	res 4,(ix-001h)		;b5e4   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
doall_siguiente:		; El objeto siguiente de los que hay en ese sitio
	push bc			;b5e8
	push hl			;b5e9
	ld de,0ff00h		;b5ea   ; 255 y 0: la senial de DOALL
	push de			;b5ed
	push hl			;b5ee
	push bc			;b5ef
	ld a,(0d0a8h)		;b5f0   ; el objeto de DOALL; 0, no hay
	ld e,a			;b5f3   ; el objeto
doall_siguiente_1:
	ld a,(0d199h)		;b5f4   ; el sitio
	call busca_nombre		;b5f7   ; el objeto siguiente que se llame asi
	jr nc,doall_siguiente_4		;b5fa   ; no quedan mas
	ld (0d189h),a		;b5fc   ; guarda el primer nombre
	cp (ix+02ch)		;b5ff   ; menos el que se haya exceptuado
	inc hl			;b602
	ld a,(hl)			;b603   ; su adjetivo
	ld (0d18ah),a		;b604   ; para el que venga despues
	jr nz,doall_siguiente_3		;b607
	ld a,(0d194h)		;b609   ; su adjetivo
	cp 0ffh		;b60c
	jr z,doall_siguiente_2		;b60e
	cp (hl)			;b610
	jr nz,doall_siguiente_3		;b611
doall_siguiente_2:
	pop hl			;b613
	jr doall_siguiente_1		;b614
doall_siguiente_3:
	ld a,e			;b616
	ld (0d0a8h),a		;b617   ; guarda el objeto de DOALL; 0, no hay
	dec a			;b61a
	call este_es_el_objeto		;b61b   ; el objeto, como si se hubiera nombrado
	pop de			;b61e
	pop bc			;b61f
	jp orden_hecha		;b620   ; con un parametro
doall_siguiente_4:
	xor a			;b623
	ld (0d0a8h),a		;b624   ; ya no hay DOALL
	pop bc			;b627
	pop hl			;b628
	pop hl			;b629
	pop hl			;b62a
	pop hl			;b62b
	jp se_acaba_el_proceso		;b62c   ; vuelve al que lo llamo, o a DOALL
o_weigh:		; El peso del objeto A, en otra marca
	push af			;b62f   ; el objeto
	call segunda_marca_1		;b630
	pop af			;b633
	push hl			;b634
	call peso_de_objeto		;b635   ; lo que pesa el objeto L, con lo que lleve dentro
	ld a,h			;b638
	pop hl			;b639
	jp marca_nueva		;b63a   ; pone E en la marca A
o_weight:
	ld d,a			;b63d
	call peso_que_llevas		;b63e   ; en H, lo que pesan los objetos que llevas y los puestos
	jp marca_nueva		;b641   ; pone E en la marca A
o_random:		; Un numero al azar en la marca A
	push hl			;b644
	call al_azar		;b645   ; un numero de 1 a 100 en H
	ld d,a			;b648
	ld a,h			;b649
	pop hl			;b64a
	jp marca_nueva		;b64b   ; pone E en la marca A
o_autop:		; Mete en A lo que nombra la orden
	ld (0d06eh),a		;b64e   ; donde
	call busca_lo_que_llevas		;b651   ; busca el objeto entre lo que llevas
	jp z,no_lo_tienes		;b654
	jr o_putin_1		;b657   ; a meterlo
o_putin:		; Mete el objeto A en otro
	call este_es_el_objeto		;b659   ; apunta en las marcas 51 a 57 el objeto y lo que se sabe de el
	inc bc			;b65c   ; donde
	ld a,(bc)			;b65d
	ld (0d06eh),a		;b65e   ; guarda donde se mete o de donde se saca
o_putin_1:
	ld a,(de)			;b661
	cp 0fdh		;b662   ; puesto?
	ld l,018h		;b664
	jp z,dice_y_acaba		;b666
	ld l,031h		;b669
	cp (ix+026h)		;b66b   ; esta aqui?
	jp z,dice_y_acaba		;b66e
	cp 0feh		;b671   ; se lleva encima?
	ld l,01ch		;b673
	jp nz,dice_y_acaba		;b675   ; se lleva encima?
	ld a,(0d06eh)		;b678   ; donde se mete
	ld (de),a			;b67b
	dec (ix+001h)		;b67c   ; uno menos
	ld l,02ch		;b67f   ; "en"
	call dice_el_sitio		;b681   ; escribe el mensaje L y el nombre del objeto A
	jp dice_y_sigue		;b684   ; dice el mensaje L y sigue
o_autot:		; Saca de A lo que nombra la orden
	ld (0d06eh),a		;b687   ; de donde
	push bc			;b68a
	ld bc,0fefdh		;b68b
	call busca_en_dos_sitios_2		;b68e
	jr nz,o_autot_1		;b691
	ld a,(0d18dh)		;b693   ; aqui
	ld b,a			;b696   ; aqui
	call busca_en_dos_sitios_1		;b697
o_autot_1:
	pop bc			;b69a
	jr nz,o_autot_2		;b69b
	ld a,(0d06eh)		;b69d   ; de donde
	jr c,o_takeout_3		;b6a0
	jp no_lo_tienes_1		;b6a2
o_autot_2:
	ld a,(0d06eh)		;b6a5   ; de donde
	jr o_takeout_1		;b6a8
o_takeout:		; Saca el objeto A de otro
	call este_es_el_objeto		;b6aa   ; apunta en las marcas 51 a 57 el objeto y lo que se sabe de el
	inc bc			;b6ad
	ld a,(bc)			;b6ae   ; de donde
o_takeout_1:
	ld h,a			;b6af
	ld a,(de)			;b6b0
	ld l,019h		;b6b1
	cp 0fdh		;b6b3
	jp nc,dice_y_acaba		;b6b5
	cp h			;b6b8   ; esta dentro?
	jr nz,o_takeout_2		;b6b9
	ld a,h			;b6bb   ; esta dentro?
	push de			;b6bc
	call donde_esta		;b6bd   ; donde esta ese
	pop de			;b6c0
	cp 0fdh		;b6c1   ; donde esta ese
	jp nc,coge_si_cabe		;b6c3
	jp mira_lo_que_pesa		;b6c6   ; mira si se puede con el
o_takeout_2:
	ld l,02dh		;b6c9
	cp (ix+026h)		;b6cb   ; la 38: la localidad
	ld a,h			;b6ce
	jr z,o_takeout_4		;b6cf   ; "en" o "de"
o_takeout_3:
	ld l,034h		;b6d1
o_takeout_4:
	call dice_el_sitio		;b6d3   ; escribe el mensaje L y el nombre del objeto A
	jp dice_y_acaba		;b6d6   ; el mensaje del sistema L, y se acaba
dice_el_sitio:		; Escribe el mensaje L y el nombre del objeto A
	push af			;b6d9
	call mensaje_del_sistema		;b6da   ; el mensaje del sistema L
	pop af			;b6dd
	set 4,(ix-003h)		;b6de   ; bit 0, hay RAMSAVE; 1, ya hay cifras; 2, texto comprimido; 4, con articulo; 5, en minusculas
	set 5,(ix-003h)		;b6e2   ; bit 0, hay RAMSAVE; 1, ya hay cifras; 2, texto comprimido; 4, con articulo; 5, en minusculas
	call nombre_del_objeto		;b6e6   ; escribe el nombre del objeto A cambiando "un" por "el"
	ld l,033h		;b6e9
	ret			;b6eb
o_whato:		; Busca el objeto que nombra la orden
	push bc			;b6ec
	ld b,0fdh		;b6ed
	call busca_en_dos_sitios		;b6ef   ; busca el objeto que nombra la orden, por orden de sitios
o_whato_1:
	pop bc			;b6f2
	jp orden_hecha_0		;b6f3   ; sin el
o_reset:		; Los objetos, a su sitio
	push bc			;b6f6
	ld hl,(00118h)		;b6f7   ; donde empieza cada uno
coloca_objetos:		; Cada objeto, donde dice la base de datos
	ld de,0d267h		;b6fa   ; donde esta cada objeto
coloca_objetos_1:
	ld a,(hl)			;b6fd
	ldi		;b6fe
	cp 0feh		;b700   ; 254: encima
	jr c,coloca_objetos_1		;b702   ; 255: se acabo la lista
	jr nz,o_whato_1		;b704
	inc (ix+001h)		;b706   ; uno mas
	jr coloca_objetos_1		;b709
o_notdone:		; Acaba el proceso, como si no se hubiera hecho nada
	res 4,(ix-001h)		;b70b   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	pop hl			;b70f
	jp se_acaba_el_proceso		;b710   ; vuelve al que lo llamo, o a DOALL
o_move:		; Lleva la marca A por la conexion del verbo
	push bc			;b713
	ld a,(hl)			;b714
	push hl			;b715
	ld hl,00104h		;b716   ; cuantas localidades hay
	cp (hl)			;b719
	call c,busca_conexion		;b71a   ; C, la hay
	pop hl			;b71d
	pop bc			;b71e
	jp nc,condicion_falsa		;b71f
	ld (hl),a			;b722
	jp orden_hecha		;b723   ; con un parametro
o_isdone:		; Cierta si el ultimo proceso ha hecho algo
	bit 4,(ix-001h)		;b726   ; el bit 4 del estado: se ha hecho algo
	jp nz,condicion_cierta		;b72a
	jp condicion_falsa		;b72d   ; no se cumple
o_isndone:		; Cierta si no ha hecho nada
	bit 4,(ix-001h)		;b730   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	jp nz,condicion_falsa		;b734
	jp condicion_cierta		;b737   ; se cumple
o_skip:		; Salta A filas; de 128 en adelante, hacia atras
	ld h,000h		;b73a
	ld l,a			;b73c   ; cuantas filas, con su signo
	sla l		;b73d   ; cuatro bytes por fila
	jr nc,o_skip_1		;b73f
	dec h			;b741   ; hacia atras
o_skip_1:
	add hl,hl			;b742
	pop de			;b743   ; la fila siguiente
	add hl,de			;b744   ; mas lo que se salta
	jp fila_siguiente		;b745   ; la fila siguiente del proceso
o_synonym:		; Cambia el verbo y el nombre de la orden
	cp 0ffh		;b748   ; 255: se queda el que hay
	jr z,o_synonym_1		;b74a
	ld (0d188h),a		;b74c   ; el verbo
o_synonym_1:
	inc bc			;b74f   ; el nombre
	ld a,(bc)			;b750
	cp 0ffh		;b751
	jr z,o_synonym_2		;b753
	ld (0d189h),a		;b755   ; y lo cambia
o_synonym_2:
	jp orden_hecha		;b758   ; con un parametro
o_setco:		; El objeto A, como si se hubiera nombrado
	call este_es_el_objeto		;b75b   ; apunta en las marcas 51 a 57 el objeto y lo que se sabe de el
	jp orden_hecha		;b75e   ; con un parametro
o_space:		; Un espacio
	ld a,020h		;b761
	call escribe_letra		;b763   ; la letra A
	jp orden_hecha_0		;b766   ; sin el
o_hasat:		; Cierta si esta puesto el bit A de las marcas 59 hacia abajo
	call mira_bit		;b769   ; mira el bit
	jp nz,cierta_salta_uno		;b76c
	jp condicion_falsa		;b76f   ; no se cumple
o_hasnat:		; Cierta si no lo esta
	call mira_bit		;b772   ; mira el bit
	jp nz,condicion_falsa		;b775
	jp cierta_salta_uno		;b778
o_call:		; Llama a la direccion que dicen los dos parametros
	ld l,a			;b77b   ; la mitad baja
	inc bc			;b77c
	ld a,(bc)			;b77d
	inc bc			;b77e
	ld h,a			;b77f   ; y la alta
	call salta_a_hl		;b780
	jp orden_hecha_0		;b783   ; sin el
salta_a_hl:
	jp (hl)			;b786
o_no_existe:		; Las ordenes 101, 120, 122 y 124: error 5
	ld d,005h		;b787
	jp error_d		;b789   ; el error D del juego

; ----------------------------------------------------------------------
; DATOS tabla_de_ordenes: Las 128 rutinas, por su numero
;   0xb78c..0xb88c  (256 bytes)
DATA_tabla_de_ordenes:
	defw 0b1aeh,0b1b5h,0b1bch,0b1c5h,0b1ceh,0b1dah,0b1e6h,0b1edh	; b78c
	defw 0b1f4h,0b1fbh,0b202h,0b20ah,0b210h,0b219h,0b236h,0b242h	; b79c
	defw 0b24eh,0b256h,0b2c1h,0b3ech,0b26ah,0b27fh,0b2a6h,0b2aeh	; b7ac
	defw 0b2b2h,0bfb3h,0bfd4h,0b4a1h,0be5ch,0b2c8h,0b2d0h,0b2e8h	; b7bc
	defw 0b34eh,0b3adh,0b376h,0b3ddh,0b748h,0b3e7h,0b3f5h,0b38bh	; b7cc
	defw 0b2f9h,0b354h,0b3b9h,0b420h,0b430h,0b43ch,0b4c9h,0b450h	; b7dc
	defw 0b454h,0b45fh,0b469h,0b484h,0b49ch,0b4a9h,0b402h,0b4afh	; b7ec
	defw 0b75bh,0b761h,0b769h,0b772h,0b529h,0b2bah,0bf79h,0bf89h	; b7fc
	defw 0bf2ch,0bf30h,0bf37h,0bf51h,0b25bh,0b260h,0b265h,0b51dh	; b80c
	defw 0b523h,0b536h,0b54dh,0b55bh,0b220h,0b3f9h,0beddh,0b225h	; b81c
	defw 0b22ch,0be38h,0bef5h,0b59dh,0be47h,0b5d4h,0b5a7h,0b5a7h	; b82c
	defw 0b4bch,0b62fh,0b659h,0b6aah,0b5cdh,0b5abh,0b63dh,0b644h	; b83c
	defw 0b5b6h,0be82h,0be96h,0bebah,0b6ech,0b77bh,0b4d6h,0b70bh	; b84c
	defw 0b64eh,0b687h,0b713h,0bf11h,0b593h,0bee5h,0b299h,0bf59h	; b85c
	defw 0b23dh,0b231h,0b726h,0b730h,0b73ah,0b292h,0beadh,0b507h	; b86c
	defw 0b787h,0b4e9h,0b787h,0b4dfh,0b787h,0b506h,0b474h,0b6f6h	; b87c

; ======================================================================
; CODIGO 0xb88c..0xbde3  (1367 bytes)
; ======================================================================


mira_bit:		; Mira el bit A: los tres de abajo dicen cual, y los demas en que marca, contando hacia atras desde la 59
	ld h,a			;b88c
	rrca			;b88d
	rrca			;b88e
	rrca			;b88f
	and 01fh		;b890
	ld l,a			;b892
	ld a,03bh		;b893   ; 59
	sub l			;b895
	ld (0b8a6h),a		;b896   ; la marca, dentro de la instruccion de 0xB8A4
	ld a,h			;b899
	rlca			;b89a
	rlca			;b89b
	rlca			;b89c
	and 038h		;b89d   ; y el bit
	or 046h		;b89f   ; 0x46: bit n,(ix+d)
	ld (0b8a7h),a		;b8a1   ; tambien dentro
	defb 0ddh,0cbh,000h,000h	;rlc (ix+000h) & ld b,(ix+000h)		;b8a4   ; bit n,(ix+d), con los dos bytes que se acaban de poner
	ret			;b8a8

; ----------------------------------------------------------------------
; ===== OBJETOS =====
; ----------------------------------------------------------------------
peso_que_llevas:		; En H, lo que pesan los objetos que llevas y los puestos
	xor a			;b8a9
	push hl			;b8aa
	push de			;b8ab
	push bc			;b8ac
	ld bc,(00102h)		;b8ad   ; la palabra vacia
	ld c,a			;b8b1
	ld de,0d267h		;b8b2   ; donde esta cada objeto
peso_que_llevas_1:
	push af			;b8b5
	ld a,(de)			;b8b6
	cp 0fdh		;b8b7   ; encima o puesto
	ld l,c			;b8b9
	ld h,000h		;b8ba
	call nc,peso_de_objeto_1		;b8bc   ; con lo que tenga dentro
	pop af			;b8bf
	add a,h			;b8c0
	jr nc,peso_que_llevas_2		;b8c1
	ld a,0ffh		;b8c3
	jr peso_que_llevas_3		;b8c5   ; el siguiente
peso_que_llevas_2:
	inc c			;b8c7
	inc de			;b8c8   ; el siguiente
	djnz peso_que_llevas_1		;b8c9
peso_que_llevas_3:
	pop bc			;b8cb
	pop de			;b8cc
	pop hl			;b8cd
	ret			;b8ce
peso_de_objeto:		; Lo que pesa el objeto L, con lo que lleve dentro
	ld l,a			;b8cf   ; el objeto
peso_de_objeto_1:
	ex de,hl			;b8d0
	xor a			;b8d1
	ld d,a			;b8d2
	ld (0d070h),a		;b8d3   ; cuantos van, uno dentro de otro
	call pesa_con_lo_de_dentro		;b8d6
	ex de,hl			;b8d9
	ld a,l			;b8da
	ret			;b8db
pesa_con_lo_de_dentro:
	push hl			;b8dc
	push de			;b8dd
	push bc			;b8de
	call ficha_del_peso		;b8df   ; el peso y las clases del objeto E
	and 07fh		;b8e2   ; seis bits
	add a,0c0h		;b8e4
	res 6,a		;b8e6
	res 7,a		;b8e8
	jr nc,pesa_con_lo_de_dentro_4		;b8ea
	and 03fh		;b8ec
	jr z,pesa_con_lo_de_dentro_3		;b8ee   ; pesa cero, y no cuenta lo de dentro
	ld c,a			;b8f0   ; lo que pesa
	ld a,(0d070h)		;b8f1   ; uno mas adentro
	inc a			;b8f4
	ld (0d070h),a		;b8f5   ; guarda cuantos objetos van, uno dentro de otro
	cp 00ah		;b8f8   ; diez como mucho
	jr z,pesa_con_lo_de_dentro_2		;b8fa
	ld a,c			;b8fc   ; su peso
	ld bc,(00102h)		;b8fd   ; B, cuantos objetos hay
	ld c,e			;b901
	ld e,000h		;b902
	ld d,a			;b904
	ld hl,0d267h		;b905   ; donde esta cada objeto
pesa_con_lo_de_dentro_1:
	ld a,(hl)			;b908   ; donde esta cada uno
	cp c			;b909   ; lo que hay dentro
	call z,pesa_con_lo_de_dentro		;b90a
	inc hl			;b90d
	inc e			;b90e
	djnz pesa_con_lo_de_dentro_1		;b90f
pesa_con_lo_de_dentro_2:
	ld hl,0d070h		;b911   ; uno menos
	dec (hl)			;b914
	ld a,d			;b915
pesa_con_lo_de_dentro_3:
	scf			;b916
pesa_con_lo_de_dentro_4:
	pop bc			;b917
	pop de			;b918
	pop hl			;b919
	push af			;b91a
	add a,d			;b91b   ; con el tope en 255
	ld d,a			;b91c
	jr nc,pesa_con_lo_de_dentro_5		;b91d
	ld d,0ffh		;b91f
pesa_con_lo_de_dentro_5:
	pop af			;b921
	ret			;b922
o_255_es_aqui:		; Un 255 quiere decir la localidad donde se esta
	cp 0ffh		;b923
	ret nz			;b925
	ld a,(0d18dh)		;b926   ; la localidad
	ret			;b929
se_puede_poner:		; C, el objeto se puede poner
	push de			;b92a
	ld e,(ix+033h)		;b92b   ; la 51: el ultimo objeto
	call ficha_del_peso		;b92e   ; el peso y las clases del objeto E
	pop de			;b931
	ld l,028h		;b932
	rlca			;b934
	ret			;b935
ficha_del_peso:		; El peso y las clases del objeto E
	ld d,000h		;b936
	ld hl,(0011ch)		;b938   ; el peso de cada objeto
	add hl,de			;b93b
	ld a,(hl)			;b93c
	ret			;b93d
donde_esta:		; Donde esta el objeto A
	ld e,a			;b93e
	ld d,000h		;b93f
donde_esta_1:
	ld hl,0d267h		;b941   ; donde esta cada objeto
	add hl,de			;b944
	ld a,(hl)			;b945
	ret			;b946
busca_lo_que_llevas:		; Busca el objeto entre lo que llevas; Z, no
	push bc			;b947
	ld b,0fdh		;b948
	call busca_en_dos_sitios		;b94a   ; busca el objeto que nombra la orden, por orden de sitios
	pop bc			;b94d
	ld l,01ch		;b94e
	ret			;b950
busca_en_dos_sitios:		; Busca el objeto que nombra la orden, por orden de sitios
	ld a,0feh		;b951
busca_en_dos_sitios_1:
	ld c,(ix+026h)		;b953   ; la 38: la localidad
busca_en_dos_sitios_2:
	ld (0d19ah),a		;b956   ; guarda el ultimo objeto
	ld a,(0d189h)		;b959   ; el primer nombre
	inc a			;b95c
	scf			;b95d
	jr z,busca_en_dos_sitios_3		;b95e   ; 255: no se ha nombrado ninguno
	push bc			;b960
	ld b,(ix+033h)		;b961   ; la 51: el ultimo objeto
	call busca_en_un_sitio		;b964   ; busca el objeto en el sitio B
	jr c,busca_en_dos_sitios_4		;b967
	pop bc			;b969
	call busca_en_un_sitio		;b96a   ; busca el objeto en el sitio B
	jr c,busca_en_dos_sitios_5		;b96d
	ld b,c			;b96f
	call busca_en_un_sitio		;b970   ; busca el objeto en el sitio B
	jr c,busca_en_dos_sitios_5		;b973
	ld b,0ffh		;b975
	call busca_en_un_sitio		;b977   ; busca el objeto en el sitio B
	jr c,busca_en_dos_sitios_6		;b97a   ; en ningun sitio
busca_en_dos_sitios_3:
	ld a,0ffh		;b97c   ; en ningun sitio
	jr este_es_el_objeto		;b97e   ; apunta en las marcas 51 a 57 el objeto y lo que se sabe de el
busca_en_dos_sitios_4:
	pop bc			;b980   ; esta
busca_en_dos_sitios_5:
	or a			;b981
busca_en_dos_sitios_6:
	dec hl			;b982
	ex de,hl			;b983   ; esta
	dec hl			;b984
	ld a,l			;b985
	jr este_es_el_objeto		;b986   ; apunta en las marcas 51 a 57 el objeto y lo que se sabe de el
busca_en_un_sitio:		; Busca el objeto en el sitio B; C, esta
	ld e,000h		;b988
busca_en_un_sitio_1:
	call busca_nombre_1		;b98a
	ret nc			;b98d
	call mismo_adjetivo		;b98e   ; mira que el adjetivo coincida
	pop hl			;b991
	jr nz,busca_en_un_sitio_1		;b992
	scf			;b994
	ret			;b995
mismo_adjetivo:		; Mira que el adjetivo coincida; Z, si
	cp (ix+022h)		;b996   ; la 34: el primer nombre
	ret nz			;b999
	ld a,(0d18ah)		;b99a   ; su adjetivo
	cp 0ffh		;b99d
	ret z			;b99f
	inc hl			;b9a0
	cp (hl)			;b9a1
	ret			;b9a2
este_es_el_objeto:		; Apunta en las marcas 51 a 57 el objeto y lo que se sabe de el
	push af			;b9a3
	push hl			;b9a4
	push de			;b9a5
	ld hl,00000h		;b9a6
	ld (0d19dh),hl		;b9a9   ; guarda donde esta el objeto
	ld (0d19fh),hl		;b9ac   ; guarda si guarda cosas y si se puede poner
	ld (0d1a1h),hl		;b9af   ; todo a cero, y las dos ultimas tambien
	ld e,a			;b9b2
	ld (0d19ah),a		;b9b3   ; guarda el ultimo objeto
	cp 0ffh		;b9b6
	jr z,este_es_el_objeto_1		;b9b8
	ld hl,00103h		;b9ba   ; cuantos objetos hay
	cp (hl)			;b9bd   ; no hay tantos: error
	jr nc,este_es_el_objeto_2		;b9be
	call ficha_del_peso		;b9c0   ; el peso y las clases del objeto E
	rla			;b9c3   ; el bit 7: se puede poner
	rr (ix+039h)		;b9c4   ; la 57: 128, se puede poner
	rla			;b9c8   ; el 6: guarda cosas
	rr (ix+038h)		;b9c9   ; la 56: 128, guarda cosas
	call donde_esta_1		;b9cd
	ld (0d19dh),a		;b9d0   ; guarda donde esta el objeto
	ex de,hl			;b9d3
	call peso_de_objeto_1		;b9d4
	ld (ix+037h),h		;b9d7   ; la 55: lo que pesa
	ld h,000h		;b9da   ; el numero del objeto
	ex de,hl			;b9dc
	ld hl,(0011eh)		;b9dd   ; las clases de cada objeto: solo las hay en la version 2
	add hl,de			;b9e0   ; dos bytes por objeto
	add hl,de			;b9e1
	ld a,(hl)			;b9e2
	ld (0d1a2h),a		;b9e3   ; la marca 59
	inc hl			;b9e6
	ld a,(hl)			;b9e7
	ld (0d1a1h),a		;b9e8   ; y la 58
este_es_el_objeto_1:
	pop de			;b9eb
	pop hl			;b9ec
	pop af			;b9ed
	ret			;b9ee
este_es_el_objeto_2:
	pop de			;b9ef
	pop hl			;b9f0
	pop af			;b9f1
	pop af			;b9f2
	ld d,000h		;b9f3
	jp error_d		;b9f5   ; el error D del juego
busca_nombre:		; El objeto siguiente que se llame asi; C, lo hay
	ld b,a			;b9f8
busca_nombre_1:
	ld hl,0d267h		;b9f9   ; donde esta cada objeto
	ld d,000h		;b9fc
	add hl,de			;b9fe
busca_nombre_2:
	ld a,(00103h)		;b9ff   ; cuantos objetos hay
	cp e			;ba02
	ret z			;ba03
	ld a,b			;ba04
	inc de			;ba05
	cp 0ffh		;ba06
	jr z,busca_nombre_3		;ba08
	cp (hl)			;ba0a
busca_nombre_3:
	inc hl			;ba0b
	jr nz,busca_nombre_2		;ba0c
	ex (sp),hl			;ba0e
	push hl			;ba0f
	push de			;ba10
	dec e			;ba11
	ld hl,(0011ah)		;ba12   ; el nombre de cada objeto
	add hl,de			;ba15
	add hl,de			;ba16
	ld a,(hl)			;ba17
	cp 0ffh		;ba18
	pop de			;ba1a
	ret c			;ba1b   ; sin adjetivo, vale
	pop hl			;ba1c
	ex (sp),hl			;ba1d
	jr busca_nombre_2		;ba1e
lista_objetos:		; "Aqui hay...", con comas y una "y" al final
	push bc			;ba20
	ld bc,00000h		;ba21
	push bc			;ba24
	res 7,(ix+035h)		;ba25   ; la 53: como se listan los objetos
	res 4,(ix-003h)		;ba29   ; bit 0, hay RAMSAVE; 1, ya hay cifras; 2, texto comprimido; 4, con articulo; 5, en minusculas
	set 5,(ix-003h)		;ba2d   ; bit 0, hay RAMSAVE; 1, ya hay cifras; 2, texto comprimido; 4, con articulo; 5, en minusculas
lista_objetos_1:
	ld hl,0d267h		;ba31   ; donde esta cada objeto
	add hl,bc			;ba34   ; donde esta el objeto C
	ld a,(hl)			;ba35
	cp 0ffh		;ba36   ; se acabaron
	jr z,uno_de_la_lista_3		;ba38
	cp d			;ba3a   ; es del sitio que se lista?
	jr nz,lista_objetos_4		;ba3b
	ld h,c			;ba3d
	ld l,000h		;ba3e
	ex (sp),hl			;ba40
	push hl			;ba41
	pop af			;ba42
	bit 7,(ix+035h)		;ba43   ; el primero?
	jr nz,lista_objetos_3		;ba47
	set 7,(ix+035h)		;ba49   ; la 53: como se listan los objetos
	bit 1,(ix-001h)		;ba4d   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	jr z,lista_objetos_2		;ba51   ; "aqui hay", si toca
	ld l,001h		;ba53
	call mensaje_del_sistema		;ba55   ; el mensaje del sistema L
	bit 6,(ix+035h)		;ba58   ; la 53: como se listan los objetos
	call z,salto_de_linea		;ba5c   ; en columna o seguidos
lista_objetos_2:
	ex (sp),hl			;ba5f
	ld l,001h		;ba60
	ex (sp),hl			;ba62
	jr lista_objetos_4		;ba63
lista_objetos_3:
	call uno_de_la_lista		;ba65   ; un objeto de la lista, con su coma si toca
lista_objetos_4:
	inc bc			;ba68
	jr lista_objetos_1		;ba69
uno_de_la_lista:		; Un objeto de la lista, con su coma si toca
	bit 6,(ix+035h)		;ba6b   ; la 53: como se listan los objetos
	jr nz,uno_de_la_lista_1		;ba6f
	ld l,a			;ba71
	call sitio_del_objeto_1		;ba72
	jp con_salto_detras		;ba75
uno_de_la_lista_1:
	jr c,uno_de_la_lista_2		;ba78
	push af			;ba7a
	ld l,02eh		;ba7b   ; la coma
	call mensaje_del_sistema		;ba7d   ; el mensaje del sistema L
	pop af			;ba80
uno_de_la_lista_2:
	jp nombre_del_objeto		;ba81   ; escribe el nombre del objeto A cambiando "un" por "el"
uno_de_la_lista_3:
	pop af			;ba84
	pop bc			;ba85
	bit 7,(ix+035h)		;ba86   ; la 53: como se listan los objetos
	jr z,fin_de_la_lista_1		;ba8a
	bit 6,(ix+035h)		;ba8c   ; la 53: como se listan los objetos
	jr z,uno_de_la_lista		;ba90
	jr c,uno_de_la_lista_4		;ba92
	push af			;ba94
	ld l,02fh		;ba95   ; la "y"
	call mensaje_del_sistema		;ba97   ; el mensaje del sistema L
	pop af			;ba9a
	scf			;ba9b
uno_de_la_lista_4:
	call uno_de_la_lista		;ba9c   ; un objeto de la lista, con su coma si toca
fin_de_la_lista:		; El punto final
	ld l,030h		;ba9f   ; y el punto
	jp mensaje_del_sistema		;baa1   ; "nada"
fin_de_la_lista_1:
	bit 1,(ix-001h)		;baa4   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	ret nz			;baa8
	ld l,035h		;baa9
	jp mensaje_del_sistema		;baab   ; el mensaje del sistema L
busca_conexion:		; C, la hay: en A, a donde lleva
	ld hl,(00114h)		;baae   ; las conexiones
	ld c,a			;bab1   ; dos bytes por localidad
	ld b,000h		;bab2
	add hl,bc			;bab4   ; dos bytes por localidad
	add hl,bc			;bab5
	ld e,(hl)			;bab6
	inc hl			;bab7
	ld d,(hl)			;bab8
	ex de,hl			;bab9
busca_conexion_1:
	ld a,(hl)			;baba
	cp 0ffh		;babb   ; 255: no hay mas
	ret z			;babd
	cp (ix+021h)		;babe   ; es la palabra?
	inc hl			;bac1   ; la palabra siguiente
	ld a,(hl)			;bac2
	scf			;bac3
	ret z			;bac4
	inc hl			;bac5
	jr busca_conexion_1		;bac6

; ----------------------------------------------------------------------
; ===== LEER LO QUE ESCRIBE EL JUGADOR =====
; ----------------------------------------------------------------------
lee_entre_comillas:		; PARSE: lo que se le dice a alguien
	ld hl,(0d0a0h)		;bac8   ; donde empieza lo que va entre comillas
	ld a,l			;bacb
	or h			;bacc
	jr z,palabra_a_palabra_2		;bacd   ; no hay comillas
	ld d,001h		;bacf
	xor a			;bad1
	jr marcas_de_la_frase		;bad2   ; pone a 255 las marcas de la frase
lee_orden:		; Saca de la frase el verbo, los nombres, los adjetivos y lo demas
	bit 2,(ix-001h)		;bad4   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	jr z,lee_orden_1		;bad8
	ld hl,(0d09eh)		;bada   ; por donde va la frase
	ld a,(hl)			;badd
	cp 00dh		;bade
lee_orden_1:
	push af			;bae0
	scf			;bae1   ; y pide otra linea
	call z,pide_linea		;bae2   ; y pide otra linea
	jr nc,marcas_de_la_frase_2		;bae5
	ld (0d09eh),hl		;bae7   ; guarda por donde va la frase
	pop af			;baea
	ld de,00000h		;baeb
	ld (0d0a0h),de		;baee   ; guarda donde empieza lo que va entre comillas
marcas_de_la_frase:		; Pone a 255 las marcas de la frase
	ld (ix-002h),d		;baf2   ; la frase: bit 0, a otro personaje; 1, hay verbo; 2 y 3, los dos nombres; 4, solo una linea; 5, adverbio
	ld de,0ffffh		;baf5
	ld a,e			;baf8
	jr nz,marcas_de_la_frase_1		;baf9
	ld (0d188h),a		;bafb   ; guarda el verbo
	ld (0d18bh),a		;bafe   ; guarda el adverbio
marcas_de_la_frase_1:
	ld (0d189h),de		;bb01   ; el nombre y su adjetivo
	ld (0d192h),de		;bb05   ; el segundo y el suyo
	ld (0d194h),a		;bb09   ; guarda su adjetivo
	jr palabra_a_palabra_1		;bb0c
marcas_de_la_frase_2:
	pop af			;bb0e
	set 7,(ix+031h)		;bb0f   ; se ha acabado el tiempo: el bit 7 de la 49
	jr palabra_a_palabra_2		;bb13
palabra_a_palabra:
	inc hl			;bb15
palabra_a_palabra_1:
	call salta_espacios		;bb16   ; salta los espacios
	cp 022h		;bb19   ; una comilla: lo que sigue es para otro
	jr z,palabra_a_palabra_2		;bb1b
	call es_letra_1		;bb1d
	jr c,palabra_a_palabra_4		;bb20
	cp 00dh		;bb22   ; el final de la linea
	jr nz,palabra_a_palabra		;bb24
	bit 2,(ix-001h)		;bb26   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	jr z,palabra_a_palabra_2		;bb2a
	res 2,(ix-001h)		;bb2c   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	jr lee_orden		;bb30
palabra_a_palabra_2:
	res 2,(ix-001h)		;bb32   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	scf			;bb36
	ret			;bb37
palabra_a_palabra_3:
	pop hl			;bb38
palabra_a_palabra_4:
	call busca_palabra		;bb39   ; las cinco primeras letras, en el vocabulario
	or a			;bb3c
	jp nz,clase_de_palabra		;bb3d
palabra_a_palabra_5:
	call es_letra		;bb40   ; C, es una letra
	jr c,palabra_a_palabra_4		;bb43
	cp 022h		;bb45
	jr nz,fin_de_frase		;bb47
	bit 0,(ix-002h)		;bb49   ; la frase: bit 0, a otro personaje; 1, hay verbo; 2 y 3, los dos nombres; 4, solo una linea; 5, adverbio
	jr nz,fin_de_frase		;bb4d
	ld de,(0d0a0h)		;bb4f   ; lo que va entre comillas
	ld a,d			;bb53
	or e			;bb54
	jr nz,palabra_a_palabra_2		;bb55
	inc hl			;bb57
	ld (0d0a0h),hl		;bb58   ; guarda donde empieza lo que va entre comillas
palabra_a_palabra_6:
	ld a,(hl)			;bb5b
	cp 00dh		;bb5c
	jr z,palabra_a_palabra_2		;bb5e
	inc hl			;bb60
	cp 022h		;bb61   ; la segunda comilla
	jr nz,palabra_a_palabra_6		;bb63
	call salta_espacios		;bb65   ; salta los espacios
	jr palabra_a_palabra_5		;bb68
fin_de_frase:
	set 2,(ix-001h)		;bb6a   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	bit 0,(ix-002h)		;bb6e   ; la frase: bit 0, a otro personaje; 1, hay verbo; 2 y 3, los dos nombres; 4, solo una linea; 5, adverbio
	jr nz,fin_de_frase_1		;bb72
	ld (0d09eh),hl		;bb74   ; guarda por donde va la frase
	jr fin_de_frase_2		;bb77
fin_de_frase_1:
	ld (0d0a0h),hl		;bb79   ; guarda donde empieza lo que va entre comillas
fin_de_frase_2:
	ld a,(hl)			;bb7c
	cp 00dh		;bb7d
	jr nz,fin_de_frase_3		;bb7f   ; no hay mas ordenes
	res 2,(ix-001h)		;bb81   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
fin_de_frase_3:
	bit 1,(ix-002h)		;bb85   ; la frase: bit 0, a otro personaje; 1, hay verbo; 2 y 3, los dos nombres; 4, solo una linea; 5, adverbio
	jr nz,guarda_el_pronombre		;bb89
	ld a,(0d189h)		;bb8b   ; el primer nombre
	cp 0ffh		;bb8e
	jr z,palabra_a_palabra_2		;bb90
	cp 028h		;bb92   ; de la 20 en adelante no valen como verbo
	ret nc			;bb94
	ld (0d188h),a		;bb95   ; guarda el verbo
	or a			;bb98
	ret			;bb99
guarda_el_pronombre:
	bit 5,(ix-002h)		;bb9a   ; la frase: bit 0, a otro personaje; 1, hay verbo; 2 y 3, los dos nombres; 4, solo una linea; 5, adverbio
	jr nz,guarda_el_pronombre_1		;bb9e
	ld a,0ffh		;bba0
	ld (0d18bh),a		;bba2   ; guarda el adverbio
guarda_el_pronombre_1:
	ld de,(0d193h)		;bba5   ; el segundo nombre
	call guarda_el_pronombre_2		;bba9
	ld de,(0d189h)		;bbac   ; el del segundo nombre
guarda_el_pronombre_2:
	ld a,e			;bbb0
	cp 0ffh		;bbb1
	jr z,guarda_el_pronombre_3		;bbb3
	cp 032h		;bbb5   ; los nombres de menos de 50 no cuentan para el pronombre
	jr c,guarda_el_pronombre_3		;bbb7
	ld (0d195h),de		;bbb9   ; el pronombre sera este
guarda_el_pronombre_3:
	xor a			;bbbd
	ret			;bbbe
clase_de_palabra:		; Que hacer segun sea verbo, adverbio, nombre...
	ld e,a			;bbbf
	ld a,(bc)			;bbc0
	cp 005h		;bbc1   ; 5: conjuncion, se acaba la frase
	jr z,fin_de_frase		;bbc3
	or a			;bbc5
	jr nz,es_adverbio		;bbc6
	bit 1,(ix-002h)		;bbc8   ; la frase: bit 0, a otro personaje; 1, hay verbo; 2 y 3, los dos nombres; 4, solo una linea; 5, adverbio
	jp nz,palabra_a_palabra_4		;bbcc
	ld (ix+021h),e		;bbcf   ; la marca 33: el verbo
	set 1,(ix-002h)		;bbd2   ; la frase: bit 0, a otro personaje; 1, hay verbo; 2 y 3, los dos nombres; 4, solo una linea; 5, adverbio
acaba_en_lo:		; Los verbos que acaban en LO, LA, LOS o LAS llevan dentro el nombre de antes
	push hl			;bbd6
	ld hl,(0d0a9h)		;bbd7   ; donde acaba la palabra
	dec hl			;bbda
	ld a,(hl)			;bbdb
	cp 053h		;bbdc   ; la "s" del plural
	jr nz,acaba_en_lo_1		;bbde
	dec hl			;bbe0
	ld a,(hl)			;bbe1
acaba_en_lo_1:
	cp 041h		;bbe2   ; "a" u "o"
	jr z,acaba_en_lo_2		;bbe4
	cp 04fh		;bbe6
	jr nz,acaba_en_lo_3		;bbe8
acaba_en_lo_2:
	dec hl			;bbea
	ld a,(hl)			;bbeb
	cp 04ch		;bbec   ; y una "l" delante
	ld a,006h		;bbee   ; y se lee otra vez, como nombre
acaba_en_lo_3:
	pop hl			;bbf0
	jr z,es_nombre		;bbf1
	jp palabra_a_palabra_4		;bbf3
es_adverbio:
	cp 001h		;bbf6
	jr nz,es_preposicion		;bbf8
	bit 5,(ix-002h)		;bbfa   ; la frase: bit 0, a otro personaje; 1, hay verbo; 2 y 3, los dos nombres; 4, solo una linea; 5, adverbio
	jp nz,palabra_a_palabra_4		;bbfe
	ld (ix+024h),e		;bc01   ; la 36: el adverbio
	set 5,(ix-002h)		;bc04   ; la frase: bit 0, a otro personaje; 1, hay verbo; 2 y 3, los dos nombres; 4, solo una linea; 5, adverbio
	jp palabra_a_palabra_4		;bc08
es_preposicion:
	cp 004h		;bc0b
	jr nz,es_nombre		;bc0d
	ld a,(0d192h)		;bc0f   ; solo cuenta la primera
	cp 0ffh		;bc12
	jp nz,palabra_a_palabra_4		;bc14
	ld (ix+02bh),e		;bc17   ; la 43: la preposicion
	jp palabra_a_palabra_4		;bc1a
es_nombre:
	push hl			;bc1d
	ld hl,0d165h		;bc1e   ; el estado de la frase
	bit 2,(hl)		;bc21
	jr nz,es_nombre_3		;bc23
	cp 003h		;bc25   ; adjetivo
	jr z,es_nombre_2		;bc27
	cp 002h		;bc29   ; nombre
	jr z,es_nombre_1		;bc2b
	ld a,(0d195h)		;bc2d   ; pronombre
	cp 0ffh		;bc30
	jr z,es_nombre_2		;bc32   ; pronombre
	ld e,a			;bc34
	ld a,(0d196h)		;bc35   ; su adjetivo
	ld (0d18ah),a		;bc38   ; guarda su adjetivo
	set 6,(hl)		;bc3b
es_nombre_1:
	ld a,e			;bc3d
	ld (0d189h),a		;bc3e   ; el nombre
	set 2,(hl)		;bc41
es_nombre_2:
	jp palabra_a_palabra_3		;bc43
es_nombre_3:
	bit 6,(hl)		;bc46
	jr nz,segundo_nombre		;bc48
	set 6,(hl)		;bc4a
	cp 003h		;bc4c
	jr nz,segundo_nombre		;bc4e
	ld (ix+023h),e		;bc50   ; la 35: su adjetivo
	jr es_nombre_2		;bc53
segundo_nombre:
	bit 3,(hl)		;bc55
	jr nz,segundo_nombre_2		;bc57
	cp 003h		;bc59
	jr z,es_nombre_2		;bc5b
	cp 002h		;bc5d
	jr z,segundo_nombre_1		;bc5f
	ld a,(0d195h)		;bc61   ; el pronombre
	cp 0ffh		;bc64
	jr z,es_nombre_2		;bc66
	ld e,a			;bc68
	ld a,(0d196h)		;bc69   ; su adjetivo
	ld (0d194h),a		;bc6c   ; guarda su adjetivo
	set 7,(hl)		;bc6f
segundo_nombre_1:
	ld a,e			;bc71
	ld (0d193h),a		;bc72   ; y el segundo
	set 3,(hl)		;bc75
	jr es_nombre_2		;bc77
segundo_nombre_2:
	bit 7,(hl)		;bc79
	jr nz,es_nombre_2		;bc7b
	set 7,(hl)		;bc7d
	cp 003h		;bc7f
	jr nz,es_nombre_2		;bc81
	ld (ix+02dh),e		;bc83   ; la 45: su adjetivo
	jr es_nombre_2		;bc86
busca_palabra:		; Las cinco primeras letras, en el vocabulario
	ld a,0dfh		;bc88
	ld de,0d069h		;bc8a   ; donde se junta
	ld b,005h		;bc8d   ; cinco letras
busca_palabra_1:
	dec de			;bc8f
	ld (de),a			;bc90
	djnz busca_palabra_1		;bc91
	ld b,005h		;bc93
busca_palabra_2:
	call es_letra		;bc95   ; de cinco en cinco
	jr nc,busca_palabra_4		;bc98
	cpl			;bc9a   ; con los bits al reves, como el vocabulario
	ld (de),a			;bc9b
	inc de			;bc9c
	inc hl			;bc9d
	djnz busca_palabra_2		;bc9e   ; las demas letras se saltan
busca_palabra_3:
	call es_letra		;bca0   ; C, es una letra
	inc hl			;bca3   ; las demas letras se saltan
	jr c,busca_palabra_3		;bca4
	dec hl			;bca6
busca_palabra_4:
	ld (0d0a9h),hl		;bca7   ; guarda donde acaba la palabra
	call salta_espacios		;bcaa   ; salta los espacios
	ld bc,(00116h)		;bcad   ; el vocabulario
	push hl			;bcb1
busca_palabra_5:
	ld hl,0d064h		;bcb2   ; las cinco letras de la palabra
	res 5,(ix-001h)		;bcb5   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
compara_palabra:
	ld d,005h		;bcb9
compara_palabra_1:
	ld a,(bc)			;bcbb
	or a			;bcbc
	jr nz,compara_palabra_2		;bcbd   ; un cero: no esta
	pop hl			;bcbf
	ret			;bcc0
compara_palabra_2:
	cp (hl)			;bcc1
	jr z,compara_palabra_3		;bcc2
	set 5,(ix-001h)		;bcc4   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
compara_palabra_3:
	inc bc			;bcc8
	inc hl			;bcc9
	dec d			;bcca
	jr nz,compara_palabra_1		;bccb
	bit 5,(ix-001h)		;bccd   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	jr nz,compara_palabra_4		;bcd1   ; no es esta: a la siguiente
	ld a,(bc)			;bcd3
	inc bc			;bcd4
	pop hl			;bcd5
	ret			;bcd6
compara_palabra_4:
	inc bc			;bcd7
	inc bc			;bcd8
	jr busca_palabra_5		;bcd9
salta_espacios:		; Salta los espacios
	ld a,(hl)			;bcdb
	cp 020h		;bcdc
	ret nz			;bcde
	inc hl			;bcdf
	jr salta_espacios		;bce0
es_letra:		; C, es una letra
	ld a,(hl)			;bce2   ; letras, cifras y las del espaniol
es_letra_1:
	call es_cifra		;bce3   ; NC, es una cifra
	ccf			;bce6
	ret c			;bce7
	cp 015h		;bce8   ; las letras con acento, de la 16 a la 31
	ccf			;bcea
	ret nc			;bceb
	cp 020h		;bcec
	ret c			;bcee
	cp 041h		;bcef   ; de la A
	ccf			;bcf1
	ret nc			;bcf2
	cp 05bh		;bcf3   ; a la Z
	ret			;bcf5
es_cifra:		; NC, es una cifra
	cp 030h		;bcf6   ; del 0
	ret c			;bcf8
	cp 03ah		;bcf9   ; al 9
	ccf			;bcfb
	ret			;bcfc

; ----------------------------------------------------------------------
; ===== ESCRIBIR =====
; ----------------------------------------------------------------------
nombre_del_objeto:		; Escribe el nombre del objeto A cambiando "un" por "el"
	push hl			;bcfd
	ld hl,00103h		;bcfe   ; hay tantos?
	cp (hl)			;bd01
	jr nc,letra_del_nombre_2		;bd02
	call sitio_del_objeto		;bd04   ; el nombre del objeto L
nombre_del_objeto_1:
	call letra_del_nombre		;bd07   ; las dos primeras letras se saltan
	jr z,nombre_del_objeto_1		;bd0a
	bit 4,(ix-003h)		;bd0c   ; bit 0, hay RAMSAVE; 1, ya hay cifras; 2, texto comprimido; 4, con articulo; 5, en minusculas
	jr nz,nombre_del_objeto_2		;bd10
	and 0dfh		;bd12
	jr un_por_el_2		;bd14
nombre_del_objeto_2:
	cp 0aah		;bd16   ; "U"
	jr z,nombre_del_objeto_3		;bd18
	cp 08ah		;bd1a   ; "u"
	jr nz,un_por_el_2		;bd1c
nombre_del_objeto_3:
	call letra_del_nombre		;bd1e   ; y la "n"
	call letra_del_nombre		;bd21   ; la letra siguiente del nombre
	jr nz,un_por_el		;bd24
	push af			;bd26
	ld a,065h		;bd27   ; "el"
	call letra_quiza_mayuscula		;bd29   ; escribe la letra, en mayuscula si toca
	ld a,06ch		;bd2c
	call escribe_letra		;bd2e   ; la letra A
	jr un_por_el_1		;bd31
letra_quiza_mayuscula:		; Escribe la letra, en mayuscula si toca
	bit 5,(ix-003h)		;bd33   ; bit 0, hay RAMSAVE; 1, ya hay cifras; 2, texto comprimido; 4, con articulo; 5, en minusculas
	jr nz,letra_quiza_mayuscula_1		;bd37
	and 0dfh		;bd39
letra_quiza_mayuscula_1:
	jp escribe_letra		;bd3b   ; la letra A
un_por_el:
	push af			;bd3e
	ld a,06ch		;bd3f   ; "la"
	call letra_quiza_mayuscula		;bd41   ; escribe la letra, en mayuscula si toca
un_por_el_1:
	pop af			;bd44   ; la letra de antes
un_por_el_2:
	cpl			;bd45
	call escribe_letra		;bd46   ; la letra A
	call letra_del_nombre		;bd49   ; la letra siguiente del nombre
	jr un_por_el_2		;bd4c
letra_del_nombre:		; La letra siguiente del nombre; Z, un espacio
	ld a,(hl)			;bd4e
	cp 0f5h		;bd4f   ; el final
	jr z,letra_del_nombre_1		;bd51
	cp 0d1h		;bd53   ; o un punto
	jr z,letra_del_nombre_1		;bd55
	inc hl			;bd57
	cp 0dfh		;bd58
	ret			;bd5a
letra_del_nombre_1:
	pop hl			;bd5b
letra_del_nombre_2:
	pop hl			;bd5c
	ret			;bd5d
sitio_del_proceso:		; Donde empieza el proceso A
	ld l,a			;bd5e
	push de			;bd5f
	ld de,(0010ah)		;bd60   ; los procesos
	jr lee_de_la_tabla		;bd64   ; la direccion L de la tabla DE
sitio_del_objeto:		; El nombre del objeto L
	ld l,a			;bd66
sitio_del_objeto_1:
	push de			;bd67
	ld de,(0010ch)		;bd68   ; los nombres de los objetos
	jr lee_de_la_tabla		;bd6c   ; la direccion L de la tabla DE
sitio_del_sistema:		; El mensaje del sistema L
	push de			;bd6e
	ld de,(00112h)		;bd6f   ; los mensajes del sistema
lee_de_la_tabla:		; La direccion L de la tabla DE
	ld h,000h		;bd73   ; la entrada A de la tabla HL
	add hl,hl			;bd75
	add hl,de			;bd76
	ld e,(hl)			;bd77
	inc hl			;bd78
	ld d,(hl)			;bd79
	ex de,hl			;bd7a
	pop de			;bd7b
	ret			;bd7c
al_azar:		; Un numero de 1 a 100 en H
	push af			;bd7d
	push bc			;bd7e
al_azar_1:
	ld bc,00865h		;bd7f   ; por 101
	ld hl,00000h		;bd82
	ld de,(0d14bh)		;bd85   ; la semilla
	inc e			;bd89
	ld d,h			;bd8a
al_azar_2:
	srl c		;bd8b
	jr nc,al_azar_3		;bd8d
	add hl,de			;bd8f
al_azar_3:
	sla e		;bd90
	rl d		;bd92
	djnz al_azar_2		;bd94
	ld (0d14bh),hl		;bd96   ; guarda la semilla del azar
	ld a,h			;bd99
	or a			;bd9a   ; hasta que no sea cero
	jr z,al_azar_1		;bd9b
	pop bc			;bd9d
	pop af			;bd9e
	ret			;bd9f
escribe_byte:		; El numero E
	ld d,000h		;bda0
escribe_numero:		; El numero DE
	push hl			;bda2
	push de			;bda3
	res 1,(ix-003h)		;bda4   ; bit 0, hay RAMSAVE; 1, ya hay cifras; 2, texto comprimido; 4, con articulo; 5, en minusculas
	ex de,hl			;bda8
	ld de,02710h		;bda9   ; de diez mil en diez mil
	call una_cifra		;bdac   ; una cifra
	ld de,003e8h		;bdaf
	call una_cifra		;bdb2   ; una cifra
	ld de,00064h		;bdb5
	call una_cifra		;bdb8   ; una cifra
	ld de,0000ah		;bdbb
	call una_cifra		;bdbe   ; una cifra
	ld a,l			;bdc1   ; la ultima, siempre
	add a,030h		;bdc2
	call escribe_letra		;bdc4   ; la letra A
	pop de			;bdc7
	pop hl			;bdc8   ; la ultima, siempre
	ret			;bdc9
una_cifra:		; Una cifra: las veces que cabe DE
	xor a			;bdca
una_cifra_1:
	inc a			;bdcb
	or a			;bdcc
	sbc hl,de		;bdcd
	jr nc,una_cifra_1		;bdcf
	add hl,de			;bdd1   ; lo que sobra
	dec a			;bdd2   ; uno de mas
	jr nz,una_cifra_2		;bdd3
	bit 1,(ix-003h)		;bdd5   ; los ceros de delante no se escriben
	ret z			;bdd9
una_cifra_2:
	set 1,(ix-003h)		;bdda   ; bit 0, hay RAMSAVE; 1, ya hay cifras; 2, texto comprimido; 4, con articulo; 5, en minusculas
	add a,030h		;bdde
	jp escribe_letra		;bde0   ; la letra A

; ----------------------------------------------------------------------
; DATOS salto_de_linea_viejo: Dos instrucciones a las que nadie salta
;   0xbde3..0xbde8  (5 bytes)
DATA_salto_de_linea_viejo:
	defb 0cdh,06eh,0bdh,018h,005h	; bde3

; ======================================================================
; CODIGO 0xbde8..0xc00a  (546 bytes)
; ======================================================================


mensaje_del_sistema:		; El mensaje del sistema L
	call sitio_del_sistema		;bde8   ; el mensaje del sistema L
	jr escribe_texto		;bdeb   ; el texto de HL
con_salto_detras:
	set 6,(ix-001h)		;bded   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
escribe_texto:		; El texto de HL: al reves de bits; el "_" y la "@" se cambian por el objeto
	ld a,(hl)			;bdf1
	cpl			;bdf2
	cp 00ah		;bdf3   ; el final
	jr z,fin_del_texto		;bdf5
	set 5,(ix-003h)		;bdf7   ; bit 0, hay RAMSAVE; 1, ya hay cifras; 2, texto comprimido; 4, con articulo; 5, en minusculas
	cp (ix-006h)		;bdfb   ; el "_": el objeto, en minusculas
	jr z,escribe_texto_1		;bdfe
	cp 040h		;be00   ; la "@": en mayusculas
	jr nz,escribe_texto_2		;be02
	res 5,(ix-003h)		;be04   ; bit 0, hay RAMSAVE; 1, ya hay cifras; 2, texto comprimido; 4, con articulo; 5, en minusculas
escribe_texto_1:
	set 4,(ix-003h)		;be08   ; bit 0, hay RAMSAVE; 1, ya hay cifras; 2, texto comprimido; 4, con articulo; 5, en minusculas
	ld a,(0d19ah)		;be0c   ; el ultimo objeto
	call nombre_del_objeto		;be0f   ; escribe el nombre del objeto A cambiando "un" por "el"
	jr letra_siguiente		;be12
escribe_texto_2:
	call escribe_letra		;be14   ; la letra A
letra_siguiente:
	inc hl			;be17
	jr escribe_texto		;be18
fin_del_texto:
	bit 6,(ix-001h)		;be1a   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	ret z			;be1e
	res 6,(ix-001h)		;be1f   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	jp salto_de_linea		;be23   ; escribe un salto de linea
fin_del_texto_1:
	ex (sp),hl			;be26
	ld (0be35h),de		;be27
	ld e,(hl)			;be2b
	inc hl			;be2c
	ld d,(hl)			;be2d
	inc hl			;be2e
	ex de,hl			;be2f
	add hl,de			;be30
	ex de,hl			;be31
	ex (sp),hl			;be32
	push de			;be33
	ld de,00000h		;be34
	ret			;be37
o_mode:
	and 007h		;be38
	ld e,a			;be3a
	ld a,(0d15dh)		;be3b   ; como escribe la ventana
	and 0f8h		;be3e   ; los tres bits de abajo, el juego de letras
	or e			;be40
	ld (0d15dh),a		;be41   ; guarda como escribe la ventana
	jp orden_hecha		;be44   ; con un parametro
o_picture:		; Prepara el dibujo A. Cierta si lo hay y es de localidad
	ld hl,0affdh		;be47   ; cuantos dibujos hay
	cp (hl)			;be4a
	jr nc,o_picture_1		;be4b
	ld (0d06fh),a		;be4d   ; se guarda para DISPLAY
	ld e,a			;be50
	call ficha_del_dibujo		;be51   ; los seis bytes de ventana del dibujo E
	bit 7,(hl)		;be54   ; el bit 7 de su ventana: tiene dibujo propio
	jp nz,cierta_salta_uno		;be56
o_picture_1:
	jp condicion_falsa		;be59   ; no se cumple
o_display:		; Ensenia el dibujo preparado con PICTURE; con otro numero que no sea 0, solo limpia su sitio
	res 7,(ix-004h)		;be5c   ; con dibujo
	or a			;be60
	jr z,o_display_1		;be61
	set 7,(ix-004h)		;be63   ; sin el
o_display_1:
	push bc			;be67
	call suelta_la_palabra		;be68   ; escribe la palabra que estaba esperando
	ld a,(0d15dh)		;be6b   ; como escribe la ventana
	push af			;be6e
	res 6,(ix-00ah)		;be6f   ; sin partir palabras
	ld a,(0d06fh)		;be73   ; el que ha preparado PICTURE
	ld e,a			;be76
	call pinta_dibujo		;be77   ; el dibujo E
	pop af			;be7a
	ld (0d15dh),a		;be7b   ; como estaba
	pop bc			;be7e
	jp orden_hecha		;be7f   ; con un parametro
o_saveat:
	push bc			;be82
	call suelta_la_palabra		;be83   ; escribe la palabra que estaba esperando
	res 5,(ix-00ah)		;be86   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	res 7,(ix-00ah)		;be8a   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	ld hl,(0d15bh)		;be8e   ; donde esta el cursor
	ld (0d150h),hl		;be91   ; guarda el cursor guardado
	jr pon_el_cursor_1		;be94
o_backat:
	push bc			;be96
	call suelta_la_palabra		;be97   ; escribe la palabra que estaba esperando
	res 5,(ix-00ah)		;be9a   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	res 7,(ix-00ah)		;be9e   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	ld de,(0d150h)		;bea2   ; el cursor guardado
pon_el_cursor:
	call mueve_el_cursor		;bea6   ; lleva el cursor a la fila D y la columna E, si caen dentro
pon_el_cursor_1:
	pop bc			;bea9
	jp orden_hecha_0		;beaa   ; sin el
o_tab:		; Lleva el cursor a esa columna, en la misma fila
	push bc			;bead
	push af			;beae   ; la columna
	call suelta_la_palabra		;beaf   ; escribe la palabra que estaba esperando
	ld a,(0d15ch)		;beb2   ; la fila de ahora
	ld d,a			;beb5
	pop af			;beb6
	ld e,a			;beb7
	jr o_printat_1		;beb8   ; a la columna, contando desde la ventana
o_printat:		; Lleva el cursor a esa fila y esa columna de la ventana
	ld d,a			;beba   ; la fila
	inc bc			;bebb
	ld a,(bc)			;bebc   ; la columna
	ld e,a			;bebd
	push bc			;bebe
	push de			;bebf
	call suelta_la_palabra		;bec0   ; escribe lo que quede a medias
	pop de			;bec3
	ld a,(0d159h)		;bec4   ; la primera fila de la ventana
	add a,d			;bec7
	ld d,a			;bec8
o_printat_1:
	ld a,(0d15ah)		;bec9   ; y la primera columna
	add a,e			;becc
	ld e,a			;becd
	call mueve_el_cursor		;bece   ; lleva el cursor a la fila D y la columna E, si caen dentro
	res 5,(ix-00ah)		;bed1   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	res 7,(ix-00ah)		;bed5   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	pop bc			;bed9
	jp orden_hecha		;beda   ; con un parametro
o_window:		; Escribe en la ventana A
	push bc			;bedd
	call pon_ventana		;bede   ; la ventana A
	pop bc			;bee1
	jp orden_hecha		;bee2   ; con un parametro
o_centre:		; Centra la ventana
	dec bc			;bee5
	push bc			;bee6
	call suelta_la_palabra		;bee7   ; escribe la palabra que estaba esperando
	ld a,(0d157h)		;beea   ; las columnas que tiene
	srl a		;beed   ; la mitad
	ld h,a			;beef
	ld a,015h		;bef0   ; 21 es la mitad de 42
	sub h			;bef2
	jr o_winat_2		;bef3
o_winat:		; Donde empieza la ventana
	push af			;bef5
	push bc			;bef6
	call suelta_la_palabra		;bef7   ; antes, lo que quede a medias
	pop bc			;befa
	pop af			;befb
	cp 018h		;befc   ; 24 filas
	jr c,o_winat_1		;befe
	xor a			;bf00
o_winat_1:
	ld (0d159h),a		;bf01   ; guarda la primera fila
	inc bc			;bf04
	push bc			;bf05
	ld a,(bc)			;bf06
	cp 02ah		;bf07   ; 42 columnas
	jr c,o_winat_2		;bf09
	xor a			;bf0b
o_winat_2:
	ld (0d15ah),a		;bf0c   ; guarda la primera columna
	jr o_winsize_1		;bf0f
o_winsize:		; Lo que mide la ventana
	push af			;bf11
	push bc			;bf12
	call suelta_la_palabra		;bf13   ; antes, lo que quede a medias
	pop bc			;bf16
	pop af			;bf17
	dec a			;bf18
	ld (0d158h),a		;bf19   ; guarda las filas de la ventana
	inc bc			;bf1c
	push bc			;bf1d
	ld a,(bc)			;bf1e
	ld (0d157h),a		;bf1f   ; guarda las columnas de la ventana
o_winsize_1:
	call recorta_la_ventana		;bf22   ; que la ventana no se salga de la pantalla
	call cursor_al_principio		;bf25   ; lleva el cursor a la esquina de la ventana
	pop bc			;bf28
	jp orden_hecha		;bf29   ; con un parametro
o_beep:		; No suena: se salta sus dos parametros
	inc bc			;bf2c
	jp orden_hecha		;bf2d   ; con un parametro
o_paper:		; El color del fondo
	call color_de_la_tabla		;bf30   ; el color A de la tabla de los dibujos
	ld e,0f0h		;bf33   ; se queda la tinta
	jr o_ink_1		;bf35
o_ink:		; El color de la tinta
	call color_de_la_tabla		;bf37   ; el color A de la tabla de los dibujos
	rlca			;bf3a
	rlca			;bf3b
	rlca			;bf3c
	rlca			;bf3d
	and 0f0h		;bf3e
	ld e,00fh		;bf40
o_ink_1:
	ld d,a			;bf42
	ld a,(0d152h)		;bf43   ; los colores de la ventana
	and e			;bf46
	or d			;bf47
	ld (0d152h),a		;bf48   ; guarda los colores de la ventana
	ld (0d050h),a		;bf4b   ; guarda el color y su mascara
	jp orden_hecha		;bf4e   ; con un parametro
o_border:
	and 00fh		;bf51
	call pon_borde		;bf53   ; el borde, de color A
	jp orden_hecha		;bf56   ; con un parametro
o_inkey:		; Cierta si hay una tecla pulsada; la deja en la marca 60
	call con_la_bios		;bf59   ; las ranuras del BASIC
	call 0009ch		;bf5c   ; BIOS CHSNS - Tests the status of the keyboard buffer | CHSNS
	jr z,o_inkey_1		;bf5f   ; no hay ninguna
	call 0009fh		;bf61   ; BIOS CHGET - One character input (waiting) | CHGET
	ld (0d1a3h),a		;bf64   ; la marca 60
	call con_toda_la_ram		;bf67   ; toda la RAM
	ld a,(0d158h)		;bf6a   ; las filas de la ventana
	call fija_el_ancho		;bf6d   ; guarda A y copia en las ocho ventanas el byte 10 sobre el 7
	jp condicion_cierta		;bf70   ; se cumple
o_inkey_1:
	call con_toda_la_ram		;bf73   ; toda la RAM
	jp condicion_falsa		;bf76   ; no se cumple
o_ramsave:		; Guarda la partida en la memoria
	ld de,0d367h		;bf79   ; la partida guardada en la memoria
	set 0,(ix-003h)		;bf7c   ; ya hay algo guardado
	push bc			;bf80
	ld hl,0d167h		;bf81   ; las marcas
	ld bc,00200h		;bf84   ; las 256 marcas y los objetos
	jr copia_objetos_1		;bf87
o_ramload:		; Vuelve a la guardada, hasta la marca A
	bit 0,(ix-003h)		;bf89   ; bit 0, hay RAMSAVE; 1, ya hay cifras; 2, texto comprimido; 4, con articulo; 5, en minusculas
	jr nz,o_ramload_1		;bf8d
	res 2,(ix-001h)		;bf8f   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	jp condicion_falsa		;bf93   ; no se cumple
o_ramload_1:
	inc bc			;bf96
	push bc			;bf97
	ld hl,0d367h		;bf98   ; la partida guardada en la memoria
	ld de,0d167h		;bf9b   ; las marcas
	ld c,a			;bf9e   ; hasta la marca que diga
	ld b,000h		;bf9f
	inc bc			;bfa1
	ldir		;bfa2
copia_objetos:		; Copia los 256 sitios de los objetos
	ld hl,0d467h		;bfa4   ; los objetos de esa partida
	ld de,0d267h		;bfa7   ; donde esta cada objeto
	ld bc,00100h		;bfaa
copia_objetos_1:
	ldir		;bfad   ; copia 256 bytes
	pop bc			;bfaf
	jp orden_hecha_0		;bfb0   ; sin el
o_save:		; Graba la partida
	push bc			;bfb3
	ld hl,(0d06ch)		;bfb4   ; a donde volver si hay un error; 0, al principio
	push hl			;bfb7
	ld hl,lbfcch		;bfb8   ; si falla, aqui se sigue
	ld (0d06ch),hl		;bfbb   ; guarda a donde volver si hay un error; 0, al principio
	call pide_el_nombre		;bfbe   ; pide el nombre del fichero y lo apunta en su ficha
	ld l,03dh		;bfc1   ; "prepara la cinta"
	call mensaje_del_sistema		;bfc3   ; el mensaje del sistema L
	call lee_tecla		;bfc6   ; espera una tecla
	call graba		;bfc9   ; graba la partida en la cinta
L_BFCC:
	pop hl			;bfcc
	ld (0d06ch),hl		;bfcd   ; guarda a donde volver si hay un error; 0, al principio
	pop bc			;bfd0
	jp orden_hecha		;bfd1   ; con un parametro
o_load:		; Carga una partida
	push bc			;bfd4
	call pide_el_nombre		;bfd5   ; pide el nombre del fichero y lo apunta en su ficha
	call carga		;bfd8   ; carga la partida de la cinta
	res 2,(ix-001h)		;bfdb   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	pop bc			;bfdf
	jp orden_hecha		;bfe0   ; con un parametro
pide_el_nombre:		; Pide el nombre del fichero y lo apunta en su ficha
	ld l,03ch		;bfe3
	call edita_linea		;bfe5   ; pide una linea al jugador, con el mensaje L
	ld de,0c011h		;bfe8
	ld bc,00008h		;bfeb
pide_el_nombre_1:
	ld a,(hl)			;bfee
	cp 00dh		;bfef   ; RETURN
	jr z,pide_el_nombre_2		;bff1
	cp 020h		;bff3
	jr z,pide_el_nombre_2		;bff5
	ldi		;bff7
	jp pe,pide_el_nombre_1		;bff9
	jr pide_el_nombre_4		;bffc
pide_el_nombre_2:
	ex de,hl			;bffe
pide_el_nombre_3:
	ld (hl),020h		;bfff   ; con espacios
	inc hl			;c001
	dec c			;c002
	jr nz,pide_el_nombre_3		;c003
pide_el_nombre_4:
	ld iy,0c00ah		;c005
	ret			;c009

; ----------------------------------------------------------------------
; DATOS ficha_de_cinta: "TJG" (Tim Gilberts, el autor), 0x200 bytes desde
;   0xD167
;   0xc00a..0xc011  (7 bytes)
DATA_ficha_de_cinta:
	defb 054h,04ah,047h,000h,002h,067h,0d1h	; c00a

; ----------------------------------------------------------------------
; DATOS nombre_de_fichero: "DAADV1.0", hasta que se pide otro
;   0xc011..0xc019  (8 bytes)
DATA_nombre_de_fichero:
	defb 044h,041h,041h,044h,056h,031h,02eh,030h	; c011  DAADV1.0

; ======================================================================
; CODIGO 0xc019..0xc111  (248 bytes)
; ======================================================================


color_de_la_tabla:		; El color A de la tabla de los dibujos
	and 00fh		;c019
	ld e,a			;c01b
	ld d,000h		;c01c
	ld hl,(0aff9h)		;c01e   ; los colores
	inc hl			;c021
	add hl,de			;c022   ; detras del cero
	ld a,(hl)			;c023
	ret			;c024

; ----------------------------------------------------------------------
; ===== PEDIR UNA LINEA =====
; ----------------------------------------------------------------------
pide_linea:		; Con uno de los cuatro mensajes de peticion, al azar
	res 4,(ix-002h)		;c025   ; la frase: bit 0, a otro personaje; 1, hay verbo; 2 y 3, los dos nombres; 4, solo una linea; 5, adverbio
	ld a,(0d191h)		;c029   ; que mensaje pide la orden
	or a			;c02c
	jr z,pide_linea_1		;c02d
	ld l,a			;c02f
	ld a,(00106h)		;c030   ; cuantos mensajes del sistema hay
	cp l			;c033
	jr z,pide_linea_1		;c034
	jr nc,edita_linea_1		;c036
pide_linea_1:
	call al_azar		;c038   ; un numero de 1 a 100 en H
	ld a,h			;c03b
	ld l,002h		;c03c
	cp 01eh		;c03e   ; tres de cada diez, el primero
	jr c,edita_linea_1		;c040
	inc l			;c042
	cp 03ch		;c043   ; tres de cada diez, el segundo
	jr c,edita_linea_1		;c045
	inc l			;c047
	cp 05ah		;c048   ; tres de cada diez, el tercero
	jr c,edita_linea_1		;c04a
	inc l			;c04c   ; y uno de cada diez, el cuarto
	jr edita_linea_1		;c04d
edita_linea:		; Pide una linea al jugador, con el mensaje L
	res 2,(ix-001h)		;c04f   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	set 4,(ix-002h)		;c053   ; la frase: bit 0, a otro personaje; 1, hay verbo; 2 y 3, los dos nombres; 4, solo una linea; 5, adverbio
	ld (ix-007h),00ch		;c057   ; las letras que caben en la linea
edita_linea_1:
	push hl			;c05b
	ld a,(0d14dh)		;c05c   ; la ventana puesta
	ld (0d09dh),a		;c05f   ; la ventana de antes
	ld a,(0d190h)		;c062   ; la ventana donde se escribe
	and 007h		;c065
	call nz,pon_ventana		;c067   ; la ventana donde se escribe
	pop hl			;c06a
	call mensaje_del_sistema		;c06b   ; el mensaje del sistema L
	call suelta_la_palabra		;c06e   ; escribe la palabra que estaba esperando
	res 6,(ix-00ah)		;c071   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	res 3,(ix-003h)		;c075   ; bit 0, hay RAMSAVE; 1, ya hay cifras; 2, texto comprimido; 4, con articulo; 5, en minusculas
	ld a,080h		;c079
	ld (0d155h),a		;c07b   ; guarda las lineas que quedan para el (mas...)
	ld l,021h		;c07e
	call mensaje_del_sistema		;c080   ; el mensaje del sistema L
	call cuanto_cabe		;c083   ; las letras que caben en lo que queda de ventana
	call cursor_visible		;c086   ; enseniar el cursor
	ld a,(0d15bh)		;c089   ; la columna del cursor
	ld (0d09ch),a		;c08c   ; guarda la columna donde empieza la linea
	bit 4,(ix-002h)		;c08f   ; la frase: bit 0, a otro personaje; 1, hay verbo; 2 y 3, los dos nombres; 4, solo una linea; 5, adverbio
	jr nz,edita_linea_2		;c093
	ld a,(0d198h)		;c095   ; como se cuenta el tiempo
	rlca			;c098
	jr nc,edita_linea_2		;c099
	rlca			;c09b
	jr nc,edita_linea_2		;c09c   ; sigue la linea que quedo a medias?
	rlca			;c09e
	jr nc,edita_linea_2		;c09f
	ld hl,0cfcfh		;c0a1   ; la linea que escribe el jugador
	call escribe_el_resto		;c0a4   ; escribe lo que queda de linea desde HL
	call vuelve_atras		;c0a7   ; lleva el cursor a su sitio
	jr espera_tecla_1		;c0aa
edita_linea_2:
	xor a			;c0ac
	ld (0d04ah),a		;c0ad   ; ninguna letra
	ld hl,0cfcfh		;c0b0   ; la linea que escribe el jugador
	ld a,00dh		;c0b3
	ld (hl),a			;c0b5
	ld (0d048h),hl		;c0b6   ; guarda donde esta el cursor en la linea
	jr espera_tecla_1		;c0b9
espera_tecla:
	bit 0,(ix+031h)		;c0bb   ; la 49: como se cuenta
	jr nz,mira_tecla		;c0bf
espera_tecla_1:
	bit 4,(ix-002h)		;c0c1   ; la frase: bit 0, a otro personaje; 1, hay verbo; 2 y 3, los dos nombres; 4, solo una linea; 5, adverbio
	jr nz,mira_tecla		;c0c5
	ld a,(0d197h)		;c0c7   ; el tiempo para escribir
	or a			;c0ca
	jr z,mira_tecla		;c0cb   ; sin tiempo
	call lee_tecla_o_tiempo		;c0cd
	jr c,mira_tecla_1		;c0d0
	ld hl,(0d048h)		;c0d2   ; donde esta el cursor en la linea
	call escribe_el_resto		;c0d5   ; escribe lo que queda de linea desde HL
	call cuantas_lineas		;c0d8   ; las lineas que ocupa lo escrito
	ld a,(0d198h)		;c0db   ; como se cuenta el tiempo
	or 0c0h		;c0de
	jp linea_acabada_1		;c0e0   ; se acabo el tiempo
mira_tecla:
	call lee_tecla		;c0e3   ; espera una tecla
mira_tecla_1:
	cp 008h		;c0e6   ; borrar
	jp z,borra_letra		;c0e8
	cp 01dh		;c0eb   ; cursor a la izquierda
	jp z,cursor_izquierda		;c0ed
	cp 01ch		;c0f0   ; y a la derecha
	jp z,cursor_derecha		;c0f2
	cp 00dh		;c0f5   ; RETURN
	jr nz,mira_tecla_2		;c0f7
	ld a,(0d04ah)		;c0f9   ; cuantas letras lleva
	or a			;c0fc
	jp nz,linea_acabada		;c0fd
	jr espera_tecla		;c100   ; a esperar otra
mira_tecla_2:
	ld e,a			;c102
	ld hl,0c111h		;c103
mira_tecla_3:
	ld a,(hl)			;c106   ; busca la tecla en la tabla
	inc hl			;c107
	or a			;c108
	jr z,$+29		;c109
	cp e			;c10b   ; es esa?
	jr z,$+25		;c10c   ; mete la letra E donde esta el cursor
	inc hl			;c10e
	jr mira_tecla_3		;c10f

; ----------------------------------------------------------------------
; DATOS letras_espaniolas: Las letras con acento: la del MSX y la del juego
;   0xc111..0xc125  (20 bytes)
DATA_letras_espaniolas:
	defb 0a4h,01ah	; c111
	defb 0a5h,01bh	; c113
	defb 0a0h,015h	; c115
	defb 082h,016h	; c117
	defb 0a1h,017h	; c119
	defb 0a2h,018h	; c11b
	defb 0a3h,019h	; c11d
	defb 0b7h,01eh	; c11f
	defb 0b6h,01fh	; c121
	defb 000h,000h	; c123

; ======================================================================
; CODIGO 0xc125..0xc358  (563 bytes)
; ======================================================================


mete_letra:		; Mete la letra E donde esta el cursor
	ld e,(hl)			;c125   ; la del juego
mete_letra_1:
	ld a,(0d04ah)		;c126   ; cuantas letras lleva
	cp (ix-007h)		;c129   ; ya no caben mas
	jp z,espera_tecla		;c12c
	ld a,e			;c12f
	cp 011h		;c130   ; de la 17
	jp c,espera_tecla		;c132
	cp 05bh		;c135   ; a la Z
	jr c,mete_letra_2		;c137
	cp 061h		;c139   ; de la a
	jp c,espera_tecla		;c13b
	cp 07bh		;c13e   ; a la z
	jp nc,espera_tecla		;c140
mete_letra_2:
	ld hl,(0d048h)		;c143   ; donde esta el cursor en la linea
	push hl			;c146
	ld a,00dh		;c147
	ld b,0ffh		;c149
	cpir		;c14b
	pop bc			;c14d
	ld a,e			;c14e
	push hl			;c14f
	pop de			;c150
	or a			;c151
	sbc hl,bc		;c152
	push hl			;c154
	pop bc			;c155
	push de			;c156
	pop hl			;c157
	dec hl			;c158   ; hace sitio
	lddr		;c159   ; hace sitio
	ld hl,0d04ah		;c15b   ; una letra mas
	inc (hl)			;c15e
	ld hl,(0d048h)		;c15f   ; donde esta el cursor en la linea
	ld (hl),a			;c162
	inc hl			;c163
	ld (0d048h),hl		;c164   ; guarda donde esta el cursor en la linea
	dec hl			;c167
	call escribe_el_resto		;c168   ; escribe lo que queda de linea desde HL
	call vuelve_atras		;c16b   ; lleva el cursor a su sitio
	jp espera_tecla		;c16e
linea_acabada:
	ld hl,(0d048h)		;c171   ; donde esta el cursor en la linea
	call escribe_el_resto		;c174   ; escribe lo que queda de linea desde HL
	call cuantas_lineas		;c177   ; las lineas que ocupa lo escrito
	call salto_de_linea		;c17a   ; escribe un salto de linea
	ld a,(0d198h)		;c17d   ; como se cuenta el tiempo
	and 03fh		;c180
	scf			;c182
linea_acabada_1:
	ld (0d198h),a		;c183   ; guarda como se cuenta el tiempo
	push af			;c186
	call cursor_oculto		;c187   ; esconder el cursor
	bit 3,(ix+031h)		;c18a   ; la 49: como se cuenta
	call nz,limpia_ventana		;c18e   ; borra la ventana y lleva el cursor arriba
	set 6,(ix-00ah)		;c191   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	ld a,(0d09dh)		;c195   ; la ventana de antes
	call pon_ventana		;c198   ; la ventana A
	pop af			;c19b   ; la ventana de antes
	push af			;c19c
	jr nc,linea_acabada_7		;c19d
	bit 4,(ix+031h)		;c19f   ; la 49: como se cuenta
	ld l,021h		;c1a3
	call nz,mensaje_del_sistema		;c1a5   ; el mensaje del sistema L
	ld hl,0cfcfh		;c1a8   ; la linea que escribe el jugador
linea_acabada_2:
	ld a,(hl)			;c1ab
	cp 00dh		;c1ac
	jr z,linea_acabada_6		;c1ae
	push af			;c1b0
	bit 4,(ix+031h)		;c1b1   ; la 49: como se cuenta
	call nz,escribe_letra		;c1b5   ; la letra A
	pop af			;c1b8
	cp 01ah		;c1b9   ; las cinco vocales con acento
	jr c,linea_acabada_3		;c1bb
	cp 020h		;c1bd   ; las letras con acento, en mayuscula
	jr nc,linea_acabada_3		;c1bf
	or 001h		;c1c1
	jr linea_acabada_4		;c1c3
linea_acabada_3:
	cp 061h		;c1c5
	jr c,linea_acabada_5		;c1c7
	cp 07bh		;c1c9
	jr nc,linea_acabada_5		;c1cb
	and 0dfh		;c1cd   ; a mayusculas
linea_acabada_4:
	ld (hl),a			;c1cf
linea_acabada_5:
	inc hl			;c1d0
	jr linea_acabada_2		;c1d1
linea_acabada_6:
	bit 4,(ix+031h)		;c1d3   ; la 49: como se cuenta
	call nz,salto_de_linea		;c1d7   ; escribe un salto de linea
linea_acabada_7:
	pop af			;c1da
	ld (ix-007h),078h		;c1db   ; las letras que caben en la linea
	ld hl,0cfcfh		;c1df   ; la linea que escribe el jugador
	ret			;c1e2
cursor_izquierda:
	ld de,(0d048h)		;c1e3   ; donde esta el cursor en la linea
	ld hl,0cfcfh		;c1e7   ; la linea que escribe el jugador
	or a			;c1ea
	sbc hl,de		;c1eb
	jr z,cursor_izquierda_1		;c1ed
	dec de			;c1ef
	ld (0d048h),de		;c1f0   ; el cursor, una menos
	ld a,008h		;c1f4
	call pinta_letra		;c1f6   ; pinta la letra A, o hace el salto o el borrado
cursor_izquierda_1:
	jp espera_tecla		;c1f9
cursor_derecha:
	ld hl,(0d048h)		;c1fc   ; donde esta el cursor en la linea
	ld a,(hl)			;c1ff
	cp 00dh		;c200
	jr z,cursor_izquierda_1		;c202
	inc hl			;c204
	ld (0d048h),hl		;c205   ; una mas
	call pinta_letra		;c208   ; pinta la letra A, o hace el salto o el borrado
	jr cursor_izquierda_1		;c20b
borra_letra:
	ld de,(0d048h)		;c20d   ; donde esta el cursor en la linea
	ld hl,0cfcfh		;c211   ; la linea que escribe el jugador
	or a			;c214
	sbc hl,de		;c215
	jr z,cursor_izquierda_1		;c217
	push de			;c219
	pop hl			;c21a
	ld a,00dh		;c21b   ; hasta el final de la linea
	ld b,0ffh		;c21d
	cpir		;c21f
	or a			;c221
	sbc hl,de		;c222
	push hl			;c224
	pop bc			;c225
	push de			;c226
	pop hl			;c227
	dec de			;c228
	ldir		;c229   ; junta lo de detras
	ld a,008h		;c22b
	call pinta_letra		;c22d   ; pinta la letra A, o hace el salto o el borrado
	ld hl,0d04ah		;c230   ; cuantas letras lleva
	dec (hl)			;c233
	ld hl,(0d048h)		;c234   ; donde esta el cursor en la linea
	dec hl			;c237
	ld (0d048h),hl		;c238   ; guarda donde esta el cursor en la linea
	call escribe_el_resto		;c23b   ; escribe lo que queda de linea desde HL
	push hl			;c23e
	ld a,020h		;c23f   ; un espacio donde estaba la ultima
	call pinta_letra		;c241   ; pinta la letra A, o hace el salto o el borrado
	pop hl			;c244
	inc hl			;c245
	call vuelve_atras		;c246   ; lleva el cursor a su sitio
	jp espera_tecla		;c249
escribe_el_resto:		; Escribe lo que queda de linea desde HL
	call cursor_oculto		;c24c   ; esconder el cursor
escribe_el_resto_1:
	ld a,(hl)			;c24f
	cp 00dh		;c250
	jp z,cursor_visible		;c252
	call pinta_letra		;c255   ; pinta la letra A, o hace el salto o el borrado
	inc hl			;c258
	jr escribe_el_resto_1		;c259
vuelve_atras:		; Lleva el cursor a su sitio
	ld de,(0d048h)		;c25b   ; donde esta el cursor en la linea
	xor a			;c25f
	sbc hl,de		;c260
	ret z			;c262
	call cursor_oculto		;c263   ; esconder el cursor
	ld b,l			;c266
vuelve_atras_1:
	ld a,008h		;c267
	call pinta_letra		;c269   ; pinta la letra A, o hace el salto o el borrado
	djnz vuelve_atras_1		;c26c
	jp cursor_visible		;c26e   ; enseniar el cursor
cuantas_lineas:		; Las lineas que ocupa lo escrito
	ld de,0cfcfh		;c271   ; la linea que escribe el jugador
	or a			;c274
	sbc hl,de		;c275
	ld a,(0d09ch)		;c277   ; la columna donde empieza la linea
	add a,l			;c27a
	sub (ix-00dh)		;c27b   ; la primera columna
	ld l,(ix-00fh)		;c27e   ; las filas
cuantas_lineas_1:
	sub (ix-010h)		;c281   ; las columnas
	jr c,cuantas_lineas_2		;c284
	dec l			;c286
	jr nz,cuantas_lineas_1		;c287
	ld l,(ix-00fh)		;c289   ; las filas
cuantas_lineas_2:
	ld a,l			;c28c
	jp fija_el_ancho		;c28d   ; guarda A y copia en las ocho ventanas el byte 10 sobre el 7
cuanto_cabe:		; Las letras que caben en lo que queda de ventana
	ld de,(0d157h)		;c290   ; las columnas de la ventana
	ld d,000h		;c294
	ld h,d			;c296
	ld l,d			;c297
	ld bc,(0d157h)		;c298   ; las columnas de la ventana
	inc b			;c29c
cuanto_cabe_1:
	add hl,de			;c29d   ; columnas por filas
	djnz cuanto_cabe_1		;c29e
	ld a,(0d15ah)		;c2a0   ; la primera columna
	inc a			;c2a3   ; columnas por filas
	sub (ix-00dh)		;c2a4   ; la primera columna
	ld e,a			;c2a7
	or a			;c2a8
	sbc hl,de		;c2a9
	ld e,(ix-007h)		;c2ab   ; las letras que caben en la linea
	push hl			;c2ae
	or a			;c2af
	sbc hl,de		;c2b0
	pop hl			;c2b2
	ret nc			;c2b3
	ld (ix-007h),l		;c2b4   ; las letras que caben en la linea
	ret			;c2b7

; ----------------------------------------------------------------------
; ===== LOS DIBUJOS =====
; Son listas de ordenes, las mismas que usaba el Spectrum: PLOT, LINE, FILL, GOSUB, TEXT, PAPER, INK y el final. src/dibujos_a.asm las lleva escritas.
; ----------------------------------------------------------------------
pinta_dibujo:		; El dibujo E
	bit 5,(ix+01dh)		;c2b8   ; la marca 29: que se hace con los dibujos
	ret nz			;c2bc
	call ficha_del_dibujo		;c2bd   ; los seis bytes de ventana del dibujo E
	bit 7,(hl)		;c2c0   ; tiene dibujo?
	jp z,recorre_dibujo		;c2c2
	call prepara_dibujo		;c2c5   ; la trama, el borde y la ventana del dibujo
	bit 3,(ix+01dh)		;c2c8   ; la marca 29: que se hace con los dibujos
	call nz,pon_borde		;c2cc   ; borde nuevo?
	call limpia_ventana		;c2cf   ; borra la ventana y lleva el cursor arriba
	bit 7,(ix-004h)		;c2d2   ; solo el sitio?
	call z,recorre_dibujo		;c2d6   ; no: pinta el dibujo
	bit 4,(ix+01dh)		;c2d9   ; la marca 29: que se hace con los dibujos
	call nz,lee_tecla		;c2dd   ; espera una tecla
	ld a,(0d052h)		;c2e0   ; el borde de antes
	call pon_borde		;c2e3   ; el borde, de color A
	ret			;c2e6
prepara_dibujo:		; La trama, el borde y la ventana del dibujo
	ld a,(0d04dh)		;c2e7   ; como se pinta
	and 00fh		;c2ea
	ld (0d04dh),a		;c2ec   ; guarda como se pinta
	ld a,(0f3ebh)		;c2ef
	ld (0d052h),a		;c2f2   ; guarda el borde de antes
pon_ventana_del_dibujo:		; Los colores y la ventana que pide el dibujo
	inc hl			;c2f5
	ld a,(hl)			;c2f6
	push af			;c2f7
	inc hl			;c2f8
	ld a,(hl)			;c2f9
	ld (0d159h),a		;c2fa   ; la fila
	inc hl			;c2fd
	ld a,(hl)			;c2fe
	ld (0d15ah),a		;c2ff   ; la columna
	inc hl			;c302
	ld a,(hl)			;c303
	dec a			;c304
	ld (0d158h),a		;c305   ; las filas
	inc hl			;c308
	ld a,(hl)			;c309
	ld (0d157h),a		;c30a   ; las columnas
	push de			;c30d
	call recorta_la_ventana		;c30e   ; que la ventana no se salga de la pantalla
	pop de			;c311
	pop af			;c312
	ld l,a			;c313
	ld h,000h		;c314
	ld (0d050h),hl		;c316   ; guarda el color y su mascara
	ld l,h			;c319
	ld (0d04eh),hl		;c31a   ; guarda el punto donde esta el lapiz
	ret			;c31d
recorre_dibujo:		; Va orden a orden por el dibujo E
	push ix		;c31e
	push iy		;c320
	ld d,000h		;c322
	ld hl,(0aff1h)		;c324   ; la tabla de los dibujos
	ex de,hl			;c327
	add hl,hl			;c328
	add hl,de			;c329   ; dos bytes por dibujo
	ld e,(hl)			;c32a
	inc hl			;c32b
	ld d,(hl)			;c32c
	push de			;c32d
	pop ix		;c32e
	ld iy,0d04bh		;c330   ; los signos
	ld a,000h		;c334
	ld (0c85ch),a		;c336   ; guarda la escala del trozo
	ld (0c85dh),a		;c339   ; sin signos cambiados
	ld (0d04ch),a		;c33c   ; guarda cuantos dibujos hay abiertos
	call orden_de_dibujo		;c33f   ; ejecuta la orden de dibujo de IX
	pop iy		;c342
	pop ix		;c344
	ret			;c346
ficha_del_dibujo:		; Los seis bytes de ventana del dibujo E
	ld hl,(0aff3h)		;c347   ; las ventanas de los dibujos
	ld d,000h		;c34a
	add hl,de			;c34c
	add hl,de			;c34d
	add hl,de			;c34e
	add hl,de			;c34f
	add hl,de			;c350
	add hl,de			;c351
	ret			;c352
avanza_3:		; Salta tres bytes de dibujo
	ld e,003h		;c353
	jp avanza_E		;c355   ; salta E bytes de dibujo

; ----------------------------------------------------------------------
; DATOS salta_uno: Un "ld e,1" al que nadie salta: avanzaria un byte
;   0xc358..0xc35a  (2 bytes)
DATA_salta_uno:
	defb 01eh,001h	; c358

; ======================================================================
; CODIGO 0xc35a..0xc375  (27 bytes)
; ======================================================================


avanza_E:		; Salta E bytes de dibujo
	ld d,000h		;c35a
	add ix,de		;c35c
orden_de_dibujo:		; Ejecuta la orden de dibujo de IX
	ld a,(ix+000h)		;c35e   ; la orden
	and 007h		;c361   ; los tres bits de abajo
	sla a		;c363   ; por dos
	ld hl,0c375h		;c365
	ld e,a			;c368
	ld d,000h		;c369
	add hl,de			;c36b
	ld (0c85ah),ix		;c36c   ; por donde va
	ld a,(hl)			;c370
	inc hl			;c371
	ld h,(hl)			;c372
	ld l,a			;c373   ; y salta
	jp (hl)			;c374

; ----------------------------------------------------------------------
; DATOS tabla_de_dibujo: Las ocho ordenes: PLOT, LINE, FILL, GOSUB, TEXT,
;   PAPER, INK y el final
;   0xc375..0xc385  (16 bytes)
DATA_tabla_de_dibujo:
	defw 0c385h,0c396h,0c3e4h,0c481h,0c4d5h,0c561h,0c575h,0c59ch	; c375

; ======================================================================
; CODIGO 0xc385..0xc403  (126 bytes)
; ======================================================================


d_plot:
	ld a,(ix+000h)		;c385   ; la orden
	call modo_de_trazo		;c388   ; como se pinta
	ld b,(ix+002h)		;c38b   ; el segundo
	ld c,(ix+001h)		;c38e   ; el primer numero
	call pinta_punto		;c391   ; pinta el punto
	jr traza_la_linea_3		;c394
d_line:
	ld a,(ix+000h)		;c396   ; la orden
	and 018h		;c399   ; sin moverse?
	cp 018h		;c39b
	jr nz,traza_la_linea		;c39d
	call punto_nuevo		;c39f   ; el punto a donde lleva el desplazamiento
	ld (0d04eh),bc		;c3a2   ; guarda el punto donde esta el lapiz
	jp avanza_3		;c3a6   ; salta tres bytes de dibujo
traza_la_linea:
	call modo_de_trazo		;c3a9   ; como se pinta
	call lee_desplazamiento		;c3ac   ; lo que se mueve, con su escala y sus signos
	ld b,d			;c3af
	ld c,e			;c3b0
	ld e,001h		;c3b1   ; hacia la derecha
	bit 6,(iy+000h)		;c3b3   ; hacia la derecha
	jr z,traza_la_linea_1		;c3b7
	ld e,0ffh		;c3b9   ; hacia la izquierda
traza_la_linea_1:
	ld d,001h		;c3bb   ; hacia la izquierda
	bit 7,(iy+000h)		;c3bd   ; los signos
	jr z,traza_la_linea_2		;c3c1
	ld d,0ffh		;c3c3
traza_la_linea_2:
	call recta		;c3c5   ; de un punto a otro
traza_la_linea_3:
	xor a			;c3c8
	call modo_de_trazo_1		;c3c9
	jp avanza_3		;c3cc   ; salta tres bytes de dibujo
modo_de_trazo:		; Como se pinta: poner, quitar o cambiar
	rrca			;c3cf   ; los bits 3 y 4 de la orden
	rrca			;c3d0
	rrca			;c3d1
	and 003h		;c3d2
	or a			;c3d4
	add a,002h		;c3d5
	and 005h		;c3d7
modo_de_trazo_1:
	ld e,a			;c3d9
	ld a,(0d04dh)		;c3da   ; como se pinta
	and 0fah		;c3dd   ; los bits 0 y 2
	or e			;c3df
	ld (0d04dh),a		;c3e0   ; guarda como se pinta
	ret			;c3e3
d_fill:
	ld a,(ix+000h)		;c3e4   ; la orden
	cp 012h		;c3e7   ; 0x12: un bloque de color
	jp z,pinta_un_bloque		;c3e9
	call punto_nuevo		;c3ec   ; el punto a donde lleva el desplazamiento
	bit 5,(ix+000h)		;c3ef   ; con trama?
	jr nz,$+24		;c3f3
	xor a			;c3f5   ; con trama?
	ld hl,0c403h		;c3f6
	ld e,l			;c3f9
	ld d,h			;c3fa
	call rellena		;c3fb   ; rellena desde un punto, linea a linea, con la trama
	ld e,003h		;c3fe
	jp avanza_E		;c400   ; salta E bytes de dibujo

; ----------------------------------------------------------------------
; DATOS trama_llena: Ocho bytes 0xFF: relleno liso
;   0xc403..0xc40b  (8 bytes)
DATA_trama_llena:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c403  ........

; ======================================================================
; CODIGO 0xc40b..0xc7b0  (933 bytes)
; ======================================================================


fill_con_trama:
	ld a,(ix+003h)		;c40b   ; la trama, o la columna
	ld l,a			;c40e
	ld h,000h		;c40f   ; por ocho
	add hl,hl			;c411   ; por ocho
	add hl,hl			;c412
	add hl,hl			;c413
	ld de,(0aff7h)		;c414   ; la letra
	add hl,de			;c418
	ld e,l			;c419
	ld d,h			;c41a   ; la segunda, o nada
	xor a			;c41b
	bit 4,(ix+000h)		;c41c   ; la orden
	jr z,fill_con_trama_1		;c420
	dec a			;c422   ; la segunda, o nada
fill_con_trama_1:
	call rellena		;c423   ; rellena desde un punto, linea a linea, con la trama
	ld e,004h		;c426
	jp avanza_E		;c428   ; salta E bytes de dibujo
pinta_un_bloque:		; Cambia el color de un rectangulo de casillas
	ld de,(0d050h)		;c42b   ; el color y su mascara
	ld a,(ix+002h)		;c42f   ; el segundo
	inc a			;c432
	sla a		;c433   ; por ocho
	sla a		;c435
	sla a		;c437
	ld b,a			;c439
	ld c,000h		;c43a
pinta_un_bloque_1:
	ld a,c			;c43c
	add a,(ix+004h)		;c43d   ; la segunda trama, o el color
	or 020h		;c440
	ld h,a			;c442
	ld a,(ix+003h)		;c443   ; la trama, o la columna
	sla a		;c446
	sla a		;c448
	sla a		;c44a
	ld l,a			;c44c
	call para_leer		;c44d   ; prepara la VRAM para leer de HL
	push bc			;c450
	push hl			;c451
	ld hl,0d570h		;c452   ; sitio de paso
pinta_un_bloque_2:
	in a,(098h)		;c455   ; lee el color
	xor e			;c457
	and d			;c458
	xor e			;c459
	ld (hl),a			;c45a
	inc hl			;c45b
	djnz pinta_un_bloque_2		;c45c
	pop hl			;c45e
	pop bc			;c45f
	push bc			;c460
	call para_escribir		;c461   ; prepara la VRAM para escribir en HL
	ld hl,0d570h		;c464   ; sitio de paso
pinta_un_bloque_3:
	ld a,(hl)			;c467
	out (098h),a		;c468   ; y lo escribe
	nop			;c46a   ; tres nop, para no ir mas deprisa que el VDP
	nop			;c46b
	nop			;c46c
	inc hl			;c46d
	djnz pinta_un_bloque_3		;c46e
	pop bc			;c470
	ld a,c			;c471
	cp (ix+001h)		;c472   ; el primer numero
	jr z,pinta_un_bloque_4		;c475
	inc c			;c477
	jp pinta_un_bloque_1		;c478
pinta_un_bloque_4:
	ld de,00005h		;c47b
	jp avanza_E		;c47e   ; salta E bytes de dibujo
d_gosub:
	ld a,(0d04ch)		;c481   ; cuantos dibujos hay abiertos
	cp 00ah		;c484   ; mas de diez, uno dentro de otro: error
	jr nz,d_gosub_1		;c486
	ld a,000h		;c488
	ld (0d04ch),a		;c48a   ; guarda cuantos dibujos hay abiertos
	ld (0c85ch),a		;c48d   ; guarda la escala del trozo
	ld (0c85dh),a		;c490   ; guarda los signos del trozo
	ld a,068h		;c493
	jp sale_con_error		;c495
d_gosub_1:
	or a			;c498
	jr nz,d_gosub_2		;c499
	ld (0c858h),ix		;c49b   ; guarda el dibujo que ha llamado al primero
d_gosub_2:
	inc (iy+001h)		;c49f   ; uno mas abierto
	push ix		;c4a2
	ld bc,(0c85ch)		;c4a4   ; la escala del trozo
	ld a,c			;c4a8
	or b			;c4a9   ; la escala, en los bits 3 a 5
	push af			;c4aa
	ld a,(ix+000h)		;c4ab   ; la orden
	rrca			;c4ae
	rrca			;c4af
	rrca			;c4b0
	and 007h		;c4b1   ; la escala
	ld (0c85ch),a		;c4b3   ; guarda la escala del trozo
	ld a,(0c85dh)		;c4b6   ; los signos del trozo
	xor (ix+000h)		;c4b9   ; los signos se combinan
	and 0c0h		;c4bc
	ld (0c85dh),a		;c4be   ; los signos
	ld h,000h		;c4c1
	ld l,(ix+001h)		;c4c3   ; el primer numero
	add hl,hl			;c4c6
	ld de,(0aff1h)		;c4c7   ; la tabla de los dibujos
	add hl,de			;c4cb
	ld e,(hl)			;c4cc
	inc hl			;c4cd
	ld d,(hl)			;c4ce
	push de			;c4cf
	pop ix		;c4d0
	jp orden_de_dibujo		;c4d2   ; y sigue por el
d_text:
	ld a,(ix+000h)		;c4d5   ; la orden
	call modo_de_trazo		;c4d8   ; como se pinta
	ld a,(ix+001h)		;c4db   ; el primer numero
	ld l,a			;c4de
	ld h,000h		;c4df
	add hl,hl			;c4e1
	add hl,hl			;c4e2
	add hl,hl			;c4e3
	ld de,(0aff7h)		;c4e4   ; la letra
	add hl,de			;c4e8   ; la columna, por ocho
	ex de,hl			;c4e9
	ld a,(ix+003h)		;c4ea   ; la trama, o la columna
	ld h,a			;c4ed
	ld a,(ix+002h)		;c4ee   ; el segundo
	sla a		;c4f1   ; la columna, por ocho
	sla a		;c4f3
	sla a		;c4f5   ; por ocho
	ld l,a			;c4f7
	ld a,(0d04dh)		;c4f8   ; como se pinta
	ld b,0ffh		;c4fb
	rra			;c4fd
	jr c,d_text_1		;c4fe
	inc b			;c500
d_text_1:
	rra			;c501
	rra			;c502
	sbc a,a			;c503
	ld c,a			;c504
	call para_leer		;c505   ; prepara la VRAM para leer de HL
	push hl			;c508
	ld a,008h		;c509
	ld hl,0d570h		;c50b   ; sitio de paso
	ex de,hl			;c50e
d_text_2:
	ex af,af'			;c50f
	in a,(098h)		;c510   ; los puntos que hay
	and b			;c512
	xor (hl)			;c513
	xor c			;c514
	ld (de),a			;c515
	inc hl			;c516
	inc de			;c517
	ex af,af'			;c518
	dec a			;c519
	jr nz,d_text_2		;c51a
	pop hl			;c51c
	push hl			;c51d
	call para_escribir		;c51e   ; prepara la VRAM para escribir en HL
	ld hl,0d570h		;c521   ; sitio de paso
	ld b,008h		;c524
d_text_3:
	ld a,(hl)			;c526
	out (098h),a		;c527   ; y los de la letra
	nop			;c529   ; otra espera para el VDP
	nop			;c52a
	nop			;c52b
	inc hl			;c52c
	djnz d_text_3		;c52d
	pop hl			;c52f
	set 5,h		;c530
	push hl			;c532
	ld de,(0d050h)		;c533   ; el color y su mascara
	call para_leer		;c537   ; prepara la VRAM para leer de HL
	ld hl,0d570h		;c53a   ; sitio de paso
	ld b,008h		;c53d
d_text_4:
	in a,(098h)		;c53f   ; lee de la VRAM
	xor e			;c541
	and d			;c542
	xor e			;c543
	ld (hl),a			;c544
	inc hl			;c545
	djnz d_text_4		;c546
	pop hl			;c548
	pop bc			;c549
	push bc			;c54a
	call para_escribir		;c54b   ; prepara la VRAM para escribir en HL
	ld hl,0d570h		;c54e   ; sitio de paso
	ld b,008h		;c551
d_text_5:
	ld a,(hl)			;c553
	out (098h),a		;c554   ; el color de las ocho lineas
	nop			;c556
	nop			;c557
	nop			;c558
	inc hl			;c559
	djnz d_text_5		;c55a
	ld e,004h		;c55c
	jp avanza_E		;c55e   ; salta E bytes de dibujo
d_paper:
	ld hl,0d050h		;c561   ; el color y su mascara
	ld a,(ix+000h)		;c564   ; la orden
	srl a		;c567
	srl a		;c569
	srl a		;c56b
	ld b,00fh		;c56d
	bit 4,a		;c56f
	jr z,d_ink_1		;c571   ; el bit 4: brillante o no
	jr d_ink_2		;c573
d_ink:
	ld hl,0d050h		;c575   ; el color y su mascara
	ld a,(ix+000h)		;c578   ; la orden
	rlca			;c57b
	ld b,0f0h		;c57c
	jr c,d_ink_2		;c57e
d_ink_1:
	call cambia_el_color		;c580   ; cambia medio byte de color y apunta su mascara
	xor a			;c583
	jr d_ink_3		;c584
d_ink_2:
	ld a,(hl)			;c586
	call cambia_el_color		;c587   ; cambia medio byte de color y apunta su mascara
	ld a,0ffh		;c58a
d_ink_3:
	call cambia_el_color		;c58c   ; cambia medio byte de color y apunta su mascara
	ld de,00001h		;c58f
	jp avanza_E		;c592   ; salta E bytes de dibujo
cambia_el_color:		; Cambia medio byte de color y apunta su mascara
	xor (hl)			;c595   ; solo los bits de B
	and b			;c596
	xor (hl)			;c597
	ld (hl),a			;c598
	inc hl			;c599
	ld a,b			;c59a
	ret			;c59b
d_fin:
	ld a,(0d04ch)		;c59c   ; cuantos dibujos hay abiertos
	or a			;c59f   ; es el ultimo?
	ret z			;c5a0
	pop bc			;c5a1   ; vuelve al que lo llamo
	ld a,b			;c5a2
	and 007h		;c5a3
	ld (0c85ch),a		;c5a5   ; guarda la escala del trozo
	ld a,b			;c5a8
	and 0c0h		;c5a9
	ld (0c85dh),a		;c5ab   ; guarda los signos del trozo
	pop ix		;c5ae
	dec (iy+001h)		;c5b0   ; uno menos
	ld e,002h		;c5b3
	jp avanza_E		;c5b5   ; salta E bytes de dibujo
punto_nuevo:		; El punto a donde lleva el desplazamiento
	call lee_desplazamiento		;c5b8   ; lo que se mueve, con su escala y sus signos
	ld bc,(0d04eh)		;c5bb   ; el punto donde esta el lapiz
	ld a,c			;c5bf
	bit 6,(iy+000h)		;c5c0   ; los signos
	jr z,punto_nuevo_1		;c5c4
	sub e			;c5c6   ; hacia la izquierda
	jp punto_nuevo_2		;c5c7
punto_nuevo_1:
	add a,e			;c5ca   ; o hacia la derecha
punto_nuevo_2:
	ld c,a			;c5cb
	ld a,b			;c5cc
	bit 7,(iy+000h)		;c5cd   ; los signos
	jr z,punto_nuevo_3		;c5d1
	sub d			;c5d3
	jr nc,punto_nuevo_5		;c5d4
	sub 050h		;c5d6   ; 176 lineas: da la vuelta
	jp punto_nuevo_5		;c5d8
punto_nuevo_3:
	add a,d			;c5db
	jr c,punto_nuevo_4		;c5dc
	cp 0b0h		;c5de
	jr c,punto_nuevo_5		;c5e0
punto_nuevo_4:
	sub 0b0h		;c5e2
punto_nuevo_5:
	ld b,a			;c5e4
	ret			;c5e5
lee_desplazamiento:		; Lo que se mueve, con su escala y sus signos
	ld a,(0c85ch)		;c5e6   ; la escala del trozo
	and a			;c5e9
	jp nz,lee_desplazamiento_1		;c5ea   ; de tamanio natural
	ld e,(ix+001h)		;c5ed   ; de tamanio natural
	ld d,(ix+002h)		;c5f0   ; el segundo
	jp lee_desplazamiento_2		;c5f3
lee_desplazamiento_1:
	ld d,000h		;c5f6
	ld e,(ix+002h)		;c5f8   ; el segundo
	call a_escala		;c5fb   ; multiplica por B y divide entre ocho
	ld c,l			;c5fe
	ld e,(ix+001h)		;c5ff   ; el primer numero
	call a_escala		;c602   ; multiplica por B y divide entre ocho
	ld d,c			;c605
	ld e,l			;c606
lee_desplazamiento_2:
	ld a,(0c85dh)		;c607   ; los signos del trozo
	xor (ix+000h)		;c60a   ; la orden
	ld (0d04bh),a		;c60d   ; guarda los signos
	ret			;c610
a_escala:		; Multiplica por B y divide entre ocho: los trozos se pueden pintar mas pequenios
	ld hl,00000h		;c611
	ld b,a			;c614
a_escala_1:
	add hl,de			;c615
	djnz a_escala_1		;c616
	srl h		;c618
	rr l		;c61a
	srl h		;c61c
	rr l		;c61e
	srl h		;c620
	rr l		;c622
	ret			;c624
rellena:		; Rellena desde un punto, linea a linea, con la trama
	push iy		;c625
	push ix		;c627
	ld (0c860h),sp		;c629   ; guarda la pila: la usa para apuntar los puntos que faltan
	ld ix,0d568h		;c62d   ; la trama
	push ix		;c631
	ld (0c85eh),bc		;c633   ; guarda el punto donde se empieza a rellenar
	ld c,a			;c637
	ld b,008h		;c638
rellena_1:
	ld a,(de)			;c63a   ; el dibujo de la trama
	or (hl)			;c63b   ; junta trama y puntos
	xor c			;c63c
	inc hl			;c63d
	inc de			;c63e
	ld (ix+000h),a		;c63f   ; la orden
	inc ix		;c642
	djnz rellena_1		;c644
	pop ix		;c646
	ld hl,0d570h		;c648   ; sitio de paso
	ld (hl),0ffh		;c64b   ; una marca por linea: 0, vacia
	inc hl			;c64d
	ld b,0b0h		;c64e   ; 176 lineas
rellena_2:
	ld (hl),000h		;c650   ; una marca por linea: 0, vacia
	inc hl			;c652
	djnz rellena_2		;c653
	ld (hl),0ffh		;c655
	ld bc,(0c85eh)		;c657   ; el punto donde se empieza a rellenar
	ld d,000h		;c65b
rellena_3:
	call mascara_del_punto		;c65d   ; el bit del punto, y su direccion
	call para_leer		;c660   ; prepara la VRAM para leer de HL
	in a,(098h)		;c663   ; esta ya pintado?
	and e			;c665
	jp nz,rellena_23		;c666
	ld a,01eh		;c669
	ex af,af'			;c66b
	ld hl,0ffffh		;c66c
	push hl			;c66f
rellena_4:
	ld a,d			;c670
	and 0fch		;c671
	ld d,a			;c673
	call mascara_del_punto		;c674   ; el bit del punto, y su direccion
	ld a,b			;c677
	bit 7,d		;c678
	jr z,rellena_5		;c67a
	inc b			;c67c
	jp rellena_6		;c67d
rellena_5:
	dec b			;c680
rellena_6:
	push bc			;c681
	exx			;c682
	ld l,a			;c683
	ld h,000h		;c684
	ld de,0d571h		;c686
	add hl,de			;c689
	push hl			;c68a
	pop iy		;c68b
	and 007h		;c68d
	ld (0c694h),a		;c68f
	ld d,(ix+000h)		;c692   ; la orden
	pop bc			;c695
	ld a,b			;c696
	cp 0b0h		;c697   ; fuera por abajo
	call c,mascara_del_punto		;c699   ; el bit del punto, y su direccion
	exx			;c69c
	bit 7,d		;c69d
	exx			;c69f
	jr z,rellena_7		;c6a0
	ld c,(iy+001h)		;c6a2   ; cuantos dibujos, uno dentro de otro
	jp rellena_8		;c6a5
rellena_7:
	ld c,(iy-001h)		;c6a8
rellena_8:
	exx			;c6ab
rellena_9:
	srl e		;c6ac
	jr nc,rellena_10		;c6ae
	ld e,080h		;c6b0
	inc hl			;c6b2
	inc hl			;c6b3
	inc hl			;c6b4
	inc hl			;c6b5
	inc hl			;c6b6
	inc hl			;c6b7
	inc hl			;c6b8
	inc hl			;c6b9
	exx			;c6ba
	inc hl			;c6bb
	inc hl			;c6bc
	inc hl			;c6bd
	inc hl			;c6be
	inc hl			;c6bf
	inc hl			;c6c0
	inc hl			;c6c1
	inc hl			;c6c2
	exx			;c6c3
rellena_10:
	inc c			;c6c4
	jr z,rellena_11		;c6c5
	call para_leer		;c6c7   ; prepara la VRAM para leer de HL
	in a,(098h)		;c6ca   ; un byte vacio entero?
	and e			;c6cc
	jr z,rellena_9		;c6cd
rellena_11:
	dec c			;c6cf
	ld (iy+000h),c		;c6d0   ; los signos
	jp rellena_17		;c6d3
rellena_12:
	call para_leer		;c6d6   ; prepara la VRAM para leer de HL
	in a,(098h)		;c6d9   ; un punto
	ld (0d567h),a		;c6db   ; guarda el byte de la pantalla
	and e			;c6de
	jp nz,rellena_21		;c6df
	call para_escribir		;c6e2   ; prepara la VRAM para escribir en HL
	exx			;c6e5
	ld a,d			;c6e6
	exx			;c6e7
	and e			;c6e8
	or (ix-001h)		;c6e9
	out (098h),a		;c6ec   ; lo pinta
	push de			;c6ee
	call pinta_color		;c6ef   ; pone el color en el byte de ese punto
	pop de			;c6f2
	ld a,c			;c6f3
	or a			;c6f4
	jp z,rellena_21		;c6f5
	bit 1,d		;c6f8
	jr nz,rellena_16		;c6fa
	exx			;c6fc
	ld e,a			;c6fd
	ld a,c			;c6fe
	or a			;c6ff
	jp z,rellena_13		;c700
	cp e			;c703
	jp c,rellena_13		;c704
	exx			;c707
	ld a,d			;c708
	or 003h		;c709
	ld d,a			;c70b
	jp rellena_16		;c70c
rellena_13:
	call para_leer		;c70f   ; prepara la VRAM para leer de HL
	in a,(098h)		;c712   ; lee de la VRAM
	exx			;c714
	and e			;c715
	jr nz,rellena_14		;c716
	scf			;c718
rellena_14:
	bit 0,d		;c719
	jp nz,rellena_15		;c71b
	jr nc,rellena_16		;c71e
	ex af,af'			;c720
	dec a			;c721
	jr z,rellena_22		;c722
	ex af,af'			;c724
	push bc			;c725   ; un hueco nuevo: lo apunta en la pila
	set 0,d		;c726
	jp rellena_16		;c728
rellena_15:
	jp c,rellena_16		;c72b
	res 0,d		;c72e
rellena_16:
	dec c			;c730
rellena_17:
	sla e		;c731
	jp nc,rellena_12		;c733
	ld e,001h		;c736
rellena_18:
	dec hl			;c738
	dec hl			;c739
	dec hl			;c73a
	dec hl			;c73b
	dec hl			;c73c
	dec hl			;c73d
	dec hl			;c73e
	dec hl			;c73f
	call para_leer		;c740   ; prepara la VRAM para leer de HL
	in a,(098h)		;c743   ; lee de la VRAM
	exx			;c745
	dec hl			;c746
	dec hl			;c747
	dec hl			;c748
	dec hl			;c749
	dec hl			;c74a
	dec hl			;c74b
	dec hl			;c74c
	dec hl			;c74d
	or a			;c74e
	jr nz,rellena_20		;c74f
	exx			;c751
	bit 1,d		;c752
	exx			;c754
	jr nz,rellena_19		;c755
	call para_leer		;c757   ; prepara la VRAM para leer de HL
	in a,(098h)		;c75a   ; lee de la VRAM
	or a			;c75c
	jr nz,rellena_20		;c75d
	exx			;c75f
	bit 0,d		;c760
	exx			;c762
	jr z,rellena_20		;c763
rellena_19:
	exx			;c765
	call para_escribir		;c766   ; el byte entero
	exx			;c769
	ld a,d			;c76a
	exx			;c76b
	out (098h),a		;c76c   ; a la VRAM
	push de			;c76e
	call pinta_color		;c76f   ; pone el color en el byte de ese punto
	pop de			;c772
	ld a,c			;c773
	sub 008h		;c774
	ld c,a			;c776
	jr c,rellena_21		;c777
	jp rellena_18		;c779
rellena_20:
	exx			;c77c
	jp rellena_12		;c77d
rellena_21:
	ex af,af'			;c780
	inc a			;c781
	ex af,af'			;c782
	pop bc			;c783
	ld a,b			;c784
	inc a			;c785
	jp nz,rellena_4		;c786
rellena_22:
	ld bc,(0c85eh)		;c789   ; el punto donde se empieza a rellenar
	bit 7,d		;c78d
	jr nz,rellena_23		;c78f
	set 7,d		;c791
	inc b			;c793
	ld a,b			;c794   ; fuera?
	cp 0b0h		;c795
	jp c,rellena_3		;c797
rellena_23:
	ld sp,(0c860h)		;c79a   ; la pila guardada
	pop ix		;c79e   ; repone los registros
	pop iy		;c7a0
	ret			;c7a2
mascara_del_punto:		; El bit del punto, y su direccion
	push bc			;c7a3
	call punto_a_direccion		;c7a4   ; la direccion del punto
	ld bc,0c7b0h		;c7a7
	add a,c			;c7aa
	ld c,a			;c7ab
	ld a,(bc)			;c7ac
	ld e,a			;c7ad
	pop bc			;c7ae
	ret			;c7af

; ----------------------------------------------------------------------
; DATOS puntos: Un bit por columna
;   0xc7b0..0xc7b8  (8 bytes)
DATA_puntos:
	defb 080h,040h,020h,010h,008h,004h,002h,001h	; c7b0  .@ .....

; ======================================================================
; CODIGO 0xc7b8..0xc858  (160 bytes)
; ======================================================================


recta:		; De un punto a otro
	ld a,c			;c7b8
	cp b			;c7b9
	jr nc,recta_1		;c7ba   ; que lado es mas largo?
	ld l,c			;c7bc
	push de			;c7bd
	xor a			;c7be
	ld e,a			;c7bf
	jr recta_2		;c7c0
recta_1:
	or c			;c7c2
	ret z			;c7c3
	ld l,b			;c7c4
	ld b,c			;c7c5
	push de			;c7c6
	ld d,000h		;c7c7
recta_2:
	ld h,b			;c7c9
	ld a,b			;c7ca
	rra			;c7cb
recta_3:
	add a,l			;c7cc
	jr c,recta_4		;c7cd
	cp h			;c7cf
	jr c,recta_5		;c7d0
recta_4:
	sub h			;c7d2
	ld c,a			;c7d3
	exx			;c7d4
	pop bc			;c7d5   ; un paso en los dos sentidos
	push bc			;c7d6
	jr recta_6		;c7d7
recta_5:
	ld c,a			;c7d9
	push de			;c7da
	exx			;c7db
	pop bc			;c7dc
recta_6:
	ld hl,(0d04eh)		;c7dd   ; el punto donde esta el lapiz
	ld a,b			;c7e0
	add a,h			;c7e1
	ld b,a			;c7e2
	ld a,c			;c7e3
	inc a			;c7e4
	add a,l			;c7e5
	jr c,recta_8		;c7e6
	jr z,recta_9		;c7e8
recta_7:
	dec a			;c7ea
	ld c,a			;c7eb
	call pinta_punto		;c7ec   ; el punto
	exx			;c7ef
	ld a,c			;c7f0
	djnz recta_3		;c7f1
	pop de			;c7f3
	ret			;c7f4
recta_8:
	jr z,recta_7		;c7f5
recta_9:
	ld a,067h		;c7f7   ; error 103: se sale
	jp sale_con_error		;c7f9
pinta_punto:		; Pinta el punto (C, B)
	ld (0d04eh),bc		;c7fc   ; guarda el punto donde esta el lapiz
	call punto_a_direccion		;c800   ; la direccion del punto
	ld b,a			;c803
	inc b			;c804
	ld a,0feh		;c805
pinta_punto_1:
	rrca			;c807
	djnz pinta_punto_1		;c808
	ld b,a			;c80a   ; un cero en el bit del punto
	call para_leer		;c80b   ; prepara la VRAM para leer de HL
	in a,(098h)		;c80e   ; lee de la VRAM
	ld c,(iy+002h)		;c810   ; como se pinta
	bit 0,c		;c813
	jr nz,pinta_punto_2		;c815
	and b			;c817   ; quitar, poner o cambiar
pinta_punto_2:
	bit 2,c		;c818
	jr nz,pinta_punto_3		;c81a
	xor b			;c81c
	cpl			;c81d
pinta_punto_3:
	ld b,a			;c81e
	call para_escribir		;c81f   ; prepara la VRAM para escribir en HL
	ld a,b			;c822
	out (098h),a		;c823   ; el punto
pinta_color:		; Pone el color en el byte de ese punto
	set 5,h		;c825   ; los colores, 0x2000 mas alla
	ld de,(0d050h)		;c827   ; el color y su mascara
	call para_leer		;c82b   ; prepara la VRAM para leer de HL
	in a,(098h)		;c82e   ; lee de la VRAM
	xor e			;c830
	and d			;c831
	xor e			;c832
	push af			;c833
	call para_escribir		;c834   ; prepara la VRAM para escribir en HL
	pop af			;c837
	out (098h),a		;c838   ; y su color
	res 5,h		;c83a
	ret			;c83c
punto_a_direccion:		; La direccion del punto (C, B)
	ld a,0afh		;c83d   ; 175 menos la altura: el cero, abajo
	sub b			;c83f
	jp c,recta_9		;c840   ; fuera de la pantalla
	ld b,a			;c843   ; la linea de la casilla
	and 007h		;c844   ; la linea de la casilla
	ld l,a			;c846
	ld a,c			;c847
	and 0f8h		;c848
	or l			;c84a
	ld l,a			;c84b
	ld a,b			;c84c
	srl a		;c84d
	srl a		;c84f
	srl a		;c851
	ld h,a			;c853
	ld a,c			;c854
	and 007h		;c855
	ret			;c857

; ----------------------------------------------------------------------
; DATOS var_dibujo: Por donde va el dibujo, su escala, sus signos y la pila
;   guardada
;   0xc858..0xc862  (10 bytes)
DATA_var_dibujo:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c858  ..........

; ======================================================================
; CODIGO 0xc862..0xc913  (177 bytes)
; ======================================================================


pulsa_una_tecla:		; Escribe el mensaje del sistema 16 y espera una tecla. La llama lo que se copia a 0xC862 en la primera parte
	call suelta_la_palabra		;c862   ; lo que quede a medias
	ld l,010h		;c865   ; el 16, que en este juego esta vacio
	call mensaje_del_sistema		;c867   ; el mensaje del sistema L
	call suelta_la_palabra		;c86a   ; escribe la palabra que estaba esperando
	ld a,(0d158h)		;c86d   ; las filas de la ventana
	inc a			;c870   ; y una mas
mas_y_espera:		; Apunta las lineas que caben y espera una tecla
	call fija_el_ancho		;c871   ; guarda A y copia en las ocho ventanas el byte 10 sobre el 7
	bit 2,(ix+031h)		;c874   ; la 49: como se cuenta
	jr z,lee_tecla		;c878   ; espera una tecla
	ld a,(0d197h)		;c87a   ; el tiempo para escribir
	or a			;c87d
	jr nz,lee_tecla_o_tiempo		;c87e
lee_tecla:		; Espera una tecla
	push de			;c880
	call con_la_bios		;c881   ; las ranuras del BASIC
	halt			;c884   ; espera a la interrupcion
lee_tecla_1:
	call 0009ch		;c885   ; BIOS CHSNS - Tests the status of the keyboard buffer | CHSNS
	jr z,lee_tecla_1		;c888   ; todavia no
	jr espera_DE_3		;c88a
lee_tecla_o_tiempo:
	push de			;c88c
	ld d,(ix+030h)		;c88d   ; la 48: el tiempo para escribir
	ld e,000h		;c890
	srl d		;c892   ; por 64
	rr e		;c894
	srl d		;c896
	rr e		;c898
	jr espera_DE_1		;c89a
espera_DE:		; DE interrupciones, o una tecla
	push de			;c89c
espera_DE_1:
	call con_la_bios		;c89d   ; las ranuras del BASIC
	halt			;c8a0   ; lo mismo
espera_DE_2:
	call 0009ch		;c8a1   ; BIOS CHSNS - Tests the status of the keyboard buffer | CHSNS
	jr nz,espera_DE_3		;c8a4   ; hay una tecla
	call espera_un_cuadro		;c8a6
	dec de			;c8a9
	ld a,d			;c8aa
	or e			;c8ab   ; se acabo el tiempo
	jr nz,espera_DE_2		;c8ac
	jr espera_DE_4		;c8ae
espera_DE_3:
	call 0009fh		;c8b0   ; BIOS CHGET - One character input (waiting) | CHGET
	scf			;c8b3
espera_DE_4:
	push af			;c8b4
	call con_toda_la_ram		;c8b5   ; toda la RAM
	pop af			;c8b8
	pop de			;c8b9
	ret			;c8ba
fija_el_ancho:		; Guarda A y copia en las ocho ventanas el byte 10 sobre el 7
	ld (0d155h),a		;c8bb   ; guarda A
	push ix		;c8be
	push bc			;c8c0
	ld ix,0d0bbh		;c8c1   ; las fichas de las ventanas
	ld de,00010h		;c8c5
	ld b,008h		;c8c8   ; ocho
fija_el_ancho_1:
	ld a,(ix+00ah)		;c8ca   ; donde estaba
	ld (ix+007h),a		;c8cd   ; vuelve
	add ix,de		;c8d0
	djnz fija_el_ancho_1		;c8d2
	pop bc			;c8d4
	pop ix		;c8d5
	ret			;c8d7

; ----------------------------------------------------------------------
; ===== LAS VENTANAS =====
; ----------------------------------------------------------------------
pon_ventana:		; La ventana A: guarda los 16 bytes de la de ahora y trae los suyos
	cp (ix-01ah)		;c8d8   ; la ventana que esta puesta
	ret z			;c8db
	push af			;c8dc
	call suelta_la_palabra		;c8dd   ; escribe la palabra que estaba esperando
	ld a,(0d14dh)		;c8e0   ; la guarda
	call ficha_de_ventana		;c8e3   ; donde se guarda la ventana A
	ex de,hl			;c8e6   ; se guarda la de ahora
	ld hl,0d14eh		;c8e7   ; la ficha de la ventana puesta
	ld bc,00010h		;c8ea   ; 16 bytes
	ldir		;c8ed   ; copia 16 bytes
	pop af			;c8ef   ; 16 bytes
	push af			;c8f0
	ld (0d14dh),a		;c8f1   ; guarda la ventana puesta
	call ficha_de_ventana		;c8f4   ; donde se guarda la ventana A
	ld de,0d14eh		;c8f7   ; la ficha de la ventana puesta
	ld bc,00010h		;c8fa   ; y trae la otra
	ldir		;c8fd   ; copia 16 bytes
	ld a,(0d152h)		;c8ff   ; los colores de la ventana
	ld (0d050h),a		;c902   ; los colores de la nueva
	pop af			;c905
	ret			;c906
ficha_de_ventana:		; Donde se guarda la ventana A
	ld hl,0d0bbh		;c907   ; la primera ficha, y dieciseis bytes por ventana
	rlca			;c90a
	rlca			;c90b
	rlca			;c90c
	rlca			;c90d
	ld e,a			;c90e
	ld d,000h		;c90f
	add hl,de			;c911
	ret			;c912

; ----------------------------------------------------------------------
; DATOS limpia_si_toca: Restos de otra version: "bit 6,(ix+29)" y "ret nz".
;   Nadie salta aqui
;   0xc913..0xc918  (5 bytes)
DATA_limpia_si_toca:
	defb 0ddh,0cbh,01dh,076h,0c0h	; c913

; ======================================================================
; CODIGO 0xc918..0xcc91  (889 bytes)
; ======================================================================


limpia_ventana:		; Borra la ventana y lleva el cursor arriba
	push bc			;c918
	push hl			;c919
	push de			;c91a
	call olvida_la_palabra		;c91b   ; vacia la palabra pendiente
	call cursor_al_principio		;c91e   ; lleva el cursor a la esquina de la ventana
	call borra_la_ventana		;c921   ; borra la ventana entera
	pop de			;c924
	pop hl			;c925
	pop bc			;c926
	ret			;c927
cursor_al_principio:		; Lleva el cursor a la esquina de la ventana
	ld a,(0d159h)		;c928   ; la primera fila
	ld (0d15ch),a		;c92b   ; guarda la fila del cursor
	call fila_a_direccion		;c92e   ; la fila A, como direccion de la VRAM
	ld (0d153h),hl		;c931   ; guarda la fila de la VRAM
	ld a,(0d15ah)		;c934   ; la primera columna
	ld (0d15bh),a		;c937   ; guarda la columna del cursor
	ld a,(0d158h)		;c93a   ; las filas de la ventana
	ld (0d155h),a		;c93d   ; guarda las lineas que quedan para el (mas...)
	ret			;c940
mueve_el_cursor:		; Lleva el cursor a la fila D y la columna E, si caen dentro
	ld a,d			;c941
	cp (ix-00eh)		;c942   ; mas arriba que la ventana?
	jr c,mueve_el_cursor_1		;c945
	ld a,(0d159h)		;c947   ; la primera fila
	add a,(ix-00fh)		;c94a   ; las filas
	cp d			;c94d   ; mas abajo?
	jr c,mueve_el_cursor_1		;c94e
	ld a,e			;c950
	cp (ix-00dh)		;c951   ; a la izquierda?
	jr c,mueve_el_cursor_1		;c954
	ld a,(0d15ah)		;c956   ; la primera columna
	add a,(ix-010h)		;c959   ; las columnas
	dec a			;c95c
	cp e			;c95d   ; a la derecha?
	jr nc,mueve_el_cursor_2		;c95e
mueve_el_cursor_1:
	ld e,(ix-00dh)		;c960   ; fuera: en la esquina
	ld d,(ix-00eh)		;c963   ; la primera fila
mueve_el_cursor_2:
	ld (ix-00ch),e		;c966   ; la columna
	ld a,d			;c969
	ld (0d15ch),a		;c96a   ; guarda la fila del cursor
	call fila_a_direccion		;c96d   ; fuera: en la esquina
	ld (0d153h),hl		;c970   ; guarda la fila de la VRAM
	ret			;c973
recorta_la_ventana:		; Que la ventana no se salga de la pantalla
	ld a,(0d159h)		;c974   ; la primera fila
	add a,(ix-00fh)		;c977   ; las filas
	cp 018h		;c97a   ; 24 filas
	jr c,recorta_la_ventana_1		;c97c
	ld a,017h		;c97e
	sub (ix-00eh)		;c980   ; la primera fila
	ld (0d158h),a		;c983   ; guarda las filas de la ventana
recorta_la_ventana_1:
	ld a,(0d15ah)		;c986   ; la primera columna
	add a,(ix-010h)		;c989   ; las columnas
	cp 02bh		;c98c   ; 42 columnas
	ret c			;c98e   ; 24 filas
	ld a,02ah		;c98f
	sub (ix-00dh)		;c991   ; la primera columna
	ld (0d157h),a		;c994   ; guarda las columnas de la ventana
	ret			;c997
salto_de_linea:		; Escribe un salto de linea
	ld a,00dh		;c998
escribe_letra:		; La letra A; de la 128 en adelante, un trozo de los que se repiten
	push ix		;c99a
	ld ix,0d167h		;c99c   ; las marcas
	cp 080h		;c9a0   ; de la 128 en adelante, un trozo
	jr c,letra_suelta_1		;c9a2
	bit 2,(ix-003h)		;c9a4   ; 42 columnas
	jr z,letra_suelta_1		;c9a8
	push hl			;c9aa
	ld hl,(00108h)		;c9ab   ; los trozos de texto repetidos
	sub 07fh		;c9ae   ; de la 128 en adelante
escribe_letra_1:
	bit 7,(hl)		;c9b0   ; busca su principio
	inc hl			;c9b2
	jr z,escribe_letra_1		;c9b3
	dec a			;c9b5
	jr nz,escribe_letra_1		;c9b6
escribe_letra_2:
	ld a,(hl)			;c9b8
	add a,080h		;c9b9   ; la ultima letra lleva el bit 7
	jr c,letra_suelta_2		;c9bb
	add a,080h		;c9bd   ; la ultima letra lleva el bit 7
	call letra_suelta		;c9bf   ; junta las letras hasta tener la palabra, para no partirla
	inc hl			;c9c2
	jr escribe_letra_2		;c9c3
letra_suelta:		; Junta las letras hasta tener la palabra, para no partirla
	push ix		;c9c5
letra_suelta_1:
	push hl			;c9c7
letra_suelta_2:
	push de			;c9c8
	push bc			;c9c9
	cp 00dh		;c9ca   ; un salto
	jr z,es_un_salto		;c9cc
	cp 010h		;c9ce   ; un mando
	jr c,es_un_mando		;c9d0
	bit 0,(ix-00ah)		;c9d2   ; las letras de arriba
	jr z,letra_suelta_3		;c9d6
	or 080h		;c9d8
letra_suelta_3:
	bit 6,(ix-00ah)		;c9da   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	jr z,letra_suelta_5		;c9de
	cp 020h		;c9e0   ; un espacio: la palabra esta entera
	jr z,letra_suelta_4		;c9e2
	cp 0a0h		;c9e4
	jr z,letra_suelta_4		;c9e6
	push af			;c9e8
	ld a,(0d071h)		;c9e9   ; cuantas letras hay pendientes
	cp 028h		;c9ec   ; cuarenta letras, sin espacios
	call z,suelta_la_palabra		;c9ee   ; escribe la palabra que estaba esperando
	pop af			;c9f1
	res 5,(ix-00ah)		;c9f2   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	ld hl,(0d09ah)		;c9f6   ; donde va la letra siguiente
	ld (hl),a			;c9f9   ; la aniade
	inc hl			;c9fa
	ld (0d09ah),hl		;c9fb   ; guarda donde va la letra siguiente
	ld hl,0d071h		;c9fe   ; cuantas letras hay pendientes
	inc (hl)			;ca01
	jr es_un_salto_1		;ca02
letra_suelta_4:
	bit 5,(ix-00ah)		;ca04   ; recien saltada, los espacios no cuentan
	jr nz,es_un_salto_1		;ca08
	push af			;ca0a
	call suelta_la_palabra		;ca0b   ; escribe la palabra que estaba esperando
	pop af			;ca0e
	bit 5,(ix-00ah)		;ca0f   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
letra_suelta_5:
	call z,letra_a_la_ventana		;ca13   ; escribe la letra y mira si se ha llenado la linea
	jr es_un_salto_1		;ca16
es_un_salto:
	call suelta_la_palabra		;ca18   ; escribe la palabra que estaba esperando
	bit 7,(ix-00ah)		;ca1b   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	res 7,(ix-00ah)		;ca1f   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	call z,linea_nueva		;ca23   ; baja de linea y cuenta las que van
es_un_salto_1:
	pop bc			;ca26
	pop de			;ca27
	pop hl			;ca28
	pop ix		;ca29
	ret			;ca2b
es_un_mando:
	cp 00fh		;ca2c   ; 0x0F: la letra de siempre
	jr nz,es_un_mando_1		;ca2e
	res 0,(ix-00ah)		;ca30   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	jr es_un_salto_1		;ca34
es_un_mando_1:
	cp 00eh		;ca36   ; 0x0E: la otra
	jr nz,es_un_mando_2		;ca38
	set 0,(ix-00ah)		;ca3a   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	jr es_un_salto_1		;ca3e
es_un_mando_2:
	push af			;ca40
	call suelta_la_palabra		;ca41   ; escribe la palabra que estaba esperando
	pop af			;ca44
	cp 00bh		;ca45   ; 0x0B: limpia la ventana
	jr nz,es_un_mando_3		;ca47
	call limpia_ventana		;ca49   ; borra la ventana y lleva el cursor arriba
	jr es_un_salto_1		;ca4c
es_un_mando_3:
	cp 00ch		;ca4e   ; 0x0C: espera una tecla
	jr nz,es_un_salto_1		;ca50
	ld a,(0d158h)		;ca52   ; las filas de la ventana
	call mas_y_espera		;ca55   ; apunta las lineas que caben y espera una tecla
	jr es_un_salto_1		;ca58
linea_nueva:		; Baja de linea y cuenta las que van
	ld a,00dh		;ca5a
	call pinta_letra		;ca5c   ; pinta la letra A, o hace el salto o el borrado
cuenta_lineas:		; "(mas...)" al llenarse la ventana
	ld hl,0d155h		;ca5f   ; las lineas que quedan para el (mas...)
	dec (hl)			;ca62
	ret nz			;ca63
	ld a,(0d158h)		;ca64   ; otra pantalla de lineas
	ld (hl),a			;ca67
	bit 6,(ix-004h)		;ca68   ; bit 6, sin (mas...); 7, dibujo pedido
	ret nz			;ca6c
	bit 1,(ix-00ah)		;ca6d   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	ret nz			;ca71
	call fija_el_ancho		;ca72   ; guarda A y copia en las ocho ventanas el byte 10 sobre el 7
	ld l,020h		;ca75
	call sitio_del_sistema		;ca77   ; el mensaje del sistema L
	ld a,(0d15dh)		;ca7a   ; como escribe la ventana
	push af			;ca7d
	ld a,002h		;ca7e   ; con la letra normal
	ld (0d15dh),a		;ca80   ; guarda como escribe la ventana
cuenta_lineas_1:
	ld a,(hl)			;ca83
	cpl			;ca84
	cp 00ah		;ca85
	jr z,cuenta_lineas_2		;ca87
	inc hl			;ca89
	call escribe_letra		;ca8a   ; la letra A
	jr cuenta_lineas_1		;ca8d
cuenta_lineas_2:
	pop af			;ca8f
	ld (0d15dh),a		;ca90   ; guarda como escribe la ventana
	bit 1,(ix+031h)		;ca93   ; la 49: como se cuenta
	jr z,cuenta_lineas_3		;ca97
	ld a,(0d197h)		;ca99   ; el tiempo para escribir
	or a			;ca9c
	jr z,cuenta_lineas_3		;ca9d
	call lee_tecla_o_tiempo		;ca9f   ; con tiempo
	jr cuenta_lineas_4		;caa2
cuenta_lineas_3:
	call lee_tecla		;caa4   ; sin el
cuenta_lineas_4:
	ld a,(0d15bh)		;caa7   ; la columna del cursor
	cp (ix-00dh)		;caaa   ; la primera columna
	ret z			;caad
	ld a,008h		;caae
	call pinta_letra		;cab0   ; pinta la letra A, o hace el salto o el borrado
	ld a,020h		;cab3
	call pinta_letra		;cab5   ; pinta la letra A, o hace el salto o el borrado
	ld a,008h		;cab8
	call pinta_letra		;caba   ; pinta la letra A, o hace el salto o el borrado
	jr cuenta_lineas_4		;cabd
letra_a_la_ventana:		; Escribe la letra y mira si se ha llenado la linea
	ld e,a			;cabf
	push de			;cac0
	call pinta_letra		;cac1   ; pinta la letra A, o hace el salto o el borrado
	pop de			;cac4
	res 7,(ix-00ah)		;cac5   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	ld a,(0d15bh)		;cac9   ; la columna del cursor
	cp (ix-00dh)		;cacc   ; la primera columna
	ret nz			;cacf
	ld a,e			;cad0
	cp 020h		;cad1   ; un espacio al final no pasa a la otra linea
	jr nz,letra_a_la_ventana_1		;cad3
	bit 6,(ix-00ah)		;cad5   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	jr z,letra_a_la_ventana_1		;cad9
	set 5,(ix-00ah)		;cadb   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
letra_a_la_ventana_1:
	call cuenta_lineas		;cadf   ; "
	set 7,(ix-00ah)		;cae2   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	ret			;cae6
suelta_la_palabra:		; Escribe la palabra que estaba esperando; si no cabe, en la linea siguiente
	bit 6,(ix-00ah)		;cae7   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	ret z			;caeb
	ld a,(0d071h)		;caec   ; cuantas letras hay pendientes
	or a			;caef
	ret z			;caf0
	ld a,(0d15ah)		;caf1   ; la primera columna
	add a,(ix-010h)		;caf4   ; las columnas
	ld hl,0d15bh		;caf7   ; la columna del cursor
	sub (hl)			;cafa   ; lo que queda de linea
	ld hl,0d071h		;cafb   ; cuantas letras hay pendientes
	cp (hl)			;cafe
	jr z,suelta_la_palabra_1		;caff   ; cabe justo?
	jr nc,suelta_la_palabra_2		;cb01
	ld a,(0d15bh)		;cb03   ; no cabe: a la linea siguiente
	cp (ix-00dh)		;cb06   ; la primera columna
	call nz,linea_nueva		;cb09   ; baja de linea y cuenta las que van
	jr suelta_la_palabra_2		;cb0c
suelta_la_palabra_1:
	set 5,(ix-00ah)		;cb0e   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
suelta_la_palabra_2:
	ld bc,(0d070h)		;cb12   ; cuantos objetos van, uno dentro de otro
	ld hl,0d072h		;cb16   ; la palabra pendiente
suelta_la_palabra_3:
	ld a,(hl)			;cb19   ; letra a letra
	push hl			;cb1a
	push bc			;cb1b
	call letra_a_la_ventana		;cb1c   ; escribe la letra y mira si se ha llenado la linea
	pop bc			;cb1f
	pop hl			;cb20
	inc hl			;cb21
	djnz suelta_la_palabra_3		;cb22
	jr olvida_la_palabra_1		;cb24
olvida_la_palabra:		; Vacia la palabra pendiente
	res 5,(ix-00ah)		;cb26   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
olvida_la_palabra_1:
	ld hl,0d072h		;cb2a   ; la palabra pendiente
	ld (0d09ah),hl		;cb2d   ; guarda donde va la letra siguiente
	xor a			;cb30
	ld (0d071h),a		;cb31   ; guarda cuantas letras hay pendientes
	ret			;cb34
pinta_letra:		; Pinta la letra A, o hace el salto o el borrado
	push hl			;cb35
	push de			;cb36
	push bc			;cb37
	push af			;cb38
	call quita_el_cursor		;cb39   ; quita el cursor, si estaba
	pop af			;cb3c
	cp 008h		;cb3d
	call z,atras		;cb3f   ; una letra hacia atras
	cp 00dh		;cb42
	call z,baja_de_linea		;cb44   ; al principio de la linea siguiente
	or a			;cb47
	call nz,dibuja_letra		;cb48   ; letras de seis puntos
	call quita_el_cursor		;cb4b   ; quita el cursor, si estaba
	pop bc			;cb4e
	pop de			;cb4f
	pop hl			;cb50
	ret			;cb51
quita_el_cursor:		; Quita el cursor, si estaba
	bit 3,(ix-00ah)		;cb52   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	ret z			;cb56
pon_cursor:		; Pinta un "_" en el sitio de la letra
	set 4,(ix-00ah)		;cb57   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	ld a,05fh		;cb5b
	call dibuja_letra		;cb5d   ; letras de seis puntos
	res 4,(ix-00ah)		;cb60   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
atras:		; Una letra hacia atras
	ld hl,0d15bh		;cb64   ; la columna del cursor
	ld a,(0d15ah)		;cb67   ; la primera columna
	cp (hl)			;cb6a
	jr z,atras_1		;cb6b
	dec (hl)			;cb6d
	jr atras_2		;cb6e
atras_1:
	ld hl,0d159h		;cb70   ; la primera fila
	ld a,(0d15ch)		;cb73   ; la fila del cursor
	cp (hl)			;cb76
	jr z,atras_2		;cb77
	dec a			;cb79
	ld (0d15ch),a		;cb7a   ; a la linea de arriba
	call fila_a_direccion		;cb7d   ; la fila A, como direccion de la VRAM
	ld (0d153h),hl		;cb80   ; guarda la fila de la VRAM
	ld a,(0d15ah)		;cb83   ; la primera columna
	add a,(ix-010h)		;cb86   ; las columnas
	dec a			;cb89
	ld (0d15bh),a		;cb8a   ; guarda la columna del cursor
atras_2:
	xor a			;cb8d
	ret			;cb8e
baja_de_linea:		; Al principio de la linea siguiente
	ld a,(0d15ah)		;cb8f   ; la primera columna
	add a,(ix-010h)		;cb92   ; las columnas
	cp (ix-00ch)		;cb95   ; la columna
	jr z,baja_de_linea_1		;cb98
	ld a,020h		;cb9a
	call dibuja_letra		;cb9c   ; letras de seis puntos
	jr baja_de_linea		;cb9f
baja_de_linea_1:
	ld hl,0d15ch		;cba1   ; la fila del cursor
	ld a,(0d159h)		;cba4   ; la primera fila
	add a,(ix-00fh)		;cba7   ; las filas
	cp (hl)			;cbaa
	jr z,baja_de_linea_2		;cbab
	inc (hl)			;cbad   ; una linea mas
	ld a,(hl)			;cbae
	call fila_a_direccion		;cbaf   ; la fila A, como direccion de la VRAM
	ld (0d153h),hl		;cbb2   ; guarda la fila de la VRAM
baja_de_linea_2:
	call z,sube_la_ventana		;cbb5   ; la ultima: sube todo
	ld a,(0d15ah)		;cbb8   ; la primera columna
	ld (0d15bh),a		;cbbb   ; guarda la columna del cursor
	xor a			;cbbe
	ret			;cbbf
dibuja_letra:		; Letras de seis puntos: caben 42 por linea, a caballo entre dos bytes
	push af			;cbc0
	ld a,(0d15ah)		;cbc1   ; la primera columna
	add a,(ix-010h)		;cbc4   ; las columnas
	cp (ix-00ch)		;cbc7   ; se ha acabado la linea?
	jp nz,dibuja_letra_1		;cbca
	call baja_de_linea		;cbcd   ; al principio de la linea siguiente
dibuja_letra_1:
	ld a,(0d15bh)		;cbd0   ; la columna del cursor
	call letra_a_punto		;cbd3   ; la columna A, en casillas
	and 003h		;cbd6
	bit 1,a		;cbd8   ; seis puntos por letra: cuatro letras, tres casillas
	jr z,dibuja_letra_2		;cbda
	inc hl			;cbdc
dibuja_letra_2:
	sla l		;cbdd
	rl h		;cbdf
	sla l		;cbe1
	rl h		;cbe3
	sla l		;cbe5
	rl h		;cbe7   ; por ocho
	ld de,(0d153h)		;cbe9   ; la fila de la VRAM
	add hl,de			;cbed
	push af			;cbee
	set 7,(ix-003h)		;cbef   ; leyendo la VRAM
	call para_leer		;cbf3   ; lee de la VRAM las dos casillas
	ld b,010h		;cbf6   ; dos casillas, dieciseis lineas
	ld de,0d054h		;cbf8   ; las dos casillas de la letra
dibuja_letra_3:
	in a,(098h)		;cbfb   ; las lee
	nop			;cbfd   ; una espera para el VDP
	nop			;cbfe
	nop			;cbff
	ld (de),a			;cc00
	inc de			;cc01
	djnz dibuja_letra_3		;cc02
	res 7,(ix-003h)		;cc04   ; ya no
	pop af			;cc08
	ex (sp),hl			;cc09
	push hl			;cc0a
	rlca			;cc0b
	ld d,000h		;cc0c
	ld e,a			;cc0e
	ld bc,0ffffh		;cc0f
	bit 4,(ix-00ah)		;cc12   ; el cursor no borra
	jr nz,dibuja_letra_4		;cc16
	ld hl,0ccadh		;cc18
	add hl,de			;cc1b
	ld c,(hl)			;cc1c
	inc hl			;cc1d
	ld b,(hl)			;cc1e
dibuja_letra_4:
	rlc e		;cc1f
	rlc e		;cc21
	ld hl,corre_letra_0		;cc23
	add hl,de			;cc26
	ld (0cc3eh),hl		;cc27   ; cambia el "call" de 0xCC3D
	ld de,(0aff7h)		;cc2a   ; la letra
	pop af			;cc2e   ; la letra, por ocho
	ld l,a			;cc2f
	ld h,000h		;cc30
	add hl,hl			;cc32
	add hl,hl			;cc33
	add hl,hl			;cc34
	add hl,de			;cc35
	ld de,0d054h		;cc36   ; las dos casillas de la letra
	ld a,008h		;cc39   ; ocho lineas
dibuja_letra_5:
	ex af,af'			;cc3b
una_linea_de_letra:
	push hl			;cc3c
	call corre_letra_0		;cc3d   ; la letra, sin correr
	ld a,(de)			;cc40   ; el hueco de la letra
	and b			;cc41
	xor h			;cc42   ; y la letra
	ld (de),a			;cc43
	inc de			;cc44
	inc de			;cc45   ; la casilla de al lado
	inc de			;cc46
	inc de			;cc47
	inc de			;cc48
	inc de			;cc49
	inc de			;cc4a
	inc de			;cc4b
	ld a,(de)			;cc4c
	and c			;cc4d
	xor l			;cc4e
	ld (de),a			;cc4f
	dec de			;cc50
	dec de			;cc51
	dec de			;cc52
	dec de			;cc53
	dec de			;cc54
	dec de			;cc55
	dec de			;cc56
	pop hl			;cc57
	inc hl			;cc58
	ex af,af'			;cc59
	dec a			;cc5a
	jr nz,dibuja_letra_5		;cc5b
	pop hl			;cc5d
	set 7,(ix-003h)		;cc5e   ; bit 0, hay RAMSAVE; 1, ya hay cifras; 2, texto comprimido; 4, con articulo; 5, en minusculas
	call para_escribir		;cc62   ; y las escribe
	ld de,0d054h		;cc65   ; las dos casillas de la letra
	ld b,010h		;cc68
una_linea_de_letra_1:
	ld a,(de)			;cc6a
	out (098h),a		;cc6b   ; las escribe
	nop			;cc6d
	nop			;cc6e
	nop			;cc6f
	inc de			;cc70
	djnz una_linea_de_letra_1		;cc71
	set 5,h		;cc73   ; los colores
	call para_escribir		;cc75   ; prepara la VRAM para escribir en HL
	ld a,(0d050h)		;cc78   ; el color y su mascara
	ld b,010h		;cc7b
una_linea_de_letra_2:
	out (098h),a		;cc7d   ; a la VRAM
	nop			;cc7f
	nop			;cc80
	nop			;cc81
	djnz una_linea_de_letra_2		;cc82
	res 7,(ix-003h)		;cc84   ; bit 0, hay RAMSAVE; 1, ya hay cifras; 2, texto comprimido; 4, con articulo; 5, en minusculas
	ld hl,0d15bh		;cc88   ; la columna del cursor
	inc (hl)			;cc8b
	ret			;cc8c
corre_letra_0:		; La letra, sin correr. La instruccion de 0xCC3D salta a una de estas cuatro
	ld h,(hl)			;cc8d
	ld l,000h		;cc8e
	ret			;cc90

; ----------------------------------------------------------------------
; DATOS sin_uso_4: Cuatro ceros
;   0xcc91..0xcc95  (4 bytes)
DATA_sin_uso_4:
	defb 000h,000h,000h,000h	; cc91

; ======================================================================
; CODIGO 0xcc95..0xcc9b  (6 bytes)
; ======================================================================


corre_letra_2:		; Dos puntos a la derecha
	ld l,(hl)			;cc95
	ld h,000h		;cc96
	add hl,hl			;cc98
	add hl,hl			;cc99
	ret			;cc9a

; ----------------------------------------------------------------------
; DATOS sin_uso_5: Dos ceros
;   0xcc9b..0xcc9d  (2 bytes)
DATA_sin_uso_5:
	defb 000h,000h	; cc9b

; ======================================================================
; CODIGO 0xcc9d..0xccad  (16 bytes)
; ======================================================================


corre_letra_4:		; Cuatro puntos
	ld l,(hl)			;cc9d
	ld h,000h		;cc9e
	add hl,hl			;cca0
	add hl,hl			;cca1
	add hl,hl			;cca2
	add hl,hl			;cca3
	ret			;cca4
corre_letra_6:		; Y seis
	ld l,(hl)			;cca5
	ld h,000h		;cca6
	srl l		;cca8
	srl l		;ccaa
	ret			;ccac

; ----------------------------------------------------------------------
; DATOS mascaras_de_letra: Lo que se borra en cada caso
;   0xccad..0xccb5  (8 bytes)
DATA_mascaras_de_letra:
	defb 0ffh,003h	; ccad
	defb 00fh,0fch	; ccaf
	defb 03fh,0f0h	; ccb1
	defb 0c0h,0ffh	; ccb3

; ======================================================================
; CODIGO 0xccb5..0xcdb2  (253 bytes)
; ======================================================================


cursor_visible:		; Enseniar el cursor
	push hl			;ccb5
	bit 3,(ix-00ah)		;ccb6   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	jr nz,cursor_oculto_1		;ccba
	set 3,(ix-00ah)		;ccbc   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	call pon_cursor		;ccc0   ; pinta un "_" en el sitio de la letra
	jr cursor_oculto_1		;ccc3
cursor_oculto:		; Esconder el cursor
	push hl			;ccc5
	call quita_el_cursor		;ccc6   ; quita el cursor, si estaba
	res 3,(ix-00ah)		;ccc9   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
cursor_oculto_1:
	pop hl			;cccd
	ret			;ccce
sube_la_ventana:		; Corre el texto una linea hacia arriba, leyendo y escribiendo en la VRAM
	call ancho_en_bytes		;cccf   ; cuantas casillas ocupa la ventana a lo ancho
	ld a,(0d158h)		;ccd2   ; las filas de la ventana
	ld c,(ix-00eh)		;ccd5   ; la primera fila
	or a			;ccd8
	jr z,sube_la_ventana_6		;ccd9
	ld b,a			;ccdb   ; fila a fila
	ld a,(0d156h)		;ccdc   ; las casillas de ancho
	sla a		;ccdf   ; por ocho
	sla a		;cce1
	sla a		;cce3
	set 7,(ix-003h)		;cce5   ; bit 0, hay RAMSAVE; 1, ya hay cifras; 2, texto comprimido; 4, con articulo; 5, en minusculas
sube_la_ventana_1:
	push bc			;cce9
	push af			;ccea   ; por ocho
	ld a,c			;cceb
	inc a			;ccec   ; la de abajo
	call sitio_de_la_fila		;cced   ; la direccion donde empieza la fila en la ventana
	call para_leer		;ccf0   ; prepara la VRAM para leer de HL
	pop af			;ccf3
	push af			;ccf4
	ld b,a			;ccf5
	ld de,0d570h		;ccf6   ; sitio de paso
sube_la_ventana_2:
	in a,(098h)		;ccf9   ; los puntos de la fila de abajo
	nop			;ccfb
	nop			;ccfc
	nop			;ccfd
	ld (de),a			;ccfe
	inc de			;ccff
	djnz sube_la_ventana_2		;cd00
	set 5,h		;cd02
	call para_leer		;cd04   ; prepara la VRAM para leer de HL
	pop af			;cd07
	push af			;cd08
	ld b,a			;cd09
sube_la_ventana_3:
	in a,(098h)		;cd0a   ; y sus colores
	ld (de),a			;cd0c
	inc de			;cd0d
	djnz sube_la_ventana_3		;cd0e
	ld a,c			;cd10
	call sitio_de_la_fila		;cd11   ; la direccion donde empieza la fila en la ventana
	call para_escribir		;cd14   ; prepara la VRAM para escribir en HL
	pop af			;cd17
	push af			;cd18
	ld b,a			;cd19
	ld de,0d570h		;cd1a   ; sitio de paso
sube_la_ventana_4:
	ld a,(de)			;cd1d   ; y las escribe en la de arriba
	out (098h),a		;cd1e   ; a la VRAM
	nop			;cd20
	nop			;cd21
	nop			;cd22
	inc de			;cd23
	djnz sube_la_ventana_4		;cd24
	set 5,h		;cd26
	call para_escribir		;cd28   ; prepara la VRAM para escribir en HL
	pop af			;cd2b
	push af			;cd2c
	ld b,a			;cd2d
sube_la_ventana_5:
	ld a,(de)			;cd2e
	out (098h),a		;cd2f   ; a la VRAM
	nop			;cd31
	nop			;cd32
	nop			;cd33
	inc de			;cd34
	djnz sube_la_ventana_5		;cd35
	pop af			;cd37
	pop bc			;cd38
	inc c			;cd39
	djnz sube_la_ventana_1		;cd3a
sube_la_ventana_6:
	ld b,001h		;cd3c
	jr borra_la_ventana_1		;cd3e
borra_la_ventana:		; Borra la ventana entera
	ld b,(ix-00fh)		;cd40   ; las filas
	inc b			;cd43
	ld c,(ix-00eh)		;cd44   ; la primera fila
borra_la_ventana_1:
	call ancho_en_bytes		;cd47   ; cuantas casillas ocupa la ventana a lo ancho
borra_filas:		; Borra B filas desde la C
	ld (0d156h),a		;cd4a   ; guarda las casillas de ancho
	sla a		;cd4d
	sla a		;cd4f
	sla a		;cd51
	set 7,(ix-003h)		;cd53   ; escribiendo en la VRAM
borra_filas_1:
	push bc			;cd57
	push af			;cd58
	ld a,c			;cd59
	call sitio_de_la_fila		;cd5a   ; la direccion donde empieza la fila en la ventana
	call para_escribir		;cd5d   ; prepara la VRAM para escribir en HL
	pop af			;cd60
	push af			;cd61
	ld b,a			;cd62
	xor a			;cd63   ; a cero
borra_filas_2:
	out (098h),a		;cd64   ; a cero
	nop			;cd66   ; una espera para el VDP
	nop			;cd67
	nop			;cd68
	djnz borra_filas_2		;cd69
	set 5,h		;cd6b   ; los colores
	call para_escribir		;cd6d   ; prepara la VRAM para escribir en HL
	pop af			;cd70
	push af			;cd71   ; los colores
	ld b,a			;cd72
	ld a,(0d050h)		;cd73   ; el color y su mascara
borra_filas_3:
	out (098h),a		;cd76   ; y su color
	nop			;cd78   ; otra
	nop			;cd79
	nop			;cd7a
	djnz borra_filas_3		;cd7b
	pop af			;cd7d
	pop bc			;cd7e
	inc c			;cd7f
	djnz borra_filas_1		;cd80
	res 7,(ix-003h)		;cd82   ; bit 0, hay RAMSAVE; 1, ya hay cifras; 2, texto comprimido; 4, con articulo; 5, en minusculas
	ret			;cd86
ancho_en_bytes:		; Cuantas casillas ocupa la ventana a lo ancho
	push bc			;cd87
	push hl			;cd88
	ld a,(0d157h)		;cd89   ; las columnas de la ventana
	ld b,a			;cd8c
	srl a		;cd8d
	srl a		;cd8f
	ld c,a			;cd91
	add a,a			;cd92
	add a,c			;cd93
	ld c,a			;cd94   ; por tres
	ld a,(0d15ah)		;cd95   ; la primera columna
	and 003h		;cd98
	sla a		;cd9a
	sla a		;cd9c
	ld e,a			;cd9e
	ld a,b			;cd9f
	and 003h		;cda0
	add a,e			;cda2
	ld e,a			;cda3
	ld d,000h		;cda4
	ld hl,0cdb2h		;cda6
	add hl,de			;cda9
	ld a,(hl)			;cdaa   ; las que tocan por los lados
	add a,c			;cdab
	ld (0d156h),a		;cdac   ; guarda las casillas de ancho
	pop hl			;cdaf
	pop bc			;cdb0
	ret			;cdb1

; ----------------------------------------------------------------------
; DATOS casillas: Las casillas de mas segun donde empiece y acabe la ventana
;   0xcdb2..0xcdc2  (16 bytes)
DATA_casillas:
	defb 000h,001h,002h,003h	; cdb2
	defb 001h,002h,003h,003h	; cdb6
	defb 001h,002h,002h,003h	; cdba
	defb 001h,001h,002h,003h	; cdbe

; ======================================================================
; CODIGO 0xcdc2..0xcdf0  (46 bytes)
; ======================================================================


sitio_de_la_fila:		; La direccion donde empieza la fila en la ventana
	call fila_a_direccion		;cdc2   ; la fila A, como direccion de la VRAM
	push hl			;cdc5
	ld a,(0d15ah)		;cdc6   ; la primera columna
	call letra_a_punto		;cdc9   ; la columna A, en casillas
	and 003h		;cdcc
	jr z,sitio_de_la_fila_1		;cdce
	dec a			;cdd0
	ld e,a			;cdd1
	add hl,de			;cdd2
sitio_de_la_fila_1:
	sla l		;cdd3   ; por ocho
	rl h		;cdd5
	sla l		;cdd7
	rl h		;cdd9
	sla l		;cddb
	rl h		;cddd
	pop de			;cddf
	add hl,de			;cde0
	ret			;cde1
letra_a_punto:		; La columna A, en casillas: tres por cada cuatro letras
	ld e,a			;cde2
	srl e		;cde3
	srl e		;cde5
	ld d,000h		;cde7
	ld hl,00000h		;cde9
	add hl,de			;cdec
	add hl,de			;cded
	add hl,de			;cdee
	ret			;cdef

; ----------------------------------------------------------------------
; DATOS un_ret: Un ret suelto, al que nadie salta
;   0xcdf0..0xcdf1  (1 bytes)
DATA_un_ret:
	defb 0c9h	; cdf0

; ======================================================================
; CODIGO 0xcdf1..0xcf60  (367 bytes)
; ======================================================================


fila_a_direccion:		; La fila A, como direccion de la VRAM
	ld h,a			;cdf1
	ld l,000h		;cdf2
	ret			;cdf4
para_escribir:		; Prepara la VRAM para escribir en HL
	ld a,l			;cdf5
	di			;cdf6   ; que no se cuele la interrupcion entre los dos bytes
	out (099h),a		;cdf7   ; el puerto de mandos
	ld a,h			;cdf9
	and 03fh		;cdfa
	or 040h		;cdfc
	out (099h),a		;cdfe   ; la direccion de la VRAM
	ei			;ce00
	ex (sp),hl			;ce01   ; una espera para el VDP
	ex (sp),hl			;ce02
	ret			;ce03
para_leer:		; Prepara la VRAM para leer de HL
	ld a,l			;ce04
	di			;ce05   ; lo mismo
	out (099h),a		;ce06   ; la direccion de la VRAM
	ld a,h			;ce08
	and 03fh		;ce09
	out (099h),a		;ce0b   ; la direccion de la VRAM
	ei			;ce0d
	ex (sp),hl			;ce0e
	ex (sp),hl			;ce0f
	ret			;ce10
pon_borde:		; El borde, de color A
	ld (0f3ebh),a		;ce11
	call con_la_bios		;ce14   ; las ranuras del BASIC
	call 00062h		;ce17   ; BIOS CHGCLR - Changes the screen colors | CHGCLR
	jp con_toda_la_ram		;ce1a   ; toda la RAM

; ----------------------------------------------------------------------
; ===== LA CINTA =====
; ----------------------------------------------------------------------
graba:		; Graba la partida en la cinta
	push iy		;ce1d
	call con_la_bios		;ce1f   ; las ranuras del BASIC
	di			;ce22
	pop de			;ce23
	ld bc,0000fh		;ce24   ; quince bytes
	xor a			;ce27   ; la cabecera, quince bytes
	call graba_bloque		;ce28   ; graba un bloque de BC bytes desde DE
	ld c,(iy+003h)		;ce2b   ; lo que ocupa
	ld b,(iy+004h)		;ce2e   ; y byte alto
	ld e,(iy+005h)		;ce31   ; donde va
	ld d,(iy+006h)		;ce34   ; y byte alto
	ld a,0ffh		;ce37   ; los datos
	call graba_bloque		;ce39   ; graba un bloque de BC bytes desde DE
	jp con_toda_la_ram		;ce3c   ; toda la RAM
graba_bloque:		; Graba un bloque de BC bytes desde DE
	push bc			;ce3f
	push de			;ce40
	push af			;ce41
	call 000eah		;ce42   ; BIOS TAPOON - Turns on the cassette motor and writes the header | TAPOON
	pop af			;ce45   ; una cabecera larga y otra corta
	call 000edh		;ce46   ; BIOS TAPOUT - Writes data on the tape | TAPOUT
	ld hl,00000h		;ce49
	pop de			;ce4c
	pop bc			;ce4d
graba_bloque_1:
	push bc			;ce4e
	push de			;ce4f
	ld a,(de)			;ce50   ; un byte
	ld e,a			;ce51
	ld d,000h		;ce52
	add hl,de			;ce54   ; suma lo grabado
	push hl			;ce55   ; a la cinta
	call 000edh		;ce56   ; BIOS TAPOUT - Writes data on the tape | a la cinta
	call 000b7h		;ce59   ; BIOS BREAKX - Tests status of CTRL-STOP | BREAKX
	jr c,cinta_cortada_1		;ce5c   ; CTRL+STOP
	pop hl			;ce5e
	pop de			;ce5f
	pop bc			;ce60
	inc de			;ce61
	dec bc			;ce62
	ld a,b			;ce63
	or c			;ce64
	jr nz,graba_bloque_1		;ce65   ; quedan?
	ld a,l			;ce67
	call 000edh		;ce68   ; BIOS TAPOUT - Writes data on the tape | y la suma
	call 000f0h		;ce6b   ; BIOS TAPOOF - Stops writing on the tape | TAPOOF
	ret			;ce6e
cinta_cortada:		; Se ha pulsado CTRL+STOP
	call 000e7h		;ce6f   ; BIOS TAPIOF - Stops reading from the tape
	jr cinta_cortada_2		;ce72
cinta_cortada_1:
	call 000f0h		;ce74   ; BIOS TAPOOF - Stops writing on the tape
cinta_cortada_2:
	call con_toda_la_ram		;ce77   ; toda la RAM
	ld a,065h		;ce7a
	jp sale_con_error		;ce7c
carga:		; Carga la partida de la cinta
	call con_la_bios		;ce7f   ; las ranuras del BASIC
	di			;ce82
carga_1:
	ld de,0d770h		;ce83   ; la cabecera que se lee de la cinta
	ld bc,0000fh		;ce86
	xor a			;ce89
	call lee_bloque		;ce8a   ; busca una cabecera
	jr nz,carga_1		;ce8d
	set 6,(ix-004h)		;ce8f   ; bit 6, sin (mas...); 7, dibujo pedido
	ld hl,0cf60h		;ce93
	ld b,008h		;ce96   ; busca una cabecera
	call escribe_b_letras		;ce98   ; escribe B letras desde HL
	ld hl,0d777h		;ce9b   ; su nombre
	ld b,008h		;ce9e
	call escribe_b_letras		;cea0   ; escribe B letras desde HL
	call salto_de_linea		;cea3   ; escribe un salto de linea
	res 6,(ix-004h)		;cea6   ; bit 6, sin (mas...); 7, dibujo pedido
	push iy		;ceaa
	pop hl			;ceac
	ld de,00007h		;cead
	add hl,de			;ceb0   ; detras de la ficha, el nombre
	ld de,0d777h		;ceb1   ; su nombre
	ld b,008h		;ceb4
carga_2:
	ld a,(de)			;ceb6
	cp (hl)			;ceb7   ; es la que se pide?
	inc hl			;ceb8
	inc de			;ceb9
	jr nz,carga_1		;ceba   ; es otro
	djnz carga_2		;cebc   ; es otro
	set 6,(ix-004h)		;cebe   ; bit 6, sin (mas...); 7, dibujo pedido
	ld hl,0cf68h		;cec2
	ld b,00ch		;cec5
	call escribe_b_letras		;cec7   ; escribe B letras desde HL
	res 6,(ix-004h)		;ceca   ; bit 6, sin (mas...); 7, dibujo pedido
	ld a,(iy+003h)		;cece   ; lo que pide la ficha, o lo que diga la cinta
	ld b,(iy+004h)		;ced1   ; y byte alto
	ld c,a			;ced4
	or b			;ced5
	jr nz,carga_3		;ced6
	ld bc,(0d773h)		;ced8   ; lo que ocupa el fichero
	jr carga_4		;cedc
carga_3:
	ld hl,(0d773h)		;cede   ; lo que ocupa el fichero
	or a			;cee1
	sbc hl,bc		;cee2
	jr nc,carga_4		;cee4
	ld c,l			;cee6
	ld b,h			;cee7
carga_4:
	ld a,(iy+005h)		;cee8   ; donde va
	ld d,(iy+006h)		;ceeb   ; y byte alto
	ld e,a			;ceee
	or d			;ceef
	jr nz,carga_5		;cef0
	ld de,(0d775h)		;cef2   ; donde va
carga_5:
	ld a,0ffh		;cef6
	call lee_bloque		;cef8   ; los datos
	jp nz,cinta_mal_1		;cefb
	jp con_toda_la_ram		;cefe   ; toda la RAM
lee_bloque:		; Lee un bloque de BC bytes en DE; NZ, no era ese
	push de			;cf01
	push bc			;cf02
	push af			;cf03
	call 000e1h		;cf04   ; BIOS TAPION - Reads the header block after turning the cassette motor on | TAPION
	jp c,cinta_cortada		;cf07
	call 000e4h		;cf0a   ; BIOS TAPIN - Reads data from the tape | TAPIN
	jp c,cinta_mal		;cf0d
	ld l,a			;cf10
	pop af			;cf11
	cp l			;cf12   ; la clase de bloque: cabecera o datos
	ld hl,00000h		;cf13
	pop bc			;cf16
	pop de			;cf17
	jr z,lee_bloque_1		;cf18
	call 000e7h		;cf1a   ; BIOS TAPIOF - Stops reading from the tape
	ld a,0ffh		;cf1d
	or a			;cf1f
	ret			;cf20
lee_bloque_1:
	push bc			;cf21
	push de			;cf22
	push hl			;cf23
	call 000e4h		;cf24   ; BIOS TAPIN - Reads data from the tape | un byte de la cinta
	jp c,cinta_mal		;cf27
	pop hl			;cf2a
	pop de			;cf2b   ; a su sitio
	ld (de),a			;cf2c
	ld c,a			;cf2d
	ld b,000h		;cf2e
	add hl,bc			;cf30
	call 000b7h		;cf31   ; BIOS BREAKX - Tests status of CTRL-STOP | CTRL+STOP?
	jp c,cinta_cortada		;cf34
	pop bc			;cf37
	inc de			;cf38
	dec bc			;cf39
	ld a,b			;cf3a
	or c			;cf3b
	jr nz,lee_bloque_1		;cf3c
	push hl			;cf3e
	call 000e4h		;cf3f   ; BIOS TAPIN - Reads data from the tape | la suma
	jp c,cinta_mal		;cf42
	call 000e7h		;cf45   ; BIOS TAPIOF - Stops reading from the tape | TAPIOF
	pop hl			;cf48
	cp l			;cf49   ; no cuadra
	jr nz,cinta_mal_1		;cf4a
	ret			;cf4c
cinta_mal:		; Error de cinta
	call 000e7h		;cf4d   ; BIOS TAPIOF - Stops reading from the tape
cinta_mal_1:
	call con_toda_la_ram		;cf50   ; toda la RAM
	ld a,066h		;cf53
	jp sale_con_error		;cf55
escribe_b_letras:		; Escribe B letras desde HL
	ld a,(hl)			;cf58
	call escribe_letra		;cf59   ; la letra A
	inc hl			;cf5c
	djnz escribe_b_letras		;cf5d
	ret			;cf5f

; ----------------------------------------------------------------------
; DATOS texto_de_carga: "Nombre: Cargando..."
;   0xcf60..0xcf74  (20 bytes)
DATA_texto_de_carga:
	defb 04eh,06fh,06dh,062h,072h,065h,03ah,020h	; cf60  Nombre: 
	defb 043h,061h,072h,067h,061h,06eh,064h,06fh,02eh,02eh,02eh,00dh	; cf68  Cargando....

; ======================================================================
; CODIGO 0xcf74..0xd03b  (199 bytes)
; ======================================================================


a_la_impresora:		; Una letra que no sea de las de control
	ld e,a			;cf74
	ld a,(bc)			;cf75
	cp 00eh		;cf76   ; las de control, no
	ret nc			;cf78
a_la_impresora_1:
	push af			;cf79
	call con_la_bios		;cf7a   ; las ranuras del BASIC
	pop af			;cf7d
	call 00093h		;cf7e   ; BIOS WRTPSG - Writes data to PSG-register | BIOS OUTDLP
	jp con_toda_la_ram		;cf81   ; toda la RAM
con_la_bios:		; Las ranuras del BASIC
	di			;cf84
	ld a,(0b008h)		;cf85   ; las ranuras con la BIOS
	out (0a8h),a		;cf88
	ld (0d053h),a		;cf8a   ; guarda las ranuras de ahora
	ei			;cf8d   ; con interrupciones
	ret			;cf8e
con_toda_la_ram:		; Toda la RAM
	di			;cf8f   ; sin interrupciones
	ld a,(0b009h)		;cf90   ; las ranuras con toda la RAM
	out (0a8h),a		;cf93
	ld (0d053h),a		;cf95   ; guarda las ranuras de ahora
	ei			;cf98
	ret			;cf99
interrupcion:		; La que se pone en el modo 2: llama a la de fuera y luego a la BIOS
	di			;cf9a
	push af			;cf9b
	push hl			;cf9c
	push ix		;cf9d
	ld a,(0d053h)		;cf9f   ; las ranuras que hubiera
	push af			;cfa2
	ld a,(0b009h)		;cfa3   ; toda la RAM
	out (0a8h),a		;cfa6
	ld (0d053h),a		;cfa8   ; guarda las ranuras de ahora
	ld hl,(0b011h)		;cfab   ; su dato
	ld ix,0d167h		;cfae   ; las marcas
	call rutina_de_la_interrupcion		;cfb2   ; la rutina de fuera
	ld a,(0b008h)		;cfb5   ; y ahora la BIOS
	out (0a8h),a		;cfb8
	ld (0d053h),a		;cfba   ; guarda las ranuras de ahora
	nop			;cfbd   ; aqui dos nop y un rst 0x38: la interrupcion de la BIOS
	nop			;cfbe
	rst 38h			;cfbf
interrupcion_1:
	di			;cfc0   ; y vuelve a dejarlo como estaba
	pop af			;cfc1
	out (0a8h),a		;cfc2
	ld (0d053h),a		;cfc4   ; guarda las ranuras de ahora
	pop ix		;cfc7
	pop hl			;cfc9
	pop af			;cfca
	ei			;cfcb
	ret			;cfcc
espera_un_cuadro:
	halt			;cfcd
	ret			;cfce
arranca:		; Se ejecuta una vez; despues, en este sitio se guarda la linea que escribe el jugador
	di			;cfcf
	ld a,(0b009h)		;cfd0   ; toda la RAM
	out (0a8h),a		;cfd3
	ld (0d053h),a		;cfd5   ; guarda las ranuras de ahora
	ld b,000h		;cfd8
	ld hl,0d900h		;cfda   ; la tabla de interrupciones, 257 veces 0xD8
	ld a,0d8h		;cfdd
arranca_1:
	ld (hl),a			;cfdf
	inc hl			;cfe0
	djnz arranca_1		;cfe1
	ld (hl),a			;cfe3
	ld a,0d9h		;cfe4
	ld i,a		;cfe6   ; en 0xD900
	ld a,0c3h		;cfe8   ; y en 0xD8D8, un salto a la nuestra
	ld (0d8d8h),a		;cfea
	ld hl,interrupcion		;cfed
	ld (0d8d9h),hl		;cff0
	ld hl,00122h		;cff3   ; las tres rutinas que puede traer la base de datos
	ld de,0b00ah		;cff6
	ld a,003h		;cff9   ; externa, sonido e interrupcion
arranca_2:
	ex af,af'			;cffb
	ld c,(hl)			;cffc
	inc hl			;cffd
	ld b,(hl)			;cffe
	inc hl			;cfff
	ld a,b			;d000
	or c			;d001   ; no la trae
	jr z,arranca_3		;d002
	ex de,hl			;d004
	ld a,0c3h		;d005   ; un jp a ella
	ld (hl),a			;d007
	inc hl			;d008
	ld (hl),c			;d009
	inc hl			;d00a
	ld (hl),b			;d00b
	inc hl			;d00c
	ex de,hl			;d00d
	jr arranca_4		;d00e
arranca_3:
	inc de			;d010
	inc de			;d011
	inc de			;d012
arranca_4:
	ex af,af'			;d013
	dec a			;d014
	jr nz,arranca_2		;d015
	ld a,(00102h)		;d017   ; la palabra vacia
	ld (0d161h),a		;d01a   ; guarda la palabra vacia
	ld (0d06ah),sp		;d01d   ; la pila, para los errores
	ld ix,0d167h		;d021   ; las marcas
	im 2		;d025   ; interrupciones en modo 2
	ei			;d027
	res 2,(ix-003h)		;d028   ; bit 0, hay RAMSAVE; 1, ya hay cifras; 2, texto comprimido; 4, con articulo; 5, en minusculas
	ld hl,(00108h)		;d02c   ; los trozos de texto que se repiten
	ld a,l			;d02f
	or h			;d030
	jp z,otra_partida		;d031
	set 2,(ix-003h)		;d034   ; los textos van comprimidos
	jp otra_partida		;d038   ; vuelve al principio

; ----------------------------------------------------------------------
; DATOS resto_de_linea: Lo que queda del sitio de la linea que escribe el
;   jugador
;   0xd03b..0xd048  (13 bytes)
DATA_resto_de_linea:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; d03b  .............

; ----------------------------------------------------------------------
; DATOS var_linea: La linea y los dibujos: donde esta el cursor, cuantas
;   letras, colores, y 16 bytes para pintar letras
;   0xd048..0xd072  (42 bytes)
DATA_var_linea:
	defb 0cfh,0cfh,000h,000h,000h,000h,000h,000h,0f1h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh	; d048  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; d058  ................
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d068  ..........

; ----------------------------------------------------------------------
; DATOS palabra_pendiente: La palabra que se esta juntando, hasta 40 letras
;   0xd072..0xd09a  (40 bytes)
DATA_palabra_pendiente:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; d072  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; d082  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; d092  ........

; ----------------------------------------------------------------------
; DATOS var_frase: Por donde va la frase, los procesos abiertos y el DOALL
;   0xd09a..0xd0ab  (17 bytes)
DATA_var_frase:
	defb 072h,0d0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d09a  r...............
	defb 000h	; d0aa

; ----------------------------------------------------------------------
; DATOS ventanas_guardadas: Diez fichas de 16 bytes, una por ventana
;   0xd0ab..0xd14b  (160 bytes)
DATA_ventanas_guardadas:
	defb 000h,000h,000h,000h,0f1h,000h,000h,017h,020h,02ah,017h,000h,000h,000h,000h,040h	; d0ab  ........ *.....@
	defb 000h,000h,000h,000h,0f1h,000h,000h,017h,020h,02ah,017h,000h,000h,000h,000h,040h	; d0bb  ........ *.....@
	defb 000h,000h,000h,000h,0f1h,000h,000h,017h,020h,02ah,017h,000h,000h,000h,000h,040h	; d0cb  ........ *.....@
	defb 000h,000h,000h,000h,0f1h,000h,000h,017h,020h,02ah,017h,000h,000h,000h,000h,040h	; d0db  ........ *.....@
	defb 000h,000h,000h,000h,0f1h,000h,000h,017h,020h,02ah,017h,000h,000h,000h,000h,040h	; d0eb  ........ *.....@
	defb 000h,000h,000h,000h,0f1h,000h,000h,017h,020h,02ah,017h,000h,000h,000h,000h,040h	; d0fb  ........ *.....@
	defb 000h,000h,000h,000h,0f1h,000h,000h,017h,020h,02ah,017h,000h,000h,000h,000h,040h	; d10b  ........ *.....@
	defb 000h,000h,000h,000h,0f1h,000h,000h,017h,020h,02ah,017h,000h,000h,000h,000h,040h	; d11b  ........ *.....@
	defb 000h,000h,000h,000h,0f1h,000h,000h,017h,020h,02ah,017h,000h,000h,000h,000h,040h	; d12b  ........ *.....@
	defb 000h,000h,000h,000h,0f9h,000h,000h,003h,00dh,010h,003h,000h,000h,000h,000h,040h	; d13b  ...............@

; ----------------------------------------------------------------------
; DATOS var_azar: El numero al azar y la ventana de ahora
;   0xd14b..0xd14e  (3 bytes)
DATA_var_azar:
	defb 000h,000h,000h	; d14b

; ----------------------------------------------------------------------
; DATOS var_ventana: La ventana de ahora, y por debajo de las marcas, el
;   estado del interprete
;   0xd14e..0xd167  (25 bytes)
DATA_var_ventana:
	defb 0ffh,0ffh,000h,000h,0f1h,000h,000h,017h,020h,02ah,017h,000h,000h,000h,000h,040h	; d14e  ........ *.....@
	defb 000h,000h,078h,000h,000h,000h,000h,000h,000h	; d15e  ..x......
