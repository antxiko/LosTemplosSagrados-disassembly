; ==========================================================================
; LOS TEMPLOS SAGRADOS - MSX (Dinamic) - la base de datos de la primera parte
; ==========================================================================

	org 00100h


; ===== LA CABECERA =====
DATA_cabecera:
; version 2 de DAAD
	defb 002h	; 0100
; el ordenador (4, MSX) y el idioma (1, espaniol)
	defb 041h	; 0101
; la palabra vacia, _
	defb 05fh	; 0102
; cuantos hay: objetos 49, localidades 39, mensajes 175, mensajes del sistema 216 y procesos 30
	defb 031h,027h,0afh,0d8h,01eh	; 0103
; donde esta: letras
	defw 00b6bh	; 0108
; donde esta: procesos
	defw 05cf9h	; 010a
; donde esta: textos de objetos
	defw 0366dh	; 010c
; donde esta: textos de localidades
	defw 03c19h	; 010e
; donde esta: textos de mensajes
	defw 031e2h	; 0110
; donde esta: textos de sistema
	defw 01b0fh	; 0112
; donde esta: conexiones
	defw 03d16h	; 0114
; donde esta: vocabulario
	defw 0018bh	; 0116
; donde esta: donde
	defw 03e59h	; 0118
; donde esta: nombres
	defw 03d64h	; 011a
; donde esta: pesos
	defw 03dc6h	; 011c
; donde esta: extra
	defw 03df7h	; 011e
; donde esta: el final
	defw 05d35h	; 0120
DATA_rutinas_de_fuera:
; la rutina de la orden EXTERN: 0x017F, aqui mismo
	defw 0017fh	; 0122
; la de la orden SFX: no la trae
	defw 00000h	; 0124
; la de las interrupciones: no la trae
	defw 00000h	; 0126
; y sitio para diez direcciones mas, sin usar
	defw 00000h,00000h,00000h,00000h,00000h,00000h,00000h,00000h	; 0128
	defw 00000h,00000h	; 0138
DATA_tablero:
; Lo que copia la rutina de fuera a las marcas, desde la 109: los 67 bytes con que arranca el tablero de la prueba
	defb 021h,01ah,01dh,01bh,01eh,01fh,019h,020h	; 013c
	defb 082h,045h,0cch,054h,054h,028h,015h,022h	; 0144
	defb 051h,051h,040h,08bh,08fh,092h,098h,09bh	; 014c
	defb 09eh,0a2h,0a5h,0a9h,0ach,0afh,000h,001h	; 0154
	defb 081h,080h,000h,080h,081h,004h,003h,082h	; 015c
	defb 084h,002h,083h,082h,083h,002h,084h,083h	; 0164
	defb 003h,086h,005h,006h,085h,005h,085h,086h	; 016c
	defb 087h,088h,007h,008h,088h,007h,087h,088h	; 0174
	defb 009h,008h,00ah	; 017c

; ===== LA RUTINA QUE LLAMA EXTERN: con EXTERN 109, HL trae la marca 109 =====
DATA_rutina_externa:
; push bc; ex de,hl; ld bc,67; ld hl,DATA_tablero; ldir; pop bc; ret
	defb 0c5h,0ebh,001h,043h,000h,021h,03ch,001h,0edh,0b0h,0c1h,0c9h	; 017f

; ===== EL VOCABULARIO: cinco letras (al reves de bits), numero y clase =====
DATA_vocabulario:
; áRBOL: nombre 189
	defb 0eah,0adh,0bdh,0b0h,0b3h,0bdh,002h	; 018b
; íDOLO: nombre 184
	defb 0e8h,0bbh,0b0h,0b3h,0b0h,0b8h,002h	; 0192
; AB: verbo 10
	defb 0beh,0bdh,0dfh,0dfh,0dfh,00ah,000h	; 0199
; ABAJO: verbo 10
	defb 0beh,0bdh,0beh,0b5h,0b0h,00ah,000h	; 01a0
; ABRE: verbo 90
	defb 0beh,0bdh,0adh,0bah,0dfh,05ah,000h	; 01a7
; ABREL: verbo 90
	defb 0beh,0bdh,0adh,0bah,0b3h,05ah,000h	; 01ae
; ABRIR: verbo 90
	defb 0beh,0bdh,0adh,0b6h,0adh,05ah,000h	; 01b5
; ABRO: verbo 90
	defb 0beh,0bdh,0adh,0b0h,0dfh,05ah,000h	; 01bc
; ACABA: verbo 79
	defb 0beh,0bch,0beh,0bdh,0beh,04fh,000h	; 01c3
; ACABO: verbo 79
	defb 0beh,0bch,0beh,0bdh,0b0h,04fh,000h	; 01ca
; ACANT: nombre 196
	defb 0beh,0bch,0beh,0b1h,0abh,0c4h,002h	; 01d1
; ADJJ: adjetivo 113
	defb 0beh,0bbh,0b5h,0b5h,0dfh,071h,003h	; 01d8
; ADJM: adjetivo 112
	defb 0beh,0bbh,0b5h,0b2h,0dfh,070h,003h	; 01df
; AGARR: verbo 75
	defb 0beh,0b8h,0beh,0adh,0adh,04bh,000h	; 01e6
; AGUA: nombre 181
	defb 0beh,0b8h,0aah,0beh,0dfh,0b5h,002h	; 01ed
; AGUJE: nombre 81
	defb 0beh,0b8h,0aah,0b5h,0bah,051h,002h	; 01f4
; AKBAL: adjetivo 103
	defb 0beh,0b4h,0bdh,0beh,0b3h,067h,003h	; 01fb
; ALTAR: nombre 186
	defb 0beh,0b3h,0abh,0beh,0adh,0bah,002h	; 0202
; AMARR: verbo 66
	defb 0beh,0b2h,0beh,0adh,0adh,042h,000h	; 0209
; APRET: verbo 57
	defb 0beh,0afh,0adh,0bah,0abh,039h,000h	; 0210
; APRIE: verbo 57
	defb 0beh,0afh,0adh,0b6h,0bah,039h,000h	; 0217
; AR: verbo 9
	defb 0beh,0adh,0dfh,0dfh,0dfh,009h,000h	; 021e
; ARBOL: nombre 189
	defb 0beh,0adh,0bdh,0b0h,0b3h,0bdh,002h	; 0225
; ARMA: verbo 87
	defb 0beh,0adh,0b2h,0beh,0dfh,057h,000h	; 022c
; ARMAL: verbo 87
	defb 0beh,0adh,0b2h,0beh,0b3h,057h,000h	; 0233
; ARMAR: verbo 87
	defb 0beh,0adh,0b2h,0beh,0adh,057h,000h	; 023a
; ARMO: verbo 87
	defb 0beh,0adh,0b2h,0b0h,0dfh,057h,000h	; 0241
; ARRAN: verbo 81
	defb 0beh,0adh,0adh,0beh,0b1h,051h,000h	; 0248
; ARRAS: verbo 57
	defb 0beh,0adh,0adh,0beh,0ach,039h,000h	; 024f
; ARRIB: verbo 9
	defb 0beh,0adh,0adh,0b6h,0bdh,009h,000h	; 0256
; ARROJ: verbo 44
	defb 0beh,0adh,0adh,0b0h,0b5h,02ch,000h	; 025d
; ASIEN: nombre 177
	defb 0beh,0ach,0b6h,0bah,0b1h,0b1h,002h	; 0264
; ATA: verbo 66
	defb 0beh,0abh,0beh,0dfh,0dfh,042h,000h	; 026b
; ATACA: verbo 97
	defb 0beh,0abh,0beh,0bch,0beh,061h,000h	; 0272
; ATACO: verbo 97
	defb 0beh,0abh,0beh,0bch,0b0h,061h,000h	; 0279
; ATALA: verbo 66
	defb 0beh,0abh,0beh,0b3h,0beh,042h,000h	; 0280
; ATALE: verbo 66
	defb 0beh,0abh,0beh,0b3h,0bah,042h,000h	; 0287
; ATALO: verbo 66
	defb 0beh,0abh,0beh,0b3h,0b0h,042h,000h	; 028e
; ATAR: verbo 66
	defb 0beh,0abh,0beh,0adh,0dfh,042h,000h	; 0295
; ATARL: verbo 66
	defb 0beh,0abh,0beh,0adh,0b3h,042h,000h	; 029c
; ATO: verbo 66
	defb 0beh,0abh,0b0h,0dfh,0dfh,042h,000h	; 02a3
; BAJA: verbo 10
	defb 0bdh,0beh,0b5h,0beh,0dfh,00ah,000h	; 02aa
; BAJAR: verbo 10
	defb 0bdh,0beh,0b5h,0beh,0adh,00ah,000h	; 02b1
; BAJO: verbo 10
	defb 0bdh,0beh,0b5h,0b0h,0dfh,00ah,000h	; 02b8
; BALSA: nombre 77
	defb 0bdh,0beh,0b3h,0ach,0beh,04dh,002h	; 02bf
; BAMBú: nombre 188
	defb 0bdh,0beh,0b2h,0bdh,0e6h,0bch,002h	; 02c6
; BAMBU: nombre 188
	defb 0bdh,0beh,0b2h,0bdh,0aah,0bch,002h	; 02cd
; BANCO: nombre 177
	defb 0bdh,0beh,0b1h,0bch,0b0h,0b1h,002h	; 02d4
; BARCA: nombre 178
	defb 0bdh,0beh,0adh,0bch,0beh,0b2h,002h	; 02db
; BESA: verbo 49
	defb 0bdh,0bah,0ach,0beh,0dfh,031h,000h	; 02e2
; BESAR: verbo 49
	defb 0bdh,0bah,0ach,0beh,0adh,031h,000h	; 02e9
; BESO: verbo 49
	defb 0bdh,0bah,0ach,0b0h,0dfh,031h,000h	; 02f0
; BLOQU: nombre 185
	defb 0bdh,0b3h,0b0h,0aeh,0aah,0b9h,002h	; 02f7
; BOTúL: nombre 63
	defb 0bdh,0b0h,0abh,0e6h,0b3h,03fh,002h	; 02fe
; BOTE: nombre 178
	defb 0bdh,0b0h,0abh,0bah,0dfh,0b2h,002h	; 0305
; BOTUL: nombre 63
	defb 0bdh,0b0h,0abh,0aah,0b3h,03fh,002h	; 030c
; C: adjetivo 120
	defb 0bch,0dfh,0dfh,0dfh,0dfh,078h,003h	; 0313
; CAÑA: nombre 68
	defb 0bch,0beh,0e4h,0beh,0dfh,044h,002h	; 031a
; CAÑAS: nombre 188
	defb 0bch,0beh,0e4h,0beh,0ach,0bch,002h	; 0321
; CACTU: nombre 192
	defb 0bch,0beh,0bch,0abh,0aah,0c0h,002h	; 0328
; CAJóN: nombre 79
	defb 0bch,0beh,0b5h,0e7h,0b1h,04fh,002h	; 032f
; CAJON: nombre 79
	defb 0bch,0beh,0b5h,0b0h,0b1h,04fh,002h	; 0336
; CANA: nombre 68
	defb 0bch,0beh,0b1h,0beh,0dfh,044h,002h	; 033d
; CANAS: nombre 188
	defb 0bch,0beh,0b1h,0beh,0ach,0bch,002h	; 0344
; CARGA: verbo 86
	defb 0bch,0beh,0adh,0b8h,0beh,056h,000h	; 034b
; CARGO: verbo 86
	defb 0bch,0beh,0adh,0b8h,0b0h,056h,000h	; 0352
; CASCA: nombre 70
	defb 0bch,0beh,0ach,0bch,0beh,046h,002h	; 0359
; CAVA: verbo 41
	defb 0bch,0beh,0a9h,0beh,0dfh,029h,000h	; 0360
; CAVAR: verbo 41
	defb 0bch,0beh,0a9h,0beh,0adh,029h,000h	; 0367
; CAVO: verbo 41
	defb 0bch,0beh,0a9h,0b0h,0dfh,029h,000h	; 036e
; CENOT: nombre 197
	defb 0bch,0bah,0b1h,0b0h,0abh,0c5h,002h	; 0375
; CENTR: adjetivo 120
	defb 0bch,0bah,0b1h,0abh,0adh,078h,003h	; 037c
; CERBA: nombre 68
	defb 0bch,0bah,0adh,0bdh,0beh,044h,002h	; 0383
; CERRA: verbo 91
	defb 0bch,0bah,0adh,0adh,0beh,05bh,000h	; 038a
; CHARC: nombre 179
	defb 0bch,0b7h,0beh,0adh,0bch,0b3h,002h	; 0391
; CHICC: adjetivo 105
	defb 0bch,0b7h,0b6h,0bch,0bch,069h,003h	; 0398
; CHIMP: nombre 72
	defb 0bch,0b7h,0b6h,0b2h,0afh,048h,002h	; 039f
; CIERR: verbo 91
	defb 0bch,0b6h,0bah,0adh,0adh,05bh,000h	; 03a6
; CIMI: adjetivo 106
	defb 0bch,0b6h,0b2h,0b6h,0dfh,06ah,003h	; 03ad
; CIPAC: nombre 199
	defb 0bch,0b6h,0afh,0beh,0bch,0c7h,002h	; 03b4
; CLAVA: verbo 98
	defb 0bch,0b3h,0beh,0a9h,0beh,062h,000h	; 03bb
; CLAVO: verbo 98
	defb 0bch,0b3h,0beh,0a9h,0b0h,062h,000h	; 03c2
; COCOT: nombre 190
	defb 0bch,0b0h,0bch,0b0h,0abh,0beh,002h	; 03c9
; COGE: verbo 75
	defb 0bch,0b0h,0b8h,0bah,0dfh,04bh,000h	; 03d0
; COGEL: verbo 75
	defb 0bch,0b0h,0b8h,0bah,0b3h,04bh,000h	; 03d7
; COGER: verbo 75
	defb 0bch,0b0h,0b8h,0bah,0adh,04bh,000h	; 03de
; COGNA: nombre 72
	defb 0bch,0b0h,0b8h,0b1h,0beh,048h,002h	; 03e5
; COJO: verbo 75
	defb 0bch,0b0h,0b5h,0b0h,0dfh,04bh,000h	; 03ec
; COLLA: nombre 60
	defb 0bch,0b0h,0b3h,0b3h,0beh,03ch,002h	; 03f3
; COME: verbo 110
	defb 0bch,0b0h,0b2h,0bah,0dfh,06eh,000h	; 03fa
; COMEL: verbo 110
	defb 0bch,0b0h,0b2h,0bah,0b3h,06eh,000h	; 0401
; COMER: verbo 110
	defb 0bch,0b0h,0b2h,0bah,0adh,06eh,000h	; 0408
; COMET: verbo 110
	defb 0bch,0b0h,0b2h,0bah,0abh,06eh,000h	; 040f
; COMO: verbo 110
	defb 0bch,0b0h,0b2h,0b0h,0dfh,06eh,000h	; 0416
; CONST: verbo 87
	defb 0bch,0b0h,0b1h,0ach,0abh,057h,000h	; 041d
; CONTR: nombre 57
	defb 0bch,0b0h,0b1h,0abh,0adh,039h,002h	; 0424
; CORTA: verbo 74
	defb 0bch,0b0h,0adh,0abh,0beh,04ah,000h	; 042b
; CORTO: verbo 74
	defb 0bch,0b0h,0adh,0abh,0b0h,04ah,000h	; 0432
; COZUM: nombre 199
	defb 0bch,0b0h,0a5h,0aah,0b2h,0c7h,002h	; 0439
; CUENT: nombre 59
	defb 0bch,0aah,0bah,0b1h,0abh,03bh,002h	; 0440
; CUERD: nombre 51
	defb 0bch,0aah,0bah,0adh,0bbh,033h,002h	; 0447
; CURAR: nombre 63
	defb 0bch,0aah,0adh,0beh,0adh,03fh,002h	; 044e
; DáRSE: verbo 48
	defb 0bbh,0eah,0adh,0ach,0bah,030h,000h	; 0455
; DáSEL: verbo 48
	defb 0bbh,0eah,0ach,0bah,0b3h,030h,000h	; 045c
; D: adjetivo 119
	defb 0bbh,0dfh,0dfh,0dfh,0dfh,077h,003h	; 0463
; DA: verbo 48
	defb 0bbh,0beh,0dfh,0dfh,0dfh,030h,000h	; 046a
; DALE: verbo 48
	defb 0bbh,0beh,0b3h,0bah,0dfh,030h,000h	; 0471
; DAME: verbo 43
	defb 0bbh,0beh,0b2h,0bah,0dfh,02bh,000h	; 0478
; DAR: verbo 48
	defb 0bbh,0beh,0adh,0dfh,0dfh,030h,000h	; 047f
; DARSE: verbo 48
	defb 0bbh,0beh,0adh,0ach,0bah,030h,000h	; 0486
; DASEL: verbo 48
	defb 0bbh,0beh,0ach,0bah,0b3h,030h,000h	; 048d
; DE: preposicion 3
	defb 0bbh,0bah,0dfh,0dfh,0dfh,003h,004h	; 0494
; DECIR: verbo 89
	defb 0bbh,0bah,0bch,0b6h,0adh,059h,000h	; 049b
; DEJA: verbo 76
	defb 0bbh,0bah,0b5h,0beh,0dfh,04ch,000h	; 04a2
; DEJAL: verbo 76
	defb 0bbh,0bah,0b5h,0beh,0b3h,04ch,000h	; 04a9
; DEJAR: verbo 76
	defb 0bbh,0bah,0b5h,0beh,0adh,04ch,000h	; 04b0
; DEJO: verbo 76
	defb 0bbh,0bah,0b5h,0b0h,0dfh,04ch,000h	; 04b7
; DEL: preposicion 3
	defb 0bbh,0bah,0b3h,0dfh,0dfh,003h,004h	; 04be
; DEME: verbo 43
	defb 0bbh,0bah,0b2h,0bah,0dfh,02bh,000h	; 04c5
; DENTR: preposicion 2
	defb 0bbh,0bah,0b1h,0abh,0adh,002h,004h	; 04cc
; DEREC: adjetivo 119
	defb 0bbh,0bah,0adh,0bah,0bch,077h,003h	; 04d3
; DESAR: verbo 88
	defb 0bbh,0bah,0ach,0beh,0adh,058h,000h	; 04da
; DESAT: verbo 67
	defb 0bbh,0bah,0ach,0beh,0abh,043h,000h	; 04e1
; DESCR: verbo 78
	defb 0bbh,0bah,0ach,0bch,0adh,04eh,000h	; 04e8
; DESHA: verbo 88
	defb 0bbh,0bah,0ach,0b7h,0beh,058h,000h	; 04ef
; DESMO: verbo 88
	defb 0bbh,0bah,0ach,0b2h,0b0h,058h,000h	; 04f6
; DESPE: verbo 70
	defb 0bbh,0bah,0ach,0afh,0bah,046h,000h	; 04fd
; DESTR: verbo 88
	defb 0bbh,0bah,0ach,0abh,0adh,058h,000h	; 0504
; DI: verbo 89
	defb 0bbh,0b6h,0dfh,0dfh,0dfh,059h,000h	; 050b
; DIBUJ: verbo 46
	defb 0bbh,0b6h,0bdh,0aah,0b5h,02eh,000h	; 0512
; DICES: verbo 89
	defb 0bbh,0b6h,0bch,0bah,0ach,059h,000h	; 0519
; DICIE: verbo 89
	defb 0bbh,0b6h,0bch,0b6h,0bah,059h,000h	; 0520
; DIGO: verbo 89
	defb 0bbh,0b6h,0b8h,0b0h,0dfh,059h,000h	; 0527
; DIJE: verbo 89
	defb 0bbh,0b6h,0b5h,0bah,0dfh,059h,000h	; 052e
; DILE: verbo 89
	defb 0bbh,0b6h,0b3h,0bah,0dfh,059h,000h	; 0535
; DISPA: verbo 73
	defb 0bbh,0b6h,0ach,0afh,0beh,049h,000h	; 053c
; DOY: verbo 48
	defb 0bbh,0b0h,0a6h,0dfh,0dfh,030h,000h	; 0543
; E: nombre 3
	defb 0bah,0dfh,0dfh,0dfh,0dfh,003h,002h	; 054a
; EMBAR: nombre 178
	defb 0bah,0b2h,0bdh,0beh,0adh,0b2h,002h	; 0551
; EMPUJ: verbo 57
	defb 0bah,0b2h,0afh,0aah,0b5h,039h,000h	; 0558
; EN: preposicion 2
	defb 0bah,0b1h,0dfh,0dfh,0dfh,002h,004h	; 055f
; ENSAR: verbo 98
	defb 0bah,0b1h,0ach,0beh,0adh,062h,000h	; 0566
; ENTRA: verbo 11
	defb 0bah,0b1h,0abh,0adh,0beh,00bh,000h	; 056d
; ENTRO: verbo 11
	defb 0bah,0b1h,0abh,0adh,0b0h,00bh,000h	; 0574
; ESCOM: nombre 194
	defb 0bah,0ach,0bch,0b0h,0b2h,0c2h,002h	; 057b
; ESPER: verbo 40
	defb 0bah,0ach,0afh,0bah,0adh,028h,000h	; 0582
; ESPIN: nombre 64
	defb 0bah,0ach,0afh,0b6h,0b1h,040h,002h	; 0589
; ESTAC: nombre 67
	defb 0bah,0ach,0abh,0beh,0bch,043h,002h	; 0590
; ESTE: nombre 3
	defb 0bah,0ach,0abh,0bah,0dfh,003h,002h	; 0597
; EX: verbo 80
	defb 0bah,0a7h,0dfh,0dfh,0dfh,050h,000h	; 059e
; EXAMI: verbo 80
	defb 0bah,0a7h,0beh,0b2h,0b6h,050h,000h	; 05a5
; EXCAV: verbo 41
	defb 0bah,0a7h,0bch,0beh,0a9h,029h,000h	; 05ac
; F: verbo 79
	defb 0b9h,0dfh,0dfh,0dfh,0dfh,04fh,000h	; 05b3
; FELIN: nombre 71
	defb 0b9h,0bah,0b3h,0b6h,0b1h,047h,002h	; 05ba
; FIN: verbo 79
	defb 0b9h,0b6h,0b1h,0dfh,0dfh,04fh,000h	; 05c1
; FONDO: nombre 179
	defb 0b9h,0b0h,0b1h,0bbh,0b0h,0b3h,002h	; 05c8
; FOSO: nombre 193
	defb 0b9h,0b0h,0ach,0b0h,0dfh,0c1h,002h	; 05cf
; FRUTA: nombre 63
	defb 0b9h,0adh,0aah,0abh,0beh,03fh,002h	; 05d6
; FRUTO: nombre 63
	defb 0b9h,0adh,0aah,0abh,0b0h,03fh,002h	; 05dd
; GOLPE: verbo 97
	defb 0b8h,0b0h,0b3h,0afh,0bah,061h,000h	; 05e4
; GRABA: verbo 85
	defb 0b8h,0adh,0beh,0bdh,0beh,055h,000h	; 05eb
; GRABO: verbo 85
	defb 0b8h,0adh,0beh,0bdh,0b0h,055h,000h	; 05f2
; GRACI: verbo 68
	defb 0b8h,0adh,0beh,0bch,0b6h,044h,000h	; 05f9
; GRAFI: verbo 46
	defb 0b8h,0adh,0beh,0b9h,0b6h,02eh,000h	; 0600
; GRUES: adjetivo 117
	defb 0b8h,0adh,0aah,0bah,0ach,075h,003h	; 0607
; GUSAN: nombre 55
	defb 0b8h,0aah,0ach,0beh,0b1h,037h,002h	; 060e
; HABLA: verbo 89
	defb 0b7h,0beh,0bdh,0b3h,0beh,059h,000h	; 0615
; HACER: verbo 87
	defb 0b7h,0beh,0bch,0bah,0adh,057h,000h	; 061c
; HACHA: nombre 62
	defb 0b7h,0beh,0bch,0b7h,0beh,03eh,002h	; 0623
; HACHU: nombre 61
	defb 0b7h,0beh,0bch,0b7h,0aah,03dh,002h	; 062a
; HAGO: verbo 87
	defb 0b7h,0beh,0b8h,0b0h,0dfh,057h,000h	; 0631
; HAZ: verbo 87
	defb 0b7h,0beh,0a5h,0dfh,0dfh,057h,000h	; 0638
; HUNDI: verbo 57
	defb 0b7h,0aah,0b1h,0bbh,0b6h,039h,000h	; 063f
; I: verbo 77
	defb 0b6h,0dfh,0dfh,0dfh,0dfh,04dh,000h	; 0646
; IDOLO: nombre 184
	defb 0b6h,0bbh,0b0h,0b3h,0b0h,0b8h,002h	; 064d
; IK: adjetivo 102
	defb 0b6h,0b4h,0dfh,0dfh,0dfh,066h,003h	; 0654
; IMIX: adjetivo 110
	defb 0b6h,0b2h,0b6h,0a7h,0dfh,06eh,003h	; 065b
; INDIO: nombre 199
	defb 0b6h,0b1h,0bbh,0b6h,0b0h,0c7h,002h	; 0662
; INTRO: verbo 83
	defb 0b6h,0b1h,0abh,0adh,0b0h,053h,000h	; 0669
; INVEN: verbo 77
	defb 0b6h,0b1h,0a9h,0bah,0b1h,04dh,000h	; 0670
; IZ: adjetivo 118
	defb 0b6h,0a5h,0dfh,0dfh,0dfh,076h,003h	; 0677
; IZQUI: adjetivo 118
	defb 0b6h,0a5h,0aeh,0aah,0b6h,076h,003h	; 067e
; JAGUA: nombre 71
	defb 0b5h,0beh,0b8h,0aah,0beh,047h,002h	; 0685
; JARRó: nombre 78
	defb 0b5h,0beh,0adh,0adh,0e7h,04eh,002h	; 068c
; JARRO: nombre 78
	defb 0b5h,0beh,0adh,0adh,0b0h,04eh,002h	; 0693
; KAN: adjetivo 104
	defb 0b4h,0beh,0b1h,0dfh,0dfh,068h,003h	; 069a
; KUILL: nombre 200
	defb 0b4h,0aah,0b6h,0b3h,0b3h,0c8h,002h	; 06a1
; L: verbo 78
	defb 0b3h,0dfh,0dfh,0dfh,0dfh,04eh,000h	; 06a8
; LAMAT: adjetivo 108
	defb 0b3h,0beh,0b2h,0beh,0abh,06ch,003h	; 06af
; LANZA: verbo 44
	defb 0b3h,0beh,0b1h,0a5h,0beh,02ch,000h	; 06b6
; LANZO: verbo 44
	defb 0b3h,0beh,0b1h,0a5h,0b0h,02ch,000h	; 06bd
; LEE: verbo 80
	defb 0b3h,0bah,0bah,0dfh,0dfh,050h,000h	; 06c4
; LEELA: verbo 80
	defb 0b3h,0bah,0bah,0b3h,0beh,050h,000h	; 06cb
; LEELO: verbo 80
	defb 0b3h,0bah,0bah,0b3h,0b0h,050h,000h	; 06d2
; LEER: verbo 80
	defb 0b3h,0bah,0bah,0adh,0dfh,050h,000h	; 06d9
; LEERL: verbo 80
	defb 0b3h,0bah,0bah,0adh,0b3h,050h,000h	; 06e0
; LEO: verbo 80
	defb 0b3h,0bah,0b0h,0dfh,0dfh,050h,000h	; 06e7
; LEVAN: verbo 57
	defb 0b3h,0bah,0a9h,0beh,0b1h,039h,000h	; 06ee
; LIANA: nombre 66
	defb 0b3h,0b6h,0beh,0b1h,0beh,042h,002h	; 06f5
; LISO: adjetivo 115
	defb 0b3h,0b6h,0ach,0b0h,0dfh,073h,003h	; 06fc
; LOAD: verbo 86
	defb 0b3h,0b0h,0beh,0bbh,0dfh,056h,000h	; 0703
; LORO: nombre 200
	defb 0b3h,0b0h,0adh,0b0h,0dfh,0c8h,002h	; 070a
; LOSA: nombre 180
	defb 0b3h,0b0h,0ach,0beh,0dfh,0b4h,002h	; 0711
; LR: verbo 53
	defb 0b3h,0adh,0dfh,0dfh,0dfh,035h,000h	; 0718
; LUCHA: verbo 97
	defb 0b3h,0aah,0bch,0b7h,0beh,061h,000h	; 071f
; LUCHO: verbo 97
	defb 0b3h,0aah,0bch,0b7h,0b0h,061h,000h	; 0726
; LUEGO: conjuncion 2
	defb 0b3h,0aah,0bah,0b8h,0b0h,002h,005h	; 072d
; MáTAL: verbo 97
	defb 0b2h,0eah,0abh,0beh,0b3h,061h,000h	; 0734
; M: verbo 78
	defb 0b2h,0dfh,0dfh,0dfh,0dfh,04eh,000h	; 073b
; MACAC: nombre 72
	defb 0b2h,0beh,0bch,0beh,0bch,048h,002h	; 0742
; MACHE: nombre 198
	defb 0b2h,0beh,0bch,0b7h,0bah,0c6h,002h	; 0749
; MADER: nombre 76
	defb 0b2h,0beh,0bbh,0bah,0adh,04ch,002h	; 0750
; MANIK: adjetivo 107
	defb 0b2h,0beh,0b1h,0b6h,0b4h,06bh,003h	; 0757
; MAR: nombre 181
	defb 0b2h,0beh,0adh,0dfh,0dfh,0b5h,002h	; 075e
; MATA: verbo 97
	defb 0b2h,0beh,0abh,0beh,0dfh,061h,000h	; 0765
; MATAL: verbo 97
	defb 0b2h,0beh,0abh,0beh,0b3h,061h,000h	; 076c
; MATAR: verbo 97
	defb 0b2h,0beh,0abh,0beh,0adh,061h,000h	; 0773
; MATO: verbo 97
	defb 0b2h,0beh,0abh,0b0h,0dfh,061h,000h	; 077a
; METE: verbo 83
	defb 0b2h,0bah,0abh,0bah,0dfh,053h,000h	; 0781
; METEL: verbo 83
	defb 0b2h,0bah,0abh,0bah,0b3h,053h,000h	; 0788
; METER: verbo 83
	defb 0b2h,0bah,0abh,0bah,0adh,053h,000h	; 078f
; METO: verbo 83
	defb 0b2h,0bah,0abh,0b0h,0dfh,053h,000h	; 0796
; MIRA: verbo 78
	defb 0b2h,0b6h,0adh,0beh,0dfh,04eh,000h	; 079d
; MIRAR: verbo 78
	defb 0b2h,0b6h,0adh,0beh,0adh,04eh,000h	; 07a4
; MIRO: verbo 78
	defb 0b2h,0b6h,0adh,0b0h,0dfh,04eh,000h	; 07ab
; MONO: nombre 72
	defb 0b2h,0b0h,0b1h,0b0h,0dfh,048h,002h	; 07b2
; MONOS: nombre 72
	defb 0b2h,0b0h,0b1h,0b0h,0ach,048h,002h	; 07b9
; MONTA: verbo 87
	defb 0b2h,0b0h,0b1h,0abh,0beh,057h,000h	; 07c0
; MONTO: verbo 87
	defb 0b2h,0b0h,0b1h,0abh,0b0h,057h,000h	; 07c7
; MOVER: verbo 57
	defb 0b2h,0b0h,0a9h,0bah,0adh,039h,000h	; 07ce
; MUEVE: verbo 57
	defb 0b2h,0aah,0bah,0a9h,0bah,039h,000h	; 07d5
; MUEVO: verbo 57
	defb 0b2h,0aah,0bah,0a9h,0b0h,039h,000h	; 07dc
; MULUC: adjetivo 109
	defb 0b2h,0aah,0b3h,0aah,0bch,06dh,003h	; 07e3
; MURAL: nombre 195
	defb 0b2h,0aah,0adh,0beh,0b3h,0c3h,002h	; 07ea
; MURO: nombre 195
	defb 0b2h,0aah,0adh,0b0h,0dfh,0c3h,002h	; 07f1
; MUROS: nombre 195
	defb 0b2h,0aah,0adh,0b0h,0ach,0c3h,002h	; 07f8
; N: nombre 1
	defb 0b1h,0dfh,0dfh,0dfh,0dfh,001h,002h	; 07ff
; NADA: verbo 65
	defb 0b1h,0beh,0bbh,0beh,0dfh,041h,000h	; 0806
; NADAR: verbo 65
	defb 0b1h,0beh,0bbh,0beh,0adh,041h,000h	; 080d
; NADO: verbo 65
	defb 0b1h,0beh,0bbh,0b0h,0dfh,041h,000h	; 0814
; NE: nombre 5
	defb 0b1h,0bah,0dfh,0dfh,0dfh,005h,002h	; 081b
; NO: nombre 6
	defb 0b1h,0b0h,0dfh,0dfh,0dfh,006h,002h	; 0822
; NORES: nombre 5
	defb 0b1h,0b0h,0adh,0bah,0ach,005h,002h	; 0829
; NOROE: nombre 6
	defb 0b1h,0b0h,0adh,0b0h,0bah,006h,002h	; 0830
; NORTE: nombre 1
	defb 0b1h,0b0h,0adh,0abh,0bah,001h,002h	; 0837
; O: nombre 4
	defb 0b0h,0dfh,0dfh,0dfh,0dfh,004h,002h	; 083e
; OBSID: nombre 61
	defb 0b0h,0bdh,0ach,0b6h,0bbh,03dh,002h	; 0845
; OC: adjetivo 111
	defb 0b0h,0bch,0dfh,0dfh,0dfh,06fh,003h	; 084c
; OESTE: nombre 4
	defb 0b0h,0bah,0ach,0abh,0bah,004h,002h	; 0853
; ORIFI: nombre 81
	defb 0b0h,0adh,0b6h,0b9h,0b6h,051h,002h	; 085a
; PúA: nombre 64
	defb 0afh,0e6h,0beh,0dfh,0dfh,040h,002h	; 0861
; P: nombre 251
	defb 0afh,0dfh,0dfh,0dfh,0dfh,0fbh,002h	; 0868
; PALO: nombre 65
	defb 0afh,0beh,0b3h,0b0h,0dfh,041h,002h	; 086f
; PAPAY: nombre 54
	defb 0afh,0beh,0afh,0beh,0a6h,036h,002h	; 0876
; PAPEL: nombre 57
	defb 0afh,0beh,0afh,0bah,0b3h,039h,002h	; 087d
; PARED: nombre 195
	defb 0afh,0beh,0adh,0bah,0bbh,0c3h,002h	; 0884
; PASAD: nombre 81
	defb 0afh,0beh,0ach,0beh,0bbh,051h,002h	; 088b
; PATEA: verbo 41
	defb 0afh,0beh,0abh,0bah,0beh,029h,000h	; 0892
; PATEO: verbo 41
	defb 0afh,0beh,0abh,0bah,0b0h,029h,000h	; 0899
; PEDIR: verbo 99
	defb 0afh,0bah,0bbh,0b6h,0adh,063h,000h	; 08a0
; PEGA: verbo 97
	defb 0afh,0bah,0b8h,0beh,0dfh,061h,000h	; 08a7
; PEGAR: verbo 97
	defb 0afh,0bah,0b8h,0beh,0adh,061h,000h	; 08ae
; PEGO: verbo 97
	defb 0afh,0bah,0b8h,0b0h,0dfh,061h,000h	; 08b5
; PIDE: verbo 99
	defb 0afh,0b6h,0bbh,0bah,0dfh,063h,000h	; 08bc
; PIDO: verbo 99
	defb 0afh,0b6h,0bbh,0b0h,0dfh,063h,000h	; 08c3
; PIEDR: nombre 185
	defb 0afh,0b6h,0bah,0bbh,0adh,0b9h,002h	; 08ca
; PIEL: nombre 73
	defb 0afh,0b6h,0bah,0b3h,0dfh,049h,002h	; 08d1
; PINCH: nombre 64
	defb 0afh,0b6h,0b1h,0bch,0b7h,040h,002h	; 08d8
; PISA: verbo 58
	defb 0afh,0b6h,0ach,0beh,0dfh,03ah,000h	; 08df
; PISAL: verbo 58
	defb 0afh,0b6h,0ach,0beh,0b3h,03ah,000h	; 08e6
; PISAR: verbo 58
	defb 0afh,0b6h,0ach,0beh,0adh,03ah,000h	; 08ed
; PISO: verbo 58
	defb 0afh,0b6h,0ach,0b0h,0dfh,03ah,000h	; 08f4
; PLANT: nombre 187
	defb 0afh,0b3h,0beh,0b1h,0abh,0bbh,002h	; 08fb
; PON: verbo 64
	defb 0afh,0b0h,0b1h,0dfh,0dfh,040h,000h	; 0902
; PONER: verbo 64
	defb 0afh,0b0h,0b1h,0bah,0adh,040h,000h	; 0909
; PONGO: verbo 64
	defb 0afh,0b0h,0b1h,0b8h,0b0h,040h,000h	; 0910
; PONLA: verbo 64
	defb 0afh,0b0h,0b1h,0b3h,0beh,040h,000h	; 0917
; PONLO: verbo 64
	defb 0afh,0b0h,0b1h,0b3h,0b0h,040h,000h	; 091e
; PONTE: verbo 64
	defb 0afh,0b0h,0b1h,0abh,0bah,040h,000h	; 0925
; POR: preposicion 2
	defb 0afh,0b0h,0adh,0dfh,0dfh,002h,004h	; 092c
; PREGU: verbo 89
	defb 0afh,0adh,0bah,0b8h,0aah,059h,000h	; 0933
; PRESI: verbo 57
	defb 0afh,0adh,0bah,0ach,0b6h,039h,000h	; 093a
; PUA: nombre 64
	defb 0afh,0aah,0beh,0dfh,0dfh,040h,002h	; 0941
; QUé: adverbio 2
	defb 0aeh,0aah,0e9h,0dfh,0dfh,002h,001h	; 0948
; QUE: adverbio 2
	defb 0aeh,0aah,0bah,0dfh,0dfh,002h,001h	; 094f
; QUIER: verbo 43
	defb 0aeh,0aah,0b6h,0bah,0adh,02bh,000h	; 0956
; QUITA: verbo 82
	defb 0aeh,0aah,0b6h,0abh,0beh,052h,000h	; 095d
; QUITO: verbo 82
	defb 0aeh,0aah,0b6h,0abh,0b0h,052h,000h	; 0964
; R: verbo 78
	defb 0adh,0dfh,0dfh,0dfh,0dfh,04eh,000h	; 096b
; RAM: nombre 176
	defb 0adh,0beh,0b2h,0dfh,0dfh,0b0h,002h	; 0972
; RECTO: adjetivo 116
	defb 0adh,0bah,0bch,0abh,0b0h,074h,003h	; 0979
; RED: nombre 58
	defb 0adh,0bah,0bbh,0dfh,0dfh,03ah,002h	; 0980
; REDES: verbo 78
	defb 0adh,0bah,0bbh,0bah,0ach,04eh,000h	; 0987
; REMA: verbo 45
	defb 0adh,0bah,0b2h,0beh,0dfh,02dh,000h	; 098e
; REMAR: verbo 45
	defb 0adh,0bah,0b2h,0beh,0adh,02dh,000h	; 0995
; REMO: nombre 50
	defb 0adh,0bah,0b2h,0b0h,0dfh,032h,002h	; 099c
; RENDI: verbo 79
	defb 0adh,0bah,0b1h,0bbh,0b6h,04fh,000h	; 09a3
; RINDE: verbo 79
	defb 0adh,0b6h,0b1h,0bbh,0bah,04fh,000h	; 09aa
; RINDO: verbo 79
	defb 0adh,0b6h,0b1h,0bbh,0b0h,04fh,000h	; 09b1
; RISTR: nombre 75
	defb 0adh,0b6h,0ach,0abh,0adh,04bh,002h	; 09b8
; RL: verbo 53
	defb 0adh,0b3h,0dfh,0dfh,0dfh,035h,000h	; 09bf
; RS: verbo 52
	defb 0adh,0ach,0dfh,0dfh,0dfh,034h,000h	; 09c6
; RUGOS: adjetivo 114
	defb 0adh,0aah,0b8h,0b0h,0ach,072h,003h	; 09cd
; S: nombre 2
	defb 0ach,0dfh,0dfh,0dfh,0dfh,002h,002h	; 09d4
; SACA: verbo 84
	defb 0ach,0beh,0bch,0beh,0dfh,054h,000h	; 09db
; SACAL: verbo 84
	defb 0ach,0beh,0bch,0beh,0b3h,054h,000h	; 09e2
; SACAR: verbo 84
	defb 0ach,0beh,0bch,0beh,0adh,054h,000h	; 09e9
; SACO: verbo 84
	defb 0ach,0beh,0bch,0b0h,0dfh,054h,000h	; 09f0
; SAL: verbo 12
	defb 0ach,0beh,0b3h,0dfh,0dfh,00ch,000h	; 09f7
; SALGO: verbo 12
	defb 0ach,0beh,0b3h,0b8h,0b0h,00ch,000h	; 09fe
; SALID: verbo 50
	defb 0ach,0beh,0b3h,0b6h,0bbh,032h,000h	; 0a05
; SALIR: verbo 12
	defb 0ach,0beh,0b3h,0b6h,0adh,00ch,000h	; 0a0c
; SALTA: verbo 13
	defb 0ach,0beh,0b3h,0abh,0beh,00dh,000h	; 0a13
; SALTO: verbo 13
	defb 0ach,0beh,0b3h,0abh,0b0h,00dh,000h	; 0a1a
; SALVA: verbo 92
	defb 0ach,0beh,0b3h,0a9h,0beh,05ch,000h	; 0a21
; SALVO: verbo 92
	defb 0ach,0beh,0b3h,0a9h,0b0h,05ch,000h	; 0a28
; SAVE: verbo 85
	defb 0ach,0beh,0a9h,0bah,0dfh,055h,000h	; 0a2f
; SE: nombre 7
	defb 0ach,0bah,0dfh,0dfh,0dfh,007h,002h	; 0a36
; SELLO: nombre 80
	defb 0ach,0bah,0b3h,0b3h,0b0h,050h,002h	; 0a3d
; SELVA: nombre 187
	defb 0ach,0bah,0b3h,0a9h,0beh,0bbh,002h	; 0a44
; SI: nombre 19
	defb 0ach,0b6h,0dfh,0dfh,0dfh,013h,002h	; 0a4b
; SO: nombre 8
	defb 0ach,0b0h,0dfh,0dfh,0dfh,008h,002h	; 0a52
; SOLTA: verbo 76
	defb 0ach,0b0h,0b3h,0abh,0beh,04ch,000h	; 0a59
; SOPLA: verbo 73
	defb 0ach,0b0h,0afh,0b3h,0beh,049h,000h	; 0a60
; SOPLO: verbo 73
	defb 0ach,0b0h,0afh,0b3h,0b0h,049h,000h	; 0a67
; SR: verbo 52
	defb 0ach,0adh,0dfh,0dfh,0dfh,034h,000h	; 0a6e
; SUBE: verbo 9
	defb 0ach,0aah,0bdh,0bah,0dfh,009h,000h	; 0a75
; SUBIR: verbo 9
	defb 0ach,0aah,0bdh,0b6h,0adh,009h,000h	; 0a7c
; SUBO: verbo 9
	defb 0ach,0aah,0bdh,0b0h,0dfh,009h,000h	; 0a83
; SUELO: nombre 191
	defb 0ach,0aah,0bah,0b3h,0b0h,0bfh,002h	; 0a8a
; SUELT: verbo 76
	defb 0ach,0aah,0bah,0b3h,0abh,04ch,000h	; 0a91
; SUR: nombre 2
	defb 0ach,0aah,0adh,0dfh,0dfh,002h,002h	; 0a98
; SURES: nombre 7
	defb 0ach,0aah,0adh,0bah,0ach,007h,002h	; 0a9f
; SUROE: nombre 8
	defb 0ach,0aah,0adh,0b0h,0bah,008h,002h	; 0aa6
; TíRAL: verbo 44
	defb 0abh,0e8h,0adh,0beh,0b3h,02ch,000h	; 0aad
; TúNEL: nombre 81
	defb 0abh,0e6h,0b1h,0bah,0b3h,051h,002h	; 0ab4
; TABLE: nombre 80
	defb 0abh,0beh,0bdh,0b3h,0bah,050h,002h	; 0abb
; TALAL: verbo 74
	defb 0abh,0beh,0b3h,0beh,0b3h,04ah,000h	; 0ac2
; TALAR: verbo 74
	defb 0abh,0beh,0b3h,0beh,0adh,04ah,000h	; 0ac9
; TEN: verbo 100
	defb 0abh,0bah,0b1h,0dfh,0dfh,064h,000h	; 0ad0
; TERMI: verbo 79
	defb 0abh,0bah,0adh,0b2h,0b6h,04fh,000h	; 0ad7
; TEXTO: verbo 47
	defb 0abh,0bah,0a7h,0abh,0b0h,02fh,000h	; 0ade
; TIRA: verbo 44
	defb 0abh,0b6h,0adh,0beh,0dfh,02ch,000h	; 0ae5
; TIRAL: verbo 44
	defb 0abh,0b6h,0adh,0beh,0b3h,02ch,000h	; 0aec
; TIRAR: verbo 44
	defb 0abh,0b6h,0adh,0beh,0adh,02ch,000h	; 0af3
; TIRO: verbo 44
	defb 0abh,0b6h,0adh,0b0h,0dfh,02ch,000h	; 0afa
; TODO: nombre 49
	defb 0abh,0b0h,0bbh,0b0h,0dfh,031h,002h	; 0b01
; TOMA: verbo 100
	defb 0abh,0b0h,0b2h,0beh,0dfh,064h,000h	; 0b08
; TOMAL: verbo 100
	defb 0abh,0b0h,0b2h,0beh,0b3h,064h,000h	; 0b0f
; TOME: verbo 100
	defb 0abh,0b0h,0b2h,0bah,0dfh,064h,000h	; 0b16
; TOMEL: verbo 100
	defb 0abh,0b0h,0b2h,0bah,0b3h,064h,000h	; 0b1d
; TRAVE: preposicion 2
	defb 0abh,0adh,0beh,0a9h,0bah,002h,004h	; 0b24
; TRONC: nombre 76
	defb 0abh,0adh,0b0h,0b1h,0bch,04ch,002h	; 0b2b
; TUNEL: nombre 81
	defb 0abh,0aah,0b1h,0bah,0b3h,051h,002h	; 0b32
; V: verbo 250
	defb 0a9h,0dfh,0dfh,0dfh,0dfh,0fah,000h	; 0b39
; VALE: verbo 19
	defb 0a9h,0beh,0b3h,0bah,0dfh,013h,000h	; 0b40
; VASIJ: nombre 78
	defb 0a9h,0beh,0ach,0b6h,0b5h,04eh,002h	; 0b47
; VEGET: nombre 187
	defb 0a9h,0bah,0b8h,0bah,0abh,0bbh,002h	; 0b4e
; X: verbo 50
	defb 0a7h,0dfh,0dfh,0dfh,0dfh,032h,000h	; 0b55
; Y: conjuncion 2
	defb 0a6h,0dfh,0dfh,0dfh,0dfh,002h,005h	; 0b5c
; YUCAT: nombre 178
	defb 0a6h,0aah,0bch,0beh,0abh,0b2h,002h	; 0b63
; fin del vocabulario
	defb 000h	; 0b6a

; ===== LOS 128 TROZOS DE TEXTO QUE SE REPITEN: el bit 7 marca la ultima letra =====
DATA_trozos:
; el primero esta vacio
	defb 0ffh	; 0b6b
; 128: "*****"
	defb 02ah,02ah,02ah,02ah,0aah	; 0b6c
; 129: " de l"
	defb 020h,064h,065h,020h,0ech	; 0b71
; 130: " una "
	defb 020h,075h,06eh,061h,0a0h	; 0b76
; 131: " del "
	defb 020h,064h,065h,06ch,0a0h	; 0b7b
; 132: " con "
	defb 020h,063h,06fh,06eh,0a0h	; 0b80
; 133: " está"
	defb 020h,065h,073h,074h,095h	; 0b85
; 134: " que "
	defb 020h,071h,075h,065h,0a0h	; 0b8a
; 135: " por "
	defb 020h,070h,06fh,072h,0a0h	; 0b8f
; 136: "a de "
	defb 061h,020h,064h,065h,0a0h	; 0b94
; 137: "mente"
	defb 06dh,065h,06eh,074h,0e5h	; 0b99
; 138: "o de "
	defb 06fh,020h,064h,065h,0a0h	; 0b9e
; 139: " el "
	defb 020h,065h,06ch,0a0h	; 0ba3
; 140: " un "
	defb 020h,075h,06eh,0a0h	; 0ba7
; 141: " la "
	defb 020h,06ch,061h,0a0h	; 0bab
; 142: " de "
	defb 020h,064h,065h,0a0h	; 0baf
; 143: " al "
	defb 020h,061h,06ch,0a0h	; 0bb3
; 144: " se "
	defb 020h,073h,065h,0a0h	; 0bb7
; 145: " en "
	defb 020h,065h,06eh,0a0h	; 0bbb
; 146: "Está"
	defb 045h,073h,074h,095h	; 0bbf
; 147: "este"
	defb 065h,073h,074h,0e5h	; 0bc3
; 148: "los "
	defb 06ch,06fh,073h,0a0h	; 0bc7
; 149: " des"
	defb 020h,064h,065h,0f3h	; 0bcb
; 150: "entr"
	defb 065h,06eh,074h,0f2h	; 0bcf
; 151: "as "
	defb 061h,073h,0a0h	; 0bd3
; 152: "os "
	defb 06fh,073h,0a0h	; 0bd6
; 153: "te "
	defb 074h,065h,0a0h	; 0bd9
; 154: "es "
	defb 065h,073h,0a0h	; 0bdc
; 155: "ado"
	defb 061h,064h,0efh	; 0bdf
; 156: "lo "
	defb 06ch,06fh,0a0h	; 0be2
; 157: " y "
	defb 020h,079h,0a0h	; 0be5
; 158: "ien"
	defb 069h,065h,0eeh	; 0be8
; 159: "ada"
	defb 061h,064h,0e1h	; 0beb
; 160: "sta"
	defb 073h,074h,0e1h	; 0bee
; 161: "a c"
	defb 061h,020h,0e3h	; 0bf1
; 162: "a "
	defb 061h,0a0h	; 0bf4
; 163: "o "
	defb 06fh,0a0h	; 0bf6
; 164: "ar"
	defb 061h,0f2h	; 0bf8
; 165: "er"
	defb 065h,0f2h	; 0bfa
; 166: "an"
	defb 061h,0eeh	; 0bfc
; 167: "en"
	defb 065h,0eeh	; 0bfe
; 168: "es"
	defb 065h,0f3h	; 0c00
; 169: "al"
	defb 061h,0ech	; 0c02
; 170: "or"
	defb 06fh,0f2h	; 0c04
; 171: "os"
	defb 06fh,0f3h	; 0c06
; 172: "e "
	defb 065h,0a0h	; 0c08
; 173: "el"
	defb 065h,0ech	; 0c0a
; 174: "as"
	defb 061h,0f3h	; 0c0c
; 175: "tr"
	defb 074h,0f2h	; 0c0e
; 176: "on"
	defb 06fh,0eeh	; 0c10
; 177: "ur"
	defb 075h,0f2h	; 0c12
; 178: "ca"
	defb 063h,0e1h	; 0c14
; 179: ", "
	defb 02ch,0a0h	; 0c16
; 180: "in"
	defb 069h,0eeh	; 0c18
; 181: ". "
	defb 02eh,0a0h	; 0c1a
; 182: "te"
	defb 074h,0e5h	; 0c1c
; 183: "ci"
	defb 063h,0e9h	; 0c1e
; 184: "gu"
	defb 067h,0f5h	; 0c20
; 185: "ed"
	defb 065h,0e4h	; 0c22
; 186: "de"
	defb 064h,0e5h	; 0c24
; 187: "qu"
	defb 071h,0f5h	; 0c26
; 188: "n "
	defb 06eh,0a0h	; 0c28
; 189: "y "
	defb 079h,0a0h	; 0c2a
; 190: "re"
	defb 072h,0e5h	; 0c2c
; 191: "li"
	defb 06ch,0e9h	; 0c2e
; 192: "a."
	defb 061h,0aeh	; 0c30
; 193: "cu"
	defb 063h,0f5h	; 0c32
; 194: "ha"
	defb 068h,0e1h	; 0c34
; 195: "to"
	defb 074h,0efh	; 0c36
; 196: "mp"
	defb 06dh,0f0h	; 0c38
; 197: "id"
	defb 069h,0e4h	; 0c3a
; 198: "Es"
	defb 045h,0f3h	; 0c3c
; 199: "gr"
	defb 067h,0f2h	; 0c3e
; 200: "bl"
	defb 062h,0ech	; 0c40
; 201: "ta"
	defb 074h,0e1h	; 0c42
; 202: "o."
	defb 06fh,0aeh	; 0c44
; 203: "ad"
	defb 061h,0e4h	; 0c46
; 204: "ti"
	defb 074h,0e9h	; 0c48
; 205: "su"
	defb 073h,0f5h	; 0c4a
; 206: "ba"
	defb 062h,0e1h	; 0c4c
; 207: "ol"
	defb 06fh,0ech	; 0c4e
; 208: "s "
	defb 073h,0a0h	; 0c50
; 209: "l "
	defb 06ch,0a0h	; 0c52
; 210: "pa"
	defb 070h,0e1h	; 0c54
; 211: "ec"
	defb 065h,0e3h	; 0c56
; 212: "di"
	defb 064h,0e9h	; 0c58
; 213: "br"
	defb 062h,0f2h	; 0c5a
; 214: "co"
	defb 063h,0efh	; 0c5c
; 215: "do"
	defb 064h,0efh	; 0c5e
; 216: "un"
	defb 075h,0eeh	; 0c60
; 217: "bi"
	defb 062h,0e9h	; 0c62
; 218: "ez"
	defb 065h,0fah	; 0c64
; 219: "ro"
	defb 072h,0efh	; 0c66
; 220: "pi"
	defb 070h,0e9h	; 0c68
; 221: "ll"
	defb 06ch,0ech	; 0c6a
; 222: "fi"
	defb 066h,0e9h	; 0c6c
; 223: "at"
	defb 061h,0f4h	; 0c6e
; 224: "mu"
	defb 06dh,0f5h	; 0c70
; 225: "ev"
	defb 065h,0f6h	; 0c72
; 226: "ex"
	defb 065h,0f8h	; 0c74
; 227: "so"
	defb 073h,0efh	; 0c76
; 228: " p"
	defb 020h,0f0h	; 0c78
; 229: "pu"
	defb 070h,0f5h	; 0c7a
; 230: "má"
	defb 06dh,095h	; 0c7c
; 231: "ac"
	defb 061h,0e3h	; 0c7e
; 232: "tu"
	defb 074h,0f5h	; 0c80
; 233: "am"
	defb 061h,0edh	; 0c82
; 234: ".."
	defb 02eh,0aeh	; 0c84
; 235: "si"
	defb 073h,0e9h	; 0c86
; 236: " n"
	defb 020h,0eeh	; 0c88
; 237: "ón"
	defb 018h,0eeh	; 0c8a
; 238: "av"
	defb 061h,0f6h	; 0c8c
; 239: "po"
	defb 070h,0efh	; 0c8e
; 240: "ej"
	defb 065h,0eah	; 0c90
; 241: "añ"
	defb 061h,09ah	; 0c92
; 242: "án"
	defb 015h,0eeh	; 0c94
; 243: "it"
	defb 069h,0f4h	; 0c96
; 244: "mi"
	defb 06dh,0e9h	; 0c98
; 245: " a"
	defb 020h,0e1h	; 0c9a
; 246: "ra"
	defb 072h,0e1h	; 0c9c
; 247: "is"
	defb 069h,0f3h	; 0c9e
; 248: "ch"
	defb 063h,0e8h	; 0ca0
; 249: "ag"
	defb 061h,0e7h	; 0ca2
; 250: "ir"
	defb 069h,0f2h	; 0ca4
; 251: "ja"
	defb 06ah,0e1h	; 0ca6
; 252: "se"
	defb 073h,0e5h	; 0ca8
; 253: "ru"
	defb 072h,0f5h	; 0caa
; 254: " f"
	defb 020h,0e6h	; 0cac
; 255: "pl"
	defb 070h,0ech	; 0cae

; ===== LOS MENSAJES DEL SISTEMA: los textos, con los bits al reves =====
DATA_mensajes_del_sistema_0:
; sistema 0: 
	defb 0f5h	; 0cb0
; sistema 1: También puedes ver 
	defb 0abh,09eh,092h,09dh,096h,0e9h,091h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,089h	; 0cb1
	defb 09ah,08dh,0dfh,0f5h	; 0cc1
; sistema 2: 
	defb 0f5h	; 0cc5
; sistema 3: ir al 
	defb 096h,08dh,0dfh,09eh,093h,0dfh,0f5h	; 0cc6
; sistema 4: . 
	defb 0d1h,0dfh,0f5h	; 0ccd
; sistema 5: 
	defb 0f5h	; 0cd0
; sistema 6: Innecesario en esta aventura. / 
	defb 0b6h,091h,091h,09ah,09ch,09ah,08ch,09eh,08dh,096h,090h,0dfh,09ah,091h,0dfh,09ah	; 0cd1
	defb 08ch,08bh,09eh,0dfh,09eh,089h,09ah,091h,08bh,08ah,08dh,09eh,0d1h,0f2h,0f5h	; 0ce1
; sistema 7: No puedes 
	defb 0b1h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,0f5h	; 0cf0
; sistema 8: No puedes hacerlo. / 
	defb 0b1h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,097h,09eh,09ch,09ah,08dh,093h	; 0cfb
	defb 090h,0d1h,0f2h,0f5h	; 0d0b
; sistema 9: Tienes 
	defb 0abh,096h,09ah,091h,09ah,08ch,0dfh,0f5h	; 0d0f
; sistema 10: No tienes nada. / 
	defb 0b1h,090h,0dfh,08bh,096h,09ah,091h,09ah,08ch,0dfh,091h,09eh,09bh,09eh,0d1h,0f2h	; 0d17
	defb 0f5h	; 0d27
; sistema 11: Tienes puesto 
	defb 0abh,096h,09ah,091h,09ah,08ch,0dfh,08fh,08ah,09ah,08ch,08bh,090h,0dfh,0f5h	; 0d28
; sistema 12: ? (Si/No)
	defb 0c0h,0dfh,0d7h,0ach,096h,0d0h,0b1h,090h,0d6h,0f5h	; 0d37
; sistema 13: / ¿Lo intentas otra vez? (Si/No)
	defb 0f2h,0edh,0b3h,090h,0dfh,096h,091h,08bh,09ah,091h,08bh,09eh,08ch,0dfh,090h,08bh	; 0d41
	defb 08dh,09eh,0dfh,089h,09ah,085h,0c0h,0dfh,0d7h,0ach,096h,0d0h,0b1h,090h,0d6h,0f5h	; 0d51
; sistema 14: Adios...
	defb 0beh,09bh,096h,090h,08ch,0d1h,0d1h,0d1h,0f5h	; 0d61
; sistema 15: Vale. / 
	defb 0a9h,09eh,093h,09ah,0d1h,0f2h,0f5h	; 0d6a
; sistema 16: 
	defb 0f5h	; 0d71
; sistema 17: Turno: 
	defb 0abh,08ah,08dh,091h,090h,0c5h,0dfh,0f5h	; 0d72
; sistema 18: ¿Estás seguro
	defb 0edh,0bah,08ch,08bh,0eah,08ch,0dfh,08ch,09ah,098h,08ah,08dh,090h,0f5h	; 0d7a
; sistema 19: 
	defb 0f5h	; 0d88
; sistema 20: ¡Hombre! Sólo con tus manos, ni hablar. / 
	defb 0eeh,0b7h,090h,092h,09dh,08dh,09ah,0deh,0dfh,0ach,0e7h,093h,090h,0dfh,09ch,090h	; 0d89
	defb 091h,0dfh,08bh,08ah,08ch,0dfh,092h,09eh,091h,090h,08ch,0d3h,0dfh,091h,096h,0dfh	; 0d99
	defb 097h,09eh,09dh,093h,09eh,08dh,0d1h,0f2h,0f5h	; 0da9
; sistema 21: 
	defb 0f5h	; 0db2
; sistema 22: 
	defb 0f5h	; 0db3
; sistema 23: No lo llevas puesto. / 
	defb 0b1h,090h,0dfh,093h,090h,0dfh,093h,093h,09ah,089h,09eh,08ch,0dfh,08fh,08ah,09ah	; 0db4
	defb 08ch,08bh,090h,0d1h,0f2h,0f5h	; 0dc4
; sistema 24: No puedes. Llevas _. / 
	defb 0b1h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0d1h,0dfh,0b3h,093h,09ah,089h,09eh	; 0dca
	defb 08ch,0dfh,0a0h,0d1h,0f2h,0f5h	; 0dda
; sistema 25: Ya tienes _. / 
	defb 0a6h,09eh,0dfh,08bh,096h,09ah,091h,09ah,08ch,0dfh,0a0h,0d1h,0f2h,0f5h	; 0de0
; sistema 26: ¡No está a tu alcance! / 
	defb 0eeh,0b1h,090h,0dfh,09ah,08ch,08bh,0eah,0dfh,09eh,0dfh,08bh,08ah,0dfh,09eh,093h	; 0dee
	defb 09ch,09eh,091h,09ch,09ah,0deh,0f2h,0f5h	; 0dfe
; sistema 27: Llevas tantos cacharros que _ se te escapa de las manos. / 
	defb 0b3h,093h,09ah,089h,09eh,08ch,0dfh,08bh,09eh,091h,08bh,090h,08ch,0dfh,09ch,09eh	; 0e06
	defb 09ch,097h,09eh,08dh,08dh,090h,08ch,0dfh,08eh,08ah,09ah,0dfh,0a0h,0dfh,08ch,09ah	; 0e16
	defb 0dfh,08bh,09ah,0dfh,09ah,08ch,09ch,09eh,08fh,09eh,0dfh,09bh,09ah,0dfh,093h,09eh	; 0e26
	defb 08ch,0dfh,092h,09eh,091h,090h,08ch,0d1h,0f2h,0f5h	; 0e36
; sistema 28: Pero... ¡si no lo tienes! / 
	defb 0afh,09ah,08dh,090h,0d1h,0d1h,0d1h,0dfh,0eeh,08ch,096h,0dfh,091h,090h,0dfh,093h	; 0e40
	defb 090h,0dfh,08bh,096h,09ah,091h,09ah,08ch,0deh,0f2h,0f5h	; 0e50
; sistema 29: Ya llevas _. / 
	defb 0a6h,09eh,0dfh,093h,093h,09ah,089h,09eh,08ch,0dfh,0a0h,0d1h,0f2h,0f5h	; 0e5b
; sistema 30: S
	defb 0ach,0f5h	; 0e69
; sistema 31: N
	defb 0b1h,0f5h	; 0e6b
; sistema 32: más...
	defb 092h,0eah,08ch,0d1h,0d1h,0d1h,0f5h	; 0e6d
; sistema 33: / > 
	defb 0f2h,0c1h,0dfh,0f5h	; 0e74
; sistema 34: al 
	defb 09eh,093h,0dfh,0f5h	; 0e78
; sistema 35: El tiempo pasa... / 
	defb 0bah,093h,0dfh,08bh,096h,09ah,092h,08fh,090h,0dfh,08fh,09eh,08ch,09eh,0d1h,0d1h	; 0e7c
	defb 0d1h,0f2h,0f5h	; 0e8c
; sistema 36: Coges _. / 
	defb 0bch,090h,098h,09ah,08ch,0dfh,0a0h,0d1h,0f2h,0f5h	; 0e8f
; sistema 37: Te pones _. / 
	defb 0abh,09ah,0dfh,08fh,090h,091h,09ah,08ch,0dfh,0a0h,0d1h,0f2h,0f5h	; 0e99
; sistema 38: Te quitas _. / 
	defb 0abh,09ah,0dfh,08eh,08ah,096h,08bh,09eh,08ch,0dfh,0a0h,0d1h,0f2h,0f5h	; 0ea6
; sistema 39: Dejas _. / 
	defb 0bbh,09ah,095h,09eh,08ch,0dfh,0a0h,0d1h,0f2h,0f5h	; 0eb4
; sistema 40: No puedes ponerte _. / 
	defb 0b1h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,08fh,090h,091h,09ah,08dh,08bh	; 0ebe
	defb 09ah,0dfh,0a0h,0d1h,0f2h,0f5h	; 0ece
; sistema 41: No puedes quitarte _. / 
	defb 0b1h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,08eh,08ah,096h,08bh,09eh,08dh	; 0ed4
	defb 08bh,09ah,0dfh,0a0h,0d1h,0f2h,0f5h	; 0ee4
; sistema 42: No puedes quitarte _, porque tienes las manos llenas. / 
	defb 0b1h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,08eh,08ah,096h,08bh,09eh,08dh	; 0eeb
	defb 08bh,09ah,0dfh,0a0h,0d3h,0dfh,08fh,090h,08dh,08eh,08ah,09ah,0dfh,08bh,096h,09ah	; 0efb
	defb 091h,09ah,08ch,0dfh,093h,09eh,08ch,0dfh,092h,09eh,091h,090h,08ch,0dfh,093h,093h	; 0f0b
	defb 09ah,091h,09eh,08ch,0d1h,0f2h,0f5h	; 0f1b
; sistema 43: @ pesa demasiado y se escapa de las manos. / 
	defb 0bfh,0dfh,08fh,09ah,08ch,09eh,0dfh,09bh,09ah,092h,09eh,08ch,096h,09eh,09bh,090h	; 0f22
	defb 0dfh,086h,0dfh,08ch,09ah,0dfh,09ah,08ch,09ch,09eh,08fh,09eh,0dfh,09bh,09ah,0dfh	; 0f32
	defb 093h,09eh,08ch,0dfh,092h,09eh,091h,090h,08ch,0d1h,0f2h,0f5h	; 0f42
; sistema 44: @ está en 
	defb 0bfh,0dfh,09ah,08ch,08bh,0eah,0dfh,09ah,091h,0dfh,0f5h	; 0f4e
; sistema 45: / @ no está en 
	defb 0f2h,0bfh,0dfh,091h,090h,0dfh,09ah,08ch,08bh,0eah,0dfh,09ah,091h,0dfh,0f5h	; 0f59
; sistema 46: , 
	defb 0d3h,0dfh,0f5h	; 0f68
; sistema 47: y 
	defb 0dfh,086h,0dfh,0f5h	; 0f6b
; sistema 48: . 
	defb 0d1h,0dfh,0f5h	; 0f6f
; sistema 49: No tienes _. / 
	defb 0b1h,090h,0dfh,08bh,096h,09ah,091h,09ah,08ch,0dfh,0a0h,0d1h,0f2h,0f5h	; 0f72
; sistema 50: @ no lo llevas. / 
	defb 0bfh,0dfh,091h,090h,0dfh,093h,090h,0dfh,093h,093h,09ah,089h,09eh,08ch,0d1h,0f2h	; 0f80
	defb 0f5h	; 0f90
; sistema 51: . / 
	defb 0d1h,0f2h,0f5h	; 0f91
; sistema 52: No hay nada de eso en 
	defb 0b1h,090h,0dfh,097h,09eh,086h,0dfh,091h,09eh,09bh,09eh,0dfh,09bh,09ah,0dfh,09ah	; 0f94
	defb 08ch,090h,0dfh,09ah,091h,0dfh,0f5h	; 0fa4
; sistema 53: aire. / 
	defb 09eh,096h,08dh,09ah,0d1h,0f2h,0f5h	; 0fab
; sistema 54: C
	defb 0bch,0f5h	; 0fb2
; sistema 55: D
	defb 0bbh,0f5h	; 0fb4
; sistema 56: 
	defb 0f5h	; 0fb6
; sistema 57: Error de entrada/salida. / 
	defb 0bah,08dh,08dh,090h,08dh,0dfh,09bh,09ah,0dfh,09ah,091h,08bh,08dh,09eh,09bh,09eh	; 0fb7
	defb 0d0h,08ch,09eh,093h,096h,09bh,09eh,0d1h,0f2h,0f5h	; 0fc7
; sistema 58: 
	defb 0f5h	; 0fd1
; sistema 59: Nombre erróneo. / 
	defb 0b1h,090h,092h,09dh,08dh,09ah,0dfh,09ah,08dh,08dh,0e7h,091h,09ah,090h,0d1h,0f2h	; 0fd2
	defb 0f5h	; 0fe2
; sistema 60: Nombre del fichero:
	defb 0b1h,090h,092h,09dh,08dh,09ah,0dfh,09bh,09ah,093h,0dfh,099h,096h,09ch,097h,09ah	; 0fe3
	defb 08dh,090h,0c5h,0f5h	; 0ff3
; sistema 61: Prepara la cinta... / 
	defb 0afh,08dh,09ah,08fh,09eh,08dh,09eh,0dfh,093h,09eh,0dfh,09ch,096h,091h,08bh,09eh	; 0ff7
	defb 0d1h,0d1h,0d1h,0f2h,0f5h	; 1007
; sistema 62: ¿Cinta o Disco? (C/D)
	defb 0edh,0bch,096h,091h,08bh,09eh,0dfh,090h,0dfh,0bbh,096h,08ch,09ch,090h,0c0h,0dfh	; 100c
	defb 0d7h,0bch,0d0h,0bbh,0d6h,0f5h	; 101c
; sistema 63: 
	defb 0f5h	; 1022
; sistema 64: 
	defb 0f5h	; 1023
; sistema 65: .
	defb 0d1h,0f5h	; 1024
; sistema 66: Dirígete a alguien para hablar. / 
	defb 0bbh,096h,08dh,0e8h,098h,09ah,08bh,09ah,0dfh,09eh,0dfh,09eh,093h,098h,08ah,096h	; 1026
	defb 09ah,091h,0dfh,08fh,09eh,08dh,09eh,0dfh,097h,09eh,09dh,093h,09eh,08dh,0d1h,0f2h	; 1036
	defb 0f5h	; 1046
; sistema 67: s
	defb 08ch,0f5h	; 1047
; sistema 68: ".
	defb 0ddh,0d1h,0f5h	; 1049
; sistema 69: ". / 
	defb 0ddh,0d1h,0f2h,0f5h	; 104c
; sistema 70: Pero... si no está. / 
	defb 0afh,09ah,08dh,090h,0d1h,0d1h,0d1h,0dfh,08ch,096h,0dfh,091h,090h,0dfh,09ah,08ch	; 1050
	defb 08bh,0eah,0d1h,0f2h,0f5h	; 1060
; sistema 71: Bebes 
	defb 0bdh,09ah,09dh,09ah,08ch,0dfh,0f5h	; 1065
; sistema 72: Pero si no tengo eso
	defb 0afh,09ah,08dh,090h,0dfh,08ch,096h,0dfh,091h,090h,0dfh,08bh,09ah,091h,098h,090h	; 106c
	defb 0dfh,09ah,08ch,090h,0f5h	; 107c
; sistema 73: Ya está cerrad
	defb 0a6h,09eh,0dfh,09ah,08ch,08bh,0eah,0dfh,09ch,09ah,08dh,08dh,09eh,09bh,0f5h	; 1081
; sistema 74: te mira con extrañeza. / 
	defb 0dfh,08bh,09ah,0dfh,092h,096h,08dh,09eh,0dfh,09ch,090h,091h,0dfh,09ah,087h,08bh	; 1090
	defb 08dh,09eh,0e5h,09ah,085h,09eh,0d1h,0f2h,0f5h	; 10a0
; sistema 75: Está vací
	defb 0bah,08ch,08bh,0eah,0dfh,089h,09eh,09ch,0e8h,0f5h	; 10a9
; sistema 76: Ya has cogido una. / 
	defb 0a6h,09eh,0dfh,097h,09eh,08ch,0dfh,09ch,090h,098h,096h,09bh,090h,0dfh,08ah,091h	; 10b3
	defb 09eh,0d1h,0f2h,0f5h	; 10c3
; sistema 77: Ya has hecho una. / 
	defb 0a6h,09eh,0dfh,097h,09eh,08ch,0dfh,097h,09ah,09ch,097h,090h,0dfh,08ah,091h,09eh	; 10c7
	defb 0d1h,0f2h,0f5h	; 10d7
; sistema 78: Está vací
	defb 0bah,08ch,08bh,0eah,0dfh,089h,09eh,09ch,0e8h,0f5h	; 10da
; sistema 79: Dentro hay 
	defb 0bbh,09ah,091h,08bh,08dh,090h,0dfh,097h,09eh,086h,0dfh,0f5h	; 10e4
; sistema 80: ¡Ya has hecho eso! / 
	defb 0eeh,0a6h,09eh,0dfh,097h,09eh,08ch,0dfh,097h,09ah,09ch,097h,090h,0dfh,09ah,08ch	; 10f0
	defb 090h,0deh,0f2h,0f5h	; 1100
; sistema 81: @ no tiene nada especialmente interesante
	defb 0bfh,0dfh,091h,090h,0dfh,08bh,096h,09ah,091h,09ah,0dfh,091h,09eh,09bh,09eh,0dfh	; 1104
	defb 09ah,08ch,08fh,09ah,09ch,096h,09eh,093h,092h,09ah,091h,08bh,09ah,0dfh,096h,091h	; 1114
	defb 08bh,09ah,08dh,09ah,08ch,09eh,091h,08bh,09ah,0f5h	; 1124
; sistema 82: Tienes una intoxicación de aupa. Poco a poco pasas a mejor vida. / 
	defb 0abh,096h,09ah,091h,09ah,08ch,0dfh,08ah,091h,09eh,0dfh,096h,091h,08bh,090h,087h	; 112e
	defb 096h,09ch,09eh,09ch,096h,0e7h,091h,0dfh,09bh,09ah,0dfh,09eh,08ah,08fh,09eh,0d1h	; 113e
	defb 0dfh,0afh,090h,09ch,090h,0dfh,09eh,0dfh,08fh,090h,09ch,090h,0dfh,08fh,09eh,08ch	; 114e
	defb 09eh,08ch,0dfh,09eh,0dfh,092h,09ah,095h,090h,08dh,0dfh,089h,096h,09bh,09eh,0d1h	; 115e
	defb 0f2h,0f5h	; 116e
; sistema 83: Las fuerzas te abandonan. No puedes seguir nadando. Te ahogas. / 
	defb 0b3h,09eh,08ch,0dfh,099h,08ah,09ah,08dh,085h,09eh,08ch,0dfh,08bh,09ah,0dfh,09eh	; 1170
	defb 09dh,09eh,091h,09bh,090h,091h,09eh,091h,0d1h,0dfh,0b1h,090h,0dfh,08fh,08ah,09ah	; 1180
	defb 09bh,09ah,08ch,0dfh,08ch,09ah,098h,08ah,096h,08dh,0dfh,091h,09eh,09bh,09eh,091h	; 1190
	defb 09bh,090h,0d1h,0dfh,0abh,09ah,0dfh,09eh,097h,090h,098h,09eh,08ch,0d1h,0f2h,0f5h	; 11a0
; sistema 84: ¡Ya lo estás haciendo! / 
	defb 0eeh,0a6h,09eh,0dfh,093h,090h,0dfh,09ah,08ch,08bh,0eah,08ch,0dfh,097h,09eh,09ch	; 11b0
	defb 096h,09ah,091h,09bh,090h,0deh,0f2h,0f5h	; 11c0
; sistema 85: ¿Cuál? / 
	defb 0dfh,0edh,0bch,08ah,0eah,093h,0c0h,0f2h,0f5h	; 11c8
; sistema 86: @ no cabe en
	defb 0bfh,0dfh,091h,090h,0dfh,09ch,09eh,09dh,09ah,0dfh,09ah,091h,0f5h	; 11d1
; sistema 87: _.
	defb 0dfh,0a0h,0d1h,0f5h	; 11de
; sistema 88: _
	defb 0a0h,0f5h	; 11e2
; sistema 89: 
	defb 0f5h	; 11e4
; sistema 90: n
	defb 091h,0f5h	; 11e5
; sistema 91: ¿A qué? / 
	defb 0edh,0beh,0dfh,08eh,08ah,0e9h,0c0h,0f2h,0f5h	; 11e7
; sistema 92: ¿De qué? / 
	defb 0edh,0bbh,09ah,0dfh,08eh,08ah,0e9h,0c0h,0f2h,0f5h	; 11f0
; sistema 93: Abres _. / 
	defb 0beh,09dh,08dh,09ah,08ch,0dfh,0a0h,0d1h,0f2h,0f5h	; 11fa
; sistema 94: 
	defb 0f5h	; 1204
; sistema 95: Cierras _. / 
	defb 0bch,096h,09ah,08dh,08dh,09eh,08ch,0dfh,0a0h,0d1h,0f2h,0f5h	; 1205
; sistema 96: No le ves nada de particular. / 
	defb 0b1h,090h,0dfh,093h,09ah,0dfh,089h,09ah,08ch,0dfh,091h,09eh,09bh,09eh,0dfh,09bh	; 1211
	defb 09ah,0dfh,08fh,09eh,08dh,08bh,096h,09ch,08ah,093h,09eh,08dh,0d1h,0f2h,0f5h	; 1221
; sistema 97: Dando un salto te lanzas al vacío. /  / 
	defb 0bbh,09eh,091h,09bh,090h,0dfh,08ah,091h,0dfh,08ch,09eh,093h,08bh,090h,0dfh,08bh	; 1230
	defb 09ah,0dfh,093h,09eh,091h,085h,09eh,08ch,0dfh,09eh,093h,0dfh,089h,09eh,09ch,0e8h	; 1240
	defb 090h,0d1h,0f2h,0f2h,0f5h	; 1250
; sistema 98: Está cerrad
	defb 0bah,08ch,08bh,0eah,0dfh,09ch,09ah,08dh,08dh,09eh,09bh,0f5h	; 1255
; sistema 99: 
	defb 0f5h	; 1261
; sistema 100: _.
	defb 0a0h,0d1h,0f5h	; 1262
; sistema 101: _. / 
	defb 0a0h,0d1h,0f2h,0f5h	; 1265
; sistema 102: a
	defb 09eh,0f5h	; 1269
; sistema 103: o
	defb 090h,0f5h	; 126b
; sistema 104: @ está cerrad
	defb 0bfh,0dfh,09ah,08ch,08bh,0eah,0dfh,09ch,09ah,08dh,08dh,09eh,09bh,0f5h	; 126d
; sistema 105: 
	defb 0f5h	; 127b
; sistema 106: Parece que no te encuentras muy bien. / 
	defb 0afh,09eh,08dh,09ah,09ch,09ah,0dfh,08eh,08ah,09ah,0dfh,091h,090h,0dfh,08bh,09ah	; 127c
	defb 0dfh,09ah,091h,09ch,08ah,09ah,091h,08bh,08dh,09eh,08ch,0dfh,092h,08ah,086h,0dfh	; 128c
	defb 09dh,096h,09ah,091h,0d1h,0f2h,0f5h	; 129c
; sistema 107: Te encuentras francamente mal. / 
	defb 0abh,09ah,0dfh,09ah,091h,09ch,08ah,09ah,091h,08bh,08dh,09eh,08ch,0dfh,099h,08dh	; 12a3
	defb 09eh,091h,09ch,09eh,092h,09ah,091h,08bh,09ah,0dfh,092h,09eh,093h,0d1h,0f2h,0f5h	; 12b3
; sistema 108: 
	defb 0f5h	; 12c3
; sistema 109: dice: "
	defb 0dfh,09bh,096h,09ch,09ah,0c5h,0dfh,0ddh,0f5h	; 12c4
; sistema 110: a _
	defb 09eh,0dfh,0a0h,0f5h	; 12cd
; sistema 111: @ no me interesa
	defb 0bfh,0dfh,091h,090h,0dfh,092h,09ah,0dfh,096h,091h,08bh,09ah,08dh,09ah,08ch,09eh	; 12d1
	defb 0f5h	; 12e1
; sistema 112: .{12}{11}
	defb 0d1h,0f3h,0f4h,0f5h	; 12e2
; sistema 113: te da _. 
	defb 0dfh,08bh,09ah,0dfh,09bh,09eh,0dfh,0a0h,0d1h,0dfh,0f5h	; 12e6
; sistema 114: te dice: "
	defb 0dfh,08bh,09ah,0dfh,09bh,096h,09ch,09ah,0c5h,0dfh,0ddh,0f5h	; 12f1
; sistema 115: 
	defb 0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh	; 12fd
	defb 0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0f5h	; 130d
; sistema 116: ¡Ni hablar! / 
	defb 0eeh,0b1h,096h,0dfh,097h,09eh,09dh,093h,09eh,08dh,0deh,0f2h,0f5h	; 1315
; sistema 117: Gracias
	defb 0b8h,08dh,09eh,09ch,096h,09eh,08ch,0f5h	; 1322
; sistema 118: 
	defb 0f5h	; 132a
; sistema 119: Ya está abiert
	defb 0a6h,09eh,0dfh,09ah,08ch,08bh,0eah,0dfh,09eh,09dh,096h,09ah,08dh,08bh,0f5h	; 132b
; sistema 120: te ignora
	defb 0dfh,08bh,09ah,0dfh,096h,098h,091h,090h,08dh,09eh,0f5h	; 133a
; sistema 121: se come el gusano
	defb 0dfh,08ch,09ah,0dfh,09ch,090h,092h,09ah,0dfh,09ah,093h,0dfh,098h,08ah,08ch,09eh	; 1345
	defb 091h,090h,0f5h	; 1355
; sistema 122: no se muestra muy entusiasmado por _
	defb 0dfh,091h,090h,0dfh,08ch,09ah,0dfh,092h,08ah,09ah,08ch,08bh,08dh,09eh,0dfh,092h	; 1358
	defb 08ah,086h,0dfh,09ah,091h,08bh,08ah,08ch,096h,09eh,08ch,092h,09eh,09bh,090h,0dfh	; 1368
	defb 08fh,090h,08dh,0dfh,0a0h,0f5h	; 1378
; sistema 123: huye despavorido
	defb 0dfh,097h,08ah,086h,09ah,0dfh,09bh,09ah,08ch,08fh,09eh,089h,090h,08dh,096h,09bh	; 137e
	defb 090h,0f5h	; 138e
; sistema 124: 
	defb 0f5h	; 1390
; sistema 125: Está abiert
	defb 0bah,08ch,08bh,0eah,0dfh,09eh,09dh,096h,09ah,08dh,08bh,0f5h	; 1391
; sistema 126: ¿Cómo? / 
	defb 0dfh,0edh,0bch,0e7h,092h,090h,0c0h,0f2h,0f5h	; 139d
; sistema 127: No te entiende. / 
	defb 0b1h,090h,0dfh,08bh,09ah,0dfh,09ah,091h,08bh,096h,09ah,091h,09bh,09ah,0d1h,0f2h	; 13a6
	defb 0f5h	; 13b6
; sistema 128: alrededor 
	defb 09eh,093h,08dh,09ah,09bh,09ah,09bh,090h,08dh,0dfh,0f5h	; 13b7
; sistema 129: d
	defb 09bh,0f5h	; 13c2
; sistema 130: Te zampas _. / 
	defb 0abh,09ah,0dfh,085h,09eh,092h,08fh,09eh,08ch,0dfh,0a0h,0d1h,0f2h,0f5h	; 13c4
; sistema 131: ¡Iaahg! Vaya porquería de sabor. / 
	defb 0eeh,0b6h,09eh,09eh,097h,098h,0deh,0dfh,0a9h,09eh,086h,09eh,0dfh,08fh,090h,08dh	; 13d2
	defb 08eh,08ah,09ah,08dh,0e8h,09eh,0dfh,09bh,09ah,0dfh,08ch,09eh,09dh,090h,08dh,0d1h	; 13e2
	defb 0f2h,0f5h	; 13f2
; sistema 132: No puedes. Llevas muchos trastos. / 
	defb 0b1h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0d1h,0dfh,0b3h,093h,09ah,089h,09eh	; 13f4
	defb 08ch,0dfh,092h,08ah,09ch,097h,090h,08ch,0dfh,08bh,08dh,09eh,08ch,08bh,090h,08ch	; 1404
	defb 0d1h,0f2h,0f5h	; 1414
; sistema 133: 
	defb 0f5h	; 1417
; sistema 134: 
	defb 0f5h	; 1418
; sistema 135: De nada
	defb 0bbh,09ah,0dfh,091h,09eh,09bh,09eh,0f5h	; 1419
; sistema 136: 
	defb 0f5h	; 1421
; sistema 137: No hay ninguna salida
	defb 0b1h,090h,0dfh,097h,09eh,086h,0dfh,091h,096h,091h,098h,08ah,091h,09eh,0dfh,08ch	; 1422
	defb 09eh,093h,096h,09bh,09eh,0f5h	; 1432
; sistema 138: Las salidas posibles son 
	defb 0b3h,09eh,08ch,0dfh,08ch,09eh,093h,096h,09bh,09eh,08ch,0dfh,08fh,090h,08ch,096h	; 1438
	defb 09dh,093h,09ah,08ch,0dfh,08ch,090h,091h,0dfh,0f5h	; 1448
; sistema 139: . / 
	defb 0d1h,0f2h,0f5h	; 1452
; sistema 140: , 
	defb 0d3h,0dfh,0f5h	; 1455
; sistema 141: y 
	defb 0dfh,086h,0dfh,0f5h	; 1458
; sistema 142: La única salida es 
	defb 0b3h,09eh,0dfh,0e6h,091h,096h,09ch,09eh,0dfh,08ch,09eh,093h,096h,09bh,09eh,0dfh	; 145c
	defb 09ah,08ch,0dfh,0f5h	; 146c
; sistema 143: Norte
	defb 0b1h,090h,08dh,08bh,09ah,0f5h	; 1470
; sistema 144: Sur
	defb 0ach,08ah,08dh,0f5h	; 1476
; sistema 145: Este
	defb 0bah,08ch,08bh,09ah,0f5h	; 147a
; sistema 146: Oeste
	defb 0b0h,09ah,08ch,08bh,09ah,0f5h	; 147f
; sistema 147: Noreste
	defb 0b1h,090h,08dh,09ah,08ch,08bh,09ah,0f5h	; 1485
; sistema 148: Noroeste
	defb 0b1h,090h,08dh,090h,09ah,08ch,08bh,09ah,0f5h	; 148d
; sistema 149: Sureste
	defb 0ach,08ah,08dh,09ah,08ch,08bh,09ah,0f5h	; 1496
; sistema 150: Suroeste
	defb 0ach,08ah,08dh,090h,09ah,08ch,08bh,09ah,0f5h	; 149e
; sistema 151: subir
	defb 08ch,08ah,09dh,096h,08dh,0f5h	; 14a7
; sistema 152: bajar
	defb 09dh,09eh,095h,09eh,08dh,0f5h	; 14ad
; sistema 153: entrar
	defb 09ah,091h,08bh,08dh,09eh,08dh,0f5h	; 14b3
; sistema 154: salir
	defb 08ch,09eh,093h,096h,08dh,0f5h	; 14ba
; sistema 155: saltar
	defb 08ch,09eh,093h,08bh,09eh,08dh,0f5h	; 14c0
; sistema 156: Aquí está 
	defb 0beh,08eh,08ah,0e8h,0dfh,09ah,08ch,08bh,0eah,0dfh,0f5h	; 14c7
; sistema 157: Aquí están 
	defb 0beh,08eh,08ah,0e8h,0dfh,09ah,08ch,08bh,0eah,091h,0dfh,0f5h	; 14d2
; sistema 158: . 
	defb 0d1h,0dfh,0f5h	; 14de
; sistema 159: , 
	defb 0d3h,0dfh,0f5h	; 14e1
; sistema 160: y 
	defb 0dfh,086h,0dfh,0f5h	; 14e4
; sistema 161: Hablas con 
	defb 0b7h,09eh,09dh,093h,09eh,08ch,0dfh,09ch,090h,091h,0dfh,0f5h	; 14e8
; sistema 162: Cipactli
	defb 0bch,096h,08fh,09eh,09ch,08bh,093h,096h,0f5h	; 14f4
; sistema 163: Kuill
	defb 0b4h,08ah,096h,093h,093h,0f5h	; 14fd
; sistema 164: Un indio con un machete. / 
	defb 0aah,091h,0dfh,096h,091h,09bh,096h,090h,0dfh,09ch,090h,091h,0dfh,08ah,091h,0dfh	; 1503
	defb 092h,09eh,09ch,097h,09ah,08bh,09ah,0d1h,0f2h,0f5h	; 1513
; sistema 165: Lorus Tropicalis mareado. / 
	defb 0b3h,090h,08dh,08ah,08ch,0dfh,0abh,08dh,090h,08fh,096h,09ch,09eh,093h,096h,08ch	; 151d
	defb 0dfh,092h,09eh,08dh,09ah,09eh,09bh,090h,0d1h,0f2h,0f5h	; 152d
; sistema 166: Está debajo del banco y bastante deteriorado
	defb 0bah,08ch,08bh,0eah,0dfh,09bh,09ah,09dh,09eh,095h,090h,0dfh,09bh,09ah,093h,0dfh	; 1538
	defb 09dh,09eh,091h,09ch,090h,0dfh,086h,0dfh,09dh,09eh,08ch,08bh,09eh,091h,08bh,09ah	; 1548
	defb 0dfh,09bh,09ah,08bh,09ah,08dh,096h,090h,08dh,09eh,09bh,090h,0f5h	; 1558
; sistema 167: Caña de bambú
	defb 0bch,09eh,0e5h,09eh,0dfh,09bh,09ah,0dfh,09dh,09eh,092h,09dh,0e6h,0f5h	; 1565
; sistema 168: Palo con pala
	defb 0afh,09eh,093h,090h,0dfh,09ch,090h,091h,0dfh,08fh,09eh,093h,09eh,0f5h	; 1573
; sistema 169: 
	defb 0f5h	; 1581
; sistema 170: Está hecha de cáñamo trenzado
	defb 0bah,08ch,08bh,0eah,0dfh,097h,09ah,09ch,097h,09eh,0dfh,09bh,09ah,0dfh,09ch,0eah	; 1582
	defb 0e5h,09eh,092h,090h,0dfh,08bh,08dh,09ah,091h,085h,09eh,09bh,090h,0f5h	; 1592
; sistema 171: Cucurbitácea tropical. Está pocha
	defb 0bch,08ah,09ch,08ah,08dh,09dh,096h,08bh,0eah,09ch,09ah,09eh,0dfh,08bh,08dh,090h	; 15a0
	defb 08fh,096h,09ch,09eh,093h,0d1h,0dfh,0bah,08ch,08bh,0eah,0dfh,08fh,090h,09ch,097h	; 15b0
	defb 09eh,0f5h	; 15c0
; sistema 172: Regordete y ondulante
	defb 0adh,09ah,098h,090h,08dh,09bh,09ah,08bh,09ah,0dfh,086h,0dfh,090h,091h,09bh,08ah	; 15c2
	defb 093h,09eh,091h,08bh,09ah,0f5h	; 15d2
; sistema 173: Pone: El portador es el dueño de la Yucatana
	defb 0afh,090h,091h,09ah,0c5h,0dfh,0bah,093h,0dfh,08fh,090h,08dh,08bh,09eh,09bh,090h	; 15d8
	defb 08dh,0dfh,09ah,08ch,0dfh,09ah,093h,0dfh,09bh,08ah,09ah,0e5h,090h,0dfh,09bh,09ah	; 15e8
	defb 0dfh,093h,09eh,0dfh,0a6h,08ah,09ch,09eh,08bh,09eh,091h,09eh,0f5h	; 15f8
; sistema 174: De hilos trenzados. Bastante rota
	defb 0bbh,09ah,0dfh,097h,096h,093h,090h,08ch,0dfh,08bh,08dh,09ah,091h,085h,09eh,09bh	; 1605
	defb 090h,08ch,0d1h,0dfh,0bdh,09eh,08ch,08bh,09eh,091h,08bh,09ah,0dfh,08dh,090h,08bh	; 1615
	defb 09eh,0f5h	; 1625
; sistema 175: Es una esfera de un extraño material
	defb 0bah,08ch,0dfh,08ah,091h,09eh,0dfh,09ah,08ch,099h,09ah,08dh,09eh,0dfh,09bh,09ah	; 1627
	defb 0dfh,08ah,091h,0dfh,09ah,087h,08bh,08dh,09eh,0e5h,090h,0dfh,092h,09eh,08bh,09ah	; 1637
	defb 08dh,096h,09eh,093h,0f5h	; 1647
; sistema 176: ¿Tirar _? 
	defb 0edh,0abh,096h,08dh,09eh,08dh,0dfh,0a0h,0c0h,0dfh,0f5h	; 164c
; sistema 177: e _
	defb 09ah,0dfh,0a0h,0f5h	; 1657
; sistema 178: La púa se impregna del jugo de la fruta. / 
	defb 0b3h,09eh,0dfh,08fh,0e6h,09eh,0dfh,08ch,09ah,0dfh,096h,092h,08fh,08dh,09ah,098h	; 165b
	defb 091h,09eh,0dfh,09bh,09ah,093h,0dfh,095h,08ah,098h,090h,0dfh,09bh,09ah,0dfh,093h	; 166b
	defb 09eh,0dfh,099h,08dh,08ah,08bh,09eh,0d1h,0f2h,0f5h	; 167b
; sistema 179: Inmolas salvajemente al pobre gusano. / 
	defb 0b6h,091h,092h,090h,093h,09eh,08ch,0dfh,08ch,09eh,093h,089h,09eh,095h,09ah,092h	; 1685
	defb 09ah,091h,08bh,09ah,0dfh,09eh,093h,0dfh,08fh,090h,09dh,08dh,09ah,0dfh,098h,08ah	; 1695
	defb 08ch,09eh,091h,090h,0d1h,0f2h,0f5h	; 16a5
; sistema 180: Ni hablar
	defb 0b1h,096h,0dfh,097h,09eh,09dh,093h,09eh,08dh,0f5h	; 16ac
; sistema 181: Mojado. / 
	defb 0b2h,090h,095h,09eh,09bh,090h,0d1h,0f2h,0f5h	; 16b6
; sistema 182: te mira extrañado y
	defb 0dfh,08bh,09ah,0dfh,092h,096h,08dh,09eh,0dfh,09ah,087h,08bh,08dh,09eh,0e5h,09eh	; 16bf
	defb 09bh,090h,0dfh,086h,0f5h	; 16cf
; sistema 183: Lo que usted diga, patroncito
	defb 0b3h,090h,0dfh,08eh,08ah,09ah,0dfh,08ah,08ch,08bh,09ah,09bh,0dfh,09bh,096h,098h	; 16d4
	defb 09eh,0d3h,0dfh,08fh,09eh,08bh,08dh,090h,091h,09ch,096h,08bh,090h,0f5h	; 16e4
; sistema 184: "¡Qué loco está usted, patroncito" dice el indio con una maliciosa sonrisa. / 
	defb 0ddh,0eeh,0aeh,08ah,0e9h,0dfh,093h,090h,09ch,090h,0dfh,09ah,08ch,08bh,0eah,0dfh	; 16f2
	defb 08ah,08ch,08bh,09ah,09bh,0d3h,0dfh,08fh,09eh,08bh,08dh,090h,091h,09ch,096h,08bh	; 1702
	defb 090h,0ddh,0dfh,09bh,096h,09ch,09ah,0dfh,09ah,093h,0dfh,096h,091h,09bh,096h,090h	; 1712
	defb 0dfh,09ch,090h,091h,0dfh,08ah,091h,09eh,0dfh,092h,09eh,093h,096h,09ch,096h,090h	; 1722
	defb 08ch,09eh,0dfh,08ch,090h,091h,08dh,096h,08ch,09eh,0d1h,0f2h,0f5h	; 1732
; sistema 185: De la cuenta del Imix cuelga
	defb 0bbh,09ah,0dfh,093h,09eh,0dfh,09ch,08ah,09ah,091h,08bh,09eh,0dfh,09bh,09ah,093h	; 173f
	defb 0dfh,0b6h,092h,096h,087h,0dfh,09ch,08ah,09ah,093h,098h,09eh,0f5h	; 174f
; sistema 186: Son 10 cuentas unidas electromágicamente
	defb 0ach,090h,091h,0dfh,0ceh,0cfh,0dfh,09ch,08ah,09ah,091h,08bh,09eh,08ch,0dfh,08ah	; 175c
	defb 091h,096h,09bh,09eh,08ch,0dfh,09ah,093h,09ah,09ch,08bh,08dh,090h,092h,0eah,098h	; 176c
	defb 096h,09ch,09eh,092h,09ah,091h,08bh,09ah,0f5h	; 177c
; sistema 187: Un afilado pedazo de obsidiana
	defb 0aah,091h,0dfh,09eh,099h,096h,093h,09eh,09bh,090h,0dfh,08fh,09ah,09bh,09eh,085h	; 1785
	defb 090h,0dfh,09bh,09ah,0dfh,090h,09dh,08ch,096h,09bh,096h,09eh,091h,09eh,0f5h	; 1795
; sistema 188: Obsidiana atada con lianas a un mango de madera
	defb 0b0h,09dh,08ch,096h,09bh,096h,09eh,091h,09eh,0dfh,09eh,08bh,09eh,09bh,09eh,0dfh	; 17a4
	defb 09ch,090h,091h,0dfh,093h,096h,09eh,091h,09eh,08ch,0dfh,09eh,0dfh,08ah,091h,0dfh	; 17b4
	defb 092h,09eh,091h,098h,090h,0dfh,09bh,09ah,0dfh,092h,09eh,09bh,09ah,08dh,09eh,0f5h	; 17c4
; sistema 189: Una Curarem parecida a una uva
	defb 0aah,091h,09eh,0dfh,0bch,08ah,08dh,09eh,08dh,09ah,092h,0dfh,08fh,09eh,08dh,09ah	; 17d4
	defb 09ch,096h,09bh,09eh,0dfh,09eh,0dfh,08ah,091h,09eh,0dfh,08ah,089h,09eh,0f5h	; 17e4
; sistema 190: Punzante
	defb 0afh,08ah,091h,085h,09eh,091h,08bh,09ah,0f5h	; 17f3
; sistema 191: La púa de cactus atraviesa la fruta
	defb 0b3h,09eh,0dfh,08fh,0e6h,09eh,0dfh,09bh,09ah,0dfh,09ch,09eh,09ch,08bh,08ah,08ch	; 17fc
	defb 0dfh,09eh,08bh,08dh,09eh,089h,096h,09ah,08ch,09eh,0dfh,093h,09eh,0dfh,099h,08dh	; 180c
	defb 08ah,08bh,09eh,0f5h	; 181c
; sistema 192: Corto palo con una ranura en un extremo
	defb 0bch,090h,08dh,08bh,090h,0dfh,08fh,09eh,093h,090h,0dfh,09ch,090h,091h,0dfh,08ah	; 1820
	defb 091h,09eh,0dfh,08dh,09eh,091h,08ah,08dh,09eh,0dfh,09ah,091h,0dfh,08ah,091h,0dfh	; 1830
	defb 09ah,087h,08bh,08dh,09ah,092h,090h,0f5h	; 1840
; sistema 193: Un bejuco flexible
	defb 0aah,091h,0dfh,09dh,09ah,095h,08ah,09ch,090h,0dfh,099h,093h,09ah,087h,096h,09dh	; 1848
	defb 093h,09ah,0f5h	; 1858
; sistema 194: Es un largo palo con una punta muy aguzada
	defb 0bah,08ch,0dfh,08ah,091h,0dfh,093h,09eh,08dh,098h,090h,0dfh,08fh,09eh,093h,090h	; 185b
	defb 0dfh,09ch,090h,091h,0dfh,08ah,091h,09eh,0dfh,08fh,08ah,091h,08bh,09eh,0dfh,092h	; 186b
	defb 08ah,086h,0dfh,09eh,098h,08ah,085h,09eh,09bh,09eh,0f5h	; 187b
; sistema 195: Sigue haciendo tilín
	defb 0ach,096h,098h,08ah,09ah,0dfh,097h,09eh,09ch,096h,09ah,091h,09bh,090h,0dfh,08bh	; 1886
	defb 096h,093h,0e8h,091h,0f5h	; 1896
; sistema 196: Ves un cadaver de felino
	defb 0a9h,09ah,08ch,0dfh,08ah,091h,0dfh,09ch,09eh,09bh,09eh,089h,09ah,08dh,0dfh,09bh	; 189b
	defb 09ah,0dfh,099h,09ah,093h,096h,091h,090h,0f5h	; 18ab
; sistema 197: Un espectáculo francamente desagradable. Un amasijo de tendones y músculos empapados en sangre y que ya empieza a atraer algunas moscas
; verdosas
	defb 0aah,091h,0dfh,09ah,08ch,08fh,09ah,09ch,08bh,0eah,09ch,08ah,093h,090h,0dfh,099h	; 18b4
	defb 08dh,09eh,091h,09ch,09eh,092h,09ah,091h,08bh,09ah,0dfh,09bh,09ah,08ch,09eh,098h	; 18c4
	defb 08dh,09eh,09bh,09eh,09dh,093h,09ah,0d1h,0dfh,0aah,091h,0dfh,09eh,092h,09eh,08ch	; 18d4
	defb 096h,095h,090h,0dfh,09bh,09ah,0dfh,08bh,09ah,091h,09bh,090h,091h,09ah,08ch,0dfh	; 18e4
	defb 086h,0dfh,092h,0e6h,08ch,09ch,08ah,093h,090h,08ch,0dfh,09ah,092h,08fh,09eh,08fh	; 18f4
	defb 09eh,09bh,090h,08ch,0dfh,09ah,091h,0dfh,08ch,09eh,091h,098h,08dh,09ah,0dfh,086h	; 1904
	defb 0dfh,08eh,08ah,09ah,0dfh,086h,09eh,0dfh,09ah,092h,08fh,096h,09ah,085h,09eh,0dfh	; 1914
	defb 09eh,0dfh,09eh,08bh,08dh,09eh,09ah,08dh,0dfh,09eh,093h,098h,08ah,091h,09eh,08ch	; 1924
	defb 0dfh,092h,090h,08ch,09ch,09eh,08ch,0dfh,089h,09ah,08dh,09bh,090h,08ch,09eh,08ch	; 1934
	defb 0f5h	; 1944
; sistema 198: Es un monocadaver
	defb 0bah,08ch,0dfh,08ah,091h,0dfh,092h,090h,091h,090h,09ch,09eh,09bh,09eh,089h,09ah	; 1945
	defb 08dh,0f5h	; 1955
; sistema 199: Un espectáculo francamente desagradable. Un amasijo de tendones y músculos empapados en sangre y que ya empieza a atraer algunas moscas
; verdosas
	defb 0aah,091h,0dfh,09ah,08ch,08fh,09ah,09ch,08bh,0eah,09ch,08ah,093h,090h,0dfh,099h	; 1957
	defb 08dh,09eh,091h,09ch,09eh,092h,09ah,091h,08bh,09ah,0dfh,09bh,09ah,08ch,09eh,098h	; 1967
	defb 08dh,09eh,09bh,09eh,09dh,093h,09ah,0d1h,0dfh,0aah,091h,0dfh,09eh,092h,09eh,08ch	; 1977
	defb 096h,095h,090h,0dfh,09bh,09ah,0dfh,08bh,09ah,091h,09bh,090h,091h,09ah,08ch,0dfh	; 1987
	defb 086h,0dfh,092h,0e6h,08ch,09ch,08ah,093h,090h,08ch,0dfh,09ah,092h,08fh,09eh,08fh	; 1997
	defb 09eh,09bh,090h,08ch,0dfh,09ah,091h,0dfh,08ch,09eh,091h,098h,08dh,09ah,0dfh,086h	; 19a7
	defb 0dfh,08eh,08ah,09ah,0dfh,086h,09eh,0dfh,09ah,092h,08fh,096h,09ah,085h,09eh,0dfh	; 19b7
	defb 09eh,0dfh,09eh,08bh,08dh,09eh,09ah,08dh,0dfh,09eh,093h,098h,08ah,091h,09eh,08ch	; 19c7
	defb 0dfh,092h,090h,08ch,09ch,09eh,08ch,0dfh,089h,09ah,08dh,09bh,090h,08ch,09eh,08ch	; 19d7
	defb 0f5h	; 19e7
; sistema 200: Es una bella piel moteada
	defb 0bah,08ch,0dfh,08ah,091h,09eh,0dfh,09dh,09ah,093h,093h,09eh,0dfh,08fh,096h,09ah	; 19e8
	defb 093h,0dfh,092h,090h,08bh,09ah,09eh,09bh,09eh,0f5h	; 19f8
; sistema 201: Es una monada de piel
	defb 0bah,08ch,0dfh,08ah,091h,09eh,0dfh,092h,090h,091h,09eh,09bh,09eh,0dfh,09bh,09ah	; 1a02
	defb 0dfh,08fh,096h,09ah,093h,0f5h	; 1a12
; sistema 202: Presenta una superficie áspera y desigual
	defb 0afh,08dh,09ah,08ch,09ah,091h,08bh,09eh,0dfh,08ah,091h,09eh,0dfh,08ch,08ah,08fh	; 1a18
	defb 09ah,08dh,099h,096h,09ch,096h,09ah,0dfh,0eah,08ch,08fh,09ah,08dh,09eh,0dfh,086h	; 1a28
	defb 0dfh,09bh,09ah,08ch,096h,098h,08ah,09eh,093h,0f5h	; 1a38
; sistema 203: Su superficie es lisa y suave
	defb 0ach,08ah,0dfh,08ch,08ah,08fh,09ah,08dh,099h,096h,09ch,096h,09ah,0dfh,09ah,08ch	; 1a42
	defb 0dfh,093h,096h,08ch,09eh,0dfh,086h,0dfh,08ch,08ah,09eh,089h,09ah,0f5h	; 1a52
; sistema 204: Es un tronco muy recto
	defb 0bah,08ch,0dfh,08ah,091h,0dfh,08bh,08dh,090h,091h,09ch,090h,0dfh,092h,08ah,086h	; 1a60
	defb 0dfh,08dh,09ah,09ch,08bh,090h,0f5h	; 1a70
; sistema 205: Tiene un diámetro considerable
	defb 0abh,096h,09ah,091h,09ah,0dfh,08ah,091h,0dfh,09bh,096h,0eah,092h,09ah,08bh,08dh	; 1a77
	defb 090h,0dfh,09ch,090h,091h,08ch,096h,09bh,09ah,08dh,09eh,09dh,093h,09ah,0f5h	; 1a87
; sistema 206: l Viento
	defb 093h,0dfh,0a9h,096h,09ah,091h,08bh,090h,0f5h	; 1a96
; sistema 207: una Casa
	defb 0dfh,08ah,091h,09eh,0dfh,0bch,09eh,08ch,09eh,0f5h	; 1a9f
; sistema 208: un Lagarto
	defb 0dfh,08ah,091h,0dfh,0b3h,09eh,098h,09eh,08dh,08bh,090h,0f5h	; 1aa9
; sistema 209: una Serpiente
	defb 0dfh,08ah,091h,09eh,0dfh,0ach,09ah,08dh,08fh,096h,09ah,091h,08bh,09ah,0f5h	; 1ab5
; sistema 210: una Calavera
	defb 0dfh,08ah,091h,09eh,0dfh,0bch,09eh,093h,09eh,089h,09ah,08dh,09eh,0f5h	; 1ac4
; sistema 211: un Ciervo
	defb 0dfh,08ah,091h,0dfh,0bch,096h,09ah,08dh,089h,090h,0f5h	; 1ad2
; sistema 212: un Conejo
	defb 0dfh,08ah,091h,0dfh,0bch,090h,091h,09ah,095h,090h,0f5h	; 1add
; sistema 213: l Agua
	defb 093h,0dfh,0beh,098h,08ah,09eh,0f5h	; 1ae8
; sistema 214: Es una balsa hecha con 
	defb 0bah,08ch,0dfh,08ah,091h,09eh,0dfh,09dh,09eh,093h,08ch,09eh,0dfh,097h,09ah,09ch	; 1aef
	defb 097h,09eh,0dfh,09ch,090h,091h,0dfh,0f5h	; 1aff
; sistema 215: ¿Cómo? / 
	defb 0edh,0bch,0e7h,092h,090h,0c0h,0f2h,0f5h	; 1b07

; ===== LOS MENSAJES DEL SISTEMA: donde esta cada texto =====
DATA_mensajes_del_sistema:
; donde empieza cada uno
	defw 00cb0h,00cb1h,00cc5h,00cc6h,00ccdh,00cd0h,00cd1h,00cf0h	; 1b0f
	defw 00cfbh,00d0fh,00d17h,00d28h,00d37h,00d41h,00d61h,00d6ah	; 1b1f
	defw 00d71h,00d72h,00d7ah,00d88h,00d89h,00db2h,00db3h,00db4h	; 1b2f
	defw 00dcah,00de0h,00deeh,00e06h,00e40h,00e5bh,00e69h,00e6bh	; 1b3f
	defw 00e6dh,00e74h,00e78h,00e7ch,00e8fh,00e99h,00ea6h,00eb4h	; 1b4f
	defw 00ebeh,00ed4h,00eebh,00f22h,00f4eh,00f59h,00f68h,00f6bh	; 1b5f
	defw 00f6fh,00f72h,00f80h,00f91h,00f94h,00fabh,00fb2h,00fb4h	; 1b6f
	defw 00fb6h,00fb7h,00fd1h,00fd2h,00fe3h,00ff7h,0100ch,01022h	; 1b7f
	defw 01023h,01024h,01026h,01047h,01049h,0104ch,01050h,01065h	; 1b8f
	defw 0106ch,01081h,01090h,010a9h,010b3h,010c7h,010dah,010e4h	; 1b9f
	defw 010f0h,01104h,0112eh,01170h,011b0h,011c8h,011d1h,011deh	; 1baf
	defw 011e2h,011e4h,011e5h,011e7h,011f0h,011fah,01204h,01205h	; 1bbf
	defw 01211h,01230h,01255h,01261h,01262h,01265h,01269h,0126bh	; 1bcf
	defw 0126dh,0127bh,0127ch,012a3h,012c3h,012c4h,012cdh,012d1h	; 1bdf
	defw 012e2h,012e6h,012f1h,012fdh,01315h,01322h,0132ah,0132bh	; 1bef
	defw 0133ah,01345h,01358h,0137eh,01390h,01391h,0139dh,013a6h	; 1bff
	defw 013b7h,013c2h,013c4h,013d2h,013f4h,01417h,01418h,01419h	; 1c0f
	defw 01421h,01422h,01438h,01452h,01455h,01458h,0145ch,01470h	; 1c1f
	defw 01476h,0147ah,0147fh,01485h,0148dh,01496h,0149eh,014a7h	; 1c2f
	defw 014adh,014b3h,014bah,014c0h,014c7h,014d2h,014deh,014e1h	; 1c3f
	defw 014e4h,014e8h,014f4h,014fdh,01503h,0151dh,01538h,01565h	; 1c4f
	defw 01573h,01581h,01582h,015a0h,015c2h,015d8h,01605h,01627h	; 1c5f
	defw 0164ch,01657h,0165bh,01685h,016ach,016b6h,016bfh,016d4h	; 1c6f
	defw 016f2h,0173fh,0175ch,01785h,017a4h,017d4h,017f3h,017fch	; 1c7f
	defw 01820h,01848h,0185bh,01886h,0189bh,018b4h,01945h,01957h	; 1c8f
	defw 019e8h,01a02h,01a18h,01a42h,01a60h,01a77h,01a96h,01a9fh	; 1c9f
	defw 01aa9h,01ab5h,01ac4h,01ad2h,01addh,01ae8h,01aefh,01b07h	; 1caf

; ===== LOS MENSAJES: los textos, con los bits al reves =====
DATA_mensajes_0:
; mensaje 0: Es un tablón de madera. Debajo hay un cajón.
	defb 0bah,08ch,0dfh,08ah,091h,0dfh,08bh,09eh,09dh,093h,0e7h,091h,0dfh,09bh,09ah,0dfh	; 1cbf
	defb 092h,09eh,09bh,09ah,08dh,09eh,0d1h,0dfh,0bbh,09ah,09dh,09eh,095h,090h,0dfh,097h	; 1ccf
	defb 09eh,086h,0dfh,08ah,091h,0dfh,09ch,09eh,095h,0e7h,091h,0d1h,0f5h	; 1cdf
; mensaje 1: La cuenta se escapa entre los agujeros de la red.
	defb 0b3h,09eh,0dfh,09ch,08ah,09ah,091h,08bh,09eh,0dfh,08ch,09ah,0dfh,09ah,08ch,09ch	; 1cec
	defb 09eh,08fh,09eh,0dfh,09ah,091h,08bh,08dh,09ah,0dfh,093h,090h,08ch,0dfh,09eh,098h	; 1cfc
	defb 08ah,095h,09ah,08dh,090h,08ch,0dfh,09bh,09ah,0dfh,093h,09eh,0dfh,08dh,09ah,09bh	; 1d0c
	defb 0d1h,0f5h	; 1d1c
; mensaje 2: Agua de mar turbia y con residuos asquerosos.
	defb 0beh,098h,08ah,09eh,0dfh,09bh,09ah,0dfh,092h,09eh,08dh,0dfh,08bh,08ah,08dh,09dh	; 1d1e
	defb 096h,09eh,0dfh,086h,0dfh,09ch,090h,091h,0dfh,08dh,09ah,08ch,096h,09bh,08ah,090h	; 1d2e
	defb 08ch,0dfh,09eh,08ch,08eh,08ah,09ah,08dh,090h,08ch,090h,08ch,0d1h,0f5h	; 1d3e
; mensaje 3: Está suelta.
	defb 0bah,08ch,08bh,0eah,0dfh,08ch,08ah,09ah,093h,08bh,09eh,0d1h,0f5h	; 1d4c
; mensaje 4: Hay una buena caída.
	defb 0b7h,09eh,086h,0dfh,08ah,091h,09eh,0dfh,09dh,08ah,09ah,091h,09eh,0dfh,09ch,09eh	; 1d59
	defb 0e8h,09bh,09eh,0d1h,0f5h	; 1d69
; mensaje 5: Atraviesan los muros a dos alturas. Los más altos quedan fuera de alcance.
	defb 0beh,08bh,08dh,09eh,089h,096h,09ah,08ch,09eh,091h,0dfh,093h,090h,08ch,0dfh,092h	; 1d6e
	defb 08ah,08dh,090h,08ch,0dfh,09eh,0dfh,09bh,090h,08ch,0dfh,09eh,093h,08bh,08ah,08dh	; 1d7e
	defb 09eh,08ch,0d1h,0dfh,0b3h,090h,08ch,0dfh,092h,0eah,08ch,0dfh,09eh,093h,08bh,090h	; 1d8e
	defb 08ch,0dfh,08eh,08ah,09ah,09bh,09eh,091h,0dfh,099h,08ah,09ah,08dh,09eh,0dfh,09bh	; 1d9e
	defb 09ah,0dfh,09eh,093h,09ch,09eh,091h,09ch,09ah,0d1h,0f5h	; 1dae
; mensaje 6: Sobresalen un poco, pero encajan perfectamente.
	defb 0ach,090h,09dh,08dh,09ah,08ch,09eh,093h,09ah,091h,0dfh,08ah,091h,0dfh,08fh,090h	; 1db9
	defb 09ch,090h,0d3h,0dfh,08fh,09ah,08dh,090h,0dfh,09ah,091h,09ch,09eh,095h,09eh,091h	; 1dc9
	defb 0dfh,08fh,09ah,08dh,099h,09ah,09ch,08bh,09eh,092h,09ah,091h,08bh,09ah,0d1h,0f5h	; 1dd9
; mensaje 7: Cuchillón muy usado en estas tierras.
	defb 0bch,08ah,09ch,097h,096h,093h,093h,0e7h,091h,0dfh,092h,08ah,086h,0dfh,08ah,08ch	; 1de9
	defb 09eh,09bh,090h,0dfh,09ah,091h,0dfh,09ah,08ch,08bh,09eh,08ch,0dfh,08bh,096h,09ah	; 1df9
	defb 08dh,08dh,09eh,08ch,0d1h,0f5h	; 1e09
; mensaje 8: Es la espiral cuadrada de las Estancias.
	defb 0bah,08ch,0dfh,093h,09eh,0dfh,09ah,08ch,08fh,096h,08dh,09eh,093h,0dfh,09ch,08ah	; 1e0f
	defb 09eh,09bh,08dh,09eh,09bh,09eh,0dfh,09bh,09ah,0dfh,093h,09eh,08ch,0dfh,0bah,08ch	; 1e1f
	defb 08bh,09eh,091h,09ch,096h,09eh,08ch,0d1h,0f5h	; 1e2f
; mensaje 9: De piedra, muy antiguo.
	defb 0bbh,09ah,0dfh,08fh,096h,09ah,09bh,08dh,09eh,0d3h,0dfh,092h,08ah,086h,0dfh,09eh	; 1e38
	defb 091h,08bh,096h,098h,08ah,090h,0d1h,0f5h	; 1e48
; mensaje 10: De fino tallo leñoso.
	defb 0bbh,09ah,0dfh,099h,096h,091h,090h,0dfh,08bh,09eh,093h,093h,090h,0dfh,093h,09ah	; 1e50
	defb 0e5h,090h,08ch,090h,0d1h,0f5h	; 1e60
; mensaje 11: Es un Curaris lleno de frutos.
	defb 0bah,08ch,0dfh,08ah,091h,0dfh,0bch,08ah,08dh,09eh,08dh,096h,08ch,0dfh,093h,093h	; 1e66
	defb 09ah,091h,090h,0dfh,09bh,09ah,0dfh,099h,08dh,08ah,08bh,090h,08ch,0d1h,0f5h	; 1e76
; mensaje 12: Desde aquí parecen unas cerezas.
	defb 0bbh,09ah,08ch,09bh,09ah,0dfh,09eh,08eh,08ah,0e8h,0dfh,08fh,09eh,08dh,09ah,09ch	; 1e85
	defb 09ah,091h,0dfh,08ah,091h,09eh,08ch,0dfh,09ch,09ah,08dh,09ah,085h,09eh,08ch,0d1h	; 1e95
	defb 0f5h	; 1ea5
; mensaje 13: Lleno de humus y hojas podridas.
	defb 0b3h,093h,09ah,091h,090h,0dfh,09bh,09ah,0dfh,097h,08ah,092h,08ah,08ch,0dfh,086h	; 1ea6
	defb 0dfh,097h,090h,095h,09eh,08ch,0dfh,08fh,090h,09bh,08dh,096h,09bh,09eh,08ch,0d1h	; 1eb6
	defb 0f5h	; 1ec6
; mensaje 14: Muy reciente para una selva.
	defb 0b2h,08ah,086h,0dfh,08dh,09ah,09ch,096h,09ah,091h,08bh,09ah,0dfh,08fh,09eh,08dh	; 1ec7
	defb 09eh,0dfh,08ah,091h,09eh,0dfh,08ch,09ah,093h,089h,09eh,0d1h,0f5h	; 1ed7
; mensaje 15: Hay un foso.
	defb 0b7h,09eh,086h,0dfh,08ah,091h,0dfh,099h,090h,08ch,090h,0d1h,0f5h	; 1ee4
; mensaje 16: Formado por grandes losas.
	defb 0b9h,090h,08dh,092h,09eh,09bh,090h,0dfh,08fh,090h,08dh,0dfh,098h,08dh,09eh,091h	; 1ef1
	defb 09bh,09ah,08ch,0dfh,093h,090h,08ch,09eh,08ch,0d1h,0f5h	; 1f01
; mensaje 17: Lleno de espinas.
	defb 0b3h,093h,09ah,091h,090h,0dfh,09bh,09ah,0dfh,09ah,08ch,08fh,096h,091h,09eh,08ch	; 1f0c
	defb 0d1h,0f5h	; 1f1c
; mensaje 18: Hondo y con agudas estacas.
	defb 0b7h,090h,091h,09bh,090h,0dfh,086h,0dfh,09ch,090h,091h,0dfh,09eh,098h,08ah,09bh	; 1f1e
	defb 09eh,08ch,0dfh,09ah,08ch,08bh,09eh,09ch,09eh,08ch,0d1h,0f5h	; 1f2e
; mensaje 19: Muy afiladas.
	defb 0b2h,08ah,086h,0dfh,09eh,099h,096h,093h,09eh,09bh,09eh,08ch,0d1h,0f5h	; 1f3a
; mensaje 20: Es la vieja Yucatana, con el fondo encharcado y el único asiento a popa.
	defb 0bah,08ch,0dfh,093h,09eh,0dfh,089h,096h,09ah,095h,09eh,0dfh,0a6h,08ah,09ch,09eh	; 1f48
	defb 08bh,09eh,091h,09eh,0d3h,0dfh,09ch,090h,091h,0dfh,09ah,093h,0dfh,099h,090h,091h	; 1f58
	defb 09bh,090h,0dfh,09ah,091h,09ch,097h,09eh,08dh,09ch,09eh,09bh,090h,0dfh,086h,0dfh	; 1f68
	defb 09ah,093h,0dfh,0e6h,091h,096h,09ch,090h,0dfh,09eh,08ch,096h,09ah,091h,08bh,090h	; 1f78
	defb 0dfh,09eh,0dfh,08fh,090h,08fh,09eh,0d1h,0f5h	; 1f88
; mensaje 21: Muchos. El jefe tiene un cascabel al cuello. ¡Reconoces a Maccaccus!
	defb 0b2h,08ah,09ch,097h,090h,08ch,0d1h,0dfh,0bah,093h,0dfh,095h,09ah,099h,09ah,0dfh	; 1f91
	defb 08bh,096h,09ah,091h,09ah,0dfh,08ah,091h,0dfh,09ch,09eh,08ch,09ch,09eh,09dh,09ah	; 1fa1
	defb 093h,0dfh,09eh,093h,0dfh,09ch,08ah,09ah,093h,093h,090h,0d1h,0dfh,0eeh,0adh,09ah	; 1fb1
	defb 09ch,090h,091h,090h,09ch,09ah,08ch,0dfh,09eh,0dfh,0b2h,09eh,09ch,09ch,09eh,09ch	; 1fc1
	defb 09ch,08ah,08ch,0deh,0f5h	; 1fd1
; mensaje 22: Piedras sueltas.
	defb 0afh,096h,09ah,09bh,08dh,09eh,08ch,0dfh,08ch,08ah,09ah,093h,08bh,09eh,08ch,0d1h	; 1fd6
	defb 0f5h	; 1fe6
; mensaje 23: Impenetrable.
	defb 0b6h,092h,08fh,09ah,091h,09ah,08bh,08dh,09eh,09dh,093h,09ah,0d1h,0f5h	; 1fe7
; mensaje 24: Cuelgan de los árboles.
	defb 0bch,08ah,09ah,093h,098h,09eh,091h,0dfh,09bh,09ah,0dfh,093h,090h,08ch,0dfh,0eah	; 1ff5
	defb 08dh,09dh,090h,093h,09ah,08ch,0d1h,0f5h	; 2005
; mensaje 25: Un bloque sobresale entre las losas.
	defb 0aah,091h,0dfh,09dh,093h,090h,08eh,08ah,09ah,0dfh,08ch,090h,09dh,08dh,09ah,08ch	; 200d
	defb 09eh,093h,09ah,0dfh,09ah,091h,08bh,08dh,09ah,0dfh,093h,09eh,08ch,0dfh,093h,090h	; 201d
	defb 08ch,09eh,08ch,0d1h,0f5h	; 202d
; mensaje 26: Rotas y muy pesadas.
	defb 0adh,090h,08bh,09eh,08ch,0dfh,086h,0dfh,092h,08ah,086h,0dfh,08fh,09ah,08ch,09eh	; 2032
	defb 09bh,09eh,08ch,0d1h,0f5h	; 2042
; mensaje 27: MAR
	defb 0b2h,0beh,0adh,0f5h	; 2047
; mensaje 28: PLAYA
	defb 0afh,0b3h,0beh,0a6h,0beh,0f5h	; 204b
; mensaje 29: FRENTE AL TEMPLO
	defb 0b9h,0adh,0bah,0b1h,0abh,0bah,0dfh,0beh,0b3h,0dfh,0abh,0bah,0b2h,0afh,0b3h,0b0h	; 2051
	defb 0f5h	; 2061
; mensaje 30: SALA DERRUIDA
	defb 0ach,0beh,0b3h,0beh,0dfh,0bbh,0bah,0adh,0adh,0aah,0b6h,0bbh,0beh,0f5h	; 2062
; mensaje 31: ALTAR
	defb 0beh,0b3h,0abh,0beh,0adh,0f5h	; 2070
; mensaje 32: SELVA
	defb 0ach,0bah,0b3h,0a9h,0beh,0f5h	; 2076
; mensaje 33: PLAZOLETA
	defb 0afh,0b3h,0beh,0a5h,0b0h,0b3h,0bah,0abh,0beh,0f5h	; 207c
; mensaje 34: ESTANCIA
	defb 0bah,0ach,0abh,0beh,0b1h,0bch,0b6h,0beh,0f5h	; 2086
; mensaje 35: CENOTE
	defb 0bch,0bah,0b1h,0b0h,0abh,0bah,0f5h	; 208f
; mensaje 36: MAR
	defb 0b2h,0beh,0adh,0f5h	; 2096
; mensaje 37: ARRECIFES
	defb 0beh,0adh,0adh,0bah,0bch,0b6h,0b9h,0bah,0ach,0f5h	; 209a
; mensaje 38: Encuentras una 
	defb 0bah,091h,09ch,08ah,09ah,091h,08bh,08dh,09eh,08ch,0dfh,08ah,091h,09eh,0dfh,0f5h	; 20a4
; mensaje 39: papaya.
	defb 08fh,09eh,08fh,09eh,086h,09eh,0d1h,0f5h	; 20b4
; mensaje 40: hachuela.
	defb 097h,09eh,09ch,097h,08ah,09ah,093h,09eh,0d1h,0f5h	; 20bc
; mensaje 41: fruta caida del árbol.
	defb 099h,08dh,08ah,08bh,09eh,0dfh,09ch,09eh,096h,09bh,09eh,0dfh,09bh,09ah,093h,0dfh	; 20c6
	defb 0eah,08dh,09dh,090h,093h,0d1h,0f5h	; 20d6
; mensaje 42: Encuentras _.
	defb 0bah,091h,09ch,08ah,09ah,091h,08bh,08dh,09eh,08ch,0dfh,0a0h,0d1h,0f5h	; 20dd
; mensaje 43: Tiene un gusano.
	defb 0abh,096h,09ah,091h,09ah,0dfh,08ah,091h,0dfh,098h,08ah,08ch,09eh,091h,090h,0d1h	; 20eb
	defb 0f5h	; 20fb
; mensaje 44: Una está suelta.
	defb 0aah,091h,09eh,0dfh,09ah,08ch,08bh,0eah,0dfh,08ch,08ah,09ah,093h,08bh,09eh,0d1h	; 20fc
	defb 0f5h	; 210c
; mensaje 45: ¡El suelo cede!{12}
	defb 0eeh,0bah,093h,0dfh,08ch,08ah,09ah,093h,090h,0dfh,09ch,09ah,09bh,09ah,0deh,0f3h	; 210d
	defb 0f5h	; 211d
; mensaje 46: ¡Resbalas y caes!
	defb 0eeh,0adh,09ah,08ch,09dh,09eh,093h,09eh,08ch,0dfh,086h,0dfh,09ch,09eh,09ah,08ch	; 211e
	defb 0deh,0f5h	; 212e
; mensaje 47: Descubres un foso.
	defb 0bbh,09ah,08ch,09ch,08ah,09dh,08dh,09ah,08ch,0dfh,08ah,091h,0dfh,099h,090h,08ch	; 2130
	defb 090h,0d1h,0f5h	; 2140
; mensaje 48: ¡Te ensartas en las estacas!
	defb 0eeh,0abh,09ah,0dfh,09ah,091h,08ch,09eh,08dh,08bh,09eh,08ch,0dfh,09ah,091h,0dfh	; 2143
	defb 093h,09eh,08ch,0dfh,09ah,08ch,08bh,09eh,09ch,09eh,08ch,0deh,0f5h	; 2153
; mensaje 49: ¡Allá va _! 
	defb 0eeh,0beh,093h,093h,0eah,0dfh,089h,09eh,0dfh,0a0h,0deh,0dfh,0f5h	; 2160
; mensaje 50: Cae fuera del foso.
	defb 0bch,09eh,09ah,0dfh,099h,08ah,09ah,08dh,09eh,0dfh,09bh,09ah,093h,0dfh,099h,090h	; 216d
	defb 08ch,090h,0d1h,0f5h	; 217d
; mensaje 51: Tiras _ por la borda.
	defb 0abh,096h,08dh,09eh,08ch,0dfh,0a0h,0dfh,08fh,090h,08dh,0dfh,093h,09eh,0dfh,09dh	; 2181
	defb 090h,08dh,09bh,09eh,0d1h,0f5h	; 2191
; mensaje 52: ¡@ se va con él!
	defb 0dfh,0eeh,0bfh,0dfh,08ch,09ah,0dfh,089h,09eh,0dfh,09ch,090h,091h,0dfh,0e9h,093h	; 2197
	defb 0deh,0f5h	; 21a7
; mensaje 53: La cuerda sola no alcanza.
	defb 0b3h,09eh,0dfh,09ch,08ah,09ah,08dh,09bh,09eh,0dfh,08ch,090h,093h,09eh,0dfh,091h	; 21a9
	defb 090h,0dfh,09eh,093h,09ch,09eh,091h,085h,09eh,0d1h,0f5h	; 21b9
; mensaje 54: El remo no llega.
	defb 0bah,093h,0dfh,08dh,09ah,092h,090h,0dfh,091h,090h,0dfh,093h,093h,09ah,098h,09eh	; 21c4
	defb 0d1h,0f5h	; 21d4
; mensaje 55: Unos los rugidos de un felino.
	defb 0aah,091h,090h,08ch,0dfh,093h,090h,08ch,0dfh,08dh,08ah,098h,096h,09bh,090h,08ch	; 21d6
	defb 0dfh,09bh,09ah,0dfh,08ah,091h,0dfh,099h,09ah,093h,096h,091h,090h,0d1h,0f5h	; 21e6
; mensaje 56: ¡Un enorme jaguar salta hacia ti!
	defb 0eeh,0aah,091h,0dfh,09ah,091h,090h,08dh,092h,09ah,0dfh,095h,09eh,098h,08ah,09eh	; 21f5
	defb 08dh,0dfh,08ch,09eh,093h,08bh,09eh,0dfh,097h,09eh,09ch,096h,09eh,0dfh,08bh,096h	; 2205
	defb 0deh,0f5h	; 2215
; mensaje 57: La fiera te golpea y caes al suelo.{12}{11}Abre las fauces y...
	defb 0b3h,09eh,0dfh,099h,096h,09ah,08dh,09eh,0dfh,08bh,09ah,0dfh,098h,090h,093h,08fh	; 2217
	defb 09ah,09eh,0dfh,086h,0dfh,09ch,09eh,09ah,08ch,0dfh,09eh,093h,0dfh,08ch,08ah,09ah	; 2227
	defb 093h,090h,0d1h,0f3h,0f4h,0beh,09dh,08dh,09ah,0dfh,093h,09eh,08ch,0dfh,099h,09eh	; 2237
	defb 08ah,09ch,09ah,08ch,0dfh,086h,0d1h,0d1h,0d1h,0f5h	; 2247
; mensaje 58: Hundes la estaca en las entrañas de la fiera que cae muerta.
	defb 0b7h,08ah,091h,09bh,09ah,08ch,0dfh,093h,09eh,0dfh,09ah,08ch,08bh,09eh,09ch,09eh	; 2251
	defb 0dfh,09ah,091h,0dfh,093h,09eh,08ch,0dfh,09ah,091h,08bh,08dh,09eh,0e5h,09eh,08ch	; 2261
	defb 0dfh,09bh,09ah,0dfh,093h,09eh,0dfh,099h,096h,09ah,08dh,09eh,0dfh,08eh,08ah,09ah	; 2271
	defb 0dfh,09ch,09eh,09ah,0dfh,092h,08ah,09ah,08dh,08bh,09eh,0d1h,0f5h	; 2281
; mensaje 59: Lo cabreas más.
	defb 0b3h,090h,0dfh,09ch,09eh,09dh,08dh,09ah,09eh,08ch,0dfh,092h,0eah,08ch,0d1h,0f5h	; 228e
; mensaje 60: Le das un golpecito en los morros.
	defb 0b3h,09ah,0dfh,09bh,09eh,08ch,0dfh,08ah,091h,0dfh,098h,090h,093h,08fh,09ah,09ch	; 229e
	defb 096h,08bh,090h,0dfh,09ah,091h,0dfh,093h,090h,08ch,0dfh,092h,090h,08dh,08dh,090h	; 22ae
	defb 08ch,0d1h,0f5h	; 22be
; mensaje 61: Con la ayuda d
	defb 0bch,090h,091h,0dfh,093h,09eh,0dfh,09eh,086h,08ah,09bh,09eh,0dfh,09bh,0f5h	; 22c1
; mensaje 62: cortas _.
	defb 09ch,090h,08dh,08bh,09eh,08ch,0dfh,0a0h,0d1h,0f5h	; 22d0
; mensaje 63: consigues _.
	defb 09ch,090h,091h,08ch,096h,098h,08ah,09ah,08ch,0dfh,0a0h,0d1h,0f5h	; 22da
; mensaje 64: Con la hachuela, el palo y la liana haces un hacha.
	defb 0bch,090h,091h,0dfh,093h,09eh,0dfh,097h,09eh,09ch,097h,08ah,09ah,093h,09eh,0d3h	; 22e7
	defb 0dfh,09ah,093h,0dfh,08fh,09eh,093h,090h,0dfh,086h,0dfh,093h,09eh,0dfh,093h,096h	; 22f7
	defb 09eh,091h,09eh,0dfh,097h,09eh,09ch,09ah,08ch,0dfh,08ah,091h,0dfh,097h,09eh,09ch	; 2307
	defb 097h,09eh,0d1h,0f5h	; 2317
; mensaje 65: @ no basta para cortar estos troncos.
	defb 0bfh,0dfh,091h,090h,0dfh,09dh,09eh,08ch,08bh,09eh,0dfh,08fh,09eh,08dh,09eh,0dfh	; 231b
	defb 09ch,090h,08dh,08bh,09eh,08dh,0dfh,09ah,08ch,08bh,090h,08ch,0dfh,08bh,08dh,090h	; 232b
	defb 091h,09ch,090h,08ch,0d1h,0f5h	; 233b
; mensaje 66: El hacha pierde filo y queda inútil.
	defb 0bah,093h,0dfh,097h,09eh,09ch,097h,09eh,0dfh,08fh,096h,09ah,08dh,09bh,09ah,0dfh	; 2341
	defb 099h,096h,093h,090h,0dfh,086h,0dfh,08eh,08ah,09ah,09bh,09eh,0dfh,096h,091h,0e6h	; 2351
	defb 08bh,096h,093h,0d1h,0f5h	; 2361
; mensaje 67: Una banda de monos domina esta parte de la selva.
	defb 0aah,091h,09eh,0dfh,09dh,09eh,091h,09bh,09eh,0dfh,09bh,09ah,0dfh,092h,090h,091h	; 2366
	defb 090h,08ch,0dfh,09bh,090h,092h,096h,091h,09eh,0dfh,09ah,08ch,08bh,09eh,0dfh,08fh	; 2376
	defb 09eh,08dh,08bh,09ah,0dfh,09bh,09ah,0dfh,093h,09eh,0dfh,08ch,09ah,093h,089h,09eh	; 2386
	defb 0d1h,0f5h	; 2396
; mensaje 68: Los monos te acribillan a cocotazos. Huyes presto.
	defb 0b3h,090h,08ch,0dfh,092h,090h,091h,090h,08ch,0dfh,08bh,09ah,0dfh,09eh,09ch,08dh	; 2398
	defb 096h,09dh,096h,093h,093h,09eh,091h,0dfh,09eh,0dfh,09ch,090h,09ch,090h,08bh,09eh	; 23a8
	defb 085h,090h,08ch,0d1h,0dfh,0b7h,08ah,086h,09ah,08ch,0dfh,08fh,08dh,09ah,08ch,08bh	; 23b8
	defb 090h,0d1h,0f5h	; 23c8
; mensaje 69: Aciertas 
	defb 0beh,09ch,096h,09ah,08dh,08bh,09eh,08ch,0dfh,0f5h	; 23cb
; mensaje 70: al jefe de los monos 
	defb 09eh,093h,0dfh,095h,09ah,099h,09ah,0dfh,09bh,09ah,0dfh,093h,090h,08ch,0dfh,092h	; 23d5
	defb 090h,091h,090h,08ch,0dfh,0f5h	; 23e5
; mensaje 71: a Maccaccus 
	defb 09eh,0dfh,0b2h,09eh,09ch,09ch,09eh,09ch,09ch,08ah,08ch,0dfh,0f5h	; 23eb
; mensaje 72: quien cae y se desnuca. Al ver el monicidio los demás huyen.
	defb 08eh,08ah,096h,09ah,091h,0dfh,09ch,09eh,09ah,0dfh,086h,0dfh,08ch,09ah,0dfh,09bh	; 23f8
	defb 09ah,08ch,091h,08ah,09ch,09eh,0d1h,0dfh,0beh,093h,0dfh,089h,09ah,08dh,0dfh,09ah	; 2408
	defb 093h,0dfh,092h,090h,091h,096h,09ch,096h,09bh,096h,090h,0dfh,093h,090h,08ch,0dfh	; 2418
	defb 09bh,09ah,092h,0eah,08ch,0dfh,097h,08ah,086h,09ah,091h,0d1h,0f5h	; 2428
; mensaje 73: ¡Puaff!
	defb 0eeh,0afh,08ah,09eh,099h,099h,0deh,0f5h	; 2435
; mensaje 74: Están firmemente sujetas al suelo.
	defb 0bah,08ch,08bh,0eah,091h,0dfh,099h,096h,08dh,092h,09ah,092h,09ah,091h,08bh,09ah	; 243d
	defb 0dfh,08ch,08ah,095h,09ah,08bh,09eh,08ch,0dfh,09eh,093h,0dfh,08ch,08ah,09ah,093h	; 244d
	defb 090h,0d1h,0f5h	; 245d
; mensaje 75: cortas un trozo de caña.
	defb 09ch,090h,08dh,08bh,09eh,08ch,0dfh,08ah,091h,0dfh,08bh,08dh,090h,085h,090h,0dfh	; 2460
	defb 09bh,09ah,0dfh,09ch,09eh,0e5h,09eh,0d1h,0f5h	; 2470
; mensaje 76: @ no tiene sujeción y cae al suelo.
	defb 0bfh,0dfh,091h,090h,0dfh,08bh,096h,09ah,091h,09ah,0dfh,08ch,08ah,095h,09ah,09ch	; 2479
	defb 096h,0e7h,091h,0dfh,086h,0dfh,09ch,09eh,09ah,0dfh,09eh,093h,0dfh,08ch,08ah,09ah	; 2489
	defb 093h,090h,0d1h,0f5h	; 2499
; mensaje 77: Está hueca. 
	defb 0bah,08ch,08bh,0eah,0dfh,097h,08ah,09ah,09ch,09eh,0d1h,0dfh,0f5h	; 249d
; mensaje 78: ¡FFFFT!
	defb 0eeh,0b9h,0b9h,0b9h,0b9h,0abh,0deh,0f5h	; 24aa
; mensaje 79: @ sale disparada.
	defb 0bfh,0dfh,08ch,09eh,093h,09ah,0dfh,09bh,096h,08ch,08fh,09eh,08dh,09eh,09bh,09eh	; 24b2
	defb 0d1h,0f5h	; 24c2
; mensaje 80: @ está fijo.
	defb 0bfh,0dfh,09ah,08ch,08bh,0eah,0dfh,099h,096h,095h,090h,0d1h,0f5h	; 24c4
; mensaje 81: Atando los troncos con la liana haces una balsa.
	defb 0beh,08bh,09eh,091h,09bh,090h,0dfh,093h,090h,08ch,0dfh,08bh,08dh,090h,091h,09ch	; 24d1
	defb 090h,08ch,0dfh,09ch,090h,091h,0dfh,093h,09eh,0dfh,093h,096h,09eh,091h,09eh,0dfh	; 24e1
	defb 097h,09eh,09ch,09ah,08ch,0dfh,08ah,091h,09eh,0dfh,09dh,09eh,093h,08ch,09eh,0d1h	; 24f1
	defb 0f5h	; 2501
; mensaje 82: Empujas la balsa.
	defb 0bah,092h,08fh,08ah,095h,09eh,08ch,0dfh,093h,09eh,0dfh,09dh,09eh,093h,08ch,09eh	; 2502
	defb 0d1h,0f5h	; 2512
; mensaje 83: No puedes, se han endurecido.
	defb 0b1h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0d3h,0dfh,08ch,09ah,0dfh,097h,09eh	; 2514
	defb 091h,0dfh,09ah,091h,09bh,08ah,08dh,09ah,09ch,096h,09bh,090h,0d1h,0f5h	; 2524
; mensaje 84: Deshaces la balsa.
	defb 0bbh,09ah,08ch,097h,09eh,09ch,09ah,08ch,0dfh,093h,09eh,0dfh,09dh,09eh,093h,08ch	; 2532
	defb 09eh,0d1h,0f5h	; 2542
; mensaje 85: troncos. 
	defb 0dfh,08bh,08dh,090h,091h,09ch,090h,08ch,0d1h,0dfh,0f5h	; 2545
; mensaje 86: ¡Ya lo estás!
	defb 0eeh,0a6h,09eh,0dfh,093h,090h,0dfh,09ah,08ch,08bh,0eah,08ch,0deh,0f5h	; 2550
; mensaje 87: @ es inestable y caes al agua.
	defb 0bfh,0dfh,09ah,08ch,0dfh,096h,091h,09ah,08ch,08bh,09eh,09dh,093h,09ah,0dfh,086h	; 255e
	defb 0dfh,09ch,09eh,09ah,08ch,0dfh,09eh,093h,0dfh,09eh,098h,08ah,09eh,0d1h,0f5h	; 256e
; mensaje 88: Estás sobre la balsa.
	defb 0bah,08ch,08bh,0eah,08ch,0dfh,08ch,090h,09dh,08dh,09ah,0dfh,093h,09eh,0dfh,09dh	; 257d
	defb 09eh,093h,08ch,09eh,0d1h,0f5h	; 258d
; mensaje 89: Estás nadando. 
	defb 0bah,08ch,08bh,0eah,08ch,0dfh,091h,09eh,09bh,09eh,091h,09bh,090h,0d1h,0dfh,0f5h	; 2593
; mensaje 90: un
	defb 08ah,091h,0f5h	; 25a3
; mensaje 91: dos
	defb 09bh,090h,08ch,0f5h	; 25a6
; mensaje 92: tres
	defb 08bh,08dh,09ah,08ch,0f5h	; 25aa
; mensaje 93: cuatro
	defb 09ch,08ah,09eh,08bh,08dh,090h,0f5h	; 25af
; mensaje 94: La cuenta gravita fuera de alcance.
	defb 0b3h,09eh,0dfh,09ch,08ah,09ah,091h,08bh,09eh,0dfh,098h,08dh,09eh,089h,096h,08bh	; 25b6
	defb 09eh,0dfh,099h,08ah,09ah,08dh,09eh,0dfh,09bh,09ah,0dfh,09eh,093h,09ch,09eh,091h	; 25c6
	defb 09ch,09ah,0d1h,0f5h	; 25d6
; mensaje 95: atrapas la cuenta.
	defb 0dfh,09eh,08bh,08dh,09eh,08fh,09eh,08ch,0dfh,093h,09eh,0dfh,09ch,08ah,09ah,091h	; 25da
	defb 08bh,09eh,0d1h,0f5h	; 25ea
; mensaje 96: Al soltarla, _ se escapa.
	defb 0beh,093h,0dfh,08ch,090h,093h,08bh,09eh,08dh,093h,09eh,0d3h,0dfh,0a0h,0dfh,08ch	; 25ee
	defb 09ah,0dfh,09ah,08ch,09ch,09eh,08fh,09eh,0d1h,0f5h	; 25fe
; mensaje 97: @ flota sobre el altar.
	defb 0bfh,0dfh,099h,093h,090h,08bh,09eh,0dfh,08ch,090h,09dh,08dh,09ah,0dfh,09ah,093h	; 2608
	defb 0dfh,09eh,093h,08bh,09eh,08dh,0d1h,0f5h	; 2618
; mensaje 98: @ está... ¡FLOTANDO sobre el altar!
	defb 0bfh,0dfh,09ah,08ch,08bh,0eah,0d1h,0d1h,0d1h,0dfh,0eeh,0b9h,0b3h,0b0h,0abh,0beh	; 2620
	defb 0b1h,0bbh,0b0h,0dfh,08ch,090h,09dh,08dh,09ah,0dfh,09ah,093h,0dfh,09eh,093h,08bh	; 2630
	defb 09eh,08dh,0deh,0f5h	; 2640
; mensaje 99: @... ¡levita a unos cinco metros!
	defb 0bfh,0d1h,0d1h,0d1h,0dfh,0eeh,093h,09ah,089h,096h,08bh,09eh,0dfh,09eh,0dfh,08ah	; 2644
	defb 091h,090h,08ch,0dfh,09ch,096h,091h,09ch,090h,0dfh,092h,09ah,08bh,08dh,090h,08ch	; 2654
	defb 0deh,0f5h	; 2664
; mensaje 100: Está muy alta.
	defb 0bah,08ch,08bh,0eah,0dfh,092h,08ah,086h,0dfh,09eh,093h,08bh,09eh,0d1h,0f5h	; 2666
; mensaje 101: @ levita más bajo.
	defb 0bfh,0dfh,093h,09ah,089h,096h,08bh,09eh,0dfh,092h,0eah,08ch,0dfh,09dh,09eh,095h	; 2675
	defb 090h,0d1h,0f5h	; 2685
; mensaje 102: @ se eleva en el aire.
	defb 0bfh,0dfh,08ch,09ah,0dfh,09ah,093h,09ah,089h,09eh,0dfh,09ah,091h,0dfh,09ah,093h	; 2688
	defb 0dfh,09eh,096h,08dh,09ah,0d1h,0f5h	; 2698
; mensaje 103: @ se une a
	defb 0bfh,0dfh,08ch,09ah,0dfh,08ah,091h,09ah,0dfh,09eh,0f5h	; 269f
; mensaje 104: Las demás cuentas caen
	defb 0b3h,09eh,08ch,0dfh,09bh,09ah,092h,0eah,08ch,0dfh,09ch,08ah,09ah,091h,08bh,09eh	; 26aa
	defb 08ch,0dfh,09ch,09eh,09ah,091h,0f5h	; 26ba
; mensaje 105: La otra cae
	defb 0b3h,09eh,0dfh,090h,08bh,08dh,09eh,0dfh,09ch,09eh,09ah,0f5h	; 26c1
; mensaje 106: al suelo.
	defb 0dfh,09eh,093h,0dfh,08ch,08ah,09ah,093h,090h,0d1h,0f5h	; 26cd
; mensaje 107: @ se une a las demás formando un collar.
	defb 0bfh,0dfh,08ch,09ah,0dfh,08ah,091h,09ah,0dfh,09eh,0dfh,093h,09eh,08ch,0dfh,09bh	; 26d8
	defb 09ah,092h,0eah,08ch,0dfh,099h,090h,08dh,092h,09eh,091h,09bh,090h,0dfh,08ah,091h	; 26e8
	defb 0dfh,09ch,090h,093h,093h,09eh,08dh,0d1h,0f5h	; 26f8
; mensaje 108: El collar se eleva colgandote del cuello.
	defb 0bah,093h,0dfh,09ch,090h,093h,093h,09eh,08dh,0dfh,08ch,09ah,0dfh,09ah,093h,09ah	; 2701
	defb 089h,09eh,0dfh,09ch,090h,093h,098h,09eh,091h,09bh,090h,08bh,09ah,0dfh,09bh,09ah	; 2711
	defb 093h,0dfh,09ch,08ah,09ah,093h,093h,090h,0d1h,0f5h	; 2721
; mensaje 109: ¡Sus dos cabos ya están atados!
	defb 0eeh,0ach,08ah,08ch,0dfh,09bh,090h,08ch,0dfh,09ch,09eh,09dh,090h,08ch,0dfh,086h	; 272b
	defb 09eh,0dfh,09ah,08ch,08bh,0eah,091h,0dfh,09eh,08bh,09eh,09bh,090h,08ch,0deh,0f5h	; 273b
; mensaje 110: Atas _ con
	defb 0beh,08bh,09eh,08ch,0dfh,0a0h,0dfh,09ch,090h,091h,0f5h	; 274b
; mensaje 111: Desatas _.
	defb 0bbh,09ah,08ch,09eh,08bh,09eh,08ch,0dfh,0a0h,0d1h,0f5h	; 2756
; mensaje 112: ¡La liana no está atada a eso!
	defb 0eeh,0b3h,09eh,0dfh,093h,096h,09eh,091h,09eh,0dfh,091h,090h,0dfh,09ah,08ch,08bh	; 2761
	defb 0eah,0dfh,09eh,08bh,09eh,09bh,09eh,0dfh,09eh,0dfh,09ah,08ch,090h,0deh,0f5h	; 2771
; mensaje 113: Tiene una liana atada.
	defb 0abh,096h,09ah,091h,09ah,0dfh,08ah,091h,09eh,0dfh,093h,096h,09eh,091h,09eh,0dfh	; 2780
	defb 09eh,08bh,09eh,09bh,09eh,0d1h,0f5h	; 2790
; mensaje 114: Está atada
	defb 0bah,08ch,08bh,0eah,0dfh,09eh,08bh,09eh,09bh,09eh,0f5h	; 2797
; mensaje 115: La liana no da más. 
	defb 0b3h,09eh,0dfh,093h,096h,09eh,091h,09eh,0dfh,091h,090h,0dfh,09bh,09eh,0dfh,092h	; 27a2
	defb 0eah,08ch,0d1h,0dfh,0f5h	; 27b2
; mensaje 116: Arrastras _.
	defb 0beh,08dh,08dh,09eh,08ch,08bh,08dh,09eh,08ch,0dfh,0a0h,0d1h,0f5h	; 27b7
; mensaje 117: @ se atasca.
	defb 0bfh,0dfh,08ch,09ah,0dfh,09eh,08bh,09eh,08ch,09ch,09eh,0d1h,0f5h	; 27c4
; mensaje 118: Está demasiado blanda.
	defb 0bah,08ch,08bh,0eah,0dfh,09bh,09ah,092h,09eh,08ch,096h,09eh,09bh,090h,0dfh,09dh	; 27d1
	defb 093h,09eh,091h,09bh,09eh,0d1h,0f5h	; 27e1
; mensaje 119: La cuerda está atada al remo.
	defb 0b3h,09eh,0dfh,09ch,08ah,09ah,08dh,09bh,09eh,0dfh,09ah,08ch,08bh,0eah,0dfh,09eh	; 27e8
	defb 08bh,09eh,09bh,09eh,0dfh,09eh,093h,0dfh,08dh,09ah,092h,090h,0d1h,0f5h	; 27f8
; mensaje 120: La liana cuelga del túnel alto del 
	defb 0b3h,09eh,0dfh,093h,096h,09eh,091h,09eh,0dfh,09ch,08ah,09ah,093h,098h,09eh,0dfh	; 2806
	defb 09bh,09ah,093h,0dfh,08bh,0e6h,091h,09ah,093h,0dfh,09eh,093h,08bh,090h,0dfh,09bh	; 2816
	defb 09ah,093h,0dfh,0f5h	; 2826
; mensaje 121: @ desaparece en las aguas
	defb 0bfh,0dfh,09bh,09ah,08ch,09eh,08fh,09eh,08dh,09ah,09ch,09ah,0dfh,09ah,091h,0dfh	; 282a
	defb 093h,09eh,08ch,0dfh,09eh,098h,08ah,09eh,08ch,0f5h	; 283a
; mensaje 122: arrastrando _
	defb 0dfh,09eh,08dh,08dh,09eh,08ch,08bh,08dh,09eh,091h,09bh,090h,0dfh,0a0h,0f5h	; 2844
; mensaje 123: La liana sujeta @, que queda flotando.
	defb 0b3h,09eh,0dfh,093h,096h,09eh,091h,09eh,0dfh,08ch,08ah,095h,09ah,08bh,09eh,0dfh	; 2853
	defb 0bfh,0d3h,0dfh,08eh,08ah,09ah,0dfh,08eh,08ah,09ah,09bh,09eh,0dfh,099h,093h,090h	; 2863
	defb 08bh,09eh,091h,09bh,090h,0d1h,0f5h	; 2873
; mensaje 124: ¡Te caes con liana y todo!
	defb 0eeh,0abh,09ah,0dfh,09ch,09eh,09ah,08ch,0dfh,09ch,090h,091h,0dfh,093h,096h,09eh	; 287a
	defb 091h,09eh,0dfh,086h,0dfh,08bh,090h,09bh,090h,0deh,0f5h	; 288a
; mensaje 125: Golpeas con fuerza contra el agua del cenote.
	defb 0b8h,090h,093h,08fh,09ah,09eh,08ch,0dfh,09ch,090h,091h,0dfh,099h,08ah,09ah,08dh	; 2895
	defb 085h,09eh,0dfh,09ch,090h,091h,08bh,08dh,09eh,0dfh,09ah,093h,0dfh,09eh,098h,08ah	; 28a5
	defb 09eh,0dfh,09bh,09ah,093h,0dfh,09ch,09ah,091h,090h,08bh,09ah,0d1h,0f5h	; 28b5
; mensaje 126: Lo haces.
	defb 0b3h,090h,0dfh,097h,09eh,09ch,09ah,08ch,0d1h,0f5h	; 28c3
; mensaje 127: La corriente arrastra la balsa hacia un oculto túnel.{12}{11}Navegas por un canal sumergido rumbo a nuevas aventuras.{12}{11}¡TUR KOS BON! / 
	defb 0b3h,09eh,0dfh,09ch,090h,08dh,08dh,096h,09ah,091h,08bh,09ah,0dfh,09eh,08dh,08dh	; 28cd
	defb 09eh,08ch,08bh,08dh,09eh,0dfh,093h,09eh,0dfh,09dh,09eh,093h,08ch,09eh,0dfh,097h	; 28dd
	defb 09eh,09ch,096h,09eh,0dfh,08ah,091h,0dfh,090h,09ch,08ah,093h,08bh,090h,0dfh,08bh	; 28ed
	defb 0e6h,091h,09ah,093h,0d1h,0f3h,0f4h,0b1h,09eh,089h,09ah,098h,09eh,08ch,0dfh,08fh	; 28fd
	defb 090h,08dh,0dfh,08ah,091h,0dfh,09ch,09eh,091h,09eh,093h,0dfh,08ch,08ah,092h,09ah	; 290d
	defb 08dh,098h,096h,09bh,090h,0dfh,08dh,08ah,092h,09dh,090h,0dfh,09eh,0dfh,091h,08ah	; 291d
	defb 09ah,089h,09eh,08ch,0dfh,09eh,089h,09ah,091h,08bh,08ah,08dh,09eh,08ch,0d1h,0f3h	; 292d
	defb 0f4h,0eeh,0abh,0aah,0adh,0dfh,0b4h,0b0h,0ach,0dfh,0bdh,0b0h,0b1h,0deh,0f2h,0f5h	; 293d
; mensaje 128: Tiene el símbolo de
	defb 0abh,096h,09ah,091h,09ah,0dfh,09ah,093h,0dfh,08ch,0e8h,092h,09dh,090h,093h,090h	; 294d
	defb 0dfh,09bh,09ah,0f5h	; 295d
; mensaje 129: @ se transforma en una cuenta de jade.
	defb 0bfh,0dfh,08ch,09ah,0dfh,08bh,08dh,09eh,091h,08ch,099h,090h,08dh,092h,09eh,0dfh	; 2961
	defb 09ah,091h,0dfh,08ah,091h,09eh,0dfh,09ch,08ah,09ah,091h,08bh,09eh,0dfh,09bh,09ah	; 2971
	defb 0dfh,095h,09eh,09bh,09ah,0d1h,0f5h	; 2981
; mensaje 130: @ empieza a desvanecerse, pero recobra su solidez normal.
	defb 0bfh,0dfh,09ah,092h,08fh,096h,09ah,085h,09eh,0dfh,09eh,0dfh,09bh,09ah,08ch,089h	; 2988
	defb 09eh,091h,09ah,09ch,09ah,08dh,08ch,09ah,0d3h,0dfh,08fh,09ah,08dh,090h,0dfh,08dh	; 2998
	defb 09ah,09ch,090h,09dh,08dh,09eh,0dfh,08ch,08ah,0dfh,08ch,090h,093h,096h,09bh,09ah	; 29a8
	defb 085h,0dfh,091h,090h,08dh,092h,09eh,093h,0d1h,0f5h	; 29b8
; mensaje 131: Rebuscando encuentras _.
	defb 0adh,09ah,09dh,08ah,08ch,09ch,09eh,091h,09bh,090h,0dfh,09ah,091h,09ch,08ah,09ah	; 29c2
	defb 091h,08bh,08dh,09eh,08ch,0dfh,0a0h,0d1h,0f5h	; 29d2
; mensaje 132: Has llegado a las Mágicas Estancias Interconexas, donde puede ocurrir cualquier cosa.{12}{11}Desde lo alto, a vista de loro, se observa
; que...
	defb 0b7h,09eh,08ch,0dfh,093h,093h,09ah,098h,09eh,09bh,090h,0dfh,09eh,0dfh,093h,09eh	; 29db
	defb 08ch,0dfh,0b2h,0eah,098h,096h,09ch,09eh,08ch,0dfh,0bah,08ch,08bh,09eh,091h,09ch	; 29eb
	defb 096h,09eh,08ch,0dfh,0b6h,091h,08bh,09ah,08dh,09ch,090h,091h,09ah,087h,09eh,08ch	; 29fb
	defb 0d3h,0dfh,09bh,090h,091h,09bh,09ah,0dfh,08fh,08ah,09ah,09bh,09ah,0dfh,090h,09ch	; 2a0b
	defb 08ah,08dh,08dh,096h,08dh,0dfh,09ch,08ah,09eh,093h,08eh,08ah,096h,09ah,08dh,0dfh	; 2a1b
	defb 09ch,090h,08ch,09eh,0d1h,0f3h,0f4h,0bbh,09ah,08ch,09bh,09ah,0dfh,093h,090h,0dfh	; 2a2b
	defb 09eh,093h,08bh,090h,0d3h,0dfh,09eh,0dfh,089h,096h,08ch,08bh,09eh,0dfh,09bh,09ah	; 2a3b
	defb 0dfh,093h,090h,08dh,090h,0d3h,0dfh,08ch,09ah,0dfh,090h,09dh,08ch,09ah,08dh,089h	; 2a4b
	defb 09eh,0dfh,08eh,08ah,09ah,0d1h,0d1h,0d1h,0f5h	; 2a5b
; mensaje 133: . Ahora hay unos peldaños en la pared norte
	defb 0d1h,0dfh,0beh,097h,090h,08dh,09eh,0dfh,097h,09eh,086h,0dfh,08ah,091h,090h,08ch	; 2a64
	defb 0dfh,08fh,09ah,093h,09bh,09eh,0e5h,090h,08ch,0dfh,09ah,091h,0dfh,093h,09eh,0dfh	; 2a74
	defb 08fh,09eh,08dh,09ah,09bh,0dfh,091h,090h,08dh,08bh,09ah,0f5h	; 2a84
; mensaje 134: Además, hay unos peldaños hasta el agujero.
	defb 0beh,09bh,09ah,092h,0eah,08ch,0d3h,0dfh,097h,09eh,086h,0dfh,08ah,091h,090h,08ch	; 2a90
	defb 0dfh,08fh,09ah,093h,09bh,09eh,0e5h,090h,08ch,0dfh,097h,09eh,08ch,08bh,09eh,0dfh	; 2aa0
	defb 09ah,093h,0dfh,09eh,098h,08ah,095h,09ah,08dh,090h,0d1h,0f5h	; 2ab0
; mensaje 135: Pisas una losa que está suelta.
	defb 0afh,096h,08ch,09eh,08ch,0dfh,08ah,091h,09eh,0dfh,093h,090h,08ch,09eh,0dfh,08eh	; 2abc
	defb 08ah,09ah,0dfh,09ah,08ch,08bh,0eah,0dfh,08ch,08ah,09ah,093h,08bh,09eh,0d1h,0f5h	; 2acc
; mensaje 136: ¿Qué losa?
	defb 0edh,0aeh,08ah,0e9h,0dfh,093h,090h,08ch,09eh,0c0h,0f5h	; 2adc
; mensaje 137: Ahí no hay pared.
	defb 0beh,097h,0e8h,0dfh,091h,090h,0dfh,097h,09eh,086h,0dfh,08fh,09eh,08dh,09ah,09bh	; 2ae7
	defb 0d1h,0f5h	; 2af7
; mensaje 138: De la pared 
	defb 0bbh,09ah,0dfh,093h,09eh,0dfh,08fh,09eh,08dh,09ah,09bh,0dfh,0f5h	; 2af9
; mensaje 139: sobresale
	defb 0dfh,08ch,090h,09dh,08dh,09ah,08ch,09eh,093h,09ah,0f5h	; 2b06
; mensaje 140: bloque
	defb 0dfh,09dh,093h,090h,08eh,08ah,09ah,0f5h	; 2b11
; mensaje 141: de piedra.
	defb 09bh,09ah,0dfh,08fh,096h,09ah,09bh,08dh,09eh,0d1h,0f5h	; 2b19
; mensaje 142: Oyes mecanismos ocultos.
	defb 0b0h,086h,09ah,08ch,0dfh,092h,09ah,09ch,09eh,091h,096h,08ch,092h,090h,08ch,0dfh	; 2b24
	defb 090h,09ch,08ah,093h,08bh,090h,08ch,0d1h,0f5h	; 2b34
; mensaje 143: En esa pared no hay bloques.
	defb 0bah,091h,0dfh,09ah,08ch,09eh,0dfh,08fh,09eh,08dh,09ah,09bh,0dfh,091h,090h,0dfh	; 2b3d
	defb 097h,09eh,086h,0dfh,09dh,093h,090h,08eh,08ah,09ah,08ch,0d1h,0f5h	; 2b4d
; mensaje 144: ¡Presión incorrecta!
	defb 0eeh,0afh,08dh,09ah,08ch,096h,0e7h,091h,0dfh,096h,091h,09ch,090h,08dh,08dh,09ah	; 2b5a
	defb 09ch,08bh,09eh,0deh,0f5h	; 2b6a
; mensaje 145: Lentamente, el bloque se eleva.
	defb 0b3h,09ah,091h,08bh,09eh,092h,09ah,091h,08bh,09ah,0d3h,0dfh,09ah,093h,0dfh,09dh	; 2b6f
	defb 093h,090h,08eh,08ah,09ah,0dfh,08ch,09ah,0dfh,09ah,093h,09ah,089h,09eh,0d1h,0f5h	; 2b7f
; mensaje 146: {12}{11}Los muros se derrumban y te aplastan.
	defb 0f3h,0f4h,0b3h,090h,08ch,0dfh,092h,08ah,08dh,090h,08ch,0dfh,08ch,09ah,0dfh,09bh	; 2b8f
	defb 09ah,08dh,08dh,08ah,092h,09dh,09eh,091h,0dfh,086h,0dfh,08bh,09ah,0dfh,09eh,08fh	; 2b9f
	defb 093h,09eh,08ch,08bh,09eh,091h,0d1h,0f5h	; 2baf
; mensaje 147: El peso del collar nivela el bloque. Oyes roces pétreos.
	defb 0bah,093h,0dfh,08fh,09ah,08ch,090h,0dfh,09bh,09ah,093h,0dfh,09ch,090h,093h,093h	; 2bb7
	defb 09eh,08dh,0dfh,091h,096h,089h,09ah,093h,09eh,0dfh,09ah,093h,0dfh,09dh,093h,090h	; 2bc7
	defb 08eh,08ah,09ah,0d1h,0dfh,0b0h,086h,09ah,08ch,0dfh,08dh,090h,09ch,09ah,08ch,0dfh	; 2bd7
	defb 08fh,0e9h,08bh,08dh,09ah,090h,08ch,0d1h,0f5h	; 2be7
; mensaje 148: ¡Toc! Topas con un bloque.
	defb 0eeh,0abh,090h,09ch,0deh,0dfh,0abh,090h,08fh,09eh,08ch,0dfh,09ch,090h,091h,0dfh	; 2bf0
	defb 08ah,091h,0dfh,09dh,093h,090h,08eh,08ah,09ah,0d1h,0f5h	; 2c00
; mensaje 149: Puedes intentarlo por los túneles
	defb 0afh,08ah,09ah,09bh,09ah,08ch,0dfh,096h,091h,08bh,09ah,091h,08bh,09eh,08dh,093h	; 2c0b
	defb 090h,0dfh,08fh,090h,08dh,0dfh,093h,090h,08ch,0dfh,08bh,0e6h,091h,09ah,093h,09ah	; 2c1b
	defb 08ch,0f5h	; 2c2b
; mensaje 150: o bajar al cenote
	defb 0dfh,090h,0dfh,09dh,09eh,095h,09eh,08dh,0dfh,09eh,093h,0dfh,09ch,09ah,091h,090h	; 2c2d
	defb 08bh,09ah,0f5h	; 2c3d
; mensaje 151: Te deslizas por un túnel.{12}{11}Sales al acantilado.
	defb 0abh,09ah,0dfh,09bh,09ah,08ch,093h,096h,085h,09eh,08ch,0dfh,08fh,090h,08dh,0dfh	; 2c40
	defb 08ah,091h,0dfh,08bh,0e6h,091h,09ah,093h,0d1h,0f3h,0f4h,0ach,09eh,093h,09ah,08ch	; 2c50
	defb 0dfh,09eh,093h,0dfh,09eh,09ch,09eh,091h,08bh,096h,093h,09eh,09bh,090h,0d1h,0f5h	; 2c60
; mensaje 152: "No llevo lo necesario" exclama el indio impidiéndotelo.
	defb 0ddh,0b1h,090h,0dfh,093h,093h,09ah,089h,090h,0dfh,093h,090h,0dfh,091h,09ah,09ch	; 2c70
	defb 09ah,08ch,09eh,08dh,096h,090h,0ddh,0dfh,09ah,087h,09ch,093h,09eh,092h,09eh,0dfh	; 2c80
	defb 09ah,093h,0dfh,096h,091h,09bh,096h,090h,0dfh,096h,092h,08fh,096h,09bh,096h,0e9h	; 2c90
	defb 091h,09bh,090h,08bh,09ah,093h,090h,0d1h,0f5h	; 2ca0
; mensaje 153: El indio te deja bajar y se va con la barca. Kuill emprende el vuelo.{12}{11}
	defb 0bah,093h,0dfh,096h,091h,09bh,096h,090h,0dfh,08bh,09ah,0dfh,09bh,09ah,095h,09eh	; 2ca9
	defb 0dfh,09dh,09eh,095h,09eh,08dh,0dfh,086h,0dfh,08ch,09ah,0dfh,089h,09eh,0dfh,09ch	; 2cb9
	defb 090h,091h,0dfh,093h,09eh,0dfh,09dh,09eh,08dh,09ch,09eh,0d1h,0dfh,0b4h,08ah,096h	; 2cc9
	defb 093h,093h,0dfh,09ah,092h,08fh,08dh,09ah,091h,09bh,09ah,0dfh,09ah,093h,0dfh,089h	; 2cd9
	defb 08ah,09ah,093h,090h,0d1h,0f3h,0f4h,0f5h	; 2ce9
; mensaje 154: Cipactli está en el agua. 
	defb 0bch,096h,08fh,09eh,09ch,08bh,093h,096h,0dfh,09ah,08ch,08bh,0eah,0dfh,09ah,091h	; 2cf1
	defb 0dfh,09ah,093h,0dfh,09eh,098h,08ah,09eh,0d1h,0dfh,0f5h	; 2d01
; mensaje 155: Cipactli aprovecha para quitarte el contrato. 
	defb 0bch,096h,08fh,09eh,09ch,08bh,093h,096h,0dfh,09eh,08fh,08dh,090h,089h,09ah,09ch	; 2d0c
	defb 097h,09eh,0dfh,08fh,09eh,08dh,09eh,0dfh,08eh,08ah,096h,08bh,09eh,08dh,08bh,09ah	; 2d1c
	defb 0dfh,09ah,093h,0dfh,09ch,090h,091h,08bh,08dh,09eh,08bh,090h,0d1h,0dfh,0f5h	; 2d2c
; mensaje 156: Te lanzas sobre Cipactli. Este te clava el machete. 
	defb 0abh,09ah,0dfh,093h,09eh,091h,085h,09eh,08ch,0dfh,08ch,090h,09dh,08dh,09ah,0dfh	; 2d3b
	defb 0bch,096h,08fh,09eh,09ch,08bh,093h,096h,0d1h,0dfh,0bah,08ch,08bh,09ah,0dfh,08bh	; 2d4b
	defb 09ah,0dfh,09ch,093h,09eh,089h,09eh,0dfh,09ah,093h,0dfh,092h,09eh,09ch,097h,09ah	; 2d5b
	defb 08bh,09ah,0d1h,0dfh,0f5h	; 2d6b
; mensaje 157: . Ahora la Yucatana es mía
	defb 0d1h,0dfh,0beh,097h,090h,08dh,09eh,0dfh,093h,09eh,0dfh,0a6h,08ah,09ch,09eh,08bh	; 2d70
	defb 09eh,091h,09eh,0dfh,09ah,08ch,0dfh,092h,0e8h,09eh,0f5h	; 2d80
; mensaje 158: El cozumelano coge el contrato y
	defb 0bah,093h,0dfh,09ch,090h,085h,08ah,092h,09ah,093h,09eh,091h,090h,0dfh,09ch,090h	; 2d8b
	defb 098h,09ah,0dfh,09ah,093h,0dfh,09ch,090h,091h,08bh,08dh,09eh,08bh,090h,0dfh,086h	; 2d9b
	defb 0f5h	; 2dab
; mensaje 159: El indio te obliga a tirarte al agua
	defb 0bah,093h,0dfh,096h,091h,09bh,096h,090h,0dfh,08bh,09ah,0dfh,090h,09dh,093h,096h	; 2dac
	defb 098h,09eh,0dfh,09eh,0dfh,08bh,096h,08dh,09eh,08dh,08bh,09ah,0dfh,09eh,093h,0dfh	; 2dbc
	defb 09eh,098h,08ah,09eh,0f5h	; 2dcc
; mensaje 160: no sin antes quitarte todo lo que llevas
	defb 0dfh,091h,090h,0dfh,08ch,096h,091h,0dfh,09eh,091h,08bh,09ah,08ch,0dfh,08eh,08ah	; 2dd1
	defb 096h,08bh,09eh,08dh,08bh,09ah,0dfh,08bh,090h,09bh,090h,0dfh,093h,090h,0dfh,08eh	; 2de1
	defb 08ah,09ah,0dfh,093h,093h,09ah,089h,09eh,08ch,0f5h	; 2df1
; mensaje 161: No, yo remo mejor
	defb 0b1h,090h,0d3h,0dfh,086h,090h,0dfh,08dh,09ah,092h,090h,0dfh,092h,09ah,095h,090h	; 2dfb
	defb 08dh,0f5h	; 2e0b
; mensaje 162: Mi arma es sólo mía
	defb 0b2h,096h,0dfh,09eh,08dh,092h,09eh,0dfh,09ah,08ch,0dfh,08ch,0e7h,093h,090h,0dfh	; 2e0d
	defb 092h,0e8h,09eh,0f5h	; 2e1d
; mensaje 163: ¡Se acercan tiburones!
	defb 0eeh,0ach,09ah,0dfh,09eh,09ch,09ah,08dh,09ch,09eh,091h,0dfh,08bh,096h,09dh,08ah	; 2e21
	defb 08dh,090h,091h,09ah,08ch,0deh,0f5h	; 2e31
; mensaje 164: Los tiburones devoran al indio.{12}{11}Quedas a la deriva y te pierdes en el mar.
	defb 0b3h,090h,08ch,0dfh,08bh,096h,09dh,08ah,08dh,090h,091h,09ah,08ch,0dfh,09bh,09ah	; 2e38
	defb 089h,090h,08dh,09eh,091h,0dfh,09eh,093h,0dfh,096h,091h,09bh,096h,090h,0d1h,0f3h	; 2e48
	defb 0f4h,0aeh,08ah,09ah,09bh,09eh,08ch,0dfh,09eh,0dfh,093h,09eh,0dfh,09bh,09ah,08dh	; 2e58
	defb 096h,089h,09eh,0dfh,086h,0dfh,08bh,09ah,0dfh,08fh,096h,09ah,08dh,09bh,09ah,08ch	; 2e68
	defb 0dfh,09ah,091h,0dfh,09ah,093h,0dfh,092h,09eh,08dh,0d1h,0f5h	; 2e78
; mensaje 165: Sólo quiero lo que acordamos patroncito, la barca y sus pertrechos, no más
	defb 0ach,0e7h,093h,090h,0dfh,08eh,08ah,096h,09ah,08dh,090h,0dfh,093h,090h,0dfh,08eh	; 2e84
	defb 08ah,09ah,0dfh,09eh,09ch,090h,08dh,09bh,09eh,092h,090h,08ch,0dfh,08fh,09eh,08bh	; 2e94
	defb 08dh,090h,091h,09ch,096h,08bh,090h,0d3h,0dfh,093h,09eh,0dfh,09dh,09eh,08dh,09ch	; 2ea4
	defb 09eh,0dfh,086h,0dfh,08ch,08ah,08ch,0dfh,08fh,09ah,08dh,08bh,08dh,09ah,09ch,097h	; 2eb4
	defb 090h,08ch,0d3h,0dfh,091h,090h,0dfh,092h,0eah,08ch,0f5h	; 2ec4
; mensaje 166: Solo mar te rodea.
	defb 0ach,090h,093h,090h,0dfh,092h,09eh,08dh,0dfh,08bh,09ah,0dfh,08dh,090h,09bh,09ah	; 2ecf
	defb 09eh,0d1h,0f5h	; 2edf
; mensaje 167: Espesas nubes negras ocultan el horizonte.
	defb 0bah,08ch,08fh,09ah,08ch,09eh,08ch,0dfh,091h,08ah,09dh,09ah,08ch,0dfh,091h,09ah	; 2ee2
	defb 098h,08dh,09eh,08ch,0dfh,090h,09ch,08ah,093h,08bh,09eh,091h,0dfh,09ah,093h,0dfh	; 2ef2
	defb 097h,090h,08dh,096h,085h,090h,091h,08bh,09ah,0d1h,0f5h	; 2f02
; mensaje 168: El cielo nublado y los fuertes truenos anuncian tormenta.
	defb 0bah,093h,0dfh,09ch,096h,09ah,093h,090h,0dfh,091h,08ah,09dh,093h,09eh,09bh,090h	; 2f0d
	defb 0dfh,086h,0dfh,093h,090h,08ch,0dfh,099h,08ah,09ah,08dh,08bh,09ah,08ch,0dfh,08bh	; 2f1d
	defb 08dh,08ah,09ah,091h,090h,08ch,0dfh,09eh,091h,08ah,091h,09ch,096h,09eh,091h,0dfh	; 2f2d
	defb 08bh,090h,08dh,092h,09ah,091h,08bh,09eh,0d1h,0f5h	; 2f3d
; mensaje 169: "Vamos a tener mal tiempo", murmura el indio.
	defb 0ddh,0a9h,09eh,092h,090h,08ch,0dfh,09eh,0dfh,08bh,09ah,091h,09ah,08dh,0dfh,092h	; 2f47
	defb 09eh,093h,0dfh,08bh,096h,09ah,092h,08fh,090h,0ddh,0d3h,0dfh,092h,08ah,08dh,092h	; 2f57
	defb 08ah,08dh,09eh,0dfh,09ah,093h,0dfh,096h,091h,09bh,096h,090h,0d1h,0f5h	; 2f67
; mensaje 170: {12}{11}La tormenta estalla y el mar se encrespa.{12}{11}De repente, la barca escora fuertemente y Cipactli cae al mar.{12}{11}
	defb 0f3h,0f4h,0b3h,09eh,0dfh,08bh,090h,08dh,092h,09ah,091h,08bh,09eh,0dfh,09ah,08ch	; 2f75
	defb 08bh,09eh,093h,093h,09eh,0dfh,086h,0dfh,09ah,093h,0dfh,092h,09eh,08dh,0dfh,08ch	; 2f85
	defb 09ah,0dfh,09ah,091h,09ch,08dh,09ah,08ch,08fh,09eh,0d1h,0f3h,0f4h,0bbh,09ah,0dfh	; 2f95
	defb 08dh,09ah,08fh,09ah,091h,08bh,09ah,0d3h,0dfh,093h,09eh,0dfh,09dh,09eh,08dh,09ch	; 2fa5
	defb 09eh,0dfh,09ah,08ch,09ch,090h,08dh,09eh,0dfh,099h,08ah,09ah,08dh,08bh,09ah,092h	; 2fb5
	defb 09ah,091h,08bh,09ah,0dfh,086h,0dfh,0bch,096h,08fh,09eh,09ch,08bh,093h,096h,0dfh	; 2fc5
	defb 09ch,09eh,09ah,0dfh,09eh,093h,0dfh,092h,09eh,08dh,0d1h,0f3h,0f4h,0f5h	; 2fd5
; mensaje 171: Tiras al mar el remo atado a la cuerda.{12}{11}Cipactli lo alcanza y con tu ayuda vuelve a la barca. Agotado recoge sus cosas.{12}{11}Pasa el
; tiempo.{12}{11}Al fín llegáis a la playa.{12}{11}
	defb 0abh,096h,08dh,09eh,08ch,0dfh,09eh,093h,0dfh,092h,09eh,08dh,0dfh,09ah,093h,0dfh	; 2fe3
	defb 08dh,09ah,092h,090h,0dfh,09eh,08bh,09eh,09bh,090h,0dfh,09eh,0dfh,093h,09eh,0dfh	; 2ff3
	defb 09ch,08ah,09ah,08dh,09bh,09eh,0d1h,0f3h,0f4h,0bch,096h,08fh,09eh,09ch,08bh,093h	; 3003
	defb 096h,0dfh,093h,090h,0dfh,09eh,093h,09ch,09eh,091h,085h,09eh,0dfh,086h,0dfh,09ch	; 3013
	defb 090h,091h,0dfh,08bh,08ah,0dfh,09eh,086h,08ah,09bh,09eh,0dfh,089h,08ah,09ah,093h	; 3023
	defb 089h,09ah,0dfh,09eh,0dfh,093h,09eh,0dfh,09dh,09eh,08dh,09ch,09eh,0d1h,0dfh,0beh	; 3033
	defb 098h,090h,08bh,09eh,09bh,090h,0dfh,08dh,09ah,09ch,090h,098h,09ah,0dfh,08ch,08ah	; 3043
	defb 08ch,0dfh,09ch,090h,08ch,09eh,08ch,0d1h,0f3h,0f4h,0afh,09eh,08ch,09eh,0dfh,09ah	; 3053
	defb 093h,0dfh,08bh,096h,09ah,092h,08fh,090h,0d1h,0f3h,0f4h,0beh,093h,0dfh,099h,0e8h	; 3063
	defb 091h,0dfh,093h,093h,09ah,098h,0eah,096h,08ch,0dfh,09eh,0dfh,093h,09eh,0dfh,08fh	; 3073
	defb 093h,09eh,086h,09eh,0d1h,0f3h,0f4h,0f5h	; 3083
; mensaje 172: La furia del mar te lo impide, describes círculos alrededor del indio.
	defb 0b3h,09eh,0dfh,099h,08ah,08dh,096h,09eh,0dfh,09bh,09ah,093h,0dfh,092h,09eh,08dh	; 308b
	defb 0dfh,08bh,09ah,0dfh,093h,090h,0dfh,096h,092h,08fh,096h,09bh,09ah,0d3h,0dfh,09bh	; 309b
	defb 09ah,08ch,09ch,08dh,096h,09dh,09ah,08ch,0dfh,09ch,0e8h,08dh,09ch,08ah,093h,090h	; 30ab
	defb 08ch,0dfh,09eh,093h,08dh,09ah,09bh,09ah,09bh,090h,08dh,0dfh,09bh,09ah,093h,0dfh	; 30bb
	defb 096h,091h,09bh,096h,090h,0d1h,0f5h	; 30cb
; mensaje 173: Lo intentas irreflexivamente, pero el fornido indio, te lo impide. ¿Qué oscuro motivo tendrá para impedir el suicidio de un insensato?
	defb 0b3h,090h,0dfh,096h,091h,08bh,09ah,091h,08bh,09eh,08ch,0dfh,096h,08dh,08dh,09ah	; 30d2
	defb 099h,093h,09ah,087h,096h,089h,09eh,092h,09ah,091h,08bh,09ah,0d3h,0dfh,08fh,09ah	; 30e2
	defb 08dh,090h,0dfh,09ah,093h,0dfh,099h,090h,08dh,091h,096h,09bh,090h,0dfh,096h,091h	; 30f2
	defb 09bh,096h,090h,0d3h,0dfh,08bh,09ah,0dfh,093h,090h,0dfh,096h,092h,08fh,096h,09bh	; 3102
	defb 09ah,0d1h,0dfh,0edh,0aeh,08ah,0e9h,0dfh,090h,08ch,09ch,08ah,08dh,090h,0dfh,092h	; 3112
	defb 090h,08bh,096h,089h,090h,0dfh,08bh,09ah,091h,09bh,08dh,0eah,0dfh,08fh,09eh,08dh	; 3122
	defb 09eh,0dfh,096h,092h,08fh,09ah,09bh,096h,08dh,0dfh,09ah,093h,0dfh,08ch,08ah,096h	; 3132
	defb 09ch,096h,09bh,096h,090h,0dfh,09bh,09ah,0dfh,08ah,091h,0dfh,096h,091h,08ch,09ah	; 3142
	defb 091h,08ch,09eh,08bh,090h,0c0h,0f5h	; 3152
; mensaje 174: En un arrebato de ciega solidaridad te tiras al agua colaborando activamente en el banquete para los tiburones. Hoy no se podrán quejar.
	defb 0bah,091h,0dfh,08ah,091h,0dfh,09eh,08dh,08dh,09ah,09dh,09eh,08bh,090h,0dfh,09bh	; 3159
	defb 09ah,0dfh,09ch,096h,09ah,098h,09eh,0dfh,08ch,090h,093h,096h,09bh,09eh,08dh,096h	; 3169
	defb 09bh,09eh,09bh,0dfh,08bh,09ah,0dfh,08bh,096h,08dh,09eh,08ch,0dfh,09eh,093h,0dfh	; 3179
	defb 09eh,098h,08ah,09eh,0dfh,09ch,090h,093h,09eh,09dh,090h,08dh,09eh,091h,09bh,090h	; 3189
	defb 0dfh,09eh,09ch,08bh,096h,089h,09eh,092h,09ah,091h,08bh,09ah,0dfh,09ah,091h,0dfh	; 3199
	defb 09ah,093h,0dfh,09dh,09eh,091h,08eh,08ah,09ah,08bh,09ah,0dfh,08fh,09eh,08dh,09eh	; 31a9
	defb 0dfh,093h,090h,08ch,0dfh,08bh,096h,09dh,08ah,08dh,090h,091h,09ah,08ch,0d1h,0dfh	; 31b9
	defb 0b7h,090h,086h,0dfh,091h,090h,0dfh,08ch,09ah,0dfh,08fh,090h,09bh,08dh,0eah,091h	; 31c9
	defb 0dfh,08eh,08ah,09ah,095h,09eh,08dh,0d1h,0f5h	; 31d9

; ===== LOS MENSAJES: donde esta cada texto =====
DATA_mensajes:
; donde empieza cada uno
	defw 01cbfh,01cech,01d1eh,01d4ch,01d59h,01d6eh,01db9h,01de9h	; 31e2
	defw 01e0fh,01e38h,01e50h,01e66h,01e85h,01ea6h,01ec7h,01ee4h	; 31f2
	defw 01ef1h,01f0ch,01f1eh,01f3ah,01f48h,01f91h,01fd6h,01fe7h	; 3202
	defw 01ff5h,0200dh,02032h,02047h,0204bh,02051h,02062h,02070h	; 3212
	defw 02076h,0207ch,02086h,0208fh,02096h,0209ah,020a4h,020b4h	; 3222
	defw 020bch,020c6h,020ddh,020ebh,020fch,0210dh,0211eh,02130h	; 3232
	defw 02143h,02160h,0216dh,02181h,02197h,021a9h,021c4h,021d6h	; 3242
	defw 021f5h,02217h,02251h,0228eh,0229eh,022c1h,022d0h,022dah	; 3252
	defw 022e7h,0231bh,02341h,02366h,02398h,023cbh,023d5h,023ebh	; 3262
	defw 023f8h,02435h,0243dh,02460h,02479h,0249dh,024aah,024b2h	; 3272
	defw 024c4h,024d1h,02502h,02514h,02532h,02545h,02550h,0255eh	; 3282
	defw 0257dh,02593h,025a3h,025a6h,025aah,025afh,025b6h,025dah	; 3292
	defw 025eeh,02608h,02620h,02644h,02666h,02675h,02688h,0269fh	; 32a2
	defw 026aah,026c1h,026cdh,026d8h,02701h,0272bh,0274bh,02756h	; 32b2
	defw 02761h,02780h,02797h,027a2h,027b7h,027c4h,027d1h,027e8h	; 32c2
	defw 02806h,0282ah,02844h,02853h,0287ah,02895h,028c3h,028cdh	; 32d2
	defw 0294dh,02961h,02988h,029c2h,029dbh,02a64h,02a90h,02abch	; 32e2
	defw 02adch,02ae7h,02af9h,02b06h,02b11h,02b19h,02b24h,02b3dh	; 32f2
	defw 02b5ah,02b6fh,02b8fh,02bb7h,02bf0h,02c0bh,02c2dh,02c40h	; 3302
	defw 02c70h,02ca9h,02cf1h,02d0ch,02d3bh,02d70h,02d8bh,02dach	; 3312
	defw 02dd1h,02dfbh,02e0dh,02e21h,02e38h,02e84h,02ecfh,02ee2h	; 3322
	defw 02f0dh,02f47h,02f75h,02fe3h,0308bh,030d2h,03159h	; 3332

; ===== LOS OBJETOS: los textos, con los bits al reves =====
DATA_nombres_de_objetos_0:
; objeto 0: un cajón
	defb 08ah,091h,0dfh,09ch,09eh,095h,0e7h,091h,0f5h	; 3340
; objeto 1: una caña
	defb 08ah,091h,09eh,0dfh,09ch,09eh,0e5h,09eh,0f5h	; 3349
; objeto 2: un remo
	defb 08ah,091h,0dfh,08dh,09ah,092h,090h,0f5h	; 3352
; objeto 3: una piel
	defb 08ah,091h,09eh,0dfh,08fh,096h,09ah,093h,0f5h	; 335a
; objeto 4: una cuerda
	defb 08ah,091h,09eh,0dfh,09ch,08ah,09ah,08dh,09bh,09eh,0f5h	; 3363
; objeto 5: una papaya
	defb 08ah,091h,09eh,0dfh,08fh,09eh,08fh,09eh,086h,09eh,0f5h	; 336e
; objeto 6: un gusano
	defb 08ah,091h,0dfh,098h,08ah,08ch,09eh,091h,090h,0f5h	; 3379
; objeto 7: un papel
	defb 08ah,091h,0dfh,08fh,09eh,08fh,09ah,093h,0f5h	; 3383
; objeto 8: una red
	defb 08ah,091h,09eh,0dfh,08dh,09ah,09bh,0f5h	; 338c
; objeto 9: una cuenta del Ik
	defb 08ah,091h,09eh,0dfh,09ch,08ah,09ah,091h,08bh,09eh,0dfh,09bh,09ah,093h,0dfh,0b6h	; 3394
	defb 094h,0f5h	; 33a4
; objeto 10: una cuenta del Akbal
	defb 08ah,091h,09eh,0dfh,09ch,08ah,09ah,091h,08bh,09eh,0dfh,09bh,09ah,093h,0dfh,0beh	; 33a6
	defb 094h,09dh,09eh,093h,0f5h	; 33b6
; objeto 11: una cuenta del Kan
	defb 08ah,091h,09eh,0dfh,09ch,08ah,09ah,091h,08bh,09eh,0dfh,09bh,09ah,093h,0dfh,0b4h	; 33bb
	defb 09eh,091h,0f5h	; 33cb
; objeto 12: una cuenta del Chicchan
	defb 08ah,091h,09eh,0dfh,09ch,08ah,09ah,091h,08bh,09eh,0dfh,09bh,09ah,093h,0dfh,0bch	; 33ce
	defb 097h,096h,09ch,09ch,097h,09eh,091h,0f5h	; 33de
; objeto 13: una cuenta del Cimi
	defb 08ah,091h,09eh,0dfh,09ch,08ah,09ah,091h,08bh,09eh,0dfh,09bh,09ah,093h,0dfh,0bch	; 33e6
	defb 096h,092h,096h,0f5h	; 33f6
; objeto 14: una cuenta del Manik
	defb 08ah,091h,09eh,0dfh,09ch,08ah,09ah,091h,08bh,09eh,0dfh,09bh,09ah,093h,0dfh,0b2h	; 33fa
	defb 09eh,091h,096h,094h,0f5h	; 340a
; objeto 15: una cuenta del Lamat
	defb 08ah,091h,09eh,0dfh,09ch,08ah,09ah,091h,08bh,09eh,0dfh,09bh,09ah,093h,0dfh,0b3h	; 340f
	defb 09eh,092h,09eh,08bh,0f5h	; 341f
; objeto 16: una cuenta del Muluc
	defb 08ah,091h,09eh,0dfh,09ch,08ah,09ah,091h,08bh,09eh,0dfh,09bh,09ah,093h,0dfh,0b2h	; 3424
	defb 08ah,093h,08ah,09ch,0f5h	; 3434
; objeto 17: una cuenta del Oc
	defb 08ah,091h,09eh,0dfh,09ch,08ah,09ah,091h,08bh,09eh,0dfh,09bh,09ah,093h,0dfh,0b0h	; 3439
	defb 09ch,0f5h	; 3449
; objeto 18: una cuenta del Imix
	defb 08ah,091h,09eh,0dfh,09ch,08ah,09ah,091h,08bh,09eh,0dfh,09bh,09ah,093h,0dfh,0b6h	; 344b
	defb 092h,096h,087h,0f5h	; 345b
; objeto 19: una ristra de cuentas
	defb 08ah,091h,09eh,0dfh,08dh,096h,08ch,08bh,08dh,09eh,0dfh,09bh,09ah,0dfh,09ch,08ah	; 345f
	defb 09ah,091h,08bh,09eh,08ch,0f5h	; 346f
; objeto 20: un collar
	defb 08ah,091h,0dfh,09ch,090h,093h,093h,09eh,08dh,0f5h	; 3475
; objeto 21: una hachuela
	defb 08ah,091h,09eh,0dfh,097h,09eh,09ch,097h,08ah,09ah,093h,09eh,0f5h	; 347f
; objeto 22: un hacha
	defb 08ah,091h,0dfh,097h,09eh,09ch,097h,09eh,0f5h	; 348c
; objeto 23: una fruta
	defb 08ah,091h,09eh,0dfh,099h,08dh,08ah,08bh,09eh,0f5h	; 3495
; objeto 24: una púa de cactus
	defb 08ah,091h,09eh,0dfh,08fh,0e6h,09eh,0dfh,09bh,09ah,0dfh,09ch,09eh,09ch,08bh,08ah	; 349f
	defb 08ch,0f5h	; 34af
; objeto 25: una fruta atravesada por una púa de cactus
	defb 08ah,091h,09eh,0dfh,099h,08dh,08ah,08bh,09eh,0dfh,09eh,08bh,08dh,09eh,089h,09ah	; 34b1
	defb 08ch,09eh,09bh,09eh,0dfh,08fh,090h,08dh,0dfh,08ah,091h,09eh,0dfh,08fh,0e6h,09eh	; 34c1
	defb 0dfh,09bh,09ah,0dfh,09ch,09eh,09ch,08bh,08ah,08ch,0f5h	; 34d1
; objeto 26: un palo
	defb 08ah,091h,0dfh,08fh,09eh,093h,090h,0f5h	; 34dc
; objeto 27: una liana
	defb 08ah,091h,09eh,0dfh,093h,096h,09eh,091h,09eh,0f5h	; 34e4
; objeto 28: una estaca
	defb 08ah,091h,09eh,0dfh,09ah,08ch,08bh,09eh,09ch,09eh,0f5h	; 34ee
; objeto 29: un cascabel
	defb 08ah,091h,0dfh,09ch,09eh,08ch,09ch,09eh,09dh,09ah,093h,0f5h	; 34f9
; objeto 30: un jaguar muerto
	defb 08ah,091h,0dfh,095h,09eh,098h,08ah,09eh,08dh,0dfh,092h,08ah,09ah,08dh,08bh,090h	; 3505
	defb 0f5h	; 3515
; objeto 31: un jaguar despellejado
	defb 08ah,091h,0dfh,095h,09eh,098h,08ah,09eh,08dh,0dfh,09bh,09ah,08ch,08fh,09ah,093h	; 3516
	defb 093h,09ah,095h,09eh,09bh,090h,0f5h	; 3526
; objeto 32: un mono muerto
	defb 08ah,091h,0dfh,092h,090h,091h,090h,0dfh,092h,08ah,09ah,08dh,08bh,090h,0f5h	; 352d
; objeto 33: un mono despellejado
	defb 08ah,091h,0dfh,092h,090h,091h,090h,0dfh,09bh,09ah,08ch,08fh,09ah,093h,093h,09ah	; 353c
	defb 095h,09eh,09bh,090h,0f5h	; 354c
; objeto 34: una piel de jaguar
	defb 08ah,091h,09eh,0dfh,08fh,096h,09ah,093h,0dfh,09bh,09ah,0dfh,095h,09eh,098h,08ah	; 3551
	defb 09eh,08dh,0f5h	; 3561
; objeto 35: una piel de mono
	defb 08ah,091h,09eh,0dfh,08fh,096h,09ah,093h,0dfh,09bh,09ah,0dfh,092h,090h,091h,090h	; 3564
	defb 0f5h	; 3574
; objeto 36: un tronco rugoso
	defb 08ah,091h,0dfh,08bh,08dh,090h,091h,09ch,090h,0dfh,08dh,08ah,098h,090h,08ch,090h	; 3575
	defb 0f5h	; 3585
; objeto 37: un tronco liso
	defb 08ah,091h,0dfh,08bh,08dh,090h,091h,09ch,090h,0dfh,093h,096h,08ch,090h,0f5h	; 3586
; objeto 38: un tronco recto
	defb 08ah,091h,0dfh,08bh,08dh,090h,091h,09ch,090h,0dfh,08dh,09ah,09ch,08bh,090h,0f5h	; 3595
; objeto 39: un tronco grueso
	defb 08ah,091h,0dfh,08bh,08dh,090h,091h,09ch,090h,0dfh,098h,08dh,08ah,09ah,08ch,090h	; 35a5
	defb 0f5h	; 35b5
; objeto 40: una tableta del Ik
	defb 08ah,091h,09eh,0dfh,08bh,09eh,09dh,093h,09ah,08bh,09eh,0dfh,09bh,09ah,093h,0dfh	; 35b6
	defb 0b6h,094h,0f5h	; 35c6
; objeto 41: una tableta del Akbal
	defb 08ah,091h,09eh,0dfh,08bh,09eh,09dh,093h,09ah,08bh,09eh,0dfh,09bh,09ah,093h,0dfh	; 35c9
	defb 0beh,094h,09dh,09eh,093h,0f5h	; 35d9
; objeto 42: una tableta del Kan
	defb 08ah,091h,09eh,0dfh,08bh,09eh,09dh,093h,09ah,08bh,09eh,0dfh,09bh,09ah,093h,0dfh	; 35df
	defb 0b4h,09eh,091h,0f5h	; 35ef
; objeto 43: una tableta del Chicchan
	defb 08ah,091h,09eh,0dfh,08bh,09eh,09dh,093h,09ah,08bh,09eh,0dfh,09bh,09ah,093h,0dfh	; 35f3
	defb 0bch,097h,096h,09ch,09ch,097h,09eh,091h,0f5h	; 3603
; objeto 44: una tableta del Cimi
	defb 08ah,091h,09eh,0dfh,08bh,09eh,09dh,093h,09ah,08bh,09eh,0dfh,09bh,09ah,093h,0dfh	; 360c
	defb 0bch,096h,092h,096h,0f5h	; 361c
; objeto 45: una tableta del Manik
	defb 08ah,091h,09eh,0dfh,08bh,09eh,09dh,093h,09ah,08bh,09eh,0dfh,09bh,09ah,093h,0dfh	; 3621
	defb 0b2h,09eh,091h,096h,094h,0f5h	; 3631
; objeto 46: una tableta del Lamat
	defb 08ah,091h,09eh,0dfh,08bh,09eh,09dh,093h,09ah,08bh,09eh,0dfh,09bh,09ah,093h,0dfh	; 3637
	defb 0b3h,09eh,092h,09eh,08bh,0f5h	; 3647
; objeto 47: una tableta del Muluc
	defb 08ah,091h,09eh,0dfh,08bh,09eh,09dh,093h,09ah,08bh,09eh,0dfh,09bh,09ah,093h,0dfh	; 364d
	defb 0b2h,08ah,093h,08ah,09ch,0f5h	; 365d
; objeto 48: una balsa
	defb 08ah,091h,09eh,0dfh,09dh,09eh,093h,08ch,09eh,0f5h	; 3663

; ===== LOS OBJETOS: donde esta cada texto =====
DATA_nombres_de_objetos:
; donde empieza cada uno
	defw 03340h,03349h,03352h,0335ah,03363h,0336eh,03379h,03383h	; 366d
	defw 0338ch,03394h,033a6h,033bbh,033ceh,033e6h,033fah,0340fh	; 367d
	defw 03424h,03439h,0344bh,0345fh,03475h,0347fh,0348ch,03495h	; 368d
	defw 0349fh,034b1h,034dch,034e4h,034eeh,034f9h,03505h,03516h	; 369d
	defw 0352dh,0353ch,03551h,03564h,03575h,03586h,03595h,035a5h	; 36ad
	defw 035b6h,035c9h,035dfh,035f3h,0360ch,03621h,03637h,0364dh	; 36bd
	defw 03663h	; 36cd

; ===== LAS LOCALIDADES: los textos, con los bits al reves =====
DATA_localidades_0:
; localidad 0: /  / **************************************** /  /  /         TEMPLOS SAGRADOS I PARTE /         ======================== /  /  /       
; Dirección: Andrés Samudio /  /     Programación: Juan Manuel Medina /  /           Gráficos: Paco Zarco /  /              Carlos Marqués /  /
; / **************************************** / 
	defb 0f2h,0f2h,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,0f2h,0f2h,0f2h,0dfh,0dfh,0dfh	; 36cf
	defb 0dfh,0dfh,0dfh,0dfh,0dfh,0abh,0bah,0b2h,0afh,0b3h,0b0h,0ach,0dfh,0ach,0beh,0b8h	; 36df
	defb 0adh,0beh,0bbh,0b0h,0ach,0dfh,0b6h,0dfh,0afh,0beh,0adh,0abh,0bah,0f2h,0dfh,0dfh	; 36ef
	defb 0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h	; 36ff
	defb 0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,0f2h,0f2h	; 370f
	defb 0f2h,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0bbh,096h,041h,09ch,048h,012h,0c5h,0dfh	; 371f
	defb 0beh,091h,09bh,08dh,0e9h,02fh,0ach,09eh,01fh,02bh,090h,0f2h,0f2h,0dfh,0dfh,0dfh	; 372f
	defb 0dfh,0afh,024h,038h,016h,09eh,048h,012h,0c5h,0dfh,0b5h,08ah,059h,0dfh,0b2h,059h	; 373f
	defb 08ah,052h,0dfh,0b2h,046h,04bh,09eh,0f2h,0f2h,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh	; 374f
	defb 0dfh,0dfh,0dfh,0b8h,08dh,0eah,021h,09ch,054h,0c5h,0dfh,0afh,018h,05ch,0a5h,05bh	; 375f
	defb 029h,0f2h,0f2h,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh	; 376f
	defb 0bch,05bh,06bh,0b2h,05bh,044h,0e9h,08ch,0f2h,0f2h,0f2h,07fh,07fh,07fh,07fh,07fh	; 377f
	defb 07fh,07fh,07fh,0f2h,0f5h	; 378f
; localidad 1: 
	defb 0f5h	; 3794
; localidad 2: 
	defb 0f5h	; 3795
; localidad 3: 
	defb 0f5h	; 3796
; localidad 4: 
	defb 0f5h	; 3797
; localidad 5: 
	defb 0f5h	; 3798
; localidad 6: 
	defb 0f5h	; 3799
; localidad 7: 
	defb 0f5h	; 379a
; localidad 8: ¡Has muerto! / 
	defb 0eeh,0b7h,068h,01fh,05ah,03ch,0deh,0f2h,0f5h	; 379b
; localidad 9: Te encuentras a bordo de una barca que navega entre Cozumel y tierras yucatanas. 
	defb 0abh,053h,058h,03eh,069h,068h,05dh,09dh,055h,09bh,05ch,045h,07dh,09dh,05bh,04dh	; 37a4
	defb 079h,091h,011h,09ah,098h,05dh,069h,053h,0bch,090h,085h,08ah,092h,052h,062h,033h	; 37b4
	defb 05ah,08dh,068h,086h,08ah,04dh,08bh,059h,051h,04ah,0f5h	; 37c4
; localidad 10: El mar está algo picado
	defb 0bah,02eh,092h,05bh,07ah,0dfh,056h,098h,05ch,023h,09ch,064h,0f5h	; 37cf
; localidad 11: Estás en medio de una tormenta
	defb 06dh,08ch,06eh,092h,046h,096h,05ch,045h,07dh,08bh,055h,092h,058h,036h,0f5h	; 37dc
; localidad 12: 
	defb 0f5h	; 37eb
; localidad 13: 
	defb 0f5h	; 37ec
; localidad 14: Sobre la roca que bordea la playa hay un pequeño templo
	defb 0ach,090h,09dh,041h,072h,024h,04dh,079h,09dh,055h,045h,09eh,072h,000h,09eh,086h	; 37ed
	defb 05dh,03dh,086h,073h,08fh,09ah,044h,09ah,0e5h,05ch,049h,03bh,093h,090h,0f5h	; 37fd
; localidad 15: ¡Otra vez ante un templo Maya! Recuerdas tus pasadas aventuras en Cozumel
	defb 0eeh,0b0h,050h,05dh,089h,025h,0dfh,059h,049h,073h,049h,03bh,063h,0b2h,09eh,086h	; 380c
	defb 09eh,0deh,0dfh,0adh,09ah,03eh,05ah,09bh,068h,017h,02fh,08fh,051h,034h,068h,011h	; 381c
	defb 058h,08bh,04eh,051h,06eh,0bch,090h,085h,08ah,092h,052h,0f5h	; 382c
; localidad 16: Estás en una sala con parte del techo derrumbado. Hay un bloque de piedra con un dibujo
	defb 06dh,02fh,058h,07dh,08ch,056h,09eh,07bh,08fh,05bh,049h,07ch,049h,007h,05ch,09bh	; 3838
	defb 05ah,002h,092h,09dh,064h,04ah,0b7h,09eh,086h,073h,037h,090h,044h,09ah,071h,023h	; 3848
	defb 046h,009h,07bh,08ah,043h,02bh,09dh,08ah,095h,090h,0f5h	; 3858
; localidad 17: En esta habitación para ritos hay varias vasijas y unos escombros junto a un altar
	defb 0bah,043h,09ah,05fh,0dfh,03dh,026h,036h,048h,0e7h,043h,08fh,05bh,05dh,08dh,00ch	; 3863
	defb 067h,03dh,042h,089h,05bh,096h,068h,089h,051h,096h,095h,068h,042h,027h,067h,057h	; 3873
	defb 029h,092h,02ah,067h,095h,027h,08bh,05ch,09eh,073h,056h,08bh,05bh,0f5h	; 3883
; localidad 18: En este terreno la vegetación es abundante. Hay árboles con frutos, cañas de bambú y juncos
	defb 0bah,043h,06ch,0dfh,08bh,05ah,08dh,058h,090h,072h,089h,09ah,098h,09ah,036h,048h	; 3891
	defb 0e7h,043h,065h,09eh,09dh,027h,09bh,059h,049h,04ah,0b7h,09eh,042h,0eah,08dh,09dh	; 38a1
	defb 030h,057h,07bh,099h,002h,08bh,054h,04ch,04dh,0e5h,051h,071h,031h,092h,09dh,0e6h	; 38b1
	defb 062h,095h,027h,09ch,054h,0f5h	; 38c1
; localidad 19: Estás en un terreno semidesértico, donde sólo crecen algunos chaparrales y cactus
	defb 06dh,02fh,058h,073h,08bh,05ah,08dh,058h,05ch,003h,092h,03ah,057h,0e9h,08dh,033h	; 38c7
	defb 029h,04ch,09bh,04fh,09bh,053h,08ch,0e7h,063h,09ch,041h,09ch,058h,0dfh,056h,047h	; 38d7
	defb 091h,067h,09ch,03dh,08fh,05bh,08dh,056h,065h,042h,04dh,09ch,017h,08ch,0f5h	; 38e7
; localidad 20: Otra zona de bosque variado. Hay cocoteros y árboles con lianas
	defb 0b0h,050h,05dh,085h,04fh,077h,09dh,054h,044h,053h,089h,05bh,096h,064h,04ah,0b7h	; 38f6
	defb 09eh,042h,029h,029h,08bh,05ah,067h,042h,0eah,08dh,09dh,030h,057h,07bh,040h,059h	; 3906
	defb 051h,0f5h	; 3916
; localidad 21: Un claro rodeado por vegetación tropical entremezclada con árboles de madera de balsa
	defb 0aah,043h,09ch,093h,05bh,05ch,024h,045h,064h,078h,089h,09ah,098h,09ah,036h,048h	; 3918
	defb 0e7h,043h,050h,090h,023h,09ch,056h,0dfh,069h,09ah,092h,025h,09ch,093h,060h,07bh	; 3928
	defb 0eah,08dh,09dh,030h,057h,071h,092h,034h,05ah,077h,09dh,056h,08ch,09eh,0f5h	; 3938
; localidad 22: Este foso estacado, es una trampa eficaz para felinos y antropoides despistados
	defb 039h,066h,099h,054h,05ch,09ah,05fh,09ch,064h,04ch,057h,07dh,050h,09eh,03bh,05dh	; 3947
	defb 09ah,021h,04dh,085h,01bh,05bh,05dh,099h,052h,04bh,067h,042h,059h,050h,090h,010h	; 3957
	defb 03ah,057h,06ah,023h,08ch,08bh,064h,08ch,0f5h	; 3967
; localidad 23: Estás en medio de la densa selva, rodeado de árboles de todo tipo
	defb 06dh,08ch,06eh,092h,046h,096h,090h,07eh,05dh,09bh,058h,08ch,05dh,08ch,052h,089h	; 3970
	defb 09eh,04ch,024h,045h,034h,075h,0eah,08dh,09dh,030h,057h,071h,03ch,09bh,05ch,033h	; 3980
	defb 010h,0f5h	; 3990
; localidad 24: Estás en una plazoleta rodeada al Norte, Este y Oeste por muros de piedra en los que hay unos agujeros y algunos bloques que sobresalen. La
; selva queda al Sur
	defb 06dh,02fh,058h,07dh,000h,09eh,085h,030h,09ah,08bh,05dh,024h,045h,060h,070h,0b1h	; 3992
	defb 055h,049h,04ch,039h,066h,042h,0b0h,06ch,078h,092h,04eh,054h,071h,023h,046h,009h	; 39a2
	defb 06eh,093h,054h,079h,03dh,042h,027h,067h,09eh,047h,095h,05ah,067h,042h,056h,047h	; 39b2
	defb 091h,067h,037h,090h,044h,057h,079h,01ch,02ah,057h,056h,058h,04ah,0b3h,05dh,08ch	; 39c2
	defb 052h,089h,05dh,044h,046h,09eh,070h,0ach,04eh,0f5h	; 39d2
; localidad 25: Los muros te rodean por tres lados, excepto por el Sur, donde la selva forma una barrera
	defb 0b3h,067h,092h,04eh,067h,066h,024h,045h,059h,078h,050h,065h,093h,064h,08ch,04ch	; 39dc
	defb 01dh,09ch,09ah,08fh,03ch,078h,052h,0dfh,0ach,04eh,04ch,09bh,04fh,045h,072h,08ch	; 39ec
	defb 052h,089h,05dh,099h,055h,092h,09eh,07dh,09dh,05bh,08dh,05ah,09eh,0f5h	; 39fc
; localidad 26: Hay muros al Norte y Este. Al Sur queda la selva y al Oeste termina la pared de un precipicio de montaña
	defb 0b7h,09eh,042h,092h,04eh,054h,070h,0b1h,055h,066h,042h,039h,049h,04ah,0beh,02eh	; 3a0a
	defb 0ach,04eh,0dfh,044h,046h,09eh,072h,08ch,052h,089h,05dh,086h,070h,0b0h,06ch,0dfh	; 3a1a
	defb 08bh,05ah,092h,04bh,09eh,072h,08fh,05bh,046h,0dfh,045h,073h,08fh,041h,048h,023h	; 3a2a
	defb 048h,075h,092h,04fh,036h,0e5h,09eh,0f5h	; 3a3a
; localidad 27: La ladera de montaña cierra el lado Oeste. En los otros tres lados están los muros
	defb 0b3h,05dh,093h,034h,05ah,077h,092h,04fh,036h,0e5h,05eh,096h,05ah,009h,074h,093h	; 3a42
	defb 064h,0dfh,0b0h,06ch,04ah,0bah,043h,06bh,090h,050h,067h,050h,065h,093h,064h,08ch	; 3a52
	defb 07ah,043h,06bh,092h,04eh,054h,0f5h	; 3a62
; localidad 28: De los tres muros el único que no tiene agujeros es el del Este. La ladera de montaña cubre el lado Oeste
	defb 0bbh,053h,06bh,050h,065h,092h,04eh,054h,074h,0e6h,091h,096h,029h,079h,091h,05ch	; 3a69
	defb 08bh,061h,053h,09eh,047h,095h,05ah,067h,065h,052h,07ch,039h,049h,04ah,0b3h,05dh	; 3a79
	defb 093h,034h,05ah,077h,092h,04fh,036h,0e5h,05eh,08ah,09dh,041h,074h,093h,064h,0dfh	; 3a89
	defb 0b0h,06ch,0f5h	; 3a99
; localidad 29: Al Norte reaparece de nuevo la espesa selva. Al Sur y Este, muros. La ladera de montaña cubre el Oeste
	defb 0beh,02eh,0b1h,055h,066h,041h,09eh,08fh,05bh,02ch,09ah,071h,091h,08ah,01eh,090h	; 3a9c
	defb 072h,057h,08fh,057h,05dh,08ch,052h,089h,09eh,04ah,0beh,02eh,0ach,04eh,062h,039h	; 3aac
	defb 049h,04ch,092h,04eh,054h,04ah,0b3h,05dh,093h,034h,05ah,077h,092h,04fh,036h,0e5h	; 3abc
	defb 05eh,08ah,09dh,041h,074h,0b0h,06ch,0f5h	; 3acc
; localidad 30: Muros en tres de los lados y al Norte la espesa selva que cierra el cuadrado
	defb 0b2h,04eh,054h,06eh,050h,057h,07eh,067h,093h,034h,067h,086h,070h,0b1h,055h,049h	; 3ad4
	defb 072h,057h,08fh,057h,05dh,08ch,052h,089h,09eh,079h,048h,05ah,009h,074h,03eh,034h	; 3ae4
	defb 08dh,064h,0f5h	; 3af4
; localidad 31: Muros en dos de los lados, la espesa selva al Norte y una magnífica panorámica marítima al Este
	defb 0b2h,04eh,054h,06eh,09bh,054h,07eh,067h,093h,064h,08ch,0d3h,072h,057h,08fh,057h	; 3af7
	defb 05dh,08ch,052h,089h,09eh,070h,0b1h,055h,066h,086h,07dh,092h,006h,091h,0e8h,021h	; 3b07
	defb 09ch,05dh,08fh,059h,055h,0eah,00bh,09ch,05dh,092h,05bh,0e8h,033h,092h,09eh,070h	; 3b17
	defb 039h,049h,0f5h	; 3b27
; localidad 32: Sólo la magnífica panorámica marina rompe la monotonía de los muros
	defb 0ach,0e7h,093h,090h,072h,092h,006h,091h,0e8h,021h,09ch,05dh,08fh,059h,055h,0eah	; 3b2a
	defb 00bh,09ch,05dh,092h,05bh,04bh,05dh,024h,03bh,09ah,072h,092h,04fh,090h,08bh,04fh	; 3b3a
	defb 0e8h,09eh,07eh,067h,092h,04eh,054h,0f5h	; 3b4a
; localidad 33: La caida al mar, al Este, cierra el cuadrado iniciado por los tres muros
	defb 0b3h,05eh,09eh,03ah,09eh,070h,092h,05bh,0d3h,070h,039h,049h,04ch,048h,05ah,009h	; 3b52
	defb 074h,03eh,034h,08dh,064h,0dfh,04bh,096h,048h,064h,078h,06bh,050h,065h,092h,04eh	; 3b62
	defb 054h,0f5h	; 3b72
; localidad 34: Cuatro muros con agujeros te rodean
	defb 0bch,08ah,09eh,050h,05ch,092h,04eh,054h,07bh,09eh,047h,095h,05ah,067h,066h,024h	; 3b74
	defb 045h,059h,0f5h	; 3b84
; localidad 35: Es una estrecha cornisa alrededor de un Cenote con agua turbia. Rodeándolo todo hay cuatro muros con agujeros
	defb 039h,07dh,057h,050h,02ch,097h,05eh,055h,091h,008h,05dh,056h,08dh,046h,046h,055h	; 3b87
	defb 0dfh,045h,073h,0bch,058h,090h,049h,07bh,09eh,047h,05dh,08bh,04eh,026h,09eh,04ah	; 3b97
	defb 0adh,090h,045h,00dh,028h,063h,03ch,09bh,05ch,03dh,042h,03eh,09eh,050h,05ch,092h	; 3ba7
	defb 04eh,054h,07bh,09eh,047h,095h,05ah,054h,0f5h	; 3bb7
; localidad 36: Nadas desesperado mientras el Cozumelano se larga con todo
	defb 0b1h,060h,08ch,06ah,057h,08fh,05ah,064h,0dfh,00bh,069h,051h,074h,0bch,090h,085h	; 3bc0
	defb 08ah,092h,052h,059h,090h,06fh,093h,05bh,098h,09eh,07bh,03ch,028h,0f5h	; 3bd0
; localidad 37: Caes al mar y te destrozas contra los arrecifes.
	defb 0bch,09eh,057h,070h,092h,05bh,062h,049h,06ah,050h,090h,085h,068h,09ch,04fh,050h	; 3bde
	defb 05dh,06bh,05bh,041h,048h,099h,057h,0d1h,0f5h	; 3bee
; localidad 38: Las lisas paredes del Cenote te rodean. De lo alto cuelga una liana
	defb 0b3h,068h,040h,08ch,068h,08fh,05bh,046h,057h,07ch,0bch,058h,090h,066h,066h,024h	; 3bf7
	defb 045h,059h,04ah,0bbh,053h,063h,056h,08bh,05ch,03eh,052h,098h,09eh,07dh,040h,059h	; 3c07
	defb 09eh,0f5h	; 3c17

; ===== LAS LOCALIDADES: donde esta cada texto =====
DATA_localidades:
; donde empieza cada uno
	defw 036cfh,03794h,03795h,03796h,03797h,03798h,03799h,0379ah	; 3c19
	defw 0379bh,037a4h,037cfh,037dch,037ebh,037ech,037edh,0380ch	; 3c29
	defw 03838h,03863h,03891h,038c7h,038f6h,03918h,03947h,03970h	; 3c39
	defw 03992h,039dch,03a0ah,03a42h,03a69h,03a9ch,03ad4h,03af7h	; 3c49
	defw 03b2ah,03b52h,03b74h,03b87h,03bc0h,03bdeh,03bf7h	; 3c59
; desde 0: nada
	defb 0ffh	; 3c67
; desde 1: nada
	defb 0ffh	; 3c68
; desde 2: nada
	defb 0ffh	; 3c69
; desde 3: nada
	defb 0ffh	; 3c6a
; desde 4: nada
	defb 0ffh	; 3c6b
; desde 5: nada
	defb 0ffh	; 3c6c
; desde 6: nada
	defb 0ffh	; 3c6d
; desde 7: nada
	defb 0ffh	; 3c6e
; desde 8: nada
	defb 0ffh	; 3c6f
; desde 9: AB a 14
	defb 00ah,00eh,0ffh	; 3c70
; desde 10: nada
	defb 0ffh	; 3c73
; desde 11: nada
	defb 0ffh	; 3c74
; desde 12: nada
	defb 0ffh	; 3c75
; desde 13: nada
	defb 0ffh	; 3c76
; desde 14: AR a 15
	defb 009h,00fh,0ffh	; 3c77
; desde 15: AB a 14, ENTRA a 16, E a 16, O a 18, S a 18, N a 18
	defb 00ah,00eh,00bh,010h,003h,010h,004h,012h,002h,012h,001h,012h,0ffh	; 3c7a
; desde 16: O a 15, SAL a 15, N a 17
	defb 004h,00fh,00ch,00fh,001h,011h,0ffh	; 3c87
; desde 17: S a 16
	defb 002h,010h,0ffh	; 3c8e
; desde 18: S a 15, O a 19
	defb 002h,00fh,004h,013h,0ffh	; 3c91
; desde 19: E a 18, N a 20
	defb 003h,012h,001h,014h,0ffh	; 3c96
; desde 20: S a 19, N a 21
	defb 002h,013h,001h,015h,0ffh	; 3c9b
; desde 21: S a 20, NE a 23, AB a 22
	defb 002h,014h,005h,017h,00ah,016h,0ffh	; 3ca0
; desde 22: AR a 21
	defb 009h,015h,0ffh	; 3ca7
; desde 23: SO a 21, N a 24
	defb 008h,015h,001h,018h,0ffh	; 3caa
; desde 24: S a 23, O a 25, N a 33, AR a 33
	defb 002h,017h,004h,019h,001h,021h,009h,021h,0ffh	; 3caf
; desde 25: E a 24, O a 26
	defb 003h,018h,004h,01ah,0ffh	; 3cb8
; desde 26: E a 25, N a 27
	defb 003h,019h,001h,01bh,0ffh	; 3cbd
; desde 27: S a 26, N a 28
	defb 002h,01ah,001h,01ch,0ffh	; 3cc2
; desde 28: S a 27, N a 29
	defb 002h,01bh,001h,01dh,0ffh	; 3cc7
; desde 29: S a 28, E a 30
	defb 002h,01ch,003h,01eh,0ffh	; 3ccc
; desde 30: O a 29, E a 31, SO a 28
	defb 004h,01dh,003h,01fh,008h,01ch,0ffh	; 3cd1
; desde 31: O a 30, S a 32, E a 37
	defb 004h,01eh,002h,020h,003h,025h,0ffh	; 3cd8
; desde 32: N a 31, S a 33, NO a 30, E a 37
	defb 001h,01fh,002h,021h,006h,01eh,003h,025h,0ffh	; 3cdf
; desde 33: N a 32, O a 34, S a 24, E a 37
	defb 001h,020h,004h,022h,002h,018h,003h,025h,0ffh	; 3ce8
; desde 34: E a 33, SE a 24, S a 25, SO a 26, O a 27, NO a 28, N a 35, NE a 32
	defb 003h,021h,007h,018h,002h,019h,008h,01ah,004h,01bh,006h,01ch,001h,023h,005h,020h	; 3cf1
	defb 0ffh	; 3d01
; desde 35: S a 34, N a 37, E a 37, O a 37, AB a 38, ENTRA a 38, SALTA a 38
	defb 002h,022h,001h,025h,003h,025h,004h,025h,00ah,026h,00bh,026h,00dh,026h,0ffh	; 3d02
; desde 36: nada
	defb 0ffh	; 3d11
; desde 37: nada
	defb 0ffh	; 3d12
; desde 38: AR a 35
	defb 009h,023h,0ffh	; 3d13

; ===== LAS CONEXIONES: palabra y localidad =====
DATA_conexiones:
; donde empieza la de cada localidad
	defw 03c67h,03c68h,03c69h,03c6ah,03c6bh,03c6ch,03c6dh,03c6eh	; 3d16
	defw 03c6fh,03c70h,03c73h,03c74h,03c75h,03c76h,03c77h,03c7ah	; 3d26
	defw 03c87h,03c8eh,03c91h,03c96h,03c9bh,03ca0h,03ca7h,03caah	; 3d36
	defw 03cafh,03cb8h,03cbdh,03cc2h,03cc7h,03ccch,03cd1h,03cd8h	; 3d46
	defw 03cdfh,03ce8h,03cf1h,03d02h,03d11h,03d12h,03d13h	; 3d56

; ===== EL NOMBRE Y EL ADJETIVO DE CADA OBJETO =====
DATA_palabras_de_objetos:
	defb 04fh,0ffh	; 3d64
	defb 044h,0ffh	; 3d66
	defb 032h,0ffh	; 3d68
	defb 0ffh,0ffh	; 3d6a
	defb 033h,0ffh	; 3d6c
	defb 036h,0ffh	; 3d6e
	defb 037h,0ffh	; 3d70
	defb 039h,0ffh	; 3d72
	defb 03ah,0ffh	; 3d74
	defb 03bh,066h	; 3d76
	defb 03bh,067h	; 3d78
	defb 03bh,068h	; 3d7a
	defb 03bh,069h	; 3d7c
	defb 03bh,06ah	; 3d7e
	defb 03bh,06bh	; 3d80
	defb 03bh,06ch	; 3d82
	defb 03bh,06dh	; 3d84
	defb 03bh,06fh	; 3d86
	defb 03bh,06eh	; 3d88
	defb 04bh,0ffh	; 3d8a
	defb 03ch,0ffh	; 3d8c
	defb 03dh,0ffh	; 3d8e
	defb 03eh,0ffh	; 3d90
	defb 03fh,0ffh	; 3d92
	defb 040h,0ffh	; 3d94
	defb 03fh,0ffh	; 3d96
	defb 041h,0ffh	; 3d98
	defb 042h,0ffh	; 3d9a
	defb 043h,0ffh	; 3d9c
	defb 046h,0ffh	; 3d9e
	defb 047h,0ffh	; 3da0
	defb 047h,0ffh	; 3da2
	defb 048h,0ffh	; 3da4
	defb 048h,0ffh	; 3da6
	defb 049h,071h	; 3da8
	defb 049h,070h	; 3daa
	defb 04ch,072h	; 3dac
	defb 04ch,073h	; 3dae
	defb 04ch,074h	; 3db0
	defb 04ch,075h	; 3db2
	defb 050h,066h	; 3db4
	defb 050h,067h	; 3db6
	defb 050h,068h	; 3db8
	defb 050h,069h	; 3dba
	defb 050h,06ah	; 3dbc
	defb 050h,06bh	; 3dbe
	defb 050h,06ch	; 3dc0
	defb 050h,06dh	; 3dc2
	defb 04dh,0ffh	; 3dc4

; ===== LO QUE PESA: bit 6, guarda cosas; bit 7, se puede poner =====
DATA_pesos:
	defb 041h,041h,00ah,001h,004h,003h,001h,001h,003h,001h,001h,001h,001h,001h,001h,001h	; 3dc6
	defb 001h,000h,000h,001h,088h,004h,00ah,001h,001h,002h,003h,003h,002h,083h,01eh,019h	; 3dd6
	defb 014h,00fh,005h,005h,01eh,01eh,01eh,01eh,001h,001h,001h,001h,001h,001h,001h,001h	; 3de6
	defb 03ch	; 3df6

; ===== LAS DIECISEIS CLASES DE CADA OBJETO, que pone el autor y mira HASAT (solo en la version 2) =====
DATA_clases_de_objetos:
; 0: la 11
; 1: la 12, la 13
; 2: la 1, la 11, la 12
; 3: la 2, la 11, la 13
; 4: la 2
; 5: la 8, la 9, la 12
; 6: la 8, la 9, la 11, la 13
; 7: la 11, la 12, la 13
; 8: la 12
; 9: la 0
; 10: la 0
; 11: la 0
; 12: la 0
; 13: la 0
; 14: la 0
; 15: la 0
; 16: la 0
; 19: la 15
; 20: la 11, la 12
; 21: la 10, la 12
; 22: la 10, la 11, la 12
; 23: la 8, la 9, la 13
; 24: la 13
; 25: la 13
; 26: la 11, la 12
; 28: la 2, la 12
; 29: la 2, la 11, la 13
; 30: la 11, la 12
; 31: la 11, la 12
; 32: la 11, la 12
; 33: la 11, la 12
; 34: la 12
; 35: la 12
; 36: la 1, la 2, la 11, la 12, la 14
; 37: la 1, la 2, la 11, la 12, la 14
; 38: la 1, la 2, la 11, la 12, la 14
; 39: la 1, la 2, la 11, la 12, la 14
; 48: la 1, la 12, la 15
	defb 008h,000h	; 3df7
	defb 030h,000h	; 3df9
	defb 018h,002h	; 3dfb
	defb 028h,004h	; 3dfd
	defb 000h,004h	; 3dff
	defb 013h,000h	; 3e01
	defb 02bh,000h	; 3e03
	defb 038h,000h	; 3e05
	defb 010h,000h	; 3e07
	defb 000h,001h	; 3e09
	defb 000h,001h	; 3e0b
	defb 000h,001h	; 3e0d
	defb 000h,001h	; 3e0f
	defb 000h,001h	; 3e11
	defb 000h,001h	; 3e13
	defb 000h,001h	; 3e15
	defb 000h,001h	; 3e17
	defb 000h,000h	; 3e19
	defb 000h,000h	; 3e1b
	defb 080h,000h	; 3e1d
	defb 018h,000h	; 3e1f
	defb 014h,000h	; 3e21
	defb 01ch,000h	; 3e23
	defb 023h,000h	; 3e25
	defb 020h,000h	; 3e27
	defb 020h,000h	; 3e29
	defb 018h,000h	; 3e2b
	defb 000h,000h	; 3e2d
	defb 010h,004h	; 3e2f
	defb 028h,004h	; 3e31
	defb 018h,000h	; 3e33
	defb 018h,000h	; 3e35
	defb 018h,000h	; 3e37
	defb 018h,000h	; 3e39
	defb 010h,000h	; 3e3b
	defb 010h,000h	; 3e3d
	defb 058h,006h	; 3e3f
	defb 058h,006h	; 3e41
	defb 058h,006h	; 3e43
	defb 058h,006h	; 3e45
	defb 000h,000h	; 3e47
	defb 000h,000h	; 3e49
	defb 000h,000h	; 3e4b
	defb 000h,000h	; 3e4d
	defb 000h,000h	; 3e4f
	defb 000h,000h	; 3e51
	defb 000h,000h	; 3e53
	defb 000h,000h	; 3e55
	defb 090h,002h	; 3e57

; ===== DONDE EMPIEZA CADA OBJETO: 252 en ninguna parte, 253 puesto, 254 encima =====
DATA_donde_empiezan:
; 0 un cajón: 9
; 1 una caña: 7
; 2 un remo: 4
; 3 una piel: en ninguna parte
; 4 una cuerda: 9
; 5 una papaya: 7
; 6 un gusano: 7
; 7 un papel: encima
; 8 una red: 14
; 9 una cuenta del Ik: en ninguna parte
; 10 una cuenta del Akbal: en ninguna parte
; 11 una cuenta del Kan: en ninguna parte
; 12 una cuenta del Chicchan: en ninguna parte
; 13 una cuenta del Cimi: en ninguna parte
; 14 una cuenta del Manik: en ninguna parte
; 15 una cuenta del Lamat: en ninguna parte
; 16 una cuenta del Muluc: en ninguna parte
; 17 una cuenta del Oc: 34
; 18 una cuenta del Imix: 17
; 19 una ristra de cuentas: en ninguna parte
; 20 un collar: en ninguna parte
; 21 una hachuela: 7
; 22 un hacha: en ninguna parte
; 23 una fruta: 7
; 24 una púa de cactus: 7
; 25 una fruta atravesada por una púa de cactus: en ninguna parte
; 26 un palo: 19
; 27 una liana: en ninguna parte
; 28 una estaca: 7
; 29 un cascabel: en ninguna parte
; 30 un jaguar muerto: en ninguna parte
; 31 un jaguar despellejado: en ninguna parte
; 32 un mono muerto: en ninguna parte
; 33 un mono despellejado: en ninguna parte
; 34 una piel de jaguar: en ninguna parte
; 35 una piel de mono: en ninguna parte
; 36 un tronco rugoso: en ninguna parte
; 37 un tronco liso: en ninguna parte
; 38 un tronco recto: en ninguna parte
; 39 un tronco grueso: en ninguna parte
; 40 una tableta del Ik: 29
; 41 una tableta del Akbal: 30
; 42 una tableta del Kan: 32
; 43 una tableta del Chicchan: 25
; 44 una tableta del Cimi: en ninguna parte
; 45 una tableta del Manik: 28
; 46 una tableta del Lamat: 33
; 47 una tableta del Muluc: 7
; 48 una balsa: en ninguna parte
	defb 009h,007h,004h,0fch,009h,007h,007h,0feh,00eh,0fch,0fch,0fch,0fch,0fch,0fch,0fch	; 3e59
	defb 0fch,022h,011h,0fch,0fch,007h,0fch,007h,007h,0fch,013h,0fch,007h,0fch,0fch,0fch	; 3e69
	defb 0fch,0fch,0fch,0fch,0fch,0fch,0fch,0fch,01dh,01eh,020h,019h,0fch,01ch,021h,007h	; 3e79
	defb 0fch,0ffh	; 3e89
; 0, _ _: AT 0; WINDOW 1; WINAT 0,0; WINSIZE 31,53; CENTRE; CLS; DESC 0; ANYKEY; CLS; PROCESS 5; GOTO 9
	defb 000h,000h,04eh,001h,052h,000h,000h,06bh,01fh,035h,06dh,01dh,013h,000h,018h,01dh	; 3e8b
	defb 04bh,005h,025h,009h,0ffh	; 3e9b
; 0, _ _: ATGT 38; MES 0
	defb 002h,026h,04dh,000h,0ffh	; 3ea0
; 0, _ _: AT 8; DESC 8; ANYKEY; END
	defb 000h,008h,013h,008h,018h,015h,0ffh	; 3ea5
; 0, _ _: COPYFF 38,2; AT 9; COPYFF 78,2
	defb 07dh,026h,002h,000h,009h,07dh,04eh,002h,0ffh	; 3eac
; 0, _ _: AT 24; ZERO 97; COPYFF 253,67; SET 253; PROCESS 18; PROCESS 6
	defb 000h,018h,00bh,061h,07dh,0fdh,043h,02fh,0fdh,04bh,012h,04bh,006h,0ffh	; 3eb5
; 0, _ _: ZERO 253; NOTZERO 2; NOTSAME 2,68; PICTURE @2; PROCESS 16; WINDOW 0; PROCESS 15; COPYFF 2,68; SKIP 1
	defb 00bh,0fdh,00ch,002h,050h,002h,044h,0d4h,002h,04bh,010h,04eh,000h,04bh,00fh,07dh	; 3ec3
	defb 002h,044h,074h,001h,0ffh	; 3ed3
; 0, _ _: NOTZERO 68; NOTSAME 2,68; PROCESS 17; PROCESS 18
	defb 00ch,044h,050h,002h,044h,04bh,011h,04bh,012h,0ffh	; 3ed8
; 0, _ _: WINDOW 3; PRINTAT 0,0; SYSMESS 115; TAB 0; LET 2,27; ATGT 12; LET 2,28; ATGT 14; LET 2,29; ATGT 15; LET 2,30; ATGT 16; LET 2,31; ATGT 17; LET
; 2,32; ATGT 23; LET 2,33; ATGT 24; LET 2,34; ATGT 34; LET 2,35; ATGT 35; LET 2,36; ATGT 36; LET 2,37; ATGT 37; LET 2,35
	defb 04eh,003h,063h,000h,000h,036h,073h,076h,000h,033h,002h,01bh,002h,00ch,033h,002h	; 3ee2
	defb 01ch,002h,00eh,033h,002h,01dh,002h,00fh,033h,002h,01eh,002h,010h,033h,002h,01fh	; 3ef2
	defb 002h,011h,033h,002h,020h,002h,017h,033h,002h,021h,002h,018h,033h,002h,022h,002h	; 3f02
	defb 022h,033h,002h,023h,002h,023h,033h,002h,024h,002h,024h,033h,002h,025h,002h,025h	; 3f12
	defb 033h,002h,023h,0ffh	; 3f22
; 0, _ _: GT 38,8; LT 38,39; MES @2; BACKAT
	defb 00eh,026h,008h,00fh,026h,027h,0cdh,002h,062h,0ffh	; 3f26
; 0, _ _: CLEAR 69; WINDOW 1
	defb 030h,045h,04eh,001h,0ffh	; 3f30
; 0, _ _: AT 24; ZERO 97; SET 97; MESSAGE 132; ANYKEY; COPYFF 67,253; RESTART
	defb 000h,018h,00bh,061h,02fh,061h,026h,084h,018h,07dh,043h,0fdh,075h,0ffh	; 3f35
; 0, _ _: ZERO 28; DESC @38; AT 9; DESC @78
	defb 00bh,01ch,093h,026h,000h,009h,093h,04eh,0ffh	; 3f43
; 0, _ _: PROCESS 2
	defb 04bh,002h,0ffh	; 3f4c
; 0, _ _: PROCESS 1
	defb 04bh,001h,0ffh	; 3f4f

; ----- proceso 0: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_0:
; _ _
	defb 0ffh,0ffh,08bh,03eh	; 3f52
; _ _
	defb 0ffh,0ffh,0a0h,03eh	; 3f56
; _ _
	defb 0ffh,0ffh,0a5h,03eh	; 3f5a
; _ _
	defb 0ffh,0ffh,0ach,03eh	; 3f5e
; _ _
	defb 0ffh,0ffh,0b5h,03eh	; 3f62
; _ _
	defb 0ffh,0ffh,0c3h,03eh	; 3f66
; _ _
	defb 0ffh,0ffh,0d8h,03eh	; 3f6a
; _ _
	defb 0ffh,0ffh,0e2h,03eh	; 3f6e
; _ _
	defb 0ffh,0ffh,026h,03fh	; 3f72
; _ _
	defb 0ffh,0ffh,030h,03fh	; 3f76
; _ _
	defb 0ffh,0ffh,035h,03fh	; 3f7a
; _ _
	defb 0ffh,0ffh,043h,03fh	; 3f7e
; _ _
	defb 0ffh,0ffh,04ch,03fh	; 3f82
; _ _
	defb 0ffh,0ffh,04fh,03fh	; 3f86
; fin del proceso 0
	defb 000h,000h	; 3f8a
; 1, SACA _: SETCO @51; SAME 54,25; CREATE @51
	defb 0b8h,033h,04ch,036h,019h,0ach,033h,0ffh	; 3f8c
; 1, _ _: PROCESS 6; MINUS 108,1; MINUS 77,1; EQ 77,1; SYSMESS 82; GOTO 8; SET 69; RESTART
	defb 04bh,006h,032h,06ch,001h,032h,04dh,001h,00dh,04dh,001h,036h,052h,025h,008h,02fh	; 3f94
	defb 045h,075h,0ffh	; 3fa4
; 1, _ _: EQ 77,6; SYSMESS 106
	defb 00dh,04dh,006h,036h,06ah,0ffh	; 3fa7
; 1, _ _: NOTZERO 77; LT 77,5; SYSMESS 107; AT 9; NOTEQ 78,11; NOTEQ 78,14; LET 96,3; MES 155; PROCESS 28
	defb 00ch,04dh,00fh,04dh,005h,036h,06bh,000h,009h,04fh,04eh,00bh,04fh,04eh,00eh,033h	; 3fad
	defb 060h,003h,04dh,09bh,04bh,01ch,0ffh	; 3fbd
; 1, _ _: NOTAT 9; CLEAR 105; CLEAR 106
	defb 001h,009h,030h,069h,030h,06ah,0ffh	; 3fc4
; 1, _ _: MINUS 105,1; EQ 105,1; MESSAGE 170; LET 78,11; LET 106,15; ISAT 4,4; CREATE 4
	defb 032h,069h,001h,00dh,069h,001h,026h,0aah,033h,04eh,00bh,033h,06ah,00fh,037h,004h	; 3fcb
	defb 004h,02ch,004h,0ffh	; 3fdb
; 1, _ _: EQ 105,1; CREATE 2; CLEAR 105; RESTART
	defb 00dh,069h,001h,02ch,002h,030h,069h,075h,0ffh	; 3fdf
; 1, _ _: EQ 105,7; MESSAGE 167
	defb 00dh,069h,007h,026h,0a7h,0ffh	; 3fe8
; 1, _ _: EQ 105,5; MESSAGE 168
	defb 00dh,069h,005h,026h,0a8h,0ffh	; 3fee
; 1, _ _: EQ 105,3; MESSAGE 169
	defb 00dh,069h,003h,026h,0a9h,0ffh	; 3ff4
; 1, _ _: AT 9; MINUS 106,1; EQ 106,1; CLEAR 106; MESSAGE 164; END
	defb 000h,009h,032h,06ah,001h,00dh,06ah,001h,030h,06ah,026h,0a4h,015h,0ffh	; 3ffa
; 1, _ _: EQ 106,7; MESSAGE 163
	defb 00dh,06ah,007h,026h,0a3h,0ffh	; 4008
; 1, _ _: CLEAR 104; ATGT 35; SET 104
	defb 030h,068h,002h,023h,02fh,068h,0ffh	; 400e
; 1, _ _: ZERO 104; CLEAR 96
	defb 00bh,068h,030h,060h,0ffh	; 4015
; 1, _ _: MINUS 96,1; EQ 96,1; SYSMESS 83; GOTO 8; SET 69; RESTART
	defb 032h,060h,001h,00dh,060h,001h,036h,053h,025h,008h,02fh,045h,075h,0ffh	; 401a
; 1, _ _: NOTZERO 104; ZERO 95; ZERO 96; LET 96,5
	defb 00ch,068h,00bh,05fh,00bh,060h,033h,060h,005h,0ffh	; 4028
; 1, _ _: PROCESS 3
	defb 04bh,003h,0ffh	; 4032
; 1, _ _: PARSE 0; SYSMESS 6; REDO
	defb 049h,000h,036h,006h,06ch,0ffh	; 4035
; 1, DISPA _: NOTEQ 34,68; NOTEQ 44,68; SKIP 1
	defb 04fh,022h,044h,04fh,02ch,044h,074h,001h,0ffh	; 403b
; 1, DISPA _: EQ 44,68; COPYFF 44,34; COPYFF 44,46; COPYFF 45,35; COPYFF 45,47; SET 44; SET 45
	defb 00dh,02ch,044h,07dh,02ch,022h,07dh,02ch,02eh,07dh,02dh,023h,07dh,02dh,02fh,02fh	; 4044
	defb 02ch,02fh,02dh,0ffh	; 4054
; 1, _ _: NOUN2 251; LT 34,250; EQ 72,255; COPYFF 71,72; COPYFF 73,74
	defb 045h,0fbh,00fh,022h,0fah,00dh,048h,0ffh,07dh,047h,048h,07dh,049h,04ah,0ffh	; 4058
; 1, _ _: NOUN2 251; LT 34,250; COPYFF 34,71; SYNONYM 255,251
	defb 045h,0fbh,00fh,022h,0fah,07dh,022h,047h,024h,0ffh,0fbh,0ffh	; 4067
; 1, _ _: NOUN2 251; LT 45,250; COPYFF 45,74
	defb 045h,0fbh,00fh,02dh,0fah,07dh,02dh,04ah,0ffh	; 4073
; 1, _ P: LT 33,250; COPYFF 33,70
	defb 00fh,021h,0fah,07dh,021h,046h,0ffh	; 407c
; 1, _ P: LT 35,250; COPYFF 35,73
	defb 00fh,023h,0fah,07dh,023h,049h,0ffh	; 4083
; 1, _ P: LT 44,250; COPYFF 44,72; LT 45,250; COPYFF 45,74
	defb 00fh,02ch,0fah,07dh,02ch,048h,00fh,02dh,0fah,07dh,02dh,04ah,0ffh	; 408a
; 1, _ P: SYNONYM 250,255; SET 34
	defb 024h,0fah,0ffh,02fh,022h,0ffh	; 4097
; 1, V _: COPYFF 70,33; EQ 34,255; COPYFF 71,34; COPYFF 73,35; COPYFF 72,44; COPYFF 74,45
	defb 07dh,046h,021h,00dh,022h,0ffh,07dh,047h,022h,07dh,049h,023h,07dh,048h,02ch,07dh	; 409d
	defb 04ah,02dh,0ffh	; 40ad
; 1, V _: COPYFF 75,36; COPYFF 76,43; SKIP 1
	defb 07dh,04bh,024h,07dh,04ch,02bh,074h,001h,0ffh	; 40b0
; 1, _ _: COPYFF 33,70; COPYFF 34,71; COPYFF 44,72; COPYFF 35,73; COPYFF 45,74; COPYFF 36,75; COPYFF 43,76
	defb 07dh,021h,046h,07dh,022h,047h,07dh,02ch,048h,07dh,023h,049h,07dh,02dh,04ah,07dh	; 40b9
	defb 024h,04bh,07dh,02bh,04ch,0ffh	; 40c9
; 1, SALTA _: AT 9; SYNONYM 10,255
	defb 000h,009h,024h,00ah,0ffh,0ffh	; 40cf
; 1, SALTA _: NOTZERO 95; SYNONYM 10,255
	defb 00ch,05fh,024h,00ah,0ffh,0ffh	; 40d5
; 1, NADA _: AT 9; SYNONYM 10,255
	defb 000h,009h,024h,00ah,0ffh,0ffh	; 40db
; 1, NADA _: NOTZERO 95; SYNONYM 10,255
	defb 00ch,05fh,024h,00ah,0ffh,0ffh	; 40e1
; 1, DEJA BARCA: AT 9; SYNONYM 10,255
	defb 000h,009h,024h,00ah,0ffh,0ffh	; 40e7
; 1, DEJA BALSA: NOTZERO 95; SYNONYM 10,255
	defb 00ch,05fh,024h,00ah,0ffh,0ffh	; 40ed
; 1, APRET _: NOTZERO 99; LT 34,5; COPYFF 34,44; COPYFF 35,45; SYNONYM 57,185
	defb 00ch,063h,00fh,022h,005h,07dh,022h,02ch,07dh,023h,02dh,024h,039h,0b9h,0ffh	; 40f3
; 1, DáRSE _: GT 34,198; LT 34,201; COPYFF 34,2; COPYFF 44,34; COPYFF 2,44
	defb 00eh,022h,0c6h,00fh,022h,0c9h,07dh,022h,002h,07dh,02ch,022h,07dh,002h,02ch,0ffh	; 4102
; 1, PEDIR _: GT 34,198; LT 34,201; COPYFF 34,2; COPYFF 44,34; COPYFF 2,44
	defb 00eh,022h,0c6h,00fh,022h,0c9h,07dh,022h,002h,07dh,02ch,022h,07dh,002h,02ch,0ffh	; 4112
; 1, AMARR CUERD: COPYFF 34,2; COPYFF 44,34; COPYFF 2,44
	defb 07dh,022h,002h,07dh,02ch,022h,07dh,002h,02ch,0ffh	; 4122
; 1, AMARR REMO: NOUN2 255; LET 44,51
	defb 045h,0ffh,033h,02ch,033h,0ffh	; 412c
; 1, _ _: EQ 31,255; PLUS 32,1; CLEAR 31; SKIP 1
	defb 00dh,01fh,0ffh,031h,020h,001h,030h,01fh,074h,001h,0ffh	; 4132
; 1, _ _: PLUS 31,1
	defb 031h,01fh,001h,0ffh	; 413d
; 1, _ _: WHATO; EQ 33,255; GT 34,198; LT 34,201; SYNONYM 89,255
	defb 064h,00dh,021h,0ffh,00eh,022h,0c6h,00fh,022h,0c9h,024h,059h,0ffh,0ffh	; 4141
; 1, ATACA KUILL: SYNONYM 75,200
	defb 024h,04bh,0c8h,0ffh	; 414f
; 1, CLAVA _: NOUN2 64; COPYFF 34,44; SYNONYM 98,64
	defb 045h,040h,07dh,022h,02ch,024h,062h,040h,0ffh	; 4153
; 1, CLAVA ESPIN: NOUN2 55; CARRIED 24; SYNONYM 97,55
	defb 045h,037h,008h,018h,024h,061h,037h,0ffh	; 415c
; 1, RS _: SYNONYM 85,176
	defb 024h,055h,0b0h,0ffh	; 4164
; 1, LR _: SYNONYM 86,176
	defb 024h,056h,0b0h,0ffh	; 4168
; 1, CORTA áRBOL: SYNONYM 74,76
	defb 024h,04ah,04ch,0ffh	; 416c
; 1, DEJA COLLA: AT 34; NOUN2 185; SYNONYM 64,60
	defb 000h,022h,045h,0b9h,024h,040h,03ch,0ffh	; 4170
; 1, PON COLLA: AT 34; NOUN2 185; CARRIED 20; ZERO 186; SET 186; MESSAGE 147; CREATE 20; REDO
	defb 000h,022h,045h,0b9h,008h,014h,00bh,0bah,02fh,0bah,026h,093h,02ch,014h,06ch,0ffh	; 4178
; 1, AGARR _: PREP 3; SYNONYM 84,255
	defb 044h,003h,024h,054h,0ffh,0ffh	; 4188
; 1, DEJA _: PREP 2; SYNONYM 83,255
	defb 044h,002h,024h,053h,0ffh,0ffh	; 418e
; 1, PON _: PREP 2; SYNONYM 83,255
	defb 044h,002h,024h,053h,0ffh,0ffh	; 4194
; 1, _ _: NOUN2 72; ADJECT1 255; LET 35,112
	defb 045h,048h,010h,0ffh,033h,023h,070h,0ffh	; 419a
; 1, _ _: NOUN2 71; ADJECT1 255; LET 35,113
	defb 045h,047h,010h,0ffh,033h,023h,071h,0ffh	; 41a2
; 1, _ _: PROCESS 4; ISDONE; REDO
	defb 04bh,004h,072h,06ch,0ffh	; 41aa
; 1, _ _: COPYFF 38,2; MOVE 2; PROCESS 10; ISDONE; NOTZERO 99; MESSAGE 148; REDO
	defb 07dh,026h,002h,06ah,002h,04bh,00ah,072h,00ch,063h,026h,094h,06ch,0ffh	; 41af
; 1, _ _: ISNDONE; LET 3,89; PROCESS 25; LET 3,91; PROCESS 25; COPYFF 2,38; RESTART
	defb 073h,033h,003h,059h,04bh,019h,033h,003h,05bh,04bh,019h,07dh,002h,026h,075h,0ffh	; 41bd
; 1, _ _: NEWTEXT; GT 33,13; SYSMESS 8; REDO
	defb 05ch,00eh,021h,00dh,036h,008h,06ch,0ffh	; 41cd
; 1, _ _: SYSMESS 7; LT 33,9; SYSMESS 3
	defb 036h,007h,00fh,021h,009h,036h,003h,0ffh	; 41d5
; 1, _ _: COPYFF 33,2; PLUS 2,142; SYSMESS @2; SYSMESS 4; ZERO 99; PROCESS 7
	defb 07dh,021h,002h,031h,002h,08eh,0b6h,002h,036h,004h,00bh,063h,04bh,007h,0ffh	; 41dd
; 1, _ _: NOTZERO 99; NEWLINE
	defb 00ch,063h,034h,0ffh	; 41ec
; 1, _ _: REDO
	defb 06ch,0ffh	; 41f0

; ----- proceso 1: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_1:
; SACA _
	defb 054h,0ffh,08ch,03fh	; 41f2
; _ _
	defb 0ffh,0ffh,094h,03fh	; 41f6
; _ _
	defb 0ffh,0ffh,0a7h,03fh	; 41fa
; _ _
	defb 0ffh,0ffh,0adh,03fh	; 41fe
; _ _
	defb 0ffh,0ffh,0c4h,03fh	; 4202
; _ _
	defb 0ffh,0ffh,0cbh,03fh	; 4206
; _ _
	defb 0ffh,0ffh,0dfh,03fh	; 420a
; _ _
	defb 0ffh,0ffh,0e8h,03fh	; 420e
; _ _
	defb 0ffh,0ffh,0eeh,03fh	; 4212
; _ _
	defb 0ffh,0ffh,0f4h,03fh	; 4216
; _ _
	defb 0ffh,0ffh,0fah,03fh	; 421a
; _ _
	defb 0ffh,0ffh,008h,040h	; 421e
; _ _
	defb 0ffh,0ffh,00eh,040h	; 4222
; _ _
	defb 0ffh,0ffh,015h,040h	; 4226
; _ _
	defb 0ffh,0ffh,01ah,040h	; 422a
; _ _
	defb 0ffh,0ffh,028h,040h	; 422e
; _ _
	defb 0ffh,0ffh,032h,040h	; 4232
; _ _
	defb 0ffh,0ffh,035h,040h	; 4236
; DISPA _
	defb 049h,0ffh,03bh,040h	; 423a
; DISPA _
	defb 049h,0ffh,044h,040h	; 423e
; _ _
	defb 0ffh,0ffh,058h,040h	; 4242
; _ _
	defb 0ffh,0ffh,067h,040h	; 4246
; _ _
	defb 0ffh,0ffh,073h,040h	; 424a
; _ P
	defb 0ffh,0fbh,07ch,040h	; 424e
; _ P
	defb 0ffh,0fbh,083h,040h	; 4252
; _ P
	defb 0ffh,0fbh,08ah,040h	; 4256
; _ P
	defb 0ffh,0fbh,097h,040h	; 425a
; V _
	defb 0fah,0ffh,09dh,040h	; 425e
; V _
	defb 0fah,0ffh,0b0h,040h	; 4262
; _ _
	defb 0ffh,0ffh,0b9h,040h	; 4266
; SALTA _
	defb 00dh,0ffh,0cfh,040h	; 426a
; SALTA _
	defb 00dh,0ffh,0d5h,040h	; 426e
; NADA _
	defb 041h,0ffh,0dbh,040h	; 4272
; NADA _
	defb 041h,0ffh,0e1h,040h	; 4276
; DEJA BARCA
	defb 04ch,0b2h,0e7h,040h	; 427a
; DEJA BALSA
	defb 04ch,04dh,0edh,040h	; 427e
; APRET _
	defb 039h,0ffh,0f3h,040h	; 4282
; DáRSE _
	defb 030h,0ffh,002h,041h	; 4286
; PEDIR _
	defb 063h,0ffh,012h,041h	; 428a
; AMARR CUERD
	defb 042h,033h,022h,041h	; 428e
; AMARR REMO
	defb 042h,032h,02ch,041h	; 4292
; _ _
	defb 0ffh,0ffh,032h,041h	; 4296
; _ _
	defb 0ffh,0ffh,03dh,041h	; 429a
; _ _
	defb 0ffh,0ffh,041h,041h	; 429e
; ATACA KUILL
	defb 061h,0c8h,04fh,041h	; 42a2
; CLAVA _
	defb 062h,0ffh,053h,041h	; 42a6
; CLAVA ESPIN
	defb 062h,040h,05ch,041h	; 42aa
; RS _
	defb 034h,0ffh,064h,041h	; 42ae
; LR _
	defb 035h,0ffh,068h,041h	; 42b2
; CORTA áRBOL
	defb 04ah,0bdh,06ch,041h	; 42b6
; DEJA COLLA
	defb 04ch,03ch,070h,041h	; 42ba
; PON COLLA
	defb 040h,03ch,078h,041h	; 42be
; AGARR _
	defb 04bh,0ffh,088h,041h	; 42c2
; DEJA _
	defb 04ch,0ffh,08eh,041h	; 42c6
; PON _
	defb 040h,0ffh,094h,041h	; 42ca
; _ _
	defb 0ffh,0ffh,09ah,041h	; 42ce
; _ _
	defb 0ffh,0ffh,0a2h,041h	; 42d2
; _ _
	defb 0ffh,0ffh,0aah,041h	; 42d6
; _ _
	defb 0ffh,0ffh,0afh,041h	; 42da
; _ _
	defb 0ffh,0ffh,0bdh,041h	; 42de
; _ _
	defb 0ffh,0ffh,0cdh,041h	; 42e2
; _ _
	defb 0ffh,0ffh,0d5h,041h	; 42e6
; _ _
	defb 0ffh,0ffh,0ddh,041h	; 42ea
; _ _
	defb 0ffh,0ffh,0ech,041h	; 42ee
; _ _
	defb 0ffh,0ffh,0f0h,041h	; 42f2
; fin del proceso 1
	defb 000h,000h	; 42f6
; 2, _ _: CLEAR 100; CLEAR 102; CLEAR 101; CLEAR 103; CLEAR 99; ATGT 23; ATLT 36; SET 99; COPYFF 38,2; MINUS 2,24; PLUS 2,117; COPYFF @2,58; PROCESS 26
	defb 030h,064h,030h,066h,030h,065h,030h,067h,030h,063h,002h,017h,003h,024h,02fh,063h	; 42f8
	defb 07dh,026h,002h,032h,002h,018h,031h,002h,075h,0fdh,002h,03ah,04bh,01ah,0ffh	; 4308
; 2, _ _: AT 24; NOTZERO 186; MES 133
	defb 000h,018h,00ch,0bah,04dh,085h,0ffh	; 4317
; 2, _ _: AT 37; GOTO 8; NEWLINE; RESTART
	defb 000h,025h,025h,008h,034h,075h,0ffh	; 431e
; 2, _ _: ABSENT 48; CLEAR 95
	defb 005h,030h,030h,05fh,0ffh	; 4325
; 2, _ _: SYSMESS 4; NOTZERO 95; MES 88; DESTROY 48
	defb 036h,004h,00ch,05fh,04dh,058h,02bh,030h,0ffh	; 432a
; 2, _ _: AT 38; ZERO 95; MES 89
	defb 000h,026h,00bh,05fh,04dh,059h,0ffh	; 4333
; 2, _ _: AT 9; DESTROY 0; NOTEQ 78,11; SYSMESS 157; SYSMESS 162; SYSMESS 160; SYSMESS 163; SYSMESS 158; SKIP 1
	defb 000h,009h,02bh,000h,04fh,04eh,00bh,036h,09dh,036h,0a2h,036h,0a0h,036h,0a3h,036h	; 433a
	defb 09eh,074h,001h,0ffh	; 434a
; 2, _ _: AT 9; SYSMESS 156; SYSMESS 163; SYSMESS 158; MES 154; DESTROY 0
	defb 000h,009h,036h,09ch,036h,0a3h,036h,09eh,04dh,09ah,02bh,000h,0ffh	; 434e
; 2, _ _: LISTOBJ; NOTZERO 95; CREATE 48
	defb 03ch,00ch,05fh,02ch,030h,0ffh	; 435b
; 2, _ _: AT 9; CREATE 0
	defb 000h,009h,02ch,000h,0ffh	; 4361
; 2, _ _: NEWLINE; AT 9; EQ 78,10; ZERO 105; LET 105,10
	defb 034h,000h,009h,00dh,04eh,00ah,00bh,069h,033h,069h,00ah,0ffh	; 4366
; 2, _ _: AT 17; ISAT 18,255; SETCO 18; MESSAGE 98
	defb 000h,011h,037h,012h,0ffh,038h,012h,026h,062h,0ffh	; 4372
; 2, _ _: AT 22; NOTZERO 80; MESSAGE 48; GOTO 8; RESTART
	defb 000h,016h,00ch,050h,026h,030h,025h,008h,075h,0ffh	; 437c
; 2, _ _: AT 23; ZERO 81; MESSAGE 55
	defb 000h,017h,00bh,051h,026h,037h,0ffh	; 4386
; 2, _ _: AT 20; ZERO 82; MESSAGE 67
	defb 000h,014h,00bh,052h,026h,043h,0ffh	; 438d
; 2, _ _: CLEAR 93; ATGT 23; ATLT 35; PRESENT 27; NOTEQ 89,255; ABSENT @89; COPYFF 90,93
	defb 030h,05dh,002h,017h,003h,023h,004h,01bh,04fh,059h,0ffh,085h,059h,07dh,05ah,05dh	; 4394
	defb 0ffh	; 43a4
; 2, _ _: PRESENT 27; ATGT 23; ATLT 35; NOTEQ 91,255; ABSENT @91; COPYFF 92,93
	defb 004h,01bh,002h,017h,003h,023h,04fh,05bh,0ffh,085h,05bh,07dh,05ch,05dh,0ffh	; 43a5
; 2, _ _: LET 33,1; ZERO 93; SKIP 7
	defb 033h,021h,001h,00bh,05dh,074h,007h,0ffh	; 43b4
; 2, _ _: COPYFF 38,2; MOVE 2; SAME 2,93; CLEAR 93; SKIP 6
	defb 07dh,026h,002h,06ah,002h,04ch,002h,05dh,030h,05dh,074h,006h,0ffh	; 43bc
; 2, _ _: PLUS 33,1; LT 33,13; SKIP 254
	defb 031h,021h,001h,00fh,021h,00dh,074h,0feh,0ffh	; 43c9
; 2, _ _: MES 120; LET 33,1
	defb 04dh,078h,033h,021h,001h,0ffh	; 43d2
; 2, _ _: COPYFF 93,2; MOVE 2; SAME 2,38; SKIP 1
	defb 07dh,05dh,002h,06ah,002h,04ch,002h,026h,074h,001h,0ffh	; 43d8
; 2, _ _: PLUS 33,1; LT 33,13; SKIP 254
	defb 031h,021h,001h,00fh,021h,00dh,074h,0feh,0ffh	; 43e3
; 2, _ _: LET 2,144; NOTEQ 33,1; LET 2,143; NOTEQ 33,2; LET 2,146; NOTEQ 33,3; LET 2,145; NOTEQ 33,4; LET 2,150; NOTEQ 33,5; LET 2,149; NOTEQ 33,6; LET
; 2,148; NOTEQ 33,7; LET 2,147
	defb 033h,002h,090h,04fh,021h,001h,033h,002h,08fh,04fh,021h,002h,033h,002h,092h,04fh	; 43ec
	defb 021h,003h,033h,002h,091h,04fh,021h,004h,033h,002h,096h,04fh,021h,005h,033h,002h	; 43fc
	defb 095h,04fh,021h,006h,033h,002h,094h,04fh,021h,007h,033h,002h,093h,0ffh	; 440c
; 2, _ _: SYSMESS @2; COPYFF 2,94; SYSMESS 51
	defb 0b6h,002h,07dh,002h,05eh,036h,033h,0ffh	; 441a
; 2, _ _: AT 34; ISAT 17,255; SETCO 17; LET 2,99; EQ 87,8; LET 2,101
	defb 000h,022h,037h,011h,0ffh,038h,011h,033h,002h,063h,00dh,057h,008h,033h,002h,065h	; 4422
	defb 0ffh	; 4432
; 2, _ _: AT 34; SET 187; ISAT 17,255; MESSAGE @2
	defb 000h,022h,02fh,0bbh,037h,011h,0ffh,0a6h,002h,0ffh	; 4433
; 2, _ _: AT 37; GOTO 8; RESTART
	defb 000h,025h,025h,008h,075h,0ffh	; 443d

; ----- proceso 2: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_2:
; _ _
	defb 0ffh,0ffh,0f8h,042h	; 4443
; _ _
	defb 0ffh,0ffh,017h,043h	; 4447
; _ _
	defb 0ffh,0ffh,01eh,043h	; 444b
; _ _
	defb 0ffh,0ffh,025h,043h	; 444f
; _ _
	defb 0ffh,0ffh,02ah,043h	; 4453
; _ _
	defb 0ffh,0ffh,033h,043h	; 4457
; _ _
	defb 0ffh,0ffh,03ah,043h	; 445b
; _ _
	defb 0ffh,0ffh,04eh,043h	; 445f
; _ _
	defb 0ffh,0ffh,05bh,043h	; 4463
; _ _
	defb 0ffh,0ffh,061h,043h	; 4467
; _ _
	defb 0ffh,0ffh,066h,043h	; 446b
; _ _
	defb 0ffh,0ffh,072h,043h	; 446f
; _ _
	defb 0ffh,0ffh,07ch,043h	; 4473
; _ _
	defb 0ffh,0ffh,086h,043h	; 4477
; _ _
	defb 0ffh,0ffh,08dh,043h	; 447b
; _ _
	defb 0ffh,0ffh,094h,043h	; 447f
; _ _
	defb 0ffh,0ffh,0a5h,043h	; 4483
; _ _
	defb 0ffh,0ffh,0b4h,043h	; 4487
; _ _
	defb 0ffh,0ffh,0bch,043h	; 448b
; _ _
	defb 0ffh,0ffh,0c9h,043h	; 448f
; _ _
	defb 0ffh,0ffh,0d2h,043h	; 4493
; _ _
	defb 0ffh,0ffh,0d8h,043h	; 4497
; _ _
	defb 0ffh,0ffh,0e3h,043h	; 449b
; _ _
	defb 0ffh,0ffh,0ech,043h	; 449f
; _ _
	defb 0ffh,0ffh,01ah,044h	; 44a3
; _ _
	defb 0ffh,0ffh,022h,044h	; 44a7
; _ _
	defb 0ffh,0ffh,033h,044h	; 44ab
; _ _
	defb 0ffh,0ffh,03dh,044h	; 44af
; fin del proceso 2
	defb 000h,000h	; 44b3
; 3, _ _: SETCO @89; HASNAT 9; SETCO @91; HASAT 9; COPYFF 89,2; COPYFF 90,3; COPYFF 91,89; COPYFF 92,90; COPYFF 2,91; COPYFF 3,92
	defb 0b8h,059h,03bh,009h,0b8h,05bh,03ah,009h,07dh,059h,002h,07dh,05ah,003h,07dh,05bh	; 44b5
	defb 059h,07dh,05ch,05ah,07dh,002h,05bh,07dh,003h,05ch,0ffh	; 44c5
; 3, _ _: ISAT 27,252; SET 89; CLEAR 90; SET 91; CLEAR 92
	defb 037h,01bh,0fch,02fh,059h,030h,05ah,02fh,05bh,030h,05ch,0ffh	; 44d0
; 3, _ _: SETCO @89; COPYFF 54,90; SETCO @91; COPYFF 54,92
	defb 0b8h,059h,07dh,036h,05ah,0b8h,05bh,07dh,036h,05ch,0ffh	; 44dc
; 3, _ _: EQ 90,252; COPYFF 91,89; COPYFF 92,90; SET 91; CLEAR 92
	defb 00dh,05ah,0fch,07dh,05bh,059h,07dh,05ch,05ah,02fh,05bh,030h,05ch,0ffh	; 44e7
; 3, _ _: EQ 92,252; SET 91; CLEAR 92
	defb 00dh,05ch,0fch,02fh,05bh,030h,05ch,0ffh	; 44f5
; 3, _ _: ABSENT 48; CLEAR 95
	defb 005h,030h,030h,05fh,0ffh	; 44fd
; 3, AGARR BALSA: AT 38; SKIP 4
	defb 000h,026h,074h,004h,0ffh	; 4502
; 3, AGARR _: WHATO; NOTEQ 51,255; NOTSAME 51,89; NOTSAME 51,91; SKIP 3
	defb 064h,04fh,033h,0ffh,050h,033h,059h,050h,033h,05bh,074h,003h,0ffh	; 4507
; 3, AGARR _: EQ 51,255; SKIP 2
	defb 00dh,033h,0ffh,074h,002h,0ffh	; 4514
; 3, AGARR _: NOTCARR 27; NOTAT 38; COPYFF 51,67; SETCO 27; PROCESS 24; ISNDONE; COPYFF 38,2; LET 3,89; PROCESS 25; LET 3,91; PROCESS 25; SKIP 1
	defb 009h,01bh,001h,026h,07dh,033h,043h,038h,01bh,04bh,018h,073h,07dh,026h,002h,033h	; 451a
	defb 003h,059h,04bh,019h,033h,003h,05bh,04bh,019h,074h,001h,0ffh	; 452a
; 3, AGARR _: NOTCARR 27; NOTAT 38; DROP @67
	defb 009h,01bh,001h,026h,0a9h,043h,0ffh	; 4536
; 3, _ _: AT 9; NOTEQ 78,11; ISAT 7,255; MES 158; SYSMESS 114; SYSMESS 117; EQ 78,14; PLACE 7,4; SYSMESS 69
	defb 000h,009h,04fh,04eh,00bh,037h,007h,0ffh,04dh,09eh,036h,072h,036h,075h,00dh,04eh	; 453d
	defb 00eh,02eh,007h,004h,036h,045h,0ffh	; 454d
; 3, _ _: AT 9; NOTEQ 78,11; NOTEQ 78,14; ISAT 7,255; MES 157; SYSMESS 69; PROCESS 28
	defb 000h,009h,04fh,04eh,00bh,04fh,04eh,00eh,037h,007h,0ffh,04dh,09dh,036h,045h,04bh	; 4554
	defb 01ch,0ffh	; 4564
; 3, _ _: EQ 81,1; MESSAGE 57; GOTO 8; RESTART
	defb 00dh,051h,001h,026h,039h,025h,008h,075h,0ffh	; 4566
; 3, _ _: AT 23; NOTEQ 81,255; MESSAGE 56; LET 81,1
	defb 000h,017h,04fh,051h,0ffh,026h,038h,033h,051h,001h,0ffh	; 456f
; 3, _ _: AT 27; ZERO 98; CHANCE 20; MESSAGE 135; LET 98,1
	defb 000h,01bh,00bh,062h,00ah,014h,026h,087h,033h,062h,001h,0ffh	; 457a
; 3, _ _: ISNOTAT 20,34; NOTZERO 186; AT 34; MESSAGE 145
	defb 058h,014h,022h,00ch,0bah,000h,022h,026h,091h,0ffh	; 4586
; 3, _ _: ISNOTAT 20,34; NOTZERO 186; MESSAGE 146; GOTO 8; RESTART
	defb 058h,014h,022h,00ch,0bah,026h,092h,025h,008h,075h,0ffh	; 4590
; 3, _ _: ZERO 104; SKIP 3
	defb 00bh,068h,074h,003h,0ffh	; 459b
; 3, _ _: CLEAR 2; LET 51,48; NOTZERO 95; EQ 86,2; CLEAR 95; MESSAGE 87
	defb 030h,002h,033h,033h,030h,00ch,05fh,00dh,056h,002h,030h,05fh,026h,057h,0ffh	; 45a0
; 3, _ _: SETCO @2; ISAT @2,255; NOTSAME 51,89; NOTSAME 51,91; DESTROY @51; MES 121; SYSMESS 51
	defb 0b8h,002h,0b7h,002h,0ffh,050h,033h,059h,050h,033h,05bh,0abh,033h,04dh,079h,036h	; 45af
	defb 033h,0ffh	; 45bf
; 3, _ _: NOTEQ 2,48; PLUS 2,1; SKIP 254
	defb 04fh,002h,030h,031h,002h,001h,074h,0feh,0ffh	; 45c1
; 3, _ _: ZERO 87; NOTCARR 18; DONE
	defb 00bh,057h,009h,012h,016h,0ffh	; 45ca
; 3, _ _: LET 2,254; LET 64,8; PROCESS 23; ZERO 3; DONE
	defb 033h,002h,0feh,033h,040h,008h,04bh,017h,00bh,003h,016h,0ffh	; 45d0
; 3, _ _: CARRIED 18; DESTROY 18; LET 88,18
	defb 008h,012h,02bh,012h,033h,058h,012h,0ffh	; 45dc
; 3, _ _: DOALL 254; WHATO; HASAT 8; COPYFF 51,2; PUTO 5; MES 103; SETCO @88; SYSMESS 87; NEWLINE; COPYFF 2,88; PLUS 87,1; PLACE 19,254
	defb 055h,0feh,064h,03ah,008h,07dh,033h,002h,066h,005h,04dh,067h,0b8h,058h,036h,057h	; 45e4
	defb 034h,07dh,002h,058h,031h,057h,001h,02eh,013h,0feh,0ffh	; 45f4

; ----- proceso 3: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_3:
; _ _
	defb 0ffh,0ffh,0b5h,044h	; 45ff
; _ _
	defb 0ffh,0ffh,0d0h,044h	; 4603
; _ _
	defb 0ffh,0ffh,0dch,044h	; 4607
; _ _
	defb 0ffh,0ffh,0e7h,044h	; 460b
; _ _
	defb 0ffh,0ffh,0f5h,044h	; 460f
; _ _
	defb 0ffh,0ffh,0fdh,044h	; 4613
; AGARR BALSA
	defb 04bh,04dh,002h,045h	; 4617
; AGARR _
	defb 04bh,0ffh,007h,045h	; 461b
; AGARR _
	defb 04bh,0ffh,014h,045h	; 461f
; AGARR _
	defb 04bh,0ffh,01ah,045h	; 4623
; AGARR _
	defb 04bh,0ffh,036h,045h	; 4627
; _ _
	defb 0ffh,0ffh,03dh,045h	; 462b
; _ _
	defb 0ffh,0ffh,054h,045h	; 462f
; _ _
	defb 0ffh,0ffh,066h,045h	; 4633
; _ _
	defb 0ffh,0ffh,06fh,045h	; 4637
; _ _
	defb 0ffh,0ffh,07ah,045h	; 463b
; _ _
	defb 0ffh,0ffh,086h,045h	; 463f
; _ _
	defb 0ffh,0ffh,090h,045h	; 4643
; _ _
	defb 0ffh,0ffh,09bh,045h	; 4647
; _ _
	defb 0ffh,0ffh,0a0h,045h	; 464b
; _ _
	defb 0ffh,0ffh,0afh,045h	; 464f
; _ _
	defb 0ffh,0ffh,0c1h,045h	; 4653
; _ _
	defb 0ffh,0ffh,0cah,045h	; 4657
; _ _
	defb 0ffh,0ffh,0d0h,045h	; 465b
; _ _
	defb 0ffh,0ffh,0dch,045h	; 465f
; _ _
	defb 0ffh,0ffh,0e4h,045h	; 4663
; fin del proceso 3
	defb 000h,000h	; 4667
; 4, AB _: AT 9; EQ 78,10; MESSAGE 173; DONE
	defb 000h,009h,00dh,04eh,00ah,026h,0adh,016h,0ffh	; 4669
; 4, AB _: AT 9; EQ 78,11; MESSAGE 174; GOTO 8; RESTART
	defb 000h,009h,00dh,04eh,00bh,026h,0aeh,025h,008h,075h,0ffh	; 4672
; 4, AB _: AT 9; EQ 78,14; NOTCARR 7; NOTCARR 4; NOTCARR 2; MESSAGE 153; NOTDONE
	defb 000h,009h,00dh,04eh,00eh,009h,007h,009h,004h,009h,002h,026h,099h,067h,0ffh	; 467d
; 4, AB _: AT 9; EQ 78,14; MESSAGE 152; DONE
	defb 000h,009h,00dh,04eh,00eh,026h,098h,016h,0ffh	; 468c
; 4, AB _: AT 21; ZERO 79; NOTDONE
	defb 000h,015h,00bh,04fh,067h,0ffh	; 4695
; 4, AB _: AT 21; NOTZERO 1; MESSAGE 46; SET 80
	defb 000h,015h,00ch,001h,026h,02eh,02fh,050h,0ffh	; 469b
; 4, AB _: AT 21; GOTO 22; RESTART
	defb 000h,015h,025h,016h,075h,0ffh	; 46a4
; 4, AR _: AT 22; NOTZERO 1; MESSAGE 46; SET 80; RESTART
	defb 000h,016h,00ch,001h,026h,02eh,02fh,050h,075h,0ffh	; 46aa
; 4, _ _: GT 33,0; LT 33,9; NOTEQ 33,2; NOTEQ 33,7; NOTEQ 33,8; AT 21; ZERO 79; MESSAGE 45; SET 80; GOTO 22; RESTART
	defb 00eh,021h,000h,00fh,021h,009h,04fh,021h,002h,04fh,021h,007h,04fh,021h,008h,000h	; 46b4
	defb 015h,00bh,04fh,026h,02dh,02fh,050h,025h,016h,075h,0ffh	; 46c4
; 4, N _: AT 20; ZERO 82; MESSAGE 68; DONE
	defb 000h,014h,00bh,052h,026h,044h,016h,0ffh	; 46cf
; 4, _ _: AT 23; NOTEQ 81,255; LT 33,13; MESSAGE 57; GOTO 8; RESTART
	defb 000h,017h,04fh,051h,0ffh,00fh,021h,00dh,026h,039h,025h,008h,075h,0ffh	; 46d7
; 4, AR MADER: AT 38; ABSENT 36; ABSENT 37; ABSENT 38; ABSENT 39; SYNONYM 9,77; WHATO
	defb 000h,026h,005h,024h,005h,025h,005h,026h,005h,027h,024h,009h,04dh,064h,0ffh	; 46e5
; 4, AR MADER: AT 38; MESSAGE 87; DONE
	defb 000h,026h,026h,057h,016h,0ffh	; 46f4
; 4, AR BALSA: PRESENT 48; ZERO 95; SET 95; CLEAR 96; OK
	defb 004h,030h,00bh,05fh,02fh,05fh,030h,060h,017h,0ffh	; 46fa
; 4, AR BALSA: NOTZERO 95; MESSAGE 86; DONE
	defb 00ch,05fh,026h,056h,016h,0ffh	; 4704
; 4, AR BALSA: SYSMESS 8; DONE
	defb 036h,008h,016h,0ffh	; 470a
; 4, AB BALSA: NOTZERO 95; CLEAR 95; OK
	defb 00ch,05fh,030h,05fh,017h,0ffh	; 470e
; 4, AB BALSA: SYSMESS 8; DONE
	defb 036h,008h,016h,0ffh	; 4714
; 4, SALTA _: ATGT 30; ATLT 34; SYNONYM 3,255
	defb 002h,01eh,003h,022h,024h,003h,0ffh,0ffh	; 4718
; 4, E _: ATGT 30; ATLT 34; SYSMESS 97; PAUSE 200; DROPALL; NOTDONE
	defb 002h,01eh,003h,022h,036h,061h,023h,0c8h,01eh,067h,0ffh	; 4720
; 4, _ _: NOTAT 35; SKIP 9
	defb 001h,023h,074h,009h,0ffh	; 472b
; 4, N _: SYNONYM 3,255
	defb 024h,003h,0ffh,0ffh	; 4730
; 4, O _: SYNONYM 3,255
	defb 024h,003h,0ffh,0ffh	; 4734
; 4, E _: MESSAGE 151; DROPALL; ANYKEY; NOTDONE
	defb 026h,097h,01eh,018h,067h,0ffh	; 4738
; 4, AB LIANA: ABSENT 27; SYSMESS 26; DONE
	defb 005h,01bh,036h,01ah,016h,0ffh	; 473e
; 4, AB LIANA: NOTEQ 90,34; NOTEQ 92,34; MESSAGE 124; MESSAGE 125; GOTO 8; RESTART
	defb 04fh,05ah,022h,04fh,05ch,022h,026h,07ch,026h,07dh,025h,008h,075h,0ffh	; 4744
; 4, AB LIANA: CREATE 27; NOTZERO 1; MESSAGE 46; PAUSE 100; MESSAGE 125; GOTO 8; RESTART
	defb 02ch,01bh,00ch,001h,026h,02eh,023h,064h,026h,07dh,025h,008h,075h,0ffh	; 4752
; 4, AB LIANA: MESSAGE 126; ANYKEY; NOTDONE
	defb 026h,07eh,018h,067h,0ffh	; 4760
; 4, AB _: SYNONYM 13,255
	defb 024h,00dh,0ffh,0ffh	; 4765
; 4, SALTA _: SYSMESS 97; PAUSE 200; MESSAGE 125; GOTO 8; RESTART
	defb 036h,061h,023h,0c8h,026h,07dh,025h,008h,075h,0ffh	; 4769
; 4, AR _: AT 38; NOTZERO 1; MESSAGE 46; DONE
	defb 000h,026h,00ch,001h,026h,02eh,016h,0ffh	; 4773
; 4, AR LIANA: NOTZERO 93; GT 1,1; MESSAGE 46; DONE
	defb 00ch,05dh,00eh,001h,001h,026h,02eh,016h,0ffh	; 477b
; 4, AR LIANA: NOTZERO 93; EQ 1,1; NOTCARR 27; MESSAGE 46; DONE
	defb 00ch,05dh,00dh,001h,001h,009h,01bh,026h,02eh,016h,0ffh	; 4784
; 4, AR LIANA: NOTZERO 93; GOTO @93; RESTART
	defb 00ch,05dh,0a5h,05dh,075h,0ffh	; 478f
; 4, ESPER _: SYSMESS 35; DONE
	defb 036h,023h,016h,0ffh	; 4795
; 4, _ LOSA: ZERO 98; MESSAGE 136; DONE
	defb 00bh,062h,026h,088h,016h,0ffh	; 4799
; 4, NADA _: NOTZERO 104; ZERO 95; SYSMESS 84; DONE
	defb 00ch,068h,00bh,05fh,036h,054h,016h,0ffh	; 479f
; 4, CAVA _: AT 21; ZERO 79; SET 79; MESSAGE 47; DONE
	defb 000h,015h,00bh,04fh,02fh,04fh,026h,02fh,016h,0ffh	; 47a7
; 4, APRET BALSA: ABSENT 48; NOTDONE
	defb 005h,030h,067h,0ffh	; 47b1
; 4, APRET BALSA: MESSAGE 82; AT 35; SYNONYM 44,77
	defb 026h,052h,000h,023h,024h,02ch,04dh,0ffh	; 47b5
; 4, APRET LOSA: AT 27; SYSMESS 15; NOTEQ 98,255; SET 98; CREATE 44; MESSAGE 42; DONE
	defb 000h,01bh,036h,00fh,04fh,062h,0ffh,02fh,062h,02ch,02ch,026h,02ah,016h,0ffh	; 47bd
; 4, APRET BLOQU: NOTZERO 99; ATLT 34; PROCESS 27; DONE
	defb 00ch,063h,003h,022h,04bh,01bh,016h,0ffh	; 47cc
; 4, PISA BLOQU: AT 34; SYNONYM 57,185
	defb 000h,022h,024h,039h,0b9h,0ffh	; 47d4
; 4, APRET BLOQU: AT 34; ZERO 186; MESSAGE 144; MESSAGE 146; GOTO 8; RESTART
	defb 000h,022h,00bh,0bah,026h,090h,026h,092h,025h,008h,075h,0ffh	; 47da
; 4, SALVA CIPAC: NOUN2 51; EQ 78,11; CARRIED 4; MESSAGE 53; DONE
	defb 045h,033h,00dh,04eh,00bh,008h,004h,026h,035h,016h,0ffh	; 47e6
; 4, SALVA CIPAC: NOUN2 50; EQ 78,11; CARRIED 2; MESSAGE 54; DONE
	defb 045h,032h,00dh,04eh,00bh,008h,002h,026h,036h,016h,0ffh	; 47f1
; 4, SALVA CIPAC: AT 9; EQ 78,11; SYSMESS 126; DONE
	defb 000h,009h,00dh,04eh,00bh,036h,07eh,016h,0ffh	; 47fc
; 4, ARROJ TODO: DOALL 254
	defb 055h,0feh,0ffh	; 4805
; 4, ARROJ BALSA: PRESENT 48; PUTO 254
	defb 004h,030h,066h,0feh,0ffh	; 4808
; 4, ARROJ _: WHATO; NOTCARR @51; NOTEQ 51,27; SYSMESS 28; DONE
	defb 064h,089h,033h,04fh,033h,01bh,036h,01ch,016h,0ffh	; 480d
; 4, ARROJ _: WHATO; NOTAT 9; SKIP 5
	defb 064h,001h,009h,074h,005h,0ffh	; 4817
; 4, ARROJ CONTR: SYSMESS 176; SYSMESS 116; DONE
	defb 036h,0b0h,036h,074h,016h,0ffh	; 481d
; 4, ARROJ CUERD: EQ 78,11; MESSAGE 53; DONE
	defb 00dh,04eh,00bh,026h,035h,016h,0ffh	; 4823
; 4, ARROJ REMO: NOTZERO 107; CARRIED 4; PUTO 4; MESSAGE 171; LET 78,14; CLEAR 106; CLEAR 107; RESTART
	defb 00ch,06bh,008h,004h,066h,004h,026h,0abh,033h,04eh,00eh,030h,06ah,030h,06bh,075h	; 482a
	defb 0ffh	; 483a
; 4, ARROJ _: DESTROY @51; MES 51; EQ 51,2; SETCO 4; NOTZERO 107; DESTROY 4; MES 52
	defb 0abh,033h,04dh,033h,00dh,033h,002h,038h,004h,00ch,06bh,02bh,004h,04dh,034h,0ffh	; 483b
; 4, ARROJ _: NEWLINE; DONE
	defb 034h,016h,0ffh	; 484b
; 4, ARROJ _: AT 22; CARRIED @51; PUTO 21; MES 49; MESSAGE 50; DONE
	defb 000h,016h,088h,033h,066h,015h,04dh,031h,026h,032h,016h,0ffh	; 484e
; 4, ARROJ _: NOTAT 35; SYNONYM 76,255
	defb 001h,023h,024h,04ch,0ffh,0ffh	; 485a
; 4, ARROJ LIANA: PRESENT 27; NOTEQ 89,255; MES 114; SYSMESS 51; DONE
	defb 004h,01bh,04fh,059h,0ffh,04dh,072h,036h,033h,016h,0ffh	; 4860
; 4, ARROJ _: NOTSAME 51,89; NOTSAME 51,91; DESTROY @51; MES 121; SYSMESS 51; DONE
	defb 050h,033h,059h,050h,033h,05bh,0abh,033h,04dh,079h,036h,033h,016h,0ffh	; 486b
; 4, ARROJ _: COPYFF 91,2; LET 3,90; NOTSAME 51,89; COPYFF 89,2; LET 3,92
	defb 07dh,05bh,002h,033h,003h,05ah,050h,033h,059h,07dh,059h,002h,033h,003h,05ch,0ffh	; 4879
; 4, ARROJ _: EQ 2,255; DESTROY @51; MES 121; DESTROY 27; MES 122; SYSMESS 51; DONE
	defb 00dh,002h,0ffh,0abh,033h,04dh,079h,02bh,01bh,04dh,07ah,036h,033h,016h,0ffh	; 4889
; 4, ARROJ _: SETCO @2; COPYFF 55,64; HASAT 9; ISAT @2,34; WHATO; SKIP 1
	defb 0b8h,002h,07dh,037h,040h,03ah,009h,0b7h,002h,022h,064h,074h,001h,0ffh	; 4898
; 4, ARROJ _: WHATO; SMALLER 64,55; DESTROY @51; MES 121; DESTROY 27; MES 122; SYSMESS 47; DESTROY @2; SYSMESS 88; SYSMESS 51; DONE
	defb 064h,071h,040h,037h,0abh,033h,04dh,079h,02bh,01bh,04dh,07ah,036h,02fh,0abh,002h	; 48a6
	defb 036h,058h,036h,033h,016h,0ffh	; 48b6
; 4, ARROJ _: PUTO 38; LET @3,38; MESSAGE 123; DONE
	defb 066h,026h,0b3h,003h,026h,026h,07bh,016h,0ffh	; 48bc
; 4, QUITA PIEL: NOUN2 71; SYNONYM 70,71
	defb 045h,047h,024h,046h,047h,0ffh	; 48c5
; 4, QUITA PIEL: NOUN2 72; SYNONYM 70,72
	defb 045h,048h,024h,046h,048h,0ffh	; 48cb
; 4, DESPE _: PROCESS 21; ISNDONE; NOTDONE
	defb 04bh,015h,073h,067h,0ffh	; 48d1
; 4, DESPE CHIMP: PRESENT 32; MES 61; SYSMESS @3; SPACE; SWAP 32,33; CREATE 35; MESSAGE 63; GET 35; DONE
	defb 004h,020h,04dh,03dh,0b6h,003h,039h,02dh,020h,021h,02ch,023h,026h,03fh,028h,023h	; 48d6
	defb 016h,0ffh	; 48e6
; 4, DESPE FELIN: PRESENT 30; MES 61; SYSMESS @3; SPACE; SWAP 30,31; CREATE 34; MESSAGE 63; GET 34; DONE
	defb 004h,01eh,04dh,03dh,0b6h,003h,039h,02dh,01eh,01fh,02ch,022h,026h,03fh,028h,022h	; 48e8
	defb 016h,0ffh	; 48f8
; 4, DESPE _: NOTDONE
	defb 067h,0ffh	; 48fa
; 4, ATACA CHIMP: NOUN2 68; CARRIED 1; AT 20; SYNONYM 73,68; WHATO
	defb 045h,044h,008h,001h,000h,014h,024h,049h,044h,064h,0ffh	; 48fc
; 4, ATACA CHIMP: AT 20; ZERO 82; SYSMESS 26; DONE
	defb 000h,014h,00bh,052h,036h,01ah,016h,0ffh	; 4907
; 4, ATACA FELIN: NOUN2 67; CARRIED 28; AT 23; SET 81; MESSAGE 58; CREATE 30; DONE
	defb 045h,043h,008h,01ch,000h,017h,02fh,051h,026h,03ah,02ch,01eh,016h,0ffh	; 490f
; 4, ATACA FELIN: NOUN2 68; SYNONYM 73,68; WHATO
	defb 045h,044h,024h,049h,044h,064h,0ffh	; 491d
; 4, ATACA FELIN: GT 44,60; LT 44,63; PROCESS 21; ISDONE; AT 23; MES 60; SPACE; MESSAGE 57; GOTO 8; RESTART
	defb 00eh,02ch,03ch,00fh,02ch,03fh,04bh,015h,072h,000h,017h,04dh,03ch,039h,026h,039h	; 4924
	defb 025h,008h,075h,0ffh	; 4934
; 4, ATACA FELIN: AT 23; EQ 81,1; SYSMESS 215; DONE
	defb 000h,017h,00dh,051h,001h,036h,0d7h,016h,0ffh	; 4938
; 4, ATACA CIPAC: AT 9; EQ 78,11; MESSAGE 154; DONE
	defb 000h,009h,00dh,04eh,00bh,026h,09ah,016h,0ffh	; 4941
; 4, ATACA CIPAC: AT 9; MES 156; GOTO 8; RESTART
	defb 000h,009h,04dh,09ch,025h,008h,075h,0ffh	; 494a
; 4, ATACA GUSAN: PRESENT 6; SYSMESS 179; DESTROY 6; DONE
	defb 004h,006h,036h,0b3h,02bh,006h,016h,0ffh	; 4952
; 4, DISPA CAÑA: NOTCARR 1; SYSMESS 49; DONE
	defb 009h,001h,036h,031h,016h,0ffh	; 495a
; 4, DISPA CAÑA: EQ 55,1; MESSAGE 78; DONE
	defb 00dh,037h,001h,026h,04eh,016h,0ffh	; 4960
; 4, DISPA CAÑA: ISAT 7,1; EQ 55,2; MESSAGE 78; DONE
	defb 037h,007h,001h,00dh,037h,002h,026h,04eh,016h,0ffh	; 4967
; 4, DISPA CAÑA: SETCO 23; ISAT 25,1; SETCO 25
	defb 038h,017h,037h,019h,001h,038h,019h,0ffh	; 4971
; 4, DISPA CAÑA: COPYFF 51,2; PUTO @38; SETCO 23; MESSAGE 79; EQ 2,25; AT 20; ZERO 82; MES 69; LET 3,70; NOTZERO 83; LET 3,71
	defb 07dh,033h,002h,0e6h,026h,038h,017h,026h,04fh,00dh,002h,019h,000h,014h,00bh,052h	; 4979
	defb 04dh,045h,033h,003h,046h,00ch,053h,033h,003h,047h,0ffh	; 4989
; 4, DISPA CAÑA: EQ 2,25; AT 20; ZERO 82; MES @3; MESSAGE 72; SET 82; CREATE 32; CREATE 29; CREATE 25; DONE
	defb 00dh,002h,019h,000h,014h,00bh,052h,0cdh,003h,026h,048h,02fh,052h,02ch,020h,02ch	; 4994
	defb 01dh,02ch,019h,016h,0ffh	; 49a4
; 4, DISPA CAÑA: AT 23; ZERO 81; MES 59; SPACE; MESSAGE 57; GOTO 8; RESTART
	defb 000h,017h,00bh,051h,04dh,03bh,039h,026h,039h,025h,008h,075h,0ffh	; 49a9
; 4, DISPA _: EQ 34,255; EQ 44,255; OK
	defb 00dh,022h,0ffh,00dh,02ch,0ffh,017h,0ffh	; 49b6
; 4, COME FELIN: ABSENT 30; ABSENT 31; NOTDONE
	defb 005h,01eh,005h,01fh,067h,0ffh	; 49be
; 4, COME FELIN: MESSAGE 73; DONE
	defb 026h,049h,016h,0ffh	; 49c4
; 4, COME CHIMP: ABSENT 32; ABSENT 33; NOTDONE
	defb 005h,020h,005h,021h,067h,0ffh	; 49c8
; 4, COME CHIMP: MESSAGE 73; DONE
	defb 026h,049h,016h,0ffh	; 49ce
; 4, AMARR PAPAY: PRESENT 5; MESSAGE 118; DONE
	defb 004h,005h,026h,076h,016h,0ffh	; 49d2
; 4, AMARR REMO: NOUN2 51; PRESENT 2; CARRIED 4; ZERO 107; SET 107; MES 110; SETCO 4; SYSMESS 87; NEWLINE; DONE
	defb 045h,033h,004h,002h,008h,004h,00bh,06bh,02fh,06bh,04dh,06eh,038h,004h,036h,057h	; 49d8
	defb 034h,016h,0ffh	; 49e8
; 4, AMARR PALO: NOUN2 61; SYNONYM 87,62
	defb 045h,03dh,024h,057h,03eh,0ffh	; 49eb
; 4, AMARR HACHU: NOUN2 65; SYNONYM 87,62
	defb 045h,041h,024h,057h,03eh,0ffh	; 49f1
; 4, AMARR _: NOTEQ 34,66; PRESENT 27; COPYFF 34,44; COPYFF 35,45; SYNONYM 66,66; EQ 44,255; NOTDONE
	defb 04fh,022h,042h,004h,01bh,07dh,022h,02ch,07dh,023h,02dh,024h,042h,042h,00dh,02ch	; 49f7
	defb 0ffh,067h,0ffh	; 4a07
; 4, AMARR LIANA: CARRIED 27; EQ 44,255; SYSMESS 91; DONE
	defb 008h,01bh,00dh,02ch,0ffh,036h,05bh,016h,0ffh	; 4a0a
; 4, AMARR LIANA: CARRIED 27; PROCESS 19; PRESENT @25; SETCO @25; HASAT 4; SKIP 1
	defb 008h,01bh,04bh,013h,084h,019h,0b8h,019h,03ah,004h,074h,001h,0ffh	; 4a13
; 4, AMARR LIANA: NOTDONE
	defb 067h,0ffh	; 4a20
; 4, AMARR LIANA: LET 2,89; NOTEQ 89,255; LET 2,91; NOTEQ 91,255; MESSAGE 109; DONE
	defb 033h,002h,059h,04fh,059h,0ffh,033h,002h,05bh,04fh,05bh,0ffh,026h,06dh,016h,0ffh	; 4a22
; 4, AMARR LIANA: SAME 89,25; SYSMESS 80; DONE
	defb 04ch,059h,019h,036h,050h,016h,0ffh	; 4a32
; 4, AMARR LIANA: COPYBF @2,25; PLUS 2,1; COPYBF @2,27; MES 110; SETCO 27; SYSMESS 87; NEWLINE; DONE
	defb 0feh,002h,019h,031h,002h,001h,0feh,002h,01bh,04dh,06eh,038h,01bh,036h,057h,034h	; 4a39
	defb 016h,0ffh	; 4a49
; 4, DESAT REMO: PRESENT 2; PRESENT 4; NOTZERO 107; CLEAR 107; MESSAGE 111; DONE
	defb 004h,002h,004h,004h,00ch,06bh,030h,06bh,026h,06fh,016h,0ffh	; 4a4b
; 4, DESAT _: NOTEQ 34,66; SAME 51,89; COPYFF 34,44; SYNONYM 67,66
	defb 04fh,022h,042h,04ch,033h,059h,07dh,022h,02ch,024h,043h,042h,0ffh	; 4a57
; 4, DESAT _: NOTEQ 34,66; SAME 51,91; COPYFF 34,44; SYNONYM 67,66
	defb 04fh,022h,042h,04ch,033h,05bh,07dh,022h,02ch,024h,043h,042h,0ffh	; 4a64
; 4, DESAT LIANA: PRESENT 27; EQ 44,255; SYSMESS 92; DONE
	defb 004h,01bh,00dh,02ch,0ffh,036h,05ch,016h,0ffh	; 4a71
; 4, DESAT LIANA: AT 38; EQ 44,255; SYSMESS 92; DONE
	defb 000h,026h,00dh,02ch,0ffh,036h,05ch,016h,0ffh	; 4a7a
; 4, DESAT LIANA: PROCESS 19; PRESENT @25; SETCO @25; SKIP 1
	defb 04bh,013h,084h,019h,0b8h,019h,074h,001h,0ffh	; 4a83
; 4, DESAT LIANA: NOTDONE
	defb 067h,0ffh	; 4a8c
; 4, DESAT LIANA: SAME 25,89; COPYFF 91,89; COPYFF 92,90; SKIP 1
	defb 04ch,019h,059h,07dh,05bh,059h,07dh,05ch,05ah,074h,001h,0ffh	; 4a8e
; 4, DESAT LIANA: NOTSAME 25,91; MESSAGE 112; DONE
	defb 050h,019h,05bh,026h,070h,016h,0ffh	; 4a9a
; 4, DESAT LIANA: SET 91; CLEAR 92; MESSAGE 111; ISAT @89,38; SETCO @89; DESTROY @51; MES 121; DESTROY 27; MES 122; SYSMESS 51; DONE
	defb 02fh,05bh,030h,05ch,026h,06fh,0b7h,059h,026h,0b8h,059h,0abh,033h,04dh,079h,02bh	; 4aa1
	defb 01bh,04dh,07ah,036h,033h,016h,0ffh	; 4ab1
; 4, DESAT LIANA: NOUN2 77; AT 38; NOTZERO 95; MESSAGE 127; END
	defb 045h,04dh,000h,026h,00ch,05fh,026h,07fh,015h,0ffh	; 4ab8
; 4, ARMA HACHA: CARRIED 21; CARRIED 27; CARRIED 26; DESTROY 27; DESTROY 21; PLACE 22,254; DESTROY 26; MESSAGE 64; DONE
	defb 008h,015h,008h,01bh,008h,01ah,02bh,01bh,02bh,015h,02eh,016h,0feh,02bh,01ah,026h	; 4ac2
	defb 040h,016h,0ffh	; 4ad2
; 4, ARMA BALSA: NOTCARR 27; NOTDONE
	defb 009h,01bh,067h,0ffh	; 4ad5
; 4, ARMA BALSA: ISNOTAT 48,252; SYSMESS 77; DONE
	defb 058h,030h,0fch,036h,04dh,016h,0ffh	; 4ad9
; 4, ARMA BALSA: COPYFF 38,2; LET 64,6; PROCESS 23; COPYFF 3,86; LET 2,254; PROCESS 23; ADD 3,86; LT 86,2; NOTDONE
	defb 07dh,026h,002h,033h,040h,006h,04bh,017h,07dh,003h,056h,033h,002h,0feh,04bh,017h	; 4ae0
	defb 047h,003h,056h,00fh,056h,002h,067h,0ffh	; 4af0
; 4, ARMA BALSA: DESTROY 27; LET 3,6; PROCESS 22; COPYFF 38,2; PROCESS 22; CREATE 48; MESSAGE 81; DONE
	defb 02bh,01bh,033h,003h,006h,04bh,016h,07dh,026h,002h,04bh,016h,02ch,030h,026h,051h	; 4af8
	defb 016h,0ffh	; 4b08
; 4, ARMA _: NOTDONE
	defb 067h,0ffh	; 4b0a
; 4, DESAR BALSA: ABSENT 48; NOTDONE
	defb 005h,030h,067h,0ffh	; 4b0c
; 4, DESAR BALSA: ISAT 48,252; NOTDONE
	defb 037h,030h,0fch,067h,0ffh	; 4b10
; 4, DESAR BALSA: NOTCARR 22; MESSAGE 83; DONE
	defb 009h,016h,026h,053h,016h,0ffh	; 4b15
; 4, DESAR BALSA: DESTROY 48; LET 2,6; COPYFF 38,3; SET 64; PROCESS 22; MESSAGE 84; DONE
	defb 02bh,030h,033h,002h,006h,07dh,026h,003h,02fh,040h,04bh,016h,026h,054h,016h,0ffh	; 4b1b
; 4, REMA _: CARRIED 2; MESSAGE 172; DONE
	defb 008h,002h,026h,0ach,016h,0ffh	; 4b2b
; 4, REMA _: SETCO 2; SYSMESS 49; DONE
	defb 038h,002h,036h,031h,016h,0ffh	; 4b31
; 4, DIBUJ _: CLEAR 253; RESTART
	defb 030h,0fdh,075h,0ffh	; 4b37
; 4, TEXTO _: SET 253; PROCESS 18; RESTART
	defb 02fh,0fdh,04bh,012h,075h,0ffh	; 4b3b
; 4, GRABA RAM: RAMSAVE; SYSMESS 15; DONE
	defb 03eh,036h,00fh,016h,0ffh	; 4b41
; 4, GRABA _: SAVE 0; DONE
	defb 019h,000h,016h,0ffh	; 4b46
; 4, CARGA RAM: RAMLOAD 255; PROCESS 18; RESTART
	defb 03fh,0ffh,04bh,012h,075h,0ffh	; 4b4a
; 4, CARGA RAM: NOTDONE
	defb 067h,0ffh	; 4b50
; 4, CARGA _: LOAD 0; PROCESS 18; RESTART
	defb 01ah,000h,04bh,012h,075h,0ffh	; 4b52
; 4, ACABA _: SYSMESS 18; QUIT; END
	defb 036h,012h,014h,015h,0ffh	; 4b58
; 4, ACABA _: DONE
	defb 016h,0ffh	; 4b5d
; 4, SALID _: PROCESS 7; DONE
	defb 04bh,007h,016h,0ffh	; 4b5f
; 4, COME _: NOTCARR @51; PRESENT @51; SYSMESS 49; DONE
	defb 089h,033h,084h,033h,036h,031h,016h,0ffh	; 4b63
; 4, COME _: NOTCARR @51; SYSMESS 26; DONE
	defb 089h,033h,036h,01ah,016h,0ffh	; 4b6b
; 4, COME _: HASAT 0; DESTROY @51; SYSMESS 130; HASAT 1; SYSMESS 131; LET 77,7; AT 9; NOTEQ 78,11; SYSMESS 184
	defb 03ah,000h,0abh,033h,036h,082h,03ah,001h,036h,083h,033h,04dh,007h,000h,009h,04fh	; 4b71
	defb 04eh,00bh,036h,0b8h,0ffh	; 4b81
; 4, ABRE CAJóN: AT 9; ZERO 84; SET 84; SYSMESS 93; DONE
	defb 000h,009h,00bh,054h,02fh,054h,036h,05dh,016h,0ffh	; 4b86
; 4, ABRE CAJóN: AT 9; PROCESS 13; DONE
	defb 000h,009h,04bh,00dh,016h,0ffh	; 4b90
; 4, CERRA CAJóN: AT 9; NOTZERO 84; CLEAR 84; SYSMESS 95; DONE
	defb 000h,009h,00ch,054h,030h,054h,036h,05fh,016h,0ffh	; 4b96
; 4, CERRA CAJóN: AT 9; SYSMESS 73; PROCESS 14; SYSMESS 51; DONE
	defb 000h,009h,036h,049h,04bh,00eh,036h,033h,016h,0ffh	; 4ba0
; 4, DEJA LIANA: CARRIED @89; MES 114; SYSMESS 51; DONE
	defb 088h,059h,04dh,072h,036h,033h,016h,0ffh	; 4baa
; 4, DEJA LIANA: CARRIED @91; MES 114; SYSMESS 51; DONE
	defb 088h,05bh,04dh,072h,036h,033h,016h,0ffh	; 4bb2
; 4, DEJA TODO: DOALL 254
	defb 055h,0feh,0ffh	; 4bba
; 4, DEJA CUENT: NOTZERO 87; EQ 54,5; SYNONYM 76,75
	defb 00ch,057h,00dh,036h,005h,024h,04ch,04bh,0ffh	; 4bbd
; 4, DEJA CUENT: EQ 51,18; CARRIED 18; SYSMESS 39; MESSAGE 96; AT 17; MESSAGE 97
	defb 00dh,033h,012h,008h,012h,036h,027h,026h,060h,000h,011h,026h,061h,0ffh	; 4bc6
; 4, DEJA CUENT: EQ 51,18; CARRIED 18; PUTO 17; DONE
	defb 00dh,033h,012h,008h,012h,066h,011h,016h,0ffh	; 4bd4
; 4, DEJA RISTR: NOTZERO 87; SYSMESS 39; LET 2,5; COPYFF 38,3; SET 64; PROCESS 22; PLACE 18,17; MESSAGE 96; LET 2,104; EQ 87,1; LET 2,105
	defb 00ch,057h,036h,027h,033h,002h,005h,07dh,026h,003h,02fh,040h,04bh,016h,02eh,012h	; 4bdd
	defb 011h,026h,060h,033h,002h,068h,00dh,057h,001h,033h,002h,069h,0ffh	; 4bed
; 4, DEJA RISTR: NOTZERO 87; MES @2; MESSAGE 106; AT 17; MESSAGE 97
	defb 00ch,057h,0cdh,002h,026h,06ah,000h,011h,026h,061h,0ffh	; 4bfa
; 4, DEJA RISTR: EQ 87,8; AT 34; SETCO 17; MESSAGE 102
	defb 00dh,057h,008h,000h,022h,038h,011h,026h,066h,0ffh	; 4c05
; 4, DEJA RISTR: NOTZERO 87; CLEAR 87; DESTROY 19; DONE
	defb 00ch,057h,030h,057h,02bh,013h,016h,0ffh	; 4c0f
; 4, DEJA _: AUTOD
	defb 020h,0ffh	; 4c17
; 4, DEJA SELLO: COPYFF 51,2; MINUS 2,40; PLUS 2,109; SETCO @51; SAME @2,54; COPYFF 51,2; MINUS 2,31; MESSAGE 129; DESTROY @51; CREATE @2; DONE
	defb 07dh,033h,002h,032h,002h,028h,031h,002h,06dh,0b8h,033h,0cch,002h,036h,07dh,033h	; 4c19
	defb 002h,032h,002h,01fh,026h,081h,0abh,033h,0ach,002h,016h,0ffh	; 4c29
; 4, DEJA SELLO: MESSAGE 130; DONE
	defb 026h,082h,016h,0ffh	; 4c35
; 4, PON COLLA: CARRIED 20; MESSAGE 108; GOTO 8; RESTART
	defb 008h,014h,026h,06ch,025h,008h,075h,0ffh	; 4c39
; 4, PON TODO: DOALL 254
	defb 055h,0feh,0ffh	; 4c41
; 4, PON _: AUTOW
	defb 021h,0ffh	; 4c44
; 4, PON _: DONE
	defb 016h,0ffh	; 4c46
; 4, CLAVA ESPIN: NOUN2 63; SYNONYM 83,64
	defb 045h,03fh,024h,053h,040h,0ffh	; 4c48
; 4, INTRO ESPIN: NOUN2 63; CARRIED 23; CARRIED 24; DESTROY 24; PLACE 25,254; DESTROY 23; SYSMESS 15; SYSMESS 178; DONE
	defb 045h,03fh,008h,017h,008h,018h,02bh,018h,02eh,019h,0feh,02bh,017h,036h,00fh,036h	; 4c4e
	defb 0b2h,016h,0ffh	; 4c5e
; 4, INTRO _: NOUN2 185; NOTDONE
	defb 045h,0b9h,067h,0ffh	; 4c61
; 4, INTRO _: PROCESS 19; ABSENT @25; SYSMESS 26; NEWTEXT; DONE
	defb 04bh,013h,085h,019h,036h,01ah,05ch,016h,0ffh	; 4c65
; 4, INTRO _: ZERO 26; NEWTEXT; NOTDONE
	defb 00bh,01ah,05ch,067h,0ffh	; 4c6e
; 4, INTRO _: SAME 51,25; NOTDONE
	defb 04ch,033h,019h,067h,0ffh	; 4c73
; 4, INTRO _: NOUN2 79; ZERO 84; SETCO 0; PROCESS 12; DONE
	defb 045h,04fh,00bh,054h,038h,000h,04bh,00ch,016h,0ffh	; 4c78
; 4, INTRO TODO: DOALL 254
	defb 055h,0feh,0ffh	; 4c82
; 4, INTRO _: HASAT 157; HASNAT 5; SYSMESS 86; COPYFF 25,51; SYSMESS 87; NEWLINE; DONE
	defb 03ah,09dh,03bh,005h,036h,056h,07dh,019h,033h,036h,057h,034h,016h,0ffh	; 4c85
; 4, INTRO _: NOUN2 79; HASAT 9; SYSMESS 86; COPYFF 25,51; SYSMESS 87; NEWLINE; DONE
	defb 045h,04fh,03ah,009h,036h,056h,07dh,019h,033h,036h,057h,034h,016h,0ffh	; 4c93
; 4, INTRO _: NOUN2 68; NOTEQ 51,23; NOTEQ 51,25; CARRIED @51; PUTO @38; MESSAGE 76; DONE
	defb 045h,044h,04fh,033h,017h,04fh,033h,019h,088h,033h,0e6h,026h,026h,04ch,016h,0ffh	; 4ca1
; 4, INTRO _: AUTOP @25; DONE
	defb 0e8h,019h,016h,0ffh	; 4cb1
; 4, SACA ESPIN: NOUN2 63; CARRIED 25; DESTROY 25; SETCO 23; PROCESS 24; SETCO 24; PROCESS 24; DONE
	defb 045h,03fh,008h,019h,02bh,019h,038h,017h,04bh,018h,038h,018h,04bh,018h,016h,0ffh	; 4cb5
; 4, SACA _: PROCESS 19; ZERO 26; NEWTEXT; NOTDONE
	defb 04bh,013h,00bh,01ah,05ch,067h,0ffh	; 4cc5
; 4, SACA _: ABSENT @25; SYSMESS 26; NEWTEXT; DONE
	defb 085h,019h,036h,01ah,05ch,016h,0ffh	; 4ccc
; 4, SACA _: NOUN2 79; ZERO 84; SETCO 0; PROCESS 12; DONE
	defb 045h,04fh,00bh,054h,038h,000h,04bh,00ch,016h,0ffh	; 4cd3
; 4, SACA TODO: DOALL @25
	defb 0d5h,019h,0ffh	; 4cdd
; 4, SACA _: AUTOT @25; DONE
	defb 0e9h,019h,016h,0ffh	; 4ce0
; 4, AGARR KUILL: AT 9; SYSMESS 163; SYSMESS 123; SYSMESS 51; DONE
	defb 000h,009h,036h,0a3h,036h,07bh,036h,033h,016h,0ffh	; 4ce4
; 4, AGARR GUSAN: PRESENT 5; ISAT 6,7; CREATE 6
	defb 004h,005h,037h,006h,007h,02ch,006h,0ffh	; 4cee
; 4, AGARR ESTAC: AT 22; ISAT 28,7; CREATE 28
	defb 000h,016h,037h,01ch,007h,02ch,01ch,0ffh	; 4cf6
; 4, ARRAN ESPIN: SYNONYM 75,64
	defb 024h,04bh,040h,0ffh	; 4cfe
; 4, ARRAN BAMBú: SYNONYM 75,68
	defb 024h,04bh,044h,0ffh	; 4d02
; 4, ARRAN CAÑA: SYNONYM 75,68
	defb 024h,04bh,044h,0ffh	; 4d06
; 4, AGARR BAMBú: AT 18; SYNONYM 75,68
	defb 000h,012h,024h,04bh,044h,0ffh	; 4d0a
; 4, AGARR CAÑA: AT 18; ISNOTAT 1,18; MESSAGE 74; DONE
	defb 000h,012h,058h,001h,012h,026h,04ah,016h,0ffh	; 4d10
; 4, ARRAN LIANA: SYNONYM 75,66
	defb 024h,04bh,042h,0ffh	; 4d19
; 4, AGARR LIANA: AT 20; ISAT 27,252; NOTDONE
	defb 000h,014h,037h,01bh,0fch,067h,0ffh	; 4d1d
; 4, AGARR ESPIN: AT 19; ISNOTAT 24,7; ISNOTAT 24,19; SYSMESS 76; DONE
	defb 000h,013h,058h,018h,007h,058h,018h,013h,036h,04ch,016h,0ffh	; 4d24
; 4, AGARR ESPIN: AT 19; CREATE 24
	defb 000h,013h,02ch,018h,0ffh	; 4d30
; 4, AGARR CAJóN: AT 9; MESSAGE 80; DONE
	defb 000h,009h,026h,050h,016h,0ffh	; 4d35
; 4, AGARR TODO: DOALL 255
	defb 055h,0ffh,0ffh	; 4d3b
; 4, AGARR _: PRESENT 0; NOTZERO 84; ISAT @51,0; PROCESS 24; DONE
	defb 004h,000h,00ch,054h,0b7h,033h,000h,04bh,018h,016h,0ffh	; 4d3e
; 4, AGARR _: PRESENT 1; ISAT @51,1; PROCESS 24; DONE
	defb 004h,001h,0b7h,033h,001h,04bh,018h,016h,0ffh	; 4d49
; 4, AGARR CUENT: COPYFF 38,2; LET 64,8; PROCESS 23; ISAT 18,255; ZERO 3; LET 35,110; WHATO
	defb 07dh,026h,002h,033h,040h,008h,04bh,017h,037h,012h,0ffh,00bh,003h,033h,023h,06eh	; 4d52
	defb 064h,0ffh	; 4d62
; 4, AGARR CUENT: NOTEQ 35,110; SKIP 6
	defb 04fh,023h,06eh,074h,006h,0ffh	; 4d64
; 4, AGARR CUENT: ISNOTAT 18,255; NOTDONE
	defb 058h,012h,0ffh,067h,0ffh	; 4d6a
; 4, AGARR CUENT: NOTEQ 44,58; NOTEQ 44,73; MESSAGE 94; DONE
	defb 04fh,02ch,03ah,04fh,02ch,049h,026h,05eh,016h,0ffh	; 4d6f
; 4, AGARR CUENT: NOUN2 58; SETCO 8; NOTCARR 8; SYSMESS 49; DONE
	defb 045h,03ah,038h,008h,009h,008h,036h,031h,016h,0ffh	; 4d79
; 4, AGARR CUENT: NOUN2 58; MESSAGE 1; DONE
	defb 045h,03ah,026h,001h,016h,0ffh	; 4d83
; 4, AGARR CUENT: NOUN2 73; SETCO 3; NOTCARR 34; NOTCARR 35; NOTDONE
	defb 045h,049h,038h,003h,009h,022h,009h,023h,067h,0ffh	; 4d89
; 4, AGARR CUENT: MES 61; SYSMESS 177; MESSAGE 95; SKIP 3
	defb 04dh,03dh,036h,0b1h,026h,05fh,074h,003h,0ffh	; 4d93
; 4, AGARR CUENT: ISAT 17,255; ZERO 3; LET 35,111; WHATO
	defb 037h,011h,0ffh,00bh,003h,033h,023h,06fh,064h,0ffh	; 4d9c
; 4, AGARR CUENT: ISAT 17,255; EQ 35,111; NOTEQ 87,8; MESSAGE 100; DONE
	defb 037h,011h,0ffh,00dh,023h,06fh,04fh,057h,008h,026h,064h,016h,0ffh	; 4da6
; 4, AGARR CUENT: ISAT 17,255; ZERO 3; DESTROY 17; MESSAGE 107; DESTROY 19; CLEAR 87; PLACE 20,254; DONE
	defb 037h,011h,0ffh,00bh,003h,02bh,011h,026h,06bh,02bh,013h,030h,057h,02eh,014h,0feh	; 4db3
	defb 016h,0ffh	; 4dc3
; 4, AGARR _: NOTEQ 34,79; AUTOG; DONE
	defb 04fh,022h,04fh,01fh,016h,0ffh	; 4dc5
; 4, AGARR _: NOTDONE
	defb 067h,0ffh	; 4dcb
; 4, CORTA BAMBú: AT 18; SYNONYM 74,68
	defb 000h,012h,024h,04ah,044h,0ffh	; 4dcd
; 4, CORTA _: PROCESS 21; ISNDONE; NOTDONE
	defb 04bh,015h,073h,067h,0ffh	; 4dd3
; 4, CORTA CAÑA: AT 18; ISAT 1,7; MES 61; SYSMESS @3; SPACE; CREATE 1; MESSAGE 62; AUTOG; DONE
	defb 000h,012h,037h,001h,007h,04dh,03dh,0b6h,003h,039h,02ch,001h,026h,03eh,01fh,016h	; 4dd8
	defb 0ffh	; 4de8
; 4, CORTA CAÑA: AT 18; SYSMESS 76; DONE
	defb 000h,012h,036h,04ch,016h,0ffh	; 4de9
; 4, CORTA LIANA: AT 20; ISAT 27,252; MES 61; SYSMESS @3; SPACE; CREATE 27; MESSAGE 62; AUTOG; DONE
	defb 000h,014h,037h,01bh,0fch,04dh,03dh,0b6h,003h,039h,02ch,01bh,026h,03eh,01fh,016h	; 4def
	defb 0ffh	; 4dff
; 4, CORTA LIANA: AT 20; SYSMESS 76; DONE
	defb 000h,014h,036h,04ch,016h,0ffh	; 4e00
; 4, CORTA MADER: CARRIED 21; ATGT 17; ATLT 24; NOTAT 19; MESSAGE 65; DONE
	defb 008h,015h,002h,011h,003h,018h,001h,013h,026h,041h,016h,0ffh	; 4e06
; 4, CORTA MADER: ATGT 17; ATLT 24; NOTAT 19; NOTAT 21; MESSAGE 65; DONE
	defb 002h,011h,003h,018h,001h,013h,001h,015h,026h,041h,016h,0ffh	; 4e12
; 4, CORTA MADER: AT 21; EQ 85,4; MESSAGE 66; DONE
	defb 000h,015h,00dh,055h,004h,026h,042h,016h,0ffh	; 4e1e
; 4, CORTA MADER: AT 21; LET 2,36; ADD 85,2; MES 61; SYSMESS @3; SPACE; CREATE @2; MESSAGE 62; PLUS 85,1; DONE
	defb 000h,015h,033h,002h,024h,047h,055h,002h,04dh,03dh,0b6h,003h,039h,0ach,002h,026h	; 4e27
	defb 03eh,031h,055h,001h,016h,0ffh	; 4e37
; 4, CORTA _: NOTDONE
	defb 067h,0ffh	; 4e3d
; 4, DESCR _: PREP 2; SYNONYM 80,255
	defb 044h,002h,024h,050h,0ffh,0ffh	; 4e3f
; 4, DESCR _: RESTART
	defb 075h,0ffh	; 4e45
; 4, EX _: PREP 2; HASAT 31; PROCESS 20; NEWLINE; DONE
	defb 044h,002h,03ah,01fh,04bh,014h,034h,016h,0ffh	; 4e47
; 4, EX _: NOTAT 9; SKIP 10
	defb 001h,009h,074h,00ah,0ffh	; 4e50
; 4, EX CIPAC: EQ 78,11; MESSAGE 154; DONE
	defb 00dh,04eh,00bh,026h,09ah,016h,0ffh	; 4e55
; 4, EX CIPAC: SYSMESS 164; DONE
	defb 036h,0a4h,016h,0ffh	; 4e5c
; 4, EX KUILL: SYSMESS 165; DONE
	defb 036h,0a5h,016h,0ffh	; 4e60
; 4, EX ASIEN: MESSAGE 0; DONE
	defb 026h,000h,016h,0ffh	; 4e64
; 4, EX AGUA: SYSMESS 181; DONE
	defb 036h,0b5h,016h,0ffh	; 4e68
; 4, EX MACHE: NOTEQ 78,11; MESSAGE 7; DONE
	defb 04fh,04eh,00bh,026h,007h,016h,0ffh	; 4e6c
; 4, EX BARCA: MESSAGE 20; DONE
	defb 026h,014h,016h,0ffh	; 4e73
; 4, EX SUELO: SYNONYM 80,179
	defb 024h,050h,0b3h,0ffh	; 4e77
; 4, EX CHARC: MESSAGE 2; ISAT 5,7; CREATE 5; MES 38; MESSAGE 39
	defb 026h,002h,037h,005h,007h,02ch,005h,04dh,026h,026h,027h,0ffh	; 4e7b
; 4, EX CHARC: DONE
	defb 016h,0ffh	; 4e87
; 4, EX AGUA: AT 36; SYSMESS 181; DONE
	defb 000h,024h,036h,0b5h,016h,0ffh	; 4e89
; 4, EX JARRó: AT 17; MESSAGE 26; DONE
	defb 000h,011h,026h,01ah,016h,0ffh	; 4e8f
; 4, EX BLOQU: AT 16; MESSAGE 8; DONE
	defb 000h,010h,026h,008h,016h,0ffh	; 4e95
; 4, EX BLOQU: NOTZERO 99; NOTAT 35; MESSAGE 6; DONE
	defb 00ch,063h,001h,023h,026h,006h,016h,0ffh	; 4e9b
; 4, EX ALTAR: AT 17; MESSAGE 9; DONE
	defb 000h,011h,026h,009h,016h,0ffh	; 4ea3
; 4, EX ESCOM: AT 17; MESSAGE 22; ISAT 21,7; CREATE 21; MES 38; MESSAGE 40
	defb 000h,011h,026h,016h,037h,015h,007h,02ch,015h,04dh,026h,026h,028h,0ffh	; 4ea9
; 4, EX ESCOM: AT 17; DONE
	defb 000h,011h,016h,0ffh	; 4eb7
; 4, EX áRBOL: AT 18; MESSAGE 11; DONE
	defb 000h,012h,026h,00bh,016h,0ffh	; 4ebb
; 4, EX BOTúL: AT 18; ISNOTAT 23,254; ISNOTAT 25,254; MESSAGE 12; DONE
	defb 000h,012h,058h,017h,0feh,058h,019h,0feh,026h,00ch,016h,0ffh	; 4ec1
; 4, EX SUELO: AT 18; MESSAGE 13; ISAT 23,7; CREATE 23; MES 38; MESSAGE 41
	defb 000h,012h,026h,00dh,037h,017h,007h,02ch,017h,04dh,026h,026h,029h,0ffh	; 4ecd
; 4, EX SUELO: AT 18; DONE
	defb 000h,012h,016h,0ffh	; 4edb
; 4, EX SUELO: AT 21; ZERO 79; MESSAGE 14; DONE
	defb 000h,015h,00bh,04fh,026h,00eh,016h,0ffh	; 4edf
; 4, EX SUELO: AT 21; MESSAGE 15; DONE
	defb 000h,015h,026h,00fh,016h,0ffh	; 4ee7
; 4, EX SUELO: AT 34; ZERO 186; MESSAGE 25; DONE
	defb 000h,022h,00bh,0bah,026h,019h,016h,0ffh	; 4eed
; 4, EX SUELO: NOTZERO 99; MESSAGE 16; DONE
	defb 00ch,063h,026h,010h,016h,0ffh	; 4ef5
; 4, EX COCOT: AT 20; SYNONYM 80,187
	defb 000h,014h,024h,050h,0bbh,0ffh	; 4efb
; 4, EX PLANT: ATGT 17; ATLT 24; NOTAT 22; RESTART
	defb 002h,011h,003h,018h,001h,016h,075h,0ffh	; 4f01
; 4, EX PLANT: ATGT 24; ATLT 32; NOTAT 27; NOTAT 28; MESSAGE 23; ISAT 47,7; CHANCE 50; CREATE 47; MESSAGE 131; DONE
	defb 002h,018h,003h,020h,001h,01bh,001h,01ch,026h,017h,037h,02fh,007h,00ah,032h,02ch	; 4f09
	defb 02fh,026h,083h,016h,0ffh	; 4f19
; 4, EX PLANT: ATGT 24; ATLT 32; NOTAT 27; NOTAT 28; DONE
	defb 002h,018h,003h,020h,001h,01bh,001h,01ch,016h,0ffh	; 4f1e
; 4, EX CAÑA: AT 18; ABSENT 1; SYNONYM 80,188
	defb 000h,012h,005h,001h,024h,050h,0bch,0ffh	; 4f28
; 4, EX BAMBú: AT 18; MESSAGE 10; DONE
	defb 000h,012h,026h,00ah,016h,0ffh	; 4f30
; 4, EX CACTU: AT 19; MESSAGE 17; DONE
	defb 000h,013h,026h,011h,016h,0ffh	; 4f36
; 4, EX LIANA: AT 20; ABSENT 27; MESSAGE 24; DONE
	defb 000h,014h,005h,01bh,026h,018h,016h,0ffh	; 4f3c
; 4, EX FOSO: ATGT 20; ATLT 23; NOTZERO 79; MESSAGE 18; DONE
	defb 002h,014h,003h,017h,00ch,04fh,026h,012h,016h,0ffh	; 4f44
; 4, EX FOSO: ATGT 20; ATLT 23; NOTDONE
	defb 002h,014h,003h,017h,067h,0ffh	; 4f4e
; 4, EX ESTAC: ATGT 20; ATLT 23; ISNOTAT 28,254; NOTZERO 79; MESSAGE 19; AT 22; ISAT 28,7; MESSAGE 44
	defb 002h,014h,003h,017h,058h,01ch,0feh,00ch,04fh,026h,013h,000h,016h,037h,01ch,007h	; 4f54
	defb 026h,02ch,0ffh	; 4f64
; 4, EX ESTAC: ATGT 20; ATLT 23; ISNOTAT 28,254; NOTZERO 79; DONE
	defb 002h,014h,003h,017h,058h,01ch,0feh,00ch,04fh,016h,0ffh	; 4f67
; 4, EX FELIN: AT 23; ZERO 81; DONE
	defb 000h,017h,00bh,051h,016h,0ffh	; 4f72
; 4, EX CHIMP: AT 20; ZERO 82; MESSAGE 21; SET 83; DONE
	defb 000h,014h,00bh,052h,026h,015h,02fh,053h,016h,0ffh	; 4f78
; 4, EX ESPIN: PRESENT 25; SETCO 25
	defb 004h,019h,038h,019h,0ffh	; 4f82
; 4, EX LOSA: AT 27; MESSAGE 3; DONE
	defb 000h,01bh,026h,003h,016h,0ffh	; 4f87
; 4, EX AGUJE: NOTZERO 99; MESSAGE 5; DONE
	defb 00ch,063h,026h,005h,016h,0ffh	; 4f8d
; 4, EX AGUJE: SYSMESS 26; DONE
	defb 036h,01ah,016h,0ffh	; 4f93
; 4, EX MURAL: NOTZERO 99; PROCESS 27; DONE
	defb 00ch,063h,04bh,01bh,016h,0ffh	; 4f97
; 4, EX CENOT: AT 35; MESSAGE 4; DONE
	defb 000h,023h,026h,004h,016h,0ffh	; 4f9d
; 4, EX CENOT: AT 38; RESTART
	defb 000h,026h,075h,0ffh	; 4fa3
; 4, EX CENOT: SYSMESS 26; DONE
	defb 036h,01ah,016h,0ffh	; 4fa7
; 4, EX ACANT: ATGT 30; ATLT 34; MESSAGE 4; DONE
	defb 002h,01eh,003h,022h,026h,004h,016h,0ffh	; 4fab
; 4, EX ACANT: SYSMESS 26; DONE
	defb 036h,01ah,016h,0ffh	; 4fb3
; 4, EX _: PROCESS 11; ISNDONE; SYSMESS 96
	defb 04bh,00bh,073h,036h,060h,0ffh	; 4fb7
; 4, I _: NOTZERO 0; SYSMESS 0; NEWLINE; DONE
	defb 00ch,000h,036h,000h,034h,016h,0ffh	; 4fbd
; 4, I _: ZERO 1; SYSMESS 10; DONE
	defb 00bh,001h,036h,00ah,016h,0ffh	; 4fc4
; 4, I _: NOTZERO 1; SYSMESS 9; LISTAT 254; NEWLINE; DONE
	defb 00ch,001h,036h,009h,04ah,0feh,034h,016h,0ffh	; 4fca
; 4, DECIR KUILL: AT 9; PROCESS 29; ISNDONE; SYSMESS 161; SYSMESS 163; SYSMESS 51; DONE
	defb 000h,009h,04bh,01dh,073h,036h,0a1h,036h,0a3h,036h,033h,016h,0ffh	; 4fd3
; 4, DECIR _: EQ 34,255; AT 9; SYNONYM 89,199
	defb 00dh,022h,0ffh,000h,009h,024h,059h,0c7h,0ffh	; 4fe0
; 4, DECIR CIPAC: AT 9; PROCESS 29; ISNDONE; SYSMESS 161; SYSMESS 162; SYSMESS 51; DONE
	defb 000h,009h,04bh,01dh,073h,036h,0a1h,036h,0a2h,036h,033h,016h,0ffh	; 4fe9
; 4, DECIR _: EQ 34,255; SYSMESS 66; DONE
	defb 00dh,022h,0ffh,036h,042h,016h,0ffh	; 4ff6
; 4, DáRSE _: NOTAT 9; SYSMESS 70; DONE
	defb 001h,009h,036h,046h,016h,0ffh	; 4ffd
; 4, DáRSE _: EQ 44,199; EQ 78,11; MES 154; NOTDONE
	defb 00dh,02ch,0c7h,00dh,04eh,00bh,04dh,09ah,067h,0ffh	; 5003
; 4, DáRSE TODO: DOALL 254
	defb 055h,0feh,0ffh	; 500d
; 4, DáRSE _: NOTCARR @51; SYSMESS 28; DONE
	defb 089h,033h,036h,01ch,016h,0ffh	; 5010
; 4, DáRSE GUSAN: NOUN2 200; SYSMESS 163; SYSMESS 121; SYSMESS 51; DESTROY 6; DONE
	defb 045h,0c8h,036h,0a3h,036h,079h,036h,033h,02bh,006h,016h,0ffh	; 5016
; 4, DáRSE PAPAY: NOUN2 200; SYSMESS 163; SYSMESS 122; SYSMESS 51; CREATE 5; DONE
	defb 045h,0c8h,036h,0a3h,036h,07ah,036h,033h,02ch,005h,016h,0ffh	; 5022
; 4, DáRSE _: NOUN2 200; SYSMESS 163; SYSMESS 120; SYSMESS 51; DONE
	defb 045h,0c8h,036h,0a3h,036h,078h,036h,033h,016h,0ffh	; 502e
; 4, DáRSE _: NOTEQ 44,199; NOTDONE
	defb 04fh,02ch,0c7h,067h,0ffh	; 5038
; 4, DáRSE _: SYSMESS 162; SYSMESS 114; LET 2,111
	defb 036h,0a2h,036h,072h,033h,002h,06fh,0ffh	; 503d
; 4, DáRSE CONTR: PLACE 7,4; LET 2,117; NOTEQ 78,14; SYSMESS 117; MES 157; SYSMESS 69; PROCESS 28
	defb 02eh,007h,004h,033h,002h,075h,04fh,04eh,00eh,036h,075h,04dh,09dh,036h,045h,04bh	; 5045
	defb 01ch,0ffh	; 5055
; 4, DáRSE CUERD: PUTO 4; LET 2,117
	defb 066h,004h,033h,002h,075h,0ffh	; 5057
; 4, DáRSE REMO: PUTO 4; LET 2,117
	defb 066h,004h,033h,002h,075h,0ffh	; 505d
; 4, DáRSE _: SYSMESS @2; SYSMESS 69; DONE
	defb 0b6h,002h,036h,045h,016h,0ffh	; 5063
; 4, PEDIR _: NOTEQ 44,199; NOTDONE
	defb 04fh,02ch,0c7h,067h,0ffh	; 5069
; 4, PEDIR _: NOTAT 9; NOTDONE
	defb 001h,009h,067h,0ffh	; 506e
; 4, PEDIR _: EQ 78,11; MESSAGE 154; DONE
	defb 00dh,04eh,00bh,026h,09ah,016h,0ffh	; 5072
; 4, PEDIR _: NOTEQ 78,11; SYSMESS 162; SYSMESS 114; SYSMESS 180; SYSMESS 69; DONE
	defb 04fh,04eh,00bh,036h,0a2h,036h,072h,036h,0b4h,036h,045h,016h,0ffh	; 5079
; 4, PEDIR TODO: DOALL 4
	defb 055h,004h,0ffh	; 5086
; 4, PEDIR CUERD: NOTEQ 78,11; NOTEQ 78,14; ISAT 4,4; WHATO; LET 108,4; SYSMESS 162; SYSMESS 113; PROCESS 24; DONE
	defb 04fh,04eh,00bh,04fh,04eh,00eh,037h,004h,004h,064h,033h,06ch,004h,036h,0a2h,036h	; 5089
	defb 071h,04bh,018h,016h,0ffh	; 5099
; 4, PEDIR REMO: ISAT 2,4; NOTEQ 78,14; SYSMESS 162; SYSMESS 114; MES 161; SYSMESS 69; DONE
	defb 037h,002h,004h,04fh,04eh,00eh,036h,0a2h,036h,072h,04dh,0a1h,036h,045h,016h,0ffh	; 509e
; 4, PEDIR MACHE: NOTEQ 78,11; SYSMESS 162; SYSMESS 114; MES 162; SYSMESS 69; DONE
	defb 04fh,04eh,00bh,036h,0a2h,036h,072h,04dh,0a2h,036h,045h,016h,0ffh	; 50ae
; 4, PEDIR _: NOTEQ 54,4; SYSMESS 162; SYSMESS 114; SYSMESS 72; SYSMESS 69; DONE
	defb 04fh,036h,004h,036h,0a2h,036h,072h,036h,048h,036h,045h,016h,0ffh	; 50bb
; 4, DECIR _: GT 34,198; LT 34,201; SYSMESS 70; DONE
	defb 00eh,022h,0c6h,00fh,022h,0c9h,036h,046h,016h,0ffh	; 50c8
; 4, DáRSE _: GT 44,198; LT 44,201; SYSMESS 70; DONE
	defb 00eh,02ch,0c6h,00fh,02ch,0c9h,036h,046h,016h,0ffh	; 50d2
; 4, GRACI _: DONE
	defb 016h,0ffh	; 50dc

; ----- proceso 4: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_4:
; AB _
	defb 00ah,0ffh,069h,046h	; 50de
; AB _
	defb 00ah,0ffh,072h,046h	; 50e2
; AB _
	defb 00ah,0ffh,07dh,046h	; 50e6
; AB _
	defb 00ah,0ffh,08ch,046h	; 50ea
; AB _
	defb 00ah,0ffh,095h,046h	; 50ee
; AB _
	defb 00ah,0ffh,09bh,046h	; 50f2
; AB _
	defb 00ah,0ffh,0a4h,046h	; 50f6
; AR _
	defb 009h,0ffh,0aah,046h	; 50fa
; _ _
	defb 0ffh,0ffh,0b4h,046h	; 50fe
; N _
	defb 001h,0ffh,0cfh,046h	; 5102
; _ _
	defb 0ffh,0ffh,0d7h,046h	; 5106
; AR MADER
	defb 009h,04ch,0e5h,046h	; 510a
; AR MADER
	defb 009h,04ch,0f4h,046h	; 510e
; AR BALSA
	defb 009h,04dh,0fah,046h	; 5112
; AR BALSA
	defb 009h,04dh,004h,047h	; 5116
; AR BALSA
	defb 009h,04dh,00ah,047h	; 511a
; AB BALSA
	defb 00ah,04dh,00eh,047h	; 511e
; AB BALSA
	defb 00ah,04dh,014h,047h	; 5122
; SALTA _
	defb 00dh,0ffh,018h,047h	; 5126
; E _
	defb 003h,0ffh,020h,047h	; 512a
; _ _
	defb 0ffh,0ffh,02bh,047h	; 512e
; N _
	defb 001h,0ffh,030h,047h	; 5132
; O _
	defb 004h,0ffh,034h,047h	; 5136
; E _
	defb 003h,0ffh,038h,047h	; 513a
; AB LIANA
	defb 00ah,042h,03eh,047h	; 513e
; AB LIANA
	defb 00ah,042h,044h,047h	; 5142
; AB LIANA
	defb 00ah,042h,052h,047h	; 5146
; AB LIANA
	defb 00ah,042h,060h,047h	; 514a
; AB _
	defb 00ah,0ffh,065h,047h	; 514e
; SALTA _
	defb 00dh,0ffh,069h,047h	; 5152
; AR _
	defb 009h,0ffh,073h,047h	; 5156
; AR LIANA
	defb 009h,042h,07bh,047h	; 515a
; AR LIANA
	defb 009h,042h,084h,047h	; 515e
; AR LIANA
	defb 009h,042h,08fh,047h	; 5162
; ESPER _
	defb 028h,0ffh,095h,047h	; 5166
; _ LOSA
	defb 0ffh,0b4h,099h,047h	; 516a
; NADA _
	defb 041h,0ffh,09fh,047h	; 516e
; CAVA _
	defb 029h,0ffh,0a7h,047h	; 5172
; APRET BALSA
	defb 039h,04dh,0b1h,047h	; 5176
; APRET BALSA
	defb 039h,04dh,0b5h,047h	; 517a
; APRET LOSA
	defb 039h,0b4h,0bdh,047h	; 517e
; APRET BLOQU
	defb 039h,0b9h,0cch,047h	; 5182
; PISA BLOQU
	defb 03ah,0b9h,0d4h,047h	; 5186
; APRET BLOQU
	defb 039h,0b9h,0dah,047h	; 518a
; SALVA CIPAC
	defb 05ch,0c7h,0e6h,047h	; 518e
; SALVA CIPAC
	defb 05ch,0c7h,0f1h,047h	; 5192
; SALVA CIPAC
	defb 05ch,0c7h,0fch,047h	; 5196
; ARROJ TODO
	defb 02ch,031h,005h,048h	; 519a
; ARROJ BALSA
	defb 02ch,04dh,008h,048h	; 519e
; ARROJ _
	defb 02ch,0ffh,00dh,048h	; 51a2
; ARROJ _
	defb 02ch,0ffh,017h,048h	; 51a6
; ARROJ CONTR
	defb 02ch,039h,01dh,048h	; 51aa
; ARROJ CUERD
	defb 02ch,033h,023h,048h	; 51ae
; ARROJ REMO
	defb 02ch,032h,02ah,048h	; 51b2
; ARROJ _
	defb 02ch,0ffh,03bh,048h	; 51b6
; ARROJ _
	defb 02ch,0ffh,04bh,048h	; 51ba
; ARROJ _
	defb 02ch,0ffh,04eh,048h	; 51be
; ARROJ _
	defb 02ch,0ffh,05ah,048h	; 51c2
; ARROJ LIANA
	defb 02ch,042h,060h,048h	; 51c6
; ARROJ _
	defb 02ch,0ffh,06bh,048h	; 51ca
; ARROJ _
	defb 02ch,0ffh,079h,048h	; 51ce
; ARROJ _
	defb 02ch,0ffh,089h,048h	; 51d2
; ARROJ _
	defb 02ch,0ffh,098h,048h	; 51d6
; ARROJ _
	defb 02ch,0ffh,0a6h,048h	; 51da
; ARROJ _
	defb 02ch,0ffh,0bch,048h	; 51de
; QUITA PIEL
	defb 052h,049h,0c5h,048h	; 51e2
; QUITA PIEL
	defb 052h,049h,0cbh,048h	; 51e6
; DESPE _
	defb 046h,0ffh,0d1h,048h	; 51ea
; DESPE CHIMP
	defb 046h,048h,0d6h,048h	; 51ee
; DESPE FELIN
	defb 046h,047h,0e8h,048h	; 51f2
; DESPE _
	defb 046h,0ffh,0fah,048h	; 51f6
; ATACA CHIMP
	defb 061h,048h,0fch,048h	; 51fa
; ATACA CHIMP
	defb 061h,048h,007h,049h	; 51fe
; ATACA FELIN
	defb 061h,047h,00fh,049h	; 5202
; ATACA FELIN
	defb 061h,047h,01dh,049h	; 5206
; ATACA FELIN
	defb 061h,047h,024h,049h	; 520a
; ATACA FELIN
	defb 061h,047h,038h,049h	; 520e
; ATACA CIPAC
	defb 061h,0c7h,041h,049h	; 5212
; ATACA CIPAC
	defb 061h,0c7h,04ah,049h	; 5216
; ATACA GUSAN
	defb 061h,037h,052h,049h	; 521a
; DISPA CAÑA
	defb 049h,044h,05ah,049h	; 521e
; DISPA CAÑA
	defb 049h,044h,060h,049h	; 5222
; DISPA CAÑA
	defb 049h,044h,067h,049h	; 5226
; DISPA CAÑA
	defb 049h,044h,071h,049h	; 522a
; DISPA CAÑA
	defb 049h,044h,079h,049h	; 522e
; DISPA CAÑA
	defb 049h,044h,094h,049h	; 5232
; DISPA CAÑA
	defb 049h,044h,0a9h,049h	; 5236
; DISPA _
	defb 049h,0ffh,0b6h,049h	; 523a
; COME FELIN
	defb 06eh,047h,0beh,049h	; 523e
; COME FELIN
	defb 06eh,047h,0c4h,049h	; 5242
; COME CHIMP
	defb 06eh,048h,0c8h,049h	; 5246
; COME CHIMP
	defb 06eh,048h,0ceh,049h	; 524a
; AMARR PAPAY
	defb 042h,036h,0d2h,049h	; 524e
; AMARR REMO
	defb 042h,032h,0d8h,049h	; 5252
; AMARR PALO
	defb 042h,041h,0ebh,049h	; 5256
; AMARR HACHU
	defb 042h,03dh,0f1h,049h	; 525a
; AMARR _
	defb 042h,0ffh,0f7h,049h	; 525e
; AMARR LIANA
	defb 042h,042h,00ah,04ah	; 5262
; AMARR LIANA
	defb 042h,042h,013h,04ah	; 5266
; AMARR LIANA
	defb 042h,042h,020h,04ah	; 526a
; AMARR LIANA
	defb 042h,042h,022h,04ah	; 526e
; AMARR LIANA
	defb 042h,042h,032h,04ah	; 5272
; AMARR LIANA
	defb 042h,042h,039h,04ah	; 5276
; DESAT REMO
	defb 043h,032h,04bh,04ah	; 527a
; DESAT _
	defb 043h,0ffh,057h,04ah	; 527e
; DESAT _
	defb 043h,0ffh,064h,04ah	; 5282
; DESAT LIANA
	defb 043h,042h,071h,04ah	; 5286
; DESAT LIANA
	defb 043h,042h,07ah,04ah	; 528a
; DESAT LIANA
	defb 043h,042h,083h,04ah	; 528e
; DESAT LIANA
	defb 043h,042h,08ch,04ah	; 5292
; DESAT LIANA
	defb 043h,042h,08eh,04ah	; 5296
; DESAT LIANA
	defb 043h,042h,09ah,04ah	; 529a
; DESAT LIANA
	defb 043h,042h,0a1h,04ah	; 529e
; DESAT LIANA
	defb 043h,042h,0b8h,04ah	; 52a2
; ARMA HACHA
	defb 057h,03eh,0c2h,04ah	; 52a6
; ARMA BALSA
	defb 057h,04dh,0d5h,04ah	; 52aa
; ARMA BALSA
	defb 057h,04dh,0d9h,04ah	; 52ae
; ARMA BALSA
	defb 057h,04dh,0e0h,04ah	; 52b2
; ARMA BALSA
	defb 057h,04dh,0f8h,04ah	; 52b6
; ARMA _
	defb 057h,0ffh,00ah,04bh	; 52ba
; DESAR BALSA
	defb 058h,04dh,00ch,04bh	; 52be
; DESAR BALSA
	defb 058h,04dh,010h,04bh	; 52c2
; DESAR BALSA
	defb 058h,04dh,015h,04bh	; 52c6
; DESAR BALSA
	defb 058h,04dh,01bh,04bh	; 52ca
; REMA _
	defb 02dh,0ffh,02bh,04bh	; 52ce
; REMA _
	defb 02dh,0ffh,031h,04bh	; 52d2
; DIBUJ _
	defb 02eh,0ffh,037h,04bh	; 52d6
; TEXTO _
	defb 02fh,0ffh,03bh,04bh	; 52da
; GRABA RAM
	defb 055h,0b0h,041h,04bh	; 52de
; GRABA _
	defb 055h,0ffh,046h,04bh	; 52e2
; CARGA RAM
	defb 056h,0b0h,04ah,04bh	; 52e6
; CARGA RAM
	defb 056h,0b0h,050h,04bh	; 52ea
; CARGA _
	defb 056h,0ffh,052h,04bh	; 52ee
; ACABA _
	defb 04fh,0ffh,058h,04bh	; 52f2
; ACABA _
	defb 04fh,0ffh,05dh,04bh	; 52f6
; SALID _
	defb 032h,0ffh,05fh,04bh	; 52fa
; COME _
	defb 06eh,0ffh,063h,04bh	; 52fe
; COME _
	defb 06eh,0ffh,06bh,04bh	; 5302
; COME _
	defb 06eh,0ffh,071h,04bh	; 5306
; ABRE CAJóN
	defb 05ah,04fh,086h,04bh	; 530a
; ABRE CAJóN
	defb 05ah,04fh,090h,04bh	; 530e
; CERRA CAJóN
	defb 05bh,04fh,096h,04bh	; 5312
; CERRA CAJóN
	defb 05bh,04fh,0a0h,04bh	; 5316
; DEJA LIANA
	defb 04ch,042h,0aah,04bh	; 531a
; DEJA LIANA
	defb 04ch,042h,0b2h,04bh	; 531e
; DEJA TODO
	defb 04ch,031h,0bah,04bh	; 5322
; DEJA CUENT
	defb 04ch,03bh,0bdh,04bh	; 5326
; DEJA CUENT
	defb 04ch,03bh,0c6h,04bh	; 532a
; DEJA CUENT
	defb 04ch,03bh,0d4h,04bh	; 532e
; DEJA RISTR
	defb 04ch,04bh,0ddh,04bh	; 5332
; DEJA RISTR
	defb 04ch,04bh,0fah,04bh	; 5336
; DEJA RISTR
	defb 04ch,04bh,005h,04ch	; 533a
; DEJA RISTR
	defb 04ch,04bh,00fh,04ch	; 533e
; DEJA _
	defb 04ch,0ffh,017h,04ch	; 5342
; DEJA SELLO
	defb 04ch,050h,019h,04ch	; 5346
; DEJA SELLO
	defb 04ch,050h,035h,04ch	; 534a
; PON COLLA
	defb 040h,03ch,039h,04ch	; 534e
; PON TODO
	defb 040h,031h,041h,04ch	; 5352
; PON _
	defb 040h,0ffh,044h,04ch	; 5356
; PON _
	defb 040h,0ffh,046h,04ch	; 535a
; CLAVA ESPIN
	defb 062h,040h,048h,04ch	; 535e
; INTRO ESPIN
	defb 053h,040h,04eh,04ch	; 5362
; INTRO _
	defb 053h,0ffh,061h,04ch	; 5366
; INTRO _
	defb 053h,0ffh,065h,04ch	; 536a
; INTRO _
	defb 053h,0ffh,06eh,04ch	; 536e
; INTRO _
	defb 053h,0ffh,073h,04ch	; 5372
; INTRO _
	defb 053h,0ffh,078h,04ch	; 5376
; INTRO TODO
	defb 053h,031h,082h,04ch	; 537a
; INTRO _
	defb 053h,0ffh,085h,04ch	; 537e
; INTRO _
	defb 053h,0ffh,093h,04ch	; 5382
; INTRO _
	defb 053h,0ffh,0a1h,04ch	; 5386
; INTRO _
	defb 053h,0ffh,0b1h,04ch	; 538a
; SACA ESPIN
	defb 054h,040h,0b5h,04ch	; 538e
; SACA _
	defb 054h,0ffh,0c5h,04ch	; 5392
; SACA _
	defb 054h,0ffh,0cch,04ch	; 5396
; SACA _
	defb 054h,0ffh,0d3h,04ch	; 539a
; SACA TODO
	defb 054h,031h,0ddh,04ch	; 539e
; SACA _
	defb 054h,0ffh,0e0h,04ch	; 53a2
; AGARR KUILL
	defb 04bh,0c8h,0e4h,04ch	; 53a6
; AGARR GUSAN
	defb 04bh,037h,0eeh,04ch	; 53aa
; AGARR ESTAC
	defb 04bh,043h,0f6h,04ch	; 53ae
; ARRAN ESPIN
	defb 051h,040h,0feh,04ch	; 53b2
; ARRAN BAMBú
	defb 051h,0bch,002h,04dh	; 53b6
; ARRAN CAÑA
	defb 051h,044h,006h,04dh	; 53ba
; AGARR BAMBú
	defb 04bh,0bch,00ah,04dh	; 53be
; AGARR CAÑA
	defb 04bh,044h,010h,04dh	; 53c2
; ARRAN LIANA
	defb 051h,042h,019h,04dh	; 53c6
; AGARR LIANA
	defb 04bh,042h,01dh,04dh	; 53ca
; AGARR ESPIN
	defb 04bh,040h,024h,04dh	; 53ce
; AGARR ESPIN
	defb 04bh,040h,030h,04dh	; 53d2
; AGARR CAJóN
	defb 04bh,04fh,035h,04dh	; 53d6
; AGARR TODO
	defb 04bh,031h,03bh,04dh	; 53da
; AGARR _
	defb 04bh,0ffh,03eh,04dh	; 53de
; AGARR _
	defb 04bh,0ffh,049h,04dh	; 53e2
; AGARR CUENT
	defb 04bh,03bh,052h,04dh	; 53e6
; AGARR CUENT
	defb 04bh,03bh,064h,04dh	; 53ea
; AGARR CUENT
	defb 04bh,03bh,06ah,04dh	; 53ee
; AGARR CUENT
	defb 04bh,03bh,06fh,04dh	; 53f2
; AGARR CUENT
	defb 04bh,03bh,079h,04dh	; 53f6
; AGARR CUENT
	defb 04bh,03bh,083h,04dh	; 53fa
; AGARR CUENT
	defb 04bh,03bh,089h,04dh	; 53fe
; AGARR CUENT
	defb 04bh,03bh,093h,04dh	; 5402
; AGARR CUENT
	defb 04bh,03bh,09ch,04dh	; 5406
; AGARR CUENT
	defb 04bh,03bh,0a6h,04dh	; 540a
; AGARR CUENT
	defb 04bh,03bh,0b3h,04dh	; 540e
; AGARR _
	defb 04bh,0ffh,0c5h,04dh	; 5412
; AGARR _
	defb 04bh,0ffh,0cbh,04dh	; 5416
; CORTA BAMBú
	defb 04ah,0bch,0cdh,04dh	; 541a
; CORTA _
	defb 04ah,0ffh,0d3h,04dh	; 541e
; CORTA CAÑA
	defb 04ah,044h,0d8h,04dh	; 5422
; CORTA CAÑA
	defb 04ah,044h,0e9h,04dh	; 5426
; CORTA LIANA
	defb 04ah,042h,0efh,04dh	; 542a
; CORTA LIANA
	defb 04ah,042h,000h,04eh	; 542e
; CORTA MADER
	defb 04ah,04ch,006h,04eh	; 5432
; CORTA MADER
	defb 04ah,04ch,012h,04eh	; 5436
; CORTA MADER
	defb 04ah,04ch,01eh,04eh	; 543a
; CORTA MADER
	defb 04ah,04ch,027h,04eh	; 543e
; CORTA _
	defb 04ah,0ffh,03dh,04eh	; 5442
; DESCR _
	defb 04eh,0ffh,03fh,04eh	; 5446
; DESCR _
	defb 04eh,0ffh,045h,04eh	; 544a
; EX _
	defb 050h,0ffh,047h,04eh	; 544e
; EX _
	defb 050h,0ffh,050h,04eh	; 5452
; EX CIPAC
	defb 050h,0c7h,055h,04eh	; 5456
; EX CIPAC
	defb 050h,0c7h,05ch,04eh	; 545a
; EX KUILL
	defb 050h,0c8h,060h,04eh	; 545e
; EX ASIEN
	defb 050h,0b1h,064h,04eh	; 5462
; EX AGUA
	defb 050h,0b5h,068h,04eh	; 5466
; EX MACHE
	defb 050h,0c6h,06ch,04eh	; 546a
; EX BARCA
	defb 050h,0b2h,073h,04eh	; 546e
; EX SUELO
	defb 050h,0bfh,077h,04eh	; 5472
; EX CHARC
	defb 050h,0b3h,07bh,04eh	; 5476
; EX CHARC
	defb 050h,0b3h,087h,04eh	; 547a
; EX AGUA
	defb 050h,0b5h,089h,04eh	; 547e
; EX JARRó
	defb 050h,04eh,08fh,04eh	; 5482
; EX BLOQU
	defb 050h,0b9h,095h,04eh	; 5486
; EX BLOQU
	defb 050h,0b9h,09bh,04eh	; 548a
; EX ALTAR
	defb 050h,0bah,0a3h,04eh	; 548e
; EX ESCOM
	defb 050h,0c2h,0a9h,04eh	; 5492
; EX ESCOM
	defb 050h,0c2h,0b7h,04eh	; 5496
; EX áRBOL
	defb 050h,0bdh,0bbh,04eh	; 549a
; EX BOTúL
	defb 050h,03fh,0c1h,04eh	; 549e
; EX SUELO
	defb 050h,0bfh,0cdh,04eh	; 54a2
; EX SUELO
	defb 050h,0bfh,0dbh,04eh	; 54a6
; EX SUELO
	defb 050h,0bfh,0dfh,04eh	; 54aa
; EX SUELO
	defb 050h,0bfh,0e7h,04eh	; 54ae
; EX SUELO
	defb 050h,0bfh,0edh,04eh	; 54b2
; EX SUELO
	defb 050h,0bfh,0f5h,04eh	; 54b6
; EX COCOT
	defb 050h,0beh,0fbh,04eh	; 54ba
; EX PLANT
	defb 050h,0bbh,001h,04fh	; 54be
; EX PLANT
	defb 050h,0bbh,009h,04fh	; 54c2
; EX PLANT
	defb 050h,0bbh,01eh,04fh	; 54c6
; EX CAÑA
	defb 050h,044h,028h,04fh	; 54ca
; EX BAMBú
	defb 050h,0bch,030h,04fh	; 54ce
; EX CACTU
	defb 050h,0c0h,036h,04fh	; 54d2
; EX LIANA
	defb 050h,042h,03ch,04fh	; 54d6
; EX FOSO
	defb 050h,0c1h,044h,04fh	; 54da
; EX FOSO
	defb 050h,0c1h,04eh,04fh	; 54de
; EX ESTAC
	defb 050h,043h,054h,04fh	; 54e2
; EX ESTAC
	defb 050h,043h,067h,04fh	; 54e6
; EX FELIN
	defb 050h,047h,072h,04fh	; 54ea
; EX CHIMP
	defb 050h,048h,078h,04fh	; 54ee
; EX ESPIN
	defb 050h,040h,082h,04fh	; 54f2
; EX LOSA
	defb 050h,0b4h,087h,04fh	; 54f6
; EX AGUJE
	defb 050h,051h,08dh,04fh	; 54fa
; EX AGUJE
	defb 050h,051h,093h,04fh	; 54fe
; EX MURAL
	defb 050h,0c3h,097h,04fh	; 5502
; EX CENOT
	defb 050h,0c5h,09dh,04fh	; 5506
; EX CENOT
	defb 050h,0c5h,0a3h,04fh	; 550a
; EX CENOT
	defb 050h,0c5h,0a7h,04fh	; 550e
; EX ACANT
	defb 050h,0c4h,0abh,04fh	; 5512
; EX ACANT
	defb 050h,0c4h,0b3h,04fh	; 5516
; EX _
	defb 050h,0ffh,0b7h,04fh	; 551a
; I _
	defb 04dh,0ffh,0bdh,04fh	; 551e
; I _
	defb 04dh,0ffh,0c4h,04fh	; 5522
; I _
	defb 04dh,0ffh,0cah,04fh	; 5526
; DECIR KUILL
	defb 059h,0c8h,0d3h,04fh	; 552a
; DECIR _
	defb 059h,0ffh,0e0h,04fh	; 552e
; DECIR CIPAC
	defb 059h,0c7h,0e9h,04fh	; 5532
; DECIR _
	defb 059h,0ffh,0f6h,04fh	; 5536
; DáRSE _
	defb 030h,0ffh,0fdh,04fh	; 553a
; DáRSE _
	defb 030h,0ffh,003h,050h	; 553e
; DáRSE TODO
	defb 030h,031h,00dh,050h	; 5542
; DáRSE _
	defb 030h,0ffh,010h,050h	; 5546
; DáRSE GUSAN
	defb 030h,037h,016h,050h	; 554a
; DáRSE PAPAY
	defb 030h,036h,022h,050h	; 554e
; DáRSE _
	defb 030h,0ffh,02eh,050h	; 5552
; DáRSE _
	defb 030h,0ffh,038h,050h	; 5556
; DáRSE _
	defb 030h,0ffh,03dh,050h	; 555a
; DáRSE CONTR
	defb 030h,039h,045h,050h	; 555e
; DáRSE CUERD
	defb 030h,033h,057h,050h	; 5562
; DáRSE REMO
	defb 030h,032h,05dh,050h	; 5566
; DáRSE _
	defb 030h,0ffh,063h,050h	; 556a
; PEDIR _
	defb 063h,0ffh,069h,050h	; 556e
; PEDIR _
	defb 063h,0ffh,06eh,050h	; 5572
; PEDIR _
	defb 063h,0ffh,072h,050h	; 5576
; PEDIR _
	defb 063h,0ffh,079h,050h	; 557a
; PEDIR TODO
	defb 063h,031h,086h,050h	; 557e
; PEDIR CUERD
	defb 063h,033h,089h,050h	; 5582
; PEDIR REMO
	defb 063h,032h,09eh,050h	; 5586
; PEDIR MACHE
	defb 063h,0c6h,0aeh,050h	; 558a
; PEDIR _
	defb 063h,0ffh,0bbh,050h	; 558e
; DECIR _
	defb 059h,0ffh,0c8h,050h	; 5592
; DáRSE _
	defb 030h,0ffh,0d2h,050h	; 5596
; GRACI _
	defb 044h,0ffh,0dch,050h	; 559a
; fin del proceso 4
	defb 000h,000h	; 559e
; 5, _ _: WINDOW 2; WINAT 1,0; WINSIZE 14,127; WINDOW 3; WINAT 0,0; WINSIZE 1,127; MODE 2; PROCESS 18
	defb 04eh,002h,052h,001h,000h,06bh,00eh,07fh,04eh,003h,052h,000h,000h,06bh,001h,07fh	; 55a0
	defb 051h,002h,04bh,012h,0ffh	; 55b0
; 5, _ _: CLEAR 254
	defb 030h,0feh,0ffh	; 55b5
; 5, _ _: NOTEQ 254,29; NOTEQ 254,62; CLEAR @254
	defb 04fh,0feh,01dh,04fh,0feh,03eh,0b0h,0feh,0ffh	; 55b8
; 5, _ _: PLUS 254,1; LT 254,254; SKIP 254
	defb 031h,0feh,001h,00fh,0feh,0feh,074h,0feh,0ffh	; 55c1
; 5, _ _: RESET; LET 42,2; CLEAR 48; LET 53,64
	defb 07fh,033h,02ah,002h,030h,030h,033h,035h,040h,0ffh	; 55ca
; 5, _ _: LET 52,34; LET 37,6; LET 78,10; LET 221,9; LET 226,9; LET 70,78; SET 89; SET 91; EXTERN 109,0
	defb 033h,034h,022h,033h,025h,006h,033h,04eh,00ah,033h,0ddh,009h,033h,0e2h,009h,033h	; 55d4
	defb 046h,04eh,02fh,059h,02fh,05bh,03dh,06dh,000h,0ffh	; 55e4

; ----- proceso 5: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_5:
; _ _
	defb 0ffh,0ffh,0a0h,055h	; 55ee
; _ _
	defb 0ffh,0ffh,0b5h,055h	; 55f2
; _ _
	defb 0ffh,0ffh,0b8h,055h	; 55f6
; _ _
	defb 0ffh,0ffh,0c1h,055h	; 55fa
; _ _
	defb 0ffh,0ffh,0cah,055h	; 55fe
; _ _
	defb 0ffh,0ffh,0d4h,055h	; 5602
; fin del proceso 5
	defb 000h,000h	; 5606
; 6, _ _: WINDOW 3; PRINTAT 0,24; HASNAT 247; TAB 44
	defb 04eh,003h,063h,000h,018h,03bh,0f7h,076h,02ch,0ffh	; 5608
; 6, _ _: SYSMESS 17; DPRINT 31; WINDOW 1; NOTDONE
	defb 036h,011h,01bh,01fh,04eh,001h,067h,0ffh	; 5612

; ----- proceso 6: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_6:
; _ _
	defb 0ffh,0ffh,008h,056h	; 561a
; _ _
	defb 0ffh,0ffh,012h,056h	; 561e
; fin del proceso 6
	defb 000h,000h	; 5622
; 7, _ _: NOTZERO 99; MES 149; AT 24; SYSMESS 141; SYSMESS 34; SYSMESS 144
	defb 00ch,063h,04dh,095h,000h,018h,036h,08dh,036h,022h,036h,090h,0ffh	; 5624
; 7, _ _: NOTZERO 99; AT 35; MES 150
	defb 00ch,063h,000h,023h,04dh,096h,0ffh	; 5631
; 7, _ _: NOTZERO 99; SYSMESS 139; DONE
	defb 00ch,063h,036h,08bh,016h,0ffh	; 5638
; 7, _ _: AT 9; NOTEQ 78,14; MESSAGE 166; DONE
	defb 000h,009h,04fh,04eh,00eh,026h,0a6h,016h,0ffh	; 563e
; 7, _ _: CLEAR 3; LET 2,137; LET 33,1; PROCESS 8; GT 3,1; SYSMESS 141
	defb 030h,003h,033h,002h,089h,033h,021h,001h,04bh,008h,00eh,003h,001h,036h,08dh,0ffh	; 5647
; 7, _ _: EQ 3,1; SYSMESS 142
	defb 00dh,003h,001h,036h,08eh,0ffh	; 5657
; 7, _ _: SYSMESS @2; SYSMESS 139
	defb 0b6h,002h,036h,08bh,0ffh	; 565d

; ----- proceso 7: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_7:
; _ _
	defb 0ffh,0ffh,024h,056h	; 5662
; _ _
	defb 0ffh,0ffh,031h,056h	; 5666
; _ _
	defb 0ffh,0ffh,038h,056h	; 566a
; _ _
	defb 0ffh,0ffh,03eh,056h	; 566e
; _ _
	defb 0ffh,0ffh,047h,056h	; 5672
; _ _
	defb 0ffh,0ffh,057h,056h	; 5676
; _ _
	defb 0ffh,0ffh,05dh,056h	; 567a
; fin del proceso 7
	defb 000h,000h	; 567e
; 8, _ _: COPYFF 38,64; MOVE 64; PROCESS 10; ISNDONE; PROCESS 9
	defb 07dh,026h,040h,06ah,040h,04bh,00ah,073h,04bh,009h,0ffh	; 5680
; 8, _ _: PLUS 33,1; LT 33,13; REDO
	defb 031h,021h,001h,00fh,021h,00dh,06ch,0ffh	; 568b

; ----- proceso 8: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_8:
; _ _
	defb 0ffh,0ffh,080h,056h	; 5693
; _ _
	defb 0ffh,0ffh,08bh,056h	; 5697
; fin del proceso 8
	defb 000h,000h	; 569b
; 9, _ _: EQ 3,1; SYSMESS 138
	defb 00dh,003h,001h,036h,08ah,0ffh	; 569d
; 9, _ _: GT 3,1; SYSMESS 140
	defb 00eh,003h,001h,036h,08ch,0ffh	; 56a3
; 9, _ _: NOTZERO 3; SYSMESS @2
	defb 00ch,003h,0b6h,002h,0ffh	; 56a9
; 9, _ _: COPYFF 33,2; PLUS 2,142; PLUS 3,1
	defb 07dh,021h,002h,031h,002h,08eh,031h,003h,001h,0ffh	; 56ae

; ----- proceso 9: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_9:
; _ _
	defb 0ffh,0ffh,09dh,056h	; 56b8
; _ _
	defb 0ffh,0ffh,0a3h,056h	; 56bc
; _ _
	defb 0ffh,0ffh,0a9h,056h	; 56c0
; _ _
	defb 0ffh,0ffh,0aeh,056h	; 56c4
; fin del proceso 9
	defb 000h,000h	; 56c8
; 10, AB _: AT 9; LT 78,14; DONE
	defb 000h,009h,00fh,04eh,00eh,016h,0ffh	; 56ca
; 10, AB _: AT 21; ZERO 79; DONE
	defb 000h,015h,00bh,04fh,016h,0ffh	; 56d1
; 10, N _: AT 24; ZERO 186; DONE
	defb 000h,018h,00bh,0bah,016h,0ffh	; 56d7
; 10, AR _: AT 24; ZERO 186; DONE
	defb 000h,018h,00bh,0bah,016h,0ffh	; 56dd
; 10, O _: AT 24; ZERO 176; DONE
	defb 000h,018h,00bh,0b0h,016h,0ffh	; 56e3
; 10, E _: AT 25; ZERO 176; DONE
	defb 000h,019h,00bh,0b0h,016h,0ffh	; 56e9
; 10, O _: AT 25; ZERO 177; DONE
	defb 000h,019h,00bh,0b1h,016h,0ffh	; 56ef
; 10, E _: AT 26; ZERO 177; DONE
	defb 000h,01ah,00bh,0b1h,016h,0ffh	; 56f5
; 10, N _: AT 26; ZERO 178; DONE
	defb 000h,01ah,00bh,0b2h,016h,0ffh	; 56fb
; 10, S _: AT 27; ZERO 178; DONE
	defb 000h,01bh,00bh,0b2h,016h,0ffh	; 5701
; 10, N _: AT 27; ZERO 179; DONE
	defb 000h,01bh,00bh,0b3h,016h,0ffh	; 5707
; 10, S _: AT 28; ZERO 179; DONE
	defb 000h,01ch,00bh,0b3h,016h,0ffh	; 570d
; 10, N _: AT 28; ZERO 180; DONE
	defb 000h,01ch,00bh,0b4h,016h,0ffh	; 5713
; 10, S _: AT 29; ZERO 180; DONE
	defb 000h,01dh,00bh,0b4h,016h,0ffh	; 5719
; 10, E _: AT 29; ZERO 181; DONE
	defb 000h,01dh,00bh,0b5h,016h,0ffh	; 571f
; 10, O _: AT 30; ZERO 181; DONE
	defb 000h,01eh,00bh,0b5h,016h,0ffh	; 5725
; 10, E _: AT 30; ZERO 182; DONE
	defb 000h,01eh,00bh,0b6h,016h,0ffh	; 572b
; 10, O _: AT 31; ZERO 182; DONE
	defb 000h,01fh,00bh,0b6h,016h,0ffh	; 5731
; 10, S _: AT 31; ZERO 183; DONE
	defb 000h,01fh,00bh,0b7h,016h,0ffh	; 5737
; 10, N _: AT 32; ZERO 183; DONE
	defb 000h,020h,00bh,0b7h,016h,0ffh	; 573d
; 10, S _: AT 32; ZERO 184; DONE
	defb 000h,020h,00bh,0b8h,016h,0ffh	; 5743
; 10, N _: AT 33; ZERO 184; DONE
	defb 000h,021h,00bh,0b8h,016h,0ffh	; 5749
; 10, O _: AT 33; ZERO 185; DONE
	defb 000h,021h,00bh,0b9h,016h,0ffh	; 574f
; 10, E _: AT 34; ZERO 185; DONE
	defb 000h,022h,00bh,0b9h,016h,0ffh	; 5755
; 10, N _: AT 34; ZERO 186; DONE
	defb 000h,022h,00bh,0bah,016h,0ffh	; 575b
; 10, S _: AT 35; ZERO 186; DONE
	defb 000h,023h,00bh,0bah,016h,0ffh	; 5761

; ----- proceso 10: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_10:
; AB _
	defb 00ah,0ffh,0cah,056h	; 5767
; AB _
	defb 00ah,0ffh,0d1h,056h	; 576b
; N _
	defb 001h,0ffh,0d7h,056h	; 576f
; AR _
	defb 009h,0ffh,0ddh,056h	; 5773
; O _
	defb 004h,0ffh,0e3h,056h	; 5777
; E _
	defb 003h,0ffh,0e9h,056h	; 577b
; O _
	defb 004h,0ffh,0efh,056h	; 577f
; E _
	defb 003h,0ffh,0f5h,056h	; 5783
; N _
	defb 001h,0ffh,0fbh,056h	; 5787
; S _
	defb 002h,0ffh,001h,057h	; 578b
; N _
	defb 001h,0ffh,007h,057h	; 578f
; S _
	defb 002h,0ffh,00dh,057h	; 5793
; N _
	defb 001h,0ffh,013h,057h	; 5797
; S _
	defb 002h,0ffh,019h,057h	; 579b
; E _
	defb 003h,0ffh,01fh,057h	; 579f
; O _
	defb 004h,0ffh,025h,057h	; 57a3
; E _
	defb 003h,0ffh,02bh,057h	; 57a7
; O _
	defb 004h,0ffh,031h,057h	; 57ab
; S _
	defb 002h,0ffh,037h,057h	; 57af
; N _
	defb 001h,0ffh,03dh,057h	; 57b3
; S _
	defb 002h,0ffh,043h,057h	; 57b7
; N _
	defb 001h,0ffh,049h,057h	; 57bb
; O _
	defb 004h,0ffh,04fh,057h	; 57bf
; E _
	defb 003h,0ffh,055h,057h	; 57c3
; N _
	defb 001h,0ffh,05bh,057h	; 57c7
; S _
	defb 002h,0ffh,061h,057h	; 57cb
; fin del proceso 10
	defb 000h,000h	; 57cf
; 11, _ _: EQ 51,255; NOTDONE
	defb 00dh,033h,0ffh,067h,0ffh	; 57d1
; 11, EX LIANA: AT 38; SKIP 3
	defb 000h,026h,074h,003h,0ffh	; 57d6
; 11, _ _: ABSENT @51; SYSMESS 26; DONE
	defb 085h,033h,036h,01ah,016h,0ffh	; 57db
; 11, EX CUENT: SYSMESS 175; SYSMESS 51; DONE
	defb 036h,0afh,036h,033h,016h,0ffh	; 57e1
; 11, EX SELLO: MES 128
	defb 04dh,080h,0ffh	; 57e7
; 11, _ _: COPYFF 51,2; PLUS 2,166; SYSMESS @2; HASNAT 7; SYSMESS 4
	defb 07dh,033h,002h,031h,002h,0a6h,0b6h,002h,03bh,007h,036h,004h,0ffh	; 57ea
; 11, _ _: HASAT 31; PROCESS 20
	defb 03ah,01fh,04bh,014h,0ffh	; 57f7
; 11, EX PAPAY: ISAT 6,7; MES 43
	defb 037h,006h,007h,04dh,02bh,0ffh	; 57fc
; 11, EX BALSA: COPYFF 86,2; PLUS 2,89; MES @2; MES 85
	defb 07dh,056h,002h,031h,002h,059h,0cdh,002h,04dh,055h,0ffh	; 5802
; 11, EX RISTR: GT 87,1; SYSMESS 90
	defb 00eh,057h,001h,036h,05ah,0ffh	; 580d
; 11, EX RISTR: SPACE; LISTAT 5
	defb 039h,04ah,005h,0ffh	; 5813
; 11, _ _: NOTSAME 51,89; NOTSAME 51,91; SKIP 1
	defb 050h,033h,059h,050h,033h,05bh,074h,001h,0ffh	; 5817
; 11, _ _: PRESENT @51; MES 113
	defb 084h,033h,04dh,071h,0ffh	; 5820
; 11, EX LIANA: NOTEQ 89,255; SETCO @89; MES 114; SPACE; SYSMESS 128; SYSMESS 129; LET 2,177; HASAT 3; LET 2,88
	defb 04fh,059h,0ffh,0b8h,059h,04dh,072h,039h,036h,080h,036h,081h,033h,002h,0b1h,03ah	; 5825
	defb 003h,033h,002h,058h,0ffh	; 5835
; 11, EX LIANA: NOTEQ 91,255; SYSMESS @2; SETCO @91; SYSMESS 47; SYSMESS 129; LET 2,177; HASAT 3; LET 2,88
	defb 04fh,05bh,0ffh,0b6h,002h,0b8h,05bh,036h,02fh,036h,081h,033h,002h,0b1h,03ah,003h	; 583a
	defb 033h,002h,058h,0ffh	; 584a
; 11, EX LIANA: NOTEQ 89,255; SYSMESS @2; SYSMESS 4
	defb 04fh,059h,0ffh,0b6h,002h,036h,004h,0ffh	; 584e
; 11, EX LIANA: NOTZERO 93; MES 120; SYSMESS @94; SYSMESS 65
	defb 00ch,05dh,04dh,078h,0b6h,05eh,036h,041h,0ffh	; 5856
; 11, EX CUERD: NOTZERO 107; MES 119
	defb 00ch,06bh,04dh,077h,0ffh	; 585f
; 11, EX REMO: NOTZERO 107; MES 119
	defb 00ch,06bh,04dh,077h,0ffh	; 5864
; 11, _ _: NEWLINE
	defb 034h,0ffh	; 5869

; ----- proceso 11: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_11:
; _ _
	defb 0ffh,0ffh,0d1h,057h	; 586b
; EX LIANA
	defb 050h,042h,0d6h,057h	; 586f
; _ _
	defb 0ffh,0ffh,0dbh,057h	; 5873
; EX CUENT
	defb 050h,03bh,0e1h,057h	; 5877
; EX SELLO
	defb 050h,050h,0e7h,057h	; 587b
; _ _
	defb 0ffh,0ffh,0eah,057h	; 587f
; _ _
	defb 0ffh,0ffh,0f7h,057h	; 5883
; EX PAPAY
	defb 050h,036h,0fch,057h	; 5887
; EX BALSA
	defb 050h,04dh,002h,058h	; 588b
; EX RISTR
	defb 050h,04bh,00dh,058h	; 588f
; EX RISTR
	defb 050h,04bh,013h,058h	; 5893
; _ _
	defb 0ffh,0ffh,017h,058h	; 5897
; _ _
	defb 0ffh,0ffh,020h,058h	; 589b
; EX LIANA
	defb 050h,042h,025h,058h	; 589f
; EX LIANA
	defb 050h,042h,03ah,058h	; 58a3
; EX LIANA
	defb 050h,042h,04eh,058h	; 58a7
; EX LIANA
	defb 050h,042h,056h,058h	; 58ab
; EX CUERD
	defb 050h,033h,05fh,058h	; 58af
; EX REMO
	defb 050h,032h,064h,058h	; 58b3
; _ _
	defb 0ffh,0ffh,069h,058h	; 58b7
; fin del proceso 11
	defb 000h,000h	; 58bb
; 12, _ _: SYSMESS 104; PROCESS 14; SYSMESS 51
	defb 036h,068h,04bh,00eh,036h,033h,0ffh	; 58bd

; ----- proceso 12: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_12:
; _ _
	defb 0ffh,0ffh,0bdh,058h	; 58c4
; fin del proceso 12
	defb 000h,000h	; 58c8
; 13, _ _: SYSMESS 119; PROCESS 14; SYSMESS 51
	defb 036h,077h,04bh,00eh,036h,033h,0ffh	; 58ca

; ----- proceso 13: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_13:
; _ _
	defb 0ffh,0ffh,0cah,058h	; 58d1
; fin del proceso 13
	defb 000h,000h	; 58d5
; 14, _ _: HASAT 3; SYSMESS 103; DONE
	defb 03ah,003h,036h,067h,016h,0ffh	; 58d7
; 14, _ _: SYSMESS 102
	defb 036h,066h,0ffh	; 58dd

; ----- proceso 14: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_14:
; _ _
	defb 0ffh,0ffh,0d7h,058h	; 58e0
; _ _
	defb 0ffh,0ffh,0ddh,058h	; 58e4
; fin del proceso 14
	defb 000h,000h	; 58e8
; 15, _ _: DISPLAY @28
	defb 09ch,01ch,0ffh	; 58ea

; ----- proceso 15: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_15:
; _ _
	defb 0ffh,0ffh,0eah,058h	; 58ed
; fin del proceso 15
	defb 000h,000h	; 58f1
; 16, _ _: ZERO 68; PROCESS 17; WINDOW 1; CLS; WINAT 15,0; WINSIZE 10,127
	defb 00bh,044h,04bh,011h,04eh,001h,01dh,052h,00fh,000h,06bh,00ah,07fh,0ffh	; 58f3

; ----- proceso 16: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_16:
; _ _
	defb 0ffh,0ffh,0f3h,058h	; 5901
; fin del proceso 16
	defb 000h,000h	; 5905
; 17, _ _: NOTZERO 69; ANYKEY; CLEAR 69
	defb 00ch,045h,018h,030h,045h,0ffh	; 5907

; ----- proceso 17: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_17:
; _ _
	defb 0ffh,0ffh,007h,059h	; 590d
; fin del proceso 17
	defb 000h,000h	; 5911
; 18, _ _: WINDOW 2; CLS; WINDOW 3; CLS; WINDOW 1; WINAT 2,0; WINSIZE 23,127; CLS; CLEAR 68
	defb 04eh,002h,01dh,04eh,003h,01dh,04eh,001h,052h,002h,000h,06bh,017h,07fh,01dh,030h	; 5913
	defb 044h,0ffh	; 5923

; ----- proceso 18: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_18:
; _ _
	defb 0ffh,0ffh,013h,059h	; 5925
; fin del proceso 18
	defb 000h,000h	; 5929
; 19, _ _: COPYFF 34,2; COPYFF 35,3; COPYFF 44,34; COPYFF 45,35; WHATO; COPYFF 2,34; COPYFF 3,35; COPYFF 51,25; COPYFF 54,27; COPYFF 56,26; COPYFF
; 58,39; COPYFF 59,40; WHATO; NOTDONE
	defb 07dh,022h,002h,07dh,023h,003h,07dh,02ch,022h,07dh,02dh,023h,064h,07dh,002h,022h	; 592b
	defb 07dh,003h,023h,07dh,033h,019h,07dh,036h,01bh,07dh,038h,01ah,07dh,03ah,027h,07dh	; 593b
	defb 03bh,028h,064h,067h,0ffh	; 594b

; ----- proceso 19: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_19:
; _ _
	defb 0ffh,0ffh,02bh,059h	; 5950
; fin del proceso 19
	defb 000h,000h	; 5954
; 20, _ CAJóN: ZERO 84; SYSMESS 98; PROCESS 14; SYSMESS 65; DONE
	defb 00bh,054h,036h,062h,04bh,00eh,036h,041h,016h,0ffh	; 5956
; 20, _ CAJóN: EQ 55,1; SYSMESS 78; PROCESS 14; SYSMESS 65; DONE
	defb 00dh,037h,001h,036h,04eh,04bh,00eh,036h,041h,016h,0ffh	; 5960
; 20, _ CAÑA: EQ 55,1; MES 77; DONE
	defb 00dh,037h,001h,04dh,04dh,016h,0ffh	; 596b
; 20, _ _: SYSMESS 79
	defb 036h,04fh,0ffh	; 5972
; 20, _ _: LISTAT @51
	defb 0cah,033h,0ffh	; 5975

; ----- proceso 20: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_20:
; _ CAJóN
	defb 0ffh,04fh,056h,059h	; 5978
; _ CAJóN
	defb 0ffh,04fh,060h,059h	; 597c
; _ CAÑA
	defb 0ffh,044h,06bh,059h	; 5980
; _ _
	defb 0ffh,0ffh,072h,059h	; 5984
; _ _
	defb 0ffh,0ffh,075h,059h	; 5988
; fin del proceso 20
	defb 000h,000h	; 598c
; 21, _ _: SETCO 22; LET 3,88; NOTCARR 22; SETCO 21; LET 3,177; NOTCARR 21; NOTDONE
	defb 038h,016h,033h,003h,058h,009h,016h,038h,015h,033h,003h,0b1h,009h,015h,067h,0ffh	; 598e

; ----- proceso 21: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_21:
; _ _
	defb 0ffh,0ffh,08eh,059h	; 599e
; fin del proceso 21
	defb 000h,000h	; 59a2
; 22, _ _: CLEAR 67
	defb 030h,043h,0ffh	; 59a4
; 22, _ _: SETCO @67; SAME 2,54; PUTO @3; NOTEQ 64,255; HASNAT @64; PUTO @2
	defb 0b8h,043h,04ch,002h,036h,0e6h,003h,04fh,040h,0ffh,0bbh,040h,0e6h,002h,0ffh	; 59a7
; 22, _ _: NOTEQ 67,48; PLUS 67,1; SKIP 254
	defb 04fh,043h,030h,031h,043h,001h,074h,0feh,0ffh	; 59b6

; ----- proceso 22: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_22:
; _ _
	defb 0ffh,0ffh,0a4h,059h	; 59bf
; _ _
	defb 0ffh,0ffh,0a7h,059h	; 59c3
; _ _
	defb 0ffh,0ffh,0b6h,059h	; 59c7
; fin del proceso 22
	defb 000h,000h	; 59cb
; 23, _ _: CLEAR 67; CLEAR 3
	defb 030h,043h,030h,003h,0ffh	; 59cd
; 23, _ _: SETCO @67; SAME 2,54; PLUS 3,1; NOTEQ 64,255; HASNAT @64; MINUS 3,1
	defb 0b8h,043h,04ch,002h,036h,031h,003h,001h,04fh,040h,0ffh,0bbh,040h,032h,003h,001h	; 59d2
	defb 0ffh	; 59e2
; 23, _ _: NOTEQ 67,48; PLUS 67,1; SKIP 254
	defb 04fh,043h,030h,031h,043h,001h,074h,0feh,0ffh	; 59e3

; ----- proceso 23: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_23:
; _ _
	defb 0ffh,0ffh,0cdh,059h	; 59ec
; _ _
	defb 0ffh,0ffh,0d2h,059h	; 59f0
; _ _
	defb 0ffh,0ffh,0e3h,059h	; 59f4
; fin del proceso 23
	defb 000h,000h	; 59f8
; 24, _ _: CREATE @51; GET @51; NOTDONE
	defb 0ach,033h,0a8h,033h,067h,0ffh	; 59fa

; ----- proceso 24: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_24:
; _ _
	defb 0ffh,0ffh,0fah,059h	; 5a00
; fin del proceso 24
	defb 000h,000h	; 5a04
; 25, _ _: COPYFF 3,64; PLUS 64,1; CARRIED 27; NOTEQ @3,255; NOTSAME @64,2; NOTEQ @64,254; SKIP 1
	defb 07dh,003h,040h,031h,040h,001h,008h,01bh,0cfh,003h,0ffh,0d0h,040h,002h,0cfh,040h	; 5a06
	defb 0feh,074h,001h,0ffh	; 5a16
; 25, _ _: DONE
	defb 016h,0ffh	; 5a1a
; 25, _ _: COPYFF @3,65; SETCO @65; LT 33,15; ABSENT @65; NOTSAME @64,2; MESSAGE 115; RESTART
	defb 0fdh,003h,041h,0b8h,041h,00fh,021h,00fh,085h,041h,0d0h,040h,002h,026h,073h,075h	; 5a1c
	defb 0ffh	; 5a2c
; 25, _ _: HASNAT 9; SKIP 3
	defb 03bh,009h,074h,003h,0ffh	; 5a2d
; 25, _ _: ATGT 24; MESSAGE 117; DONE
	defb 002h,018h,026h,075h,016h,0ffh	; 5a32
; 25, O _: AT 24; MESSAGE 117; DONE
	defb 000h,018h,026h,075h,016h,0ffh	; 5a38
; 25, S _: AT 35; MESSAGE 117; DONE
	defb 000h,023h,026h,075h,016h,0ffh	; 5a3e
; 25, _ _: COPYBF @64,2; PUTO @2; MESSAGE 116
	defb 0feh,040h,002h,0e6h,002h,026h,074h,0ffh	; 5a44

; ----- proceso 25: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_25:
; _ _
	defb 0ffh,0ffh,006h,05ah	; 5a4c
; _ _
	defb 0ffh,0ffh,01ah,05ah	; 5a50
; _ _
	defb 0ffh,0ffh,01ch,05ah	; 5a54
; _ _
	defb 0ffh,0ffh,02dh,05ah	; 5a58
; _ _
	defb 0ffh,0ffh,032h,05ah	; 5a5c
; O _
	defb 004h,0ffh,038h,05ah	; 5a60
; S _
	defb 002h,0ffh,03eh,05ah	; 5a64
; _ _
	defb 0ffh,0ffh,044h,05ah	; 5a68
; fin del proceso 25
	defb 000h,000h	; 5a6c
; 26, _ _: HASAT 15; LET 100,2
	defb 03ah,00fh,033h,064h,002h,0ffh	; 5a6e
; 26, _ _: HASAT 14; PLUS 100,1
	defb 03ah,00eh,031h,064h,001h,0ffh	; 5a74
; 26, _ _: HASAT 13; LET 101,2
	defb 03ah,00dh,033h,065h,002h,0ffh	; 5a7a
; 26, _ _: HASAT 12; PLUS 101,1
	defb 03ah,00ch,031h,065h,001h,0ffh	; 5a80
; 26, _ _: HASAT 11; LET 102,2
	defb 03ah,00bh,033h,066h,002h,0ffh	; 5a86
; 26, _ _: HASAT 10; PLUS 102,1
	defb 03ah,00ah,031h,066h,001h,0ffh	; 5a8c
; 26, _ _: HASAT 9; LET 103,2
	defb 03ah,009h,033h,067h,002h,0ffh	; 5a92
; 26, _ _: HASAT 8; PLUS 103,1
	defb 03ah,008h,031h,067h,001h,0ffh	; 5a98

; ----- proceso 26: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_26:
; _ _
	defb 0ffh,0ffh,06eh,05ah	; 5a9e
; _ _
	defb 0ffh,0ffh,074h,05ah	; 5aa2
; _ _
	defb 0ffh,0ffh,07ah,05ah	; 5aa6
; _ _
	defb 0ffh,0ffh,080h,05ah	; 5aaa
; _ _
	defb 0ffh,0ffh,086h,05ah	; 5aae
; _ _
	defb 0ffh,0ffh,08ch,05ah	; 5ab2
; _ _
	defb 0ffh,0ffh,092h,05ah	; 5ab6
; _ _
	defb 0ffh,0ffh,098h,05ah	; 5aba
; fin del proceso 26
	defb 000h,000h	; 5abe
; 27, _ _: NOUN2 3; AT 24; MESSAGE 143; DONE
	defb 045h,003h,000h,018h,026h,08fh,016h,0ffh	; 5ac0
; 27, _ _: GT 44,4; SYSMESS 85; DONE
	defb 00eh,02ch,004h,036h,055h,016h,0ffh	; 5ac8
; 27, _ _: ATGT 33; ATLT 36; MESSAGE 143; DONE
	defb 002h,021h,003h,024h,026h,08fh,016h,0ffh	; 5acf
; 27, _ _: LET 2,99; ADD 44,2; ZERO @2; MESSAGE 137; DONE
	defb 033h,002h,063h,047h,02ch,002h,08bh,002h,026h,089h,016h,0ffh	; 5ad7
; 27, EX _: LET 3,142; ADD 44,3; LET 64,89; ADD @2,64; MES 138; SYSMESS @3; MES 139; GT @2,1; SYSMESS 90
	defb 033h,003h,08eh,047h,02ch,003h,033h,040h,059h,0c7h,002h,040h,04dh,08ah,0b6h,003h	; 5ae3
	defb 04dh,08bh,08eh,002h,001h,036h,05ah,0ffh	; 5af3
; 27, EX _: SPACE; MES @64; MES 140; GT @2,1; SYSMESS 67
	defb 039h,0cdh,040h,04dh,08ch,08eh,002h,001h,036h,043h,0ffh	; 5afb
; 27, EX _: SPACE; MESSAGE 141; NOUN2 1; AT 24; NOTZERO 186; MESSAGE 134
	defb 039h,026h,08dh,045h,001h,000h,018h,00ch,0bah,026h,086h,0ffh	; 5b06
; 27, APRET _: EQ 45,255; COPYFF 35,45
	defb 00dh,02dh,0ffh,07dh,023h,02dh,0ffh	; 5b12
; 27, APRET _: COPYFF 38,3; MINUS 3,24; PLUS 3,128; COPYFF @3,3; NOTEQ 44,1; ADD 100,3; NOTEQ 44,2; ADD 101,3; NOTEQ 44,3; ADD 102,3
	defb 07dh,026h,003h,032h,003h,018h,031h,003h,080h,0fdh,003h,003h,04fh,02ch,001h,047h	; 5b19
	defb 064h,003h,04fh,02ch,002h,047h,065h,003h,04fh,02ch,003h,047h,066h,003h,0ffh	; 5b29
; 27, APRET _: EQ @2,2; NOTEQ 45,118; PLUS 3,1; NOTEQ 45,119; SYSMESS 85; DONE
	defb 08dh,002h,002h,04fh,02dh,076h,031h,003h,001h,04fh,02dh,077h,036h,055h,016h,0ffh	; 5b38
; 27, APRET _: EQ @2,3; NOTEQ 45,118; PLUS 3,1; NOTEQ 45,119; PLUS 3,1; NOTEQ 45,120; SYSMESS 85; DONE
	defb 08dh,002h,003h,04fh,02dh,076h,031h,003h,001h,04fh,02dh,077h,031h,003h,001h,04fh	; 5b48
	defb 02dh,078h,036h,055h,016h,0ffh	; 5b58
; 27, APRET _: COPYFF @3,64; GT 64,100; MINUS 64,128
	defb 0fdh,003h,040h,00eh,040h,064h,032h,040h,080h,0ffh	; 5b5e
; 27, APRET _: PLUS 64,176; MESSAGE 142; SET @64; GT @3,100; CLEAR @64
	defb 031h,040h,0b0h,026h,08eh,0afh,040h,08eh,003h,064h,0b0h,040h,0ffh	; 5b68

; ----- proceso 27: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_27:
; _ _
	defb 0ffh,0ffh,0c0h,05ah	; 5b75
; _ _
	defb 0ffh,0ffh,0c8h,05ah	; 5b79
; _ _
	defb 0ffh,0ffh,0cfh,05ah	; 5b7d
; _ _
	defb 0ffh,0ffh,0d7h,05ah	; 5b81
; EX _
	defb 050h,0ffh,0e3h,05ah	; 5b85
; EX _
	defb 050h,0ffh,0fbh,05ah	; 5b89
; EX _
	defb 050h,0ffh,006h,05bh	; 5b8d
; APRET _
	defb 039h,0ffh,012h,05bh	; 5b91
; APRET _
	defb 039h,0ffh,019h,05bh	; 5b95
; APRET _
	defb 039h,0ffh,038h,05bh	; 5b99
; APRET _
	defb 039h,0ffh,048h,05bh	; 5b9d
; APRET _
	defb 039h,0ffh,05eh,05bh	; 5ba1
; APRET _
	defb 039h,0ffh,068h,05bh	; 5ba5
; fin del proceso 27
	defb 000h,000h	; 5ba9
; 28, _ _: MES 159; NOTZERO 1; MES 160; SYSMESS 112; LET 2,254; LET 3,9; SET 64; PROCESS 22; GOTO 36; RESTART
	defb 04dh,09fh,00ch,001h,04dh,0a0h,036h,070h,033h,002h,0feh,033h,003h,009h,02fh,040h	; 5bab
	defb 04bh,016h,025h,024h,075h,0ffh	; 5bbb
; 28, _ _: SYSMESS 112; GOTO 36; RESTART
	defb 036h,070h,025h,024h,075h,0ffh	; 5bc1

; ----- proceso 28: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_28:
; _ _
	defb 0ffh,0ffh,0abh,05bh	; 5bc7
; _ _
	defb 0ffh,0ffh,0c1h,05bh	; 5bcb
; fin del proceso 28
	defb 000h,000h	; 5bcf
; 29, _ _: COPYFF 34,2; PARSE 1
	defb 07dh,022h,002h,049h,001h,0ffh	; 5bd1
; 29, DAME _: ADVERB 2; EQ 2,199; SYSMESS 162; SYSMESS 114; MES 165; SYSMESS 69; DONE
	defb 011h,002h,00dh,002h,0c7h,036h,0a2h,036h,072h,04dh,0a5h,036h,045h,016h,0ffh	; 5bd7
; 29, _ _: COPYFF 2,44; WHATO
	defb 07dh,002h,02ch,064h,0ffh	; 5be6
; 29, DAME _: SYNONYM 99,255; DONE
	defb 024h,063h,0ffh,016h,0ffh	; 5beb
; 29, TEN _: SYNONYM 48,255; DONE
	defb 024h,030h,0ffh,016h,0ffh	; 5bf0
; 29, GRACI _: NOTZERO 108; CLEAR 108; EQ 2,199; SYSMESS 162; SYSMESS 114; SYSMESS 135; SYSMESS 69; DONE
	defb 00ch,06ch,030h,06ch,00dh,002h,0c7h,036h,0a2h,036h,072h,036h,087h,036h,045h,016h	; 5bf5
	defb 0ffh	; 5c05
; 29, GRACI _: ZERO 108; EQ 2,199; SYSMESS 162; SYSMESS 74; DONE
	defb 00bh,06ch,00dh,002h,0c7h,036h,0a2h,036h,04ah,016h,0ffh	; 5c06
; 29, COME _: HASAT 0; SYNONYM 75,255
	defb 03ah,000h,024h,04bh,0ffh,0ffh	; 5c11
; 29, AGARR _: NOUN2 199; EQ 78,11; MESSAGE 154; DONE
	defb 045h,0c7h,00dh,04eh,00bh,026h,09ah,016h,0ffh	; 5c17
; 29, AGARR TODO: NOUN2 199; DOALL 255
	defb 045h,0c7h,055h,0ffh,0ffh	; 5c20
; 29, AGARR CONTR: NOUN2 199; SYNONYM 48,57; DONE
	defb 045h,0c7h,024h,030h,039h,016h,0ffh	; 5c25
; 29, AGARR CUERD: NOUN2 199; PRESENT 4; PLACE 4,4; SYSMESS 162; SYSMESS 182; SYSMESS 114; SYSMESS 183; SYSMESS 69; DONE
	defb 045h,0c7h,004h,004h,02eh,004h,004h,036h,0a2h,036h,0b6h,036h,072h,036h,0b7h,036h	; 5c2c
	defb 045h,016h,0ffh	; 5c3c
; 29, AGARR _: NOUN2 199; WHATO; PRESENT @51; SYSMESS 162; SYSMESS 114; SYSMESS 111; SYSMESS 69; DONE
	defb 045h,0c7h,064h,084h,033h,036h,0a2h,036h,072h,036h,06fh,036h,045h,016h,0ffh	; 5c3f
; 29, DEJA _: NOUN2 199; EQ 78,11; MESSAGE 154; DONE
	defb 045h,0c7h,00dh,04eh,00bh,026h,09ah,016h,0ffh	; 5c4e
; 29, DEJA CUERD: NOUN2 199; NOTEQ 78,14; ISAT 4,4; WHATO; SYSMESS 162; SYSMESS 114; SYSMESS 183; SYSMESS 69; CREATE 4; DONE
	defb 045h,0c7h,04fh,04eh,00eh,037h,004h,004h,064h,036h,0a2h,036h,072h,036h,0b7h,036h	; 5c57
	defb 045h,02ch,004h,016h,0ffh	; 5c67
; 29, DEJA REMO: NOUN2 199; ISAT 2,4; SYSMESS 162; SYSMESS 114; SYSMESS 180; SYSMESS 69; DONE
	defb 045h,0c7h,037h,002h,004h,036h,0a2h,036h,072h,036h,0b4h,036h,045h,016h,0ffh	; 5c6c
; 29, DEJA MACHE: NOUN2 199; SYSMESS 162; SYSMESS 114; MES 162; SYSMESS 69; DONE
	defb 045h,0c7h,036h,0a2h,036h,072h,04dh,0a2h,036h,045h,016h,0ffh	; 5c7b
; 29, DEJA _: NOUN2 199; NOTEQ 54,4; SYSMESS 162; SYSMESS 114; SYSMESS 72; SYSMESS 69; DONE
	defb 045h,0c7h,04fh,036h,004h,036h,0a2h,036h,072h,036h,048h,036h,045h,016h,0ffh	; 5c87
; 29, DEJA _: NOUN2 199; NOTEQ 78,11; SYSMESS 162; SYSMESS 114; SYSMESS 180; SYSMESS 69; DONE
	defb 045h,0c7h,04fh,04eh,00bh,036h,0a2h,036h,072h,036h,0b4h,036h,045h,016h,0ffh	; 5c96
; 29, _ _: NOTDONE
	defb 067h,0ffh	; 5ca5

; ----- proceso 29: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_29:
; _ _
	defb 0ffh,0ffh,0d1h,05bh	; 5ca7
; DAME _
	defb 02bh,0ffh,0d7h,05bh	; 5cab
; _ _
	defb 0ffh,0ffh,0e6h,05bh	; 5caf
; DAME _
	defb 02bh,0ffh,0ebh,05bh	; 5cb3
; TEN _
	defb 064h,0ffh,0f0h,05bh	; 5cb7
; GRACI _
	defb 044h,0ffh,0f5h,05bh	; 5cbb
; GRACI _
	defb 044h,0ffh,006h,05ch	; 5cbf
; COME _
	defb 06eh,0ffh,011h,05ch	; 5cc3
; AGARR _
	defb 04bh,0ffh,017h,05ch	; 5cc7
; AGARR TODO
	defb 04bh,031h,020h,05ch	; 5ccb
; AGARR CONTR
	defb 04bh,039h,025h,05ch	; 5ccf
; AGARR CUERD
	defb 04bh,033h,02ch,05ch	; 5cd3
; AGARR _
	defb 04bh,0ffh,03fh,05ch	; 5cd7
; DEJA _
	defb 04ch,0ffh,04eh,05ch	; 5cdb
; DEJA CUERD
	defb 04ch,033h,057h,05ch	; 5cdf
; DEJA REMO
	defb 04ch,032h,06ch,05ch	; 5ce3
; DEJA MACHE
	defb 04ch,0c6h,07bh,05ch	; 5ce7
; DEJA _
	defb 04ch,0ffh,087h,05ch	; 5ceb
; DEJA _
	defb 04ch,0ffh,096h,05ch	; 5cef
; _ _
	defb 0ffh,0ffh,0a5h,05ch	; 5cf3
; fin del proceso 29
	defb 000h,000h	; 5cf7

; ===== LOS PROCESOS =====
DATA_procesos:
; donde empieza cada uno
	defw 03f52h,041f2h,04443h,045ffh,050deh,055eeh,0561ah,05662h	; 5cf9
	defw 05693h,056b8h,05767h,0586bh,058c4h,058d1h,058e0h,058edh	; 5d09
	defw 05901h,0590dh,05925h,05950h,05978h,0599eh,059bfh,059ech	; 5d19
	defw 05a00h,05a4ch,05a9eh,05b75h,05bc7h,05ca7h	; 5d29
