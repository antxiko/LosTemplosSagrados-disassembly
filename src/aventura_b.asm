; ==========================================================================
; LOS TEMPLOS SAGRADOS - MSX (Dinamic) - la base de datos de la segunda parte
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
; cuantos hay: objetos 25, localidades 78, mensajes 149, mensajes del sistema 188 y procesos 34
	defb 019h,04eh,095h,0bch,022h	; 0103
; donde esta: letras
	defw 00a27h	; 0108
; donde esta: procesos
	defw 05703h	; 010a
; donde esta: textos de objetos
	defw 02f67h	; 010c
; donde esta: textos de localidades
	defw 037b6h	; 010e
; donde esta: textos de mensajes
	defw 02c85h	; 0110
; donde esta: textos de sistema
	defw 0156dh	; 0112
; donde esta: conexiones
	defw 03920h	; 0114
; donde esta: vocabulario
	defw 0013ch	; 0116
; donde esta: donde
	defw 03a39h	; 0118
; donde esta: nombres
	defw 039bch	; 011a
; donde esta: pesos
	defw 039eeh	; 011c
; donde esta: extra
	defw 03a07h	; 011e
; donde esta: el final
	defw 05747h	; 0120
DATA_rutinas_de_fuera:
; la rutina de la orden EXTERN: no la trae
	defw 00000h	; 0122
; la de la orden SFX: no la trae
	defw 00000h	; 0124
; la de las interrupciones: no la trae
	defw 00000h	; 0126
; y sitio para diez direcciones mas, sin usar
	defw 00000h,00000h,00000h,00000h,00000h,00000h,00000h,00000h	; 0128
	defw 00000h,00000h	; 0138

; ===== EL VOCABULARIO: cinco letras (al reves de bits), numero y clase =====
DATA_vocabulario:
; íDOLO: nombre 58
	defb 0e8h,0bbh,0b0h,0b3h,0b0h,03ah,002h	; 013c
; AB: verbo 10
	defb 0beh,0bdh,0dfh,0dfh,0dfh,00ah,000h	; 0143
; ABAJO: nombre 10
	defb 0beh,0bdh,0beh,0b5h,0b0h,00ah,002h	; 014a
; ABAND: verbo 76
	defb 0beh,0bdh,0beh,0b1h,0bbh,04ch,000h	; 0151
; ABEJA: nombre 78
	defb 0beh,0bdh,0bah,0b5h,0beh,04eh,002h	; 0158
; ABISM: nombre 100
	defb 0beh,0bdh,0b6h,0ach,0b2h,064h,002h	; 015f
; ABRE: verbo 90
	defb 0beh,0bdh,0adh,0bah,0dfh,05ah,000h	; 0166
; ABREL: verbo 90
	defb 0beh,0bdh,0adh,0bah,0b3h,05ah,000h	; 016d
; ABRIR: verbo 90
	defb 0beh,0bdh,0adh,0b6h,0adh,05ah,000h	; 0174
; ABRO: verbo 90
	defb 0beh,0bdh,0adh,0b0h,0dfh,05ah,000h	; 017b
; ACABA: verbo 79
	defb 0beh,0bch,0beh,0bdh,0beh,04fh,000h	; 0182
; ACABO: verbo 79
	defb 0beh,0bch,0beh,0bdh,0b0h,04fh,000h	; 0189
; AD: verbo 56
	defb 0beh,0bbh,0dfh,0dfh,0dfh,038h,000h	; 0190
; AGARR: verbo 75
	defb 0beh,0b8h,0beh,0adh,0adh,04bh,000h	; 0197
; AGUJE: nombre 72
	defb 0beh,0b8h,0aah,0b5h,0bah,048h,002h	; 019e
; ANTOR: nombre 79
	defb 0beh,0b1h,0abh,0b0h,0adh,04fh,002h	; 01a5
; APAGA: verbo 130
	defb 0beh,0afh,0beh,0b8h,0beh,082h,000h	; 01ac
; APAGO: verbo 130
	defb 0beh,0afh,0beh,0b8h,0b0h,082h,000h	; 01b3
; APART: verbo 57
	defb 0beh,0afh,0beh,0adh,0abh,039h,000h	; 01ba
; APOYA: verbo 98
	defb 0beh,0afh,0b0h,0a6h,0beh,062h,000h	; 01c1
; APOYO: verbo 98
	defb 0beh,0afh,0b0h,0a6h,0b0h,062h,000h	; 01c8
; AR: verbo 9
	defb 0beh,0adh,0dfh,0dfh,0dfh,009h,000h	; 01cf
; ARMA: verbo 121
	defb 0beh,0adh,0b2h,0beh,0dfh,079h,000h	; 01d6
; ARMAL: verbo 121
	defb 0beh,0adh,0b2h,0beh,0b3h,079h,000h	; 01dd
; ARMAR: verbo 121
	defb 0beh,0adh,0b2h,0beh,0adh,079h,000h	; 01e4
; ARMO: verbo 121
	defb 0beh,0adh,0b2h,0b0h,0dfh,079h,000h	; 01eb
; ARRAN: verbo 75
	defb 0beh,0adh,0adh,0beh,0b1h,04bh,000h	; 01f2
; ARRAS: verbo 57
	defb 0beh,0adh,0adh,0beh,0ach,039h,000h	; 01f9
; ARRIB: nombre 9
	defb 0beh,0adh,0adh,0b6h,0bdh,009h,002h	; 0200
; ATACA: verbo 97
	defb 0beh,0abh,0beh,0bch,0beh,061h,000h	; 0207
; ATACO: verbo 97
	defb 0beh,0abh,0beh,0bch,0b0h,061h,000h	; 020e
; ATAR: verbo 98
	defb 0beh,0abh,0beh,0adh,0dfh,062h,000h	; 0215
; ATARL: verbo 98
	defb 0beh,0abh,0beh,0adh,0b3h,062h,000h	; 021c
; ATO: verbo 98
	defb 0beh,0abh,0b0h,0dfh,0dfh,062h,000h	; 0223
; AYUDA: verbo 72
	defb 0beh,0a6h,0aah,0bbh,0beh,048h,000h	; 022a
; BAJA: verbo 10
	defb 0bdh,0beh,0b5h,0beh,0dfh,00ah,000h	; 0231
; BAJAR: verbo 10
	defb 0bdh,0beh,0b5h,0beh,0adh,00ah,000h	; 0238
; BAJO: verbo 10
	defb 0bdh,0beh,0b5h,0b0h,0dfh,00ah,000h	; 023f
; BALSA: nombre 54
	defb 0bdh,0beh,0b3h,0ach,0beh,036h,002h	; 0246
; BAMBú: nombre 55
	defb 0bdh,0beh,0b2h,0bdh,0e6h,037h,002h	; 024d
; BAMBU: nombre 55
	defb 0bdh,0beh,0b2h,0bdh,0aah,037h,002h	; 0254
; BARCA: nombre 54
	defb 0bdh,0beh,0adh,0bch,0beh,036h,002h	; 025b
; BARRO: adjetivo 70
	defb 0bdh,0beh,0adh,0adh,0b0h,046h,003h	; 0262
; BASAL: adjetivo 71
	defb 0bdh,0beh,0ach,0beh,0b3h,047h,003h	; 0269
; BASE: nombre 75
	defb 0bdh,0beh,0ach,0bah,0dfh,04bh,002h	; 0270
; BEBER: verbo 128
	defb 0bdh,0bah,0bdh,0bah,0adh,080h,000h	; 0277
; BON: adjetivo 210
	defb 0bdh,0b0h,0b1h,0dfh,0dfh,0d2h,003h	; 027e
; BORRE: nombre 151
	defb 0bdh,0b0h,0adh,0adh,0bah,097h,002h	; 0285
; BOTA: verbo 129
	defb 0bdh,0b0h,0abh,0beh,0dfh,081h,000h	; 028c
; BOTAR: verbo 129
	defb 0bdh,0b0h,0abh,0beh,0adh,081h,000h	; 0293
; BOTEL: nombre 62
	defb 0bdh,0b0h,0abh,0bah,0b3h,03eh,002h	; 029a
; BOTO: verbo 129
	defb 0bdh,0b0h,0abh,0b0h,0dfh,081h,000h	; 02a1
; BUENA: verbo 71
	defb 0bdh,0aah,0bah,0b1h,0beh,047h,000h	; 02a8
; BUENO: verbo 71
	defb 0bdh,0aah,0bah,0b1h,0b0h,047h,000h	; 02af
; CáÑAM: nombre 55
	defb 0bch,0eah,0e4h,0beh,0b2h,037h,002h	; 02b6
; CíRCU: nombre 102
	defb 0bch,0e8h,0adh,0bch,0aah,066h,002h	; 02bd
; CóMO: nombre 39
	defb 0bch,0e7h,0b2h,0b0h,0dfh,027h,002h	; 02c4
; CAÑA: nombre 55
	defb 0bch,0beh,0e4h,0beh,0dfh,037h,002h	; 02cb
; CAÑAM: nombre 55
	defb 0bch,0beh,0e4h,0beh,0b2h,037h,002h	; 02d2
; CAÑAS: nombre 55
	defb 0bch,0beh,0e4h,0beh,0ach,037h,002h	; 02d9
; CAJóN: nombre 71
	defb 0bch,0beh,0b5h,0e7h,0b1h,047h,002h	; 02e0
; CAJON: nombre 71
	defb 0bch,0beh,0b5h,0b0h,0b1h,047h,002h	; 02e7
; CANA: nombre 55
	defb 0bch,0beh,0b1h,0beh,0dfh,037h,002h	; 02ee
; CANAS: nombre 55
	defb 0bch,0beh,0b1h,0beh,0ach,037h,002h	; 02f5
; CARAC: nombre 68
	defb 0bch,0beh,0adh,0beh,0bch,044h,002h	; 02fc
; CARGA: verbo 86
	defb 0bch,0beh,0adh,0b8h,0beh,056h,000h	; 0303
; CARGO: verbo 86
	defb 0bch,0beh,0adh,0b8h,0b0h,056h,000h	; 030a
; CASA: nombre 88
	defb 0bch,0beh,0ach,0beh,0dfh,058h,002h	; 0311
; CASUC: nombre 88
	defb 0bch,0beh,0ach,0aah,0bch,058h,002h	; 0318
; CAVA: verbo 117
	defb 0bch,0beh,0a9h,0beh,0dfh,075h,000h	; 031f
; CAVAR: verbo 117
	defb 0bch,0beh,0a9h,0beh,0adh,075h,000h	; 0326
; CAVO: verbo 117
	defb 0bch,0beh,0a9h,0b0h,0dfh,075h,000h	; 032d
; CAZO: nombre 65
	defb 0bch,0beh,0a5h,0b0h,0dfh,041h,002h	; 0334
; CEIBA: nombre 101
	defb 0bch,0bah,0b6h,0bdh,0beh,065h,002h	; 033b
; CERRA: verbo 91
	defb 0bch,0bah,0adh,0adh,0beh,05bh,000h	; 0342
; CIERR: verbo 91
	defb 0bch,0b6h,0bah,0adh,0adh,05bh,000h	; 0349
; CIRCU: nombre 102
	defb 0bch,0b6h,0adh,0bch,0aah,066h,002h	; 0350
; COGE: verbo 75
	defb 0bch,0b0h,0b8h,0bah,0dfh,04bh,000h	; 0357
; COGEL: verbo 75
	defb 0bch,0b0h,0b8h,0bah,0b3h,04bh,000h	; 035e
; COGER: verbo 75
	defb 0bch,0b0h,0b8h,0bah,0adh,04bh,000h	; 0365
; COJO: verbo 75
	defb 0bch,0b0h,0b5h,0b0h,0dfh,04bh,000h	; 036c
; COMO: nombre 39
	defb 0bch,0b0h,0b2h,0b0h,0dfh,027h,002h	; 0373
; CONCH: nombre 68
	defb 0bch,0b0h,0b1h,0bch,0b7h,044h,002h	; 037a
; CONST: verbo 121
	defb 0bch,0b0h,0b1h,0ach,0abh,079h,000h	; 0381
; COSTA: nombre 52
	defb 0bch,0b0h,0ach,0abh,0beh,034h,002h	; 0388
; CRIST: nombre 75
	defb 0bch,0adh,0b6h,0ach,0abh,04bh,002h	; 038f
; CRUZA: verbo 126
	defb 0bch,0adh,0aah,0a5h,0beh,07eh,000h	; 0396
; CRUZO: verbo 126
	defb 0bch,0adh,0aah,0a5h,0b0h,07eh,000h	; 039d
; CUCHI: nombre 66
	defb 0bch,0aah,0bch,0b7h,0b6h,042h,002h	; 03a4
; CUERD: nombre 61
	defb 0bch,0aah,0bah,0adh,0bbh,03dh,002h	; 03ab
; DA: verbo 48
	defb 0bbh,0beh,0dfh,0dfh,0dfh,030h,000h	; 03b2
; DALE: verbo 48
	defb 0bbh,0beh,0b3h,0bah,0dfh,030h,000h	; 03b9
; DAME: verbo 54
	defb 0bbh,0beh,0b2h,0bah,0dfh,036h,000h	; 03c0
; DAR: verbo 48
	defb 0bbh,0beh,0adh,0dfh,0dfh,030h,000h	; 03c7
; DARSE: verbo 48
	defb 0bbh,0beh,0adh,0ach,0bah,030h,000h	; 03ce
; DASEL: verbo 48
	defb 0bbh,0beh,0ach,0bah,0b3h,030h,000h	; 03d5
; DE: preposicion 3
	defb 0bbh,0bah,0dfh,0dfh,0dfh,003h,004h	; 03dc
; DECIR: verbo 89
	defb 0bbh,0bah,0bch,0b6h,0adh,059h,000h	; 03e3
; DEJA: verbo 76
	defb 0bbh,0bah,0b5h,0beh,0dfh,04ch,000h	; 03ea
; DEJAL: verbo 76
	defb 0bbh,0bah,0b5h,0beh,0b3h,04ch,000h	; 03f1
; DEJAR: verbo 76
	defb 0bbh,0bah,0b5h,0beh,0adh,04ch,000h	; 03f8
; DEJO: verbo 76
	defb 0bbh,0bah,0b5h,0b0h,0dfh,04ch,000h	; 03ff
; DEL: preposicion 3
	defb 0bbh,0bah,0b3h,0dfh,0dfh,003h,004h	; 0406
; DENTR: preposicion 2
	defb 0bbh,0bah,0b1h,0abh,0adh,002h,004h	; 040d
; DERRU: nombre 80
	defb 0bbh,0bah,0adh,0adh,0aah,050h,002h	; 0414
; DESAT: verbo 127
	defb 0bbh,0bah,0ach,0beh,0abh,07fh,000h	; 041b
; DESCR: verbo 78
	defb 0bbh,0bah,0ach,0bch,0adh,04eh,000h	; 0422
; DESEN: verbo 129
	defb 0bbh,0bah,0ach,0bah,0b1h,081h,000h	; 0429
; DI: verbo 89
	defb 0bbh,0b6h,0dfh,0dfh,0dfh,059h,000h	; 0430
; DIBUJ: verbo 46
	defb 0bbh,0b6h,0bdh,0aah,0b5h,02eh,000h	; 0437
; DICES: verbo 89
	defb 0bbh,0b6h,0bch,0bah,0ach,059h,000h	; 043e
; DICIE: verbo 89
	defb 0bbh,0b6h,0bch,0b6h,0bah,059h,000h	; 0445
; DIGO: verbo 89
	defb 0bbh,0b6h,0b8h,0b0h,0dfh,059h,000h	; 044c
; DIJE: verbo 89
	defb 0bbh,0b6h,0b5h,0bah,0dfh,059h,000h	; 0453
; DILE: verbo 89
	defb 0bbh,0b6h,0b3h,0bah,0dfh,059h,000h	; 045a
; DORAD: adjetivo 72
	defb 0bbh,0b0h,0adh,0beh,0bbh,048h,003h	; 0461
; DOY: verbo 48
	defb 0bbh,0b0h,0a6h,0dfh,0dfh,030h,000h	; 0468
; E: nombre 3
	defb 0bah,0dfh,0dfh,0dfh,0dfh,003h,002h	; 046f
; EMBAR: nombre 54
	defb 0bah,0b2h,0bdh,0beh,0adh,036h,002h	; 0476
; EMPUJ: verbo 57
	defb 0bah,0b2h,0afh,0aah,0b5h,039h,000h	; 047d
; EN: preposicion 2
	defb 0bah,0b1h,0dfh,0dfh,0dfh,002h,004h	; 0484
; ENCEN: verbo 116
	defb 0bah,0b1h,0bch,0bah,0b1h,074h,000h	; 048b
; ENCIE: verbo 116
	defb 0bah,0b1h,0bch,0b6h,0bah,074h,000h	; 0492
; ENTRA: verbo 11
	defb 0bah,0b1h,0abh,0adh,0beh,00bh,000h	; 0499
; ENTRO: verbo 11
	defb 0bah,0b1h,0abh,0adh,0b0h,00bh,000h	; 04a0
; ESCAL: nombre 85
	defb 0bah,0ach,0bch,0beh,0b3h,055h,002h	; 04a7
; ESPER: verbo 40
	defb 0bah,0ach,0afh,0bah,0adh,028h,000h	; 04ae
; ESTE: nombre 3
	defb 0bah,0ach,0abh,0bah,0dfh,003h,002h	; 04b5
; ESTEL: nombre 87
	defb 0bah,0ach,0abh,0bah,0b3h,057h,002h	; 04bc
; ESTIR: verbo 125
	defb 0bah,0ach,0abh,0b6h,0adh,07dh,000h	; 04c3
; EX: verbo 80
	defb 0bah,0a7h,0dfh,0dfh,0dfh,050h,000h	; 04ca
; EXAMI: verbo 80
	defb 0bah,0a7h,0beh,0b2h,0b6h,050h,000h	; 04d1
; F: verbo 79
	defb 0b9h,0dfh,0dfh,0dfh,0dfh,04fh,000h	; 04d8
; FIN: verbo 79
	defb 0b9h,0b6h,0b1h,0dfh,0dfh,04fh,000h	; 04df
; FONDO: nombre 75
	defb 0b9h,0b0h,0b1h,0bbh,0b0h,04bh,002h	; 04e6
; FUEGO: nombre 56
	defb 0b9h,0aah,0bah,0b8h,0b0h,038h,002h	; 04ed
; GATER: nombre 81
	defb 0b8h,0beh,0abh,0bah,0adh,051h,002h	; 04f4
; GIRA: verbo 124
	defb 0b8h,0b6h,0adh,0beh,0dfh,07ch,000h	; 04fb
; GIRAR: verbo 124
	defb 0b8h,0b6h,0adh,0beh,0adh,07ch,000h	; 0502
; GIRO: verbo 124
	defb 0b8h,0b6h,0adh,0b0h,0dfh,07ch,000h	; 0509
; GOLPE: verbo 97
	defb 0b8h,0b0h,0b3h,0afh,0bah,061h,000h	; 0510
; GRABA: verbo 85
	defb 0b8h,0adh,0beh,0bdh,0beh,055h,000h	; 0517
; GRABO: verbo 85
	defb 0b8h,0adh,0beh,0bdh,0b0h,055h,000h	; 051e
; GRAFI: verbo 46
	defb 0b8h,0adh,0beh,0b9h,0b6h,02eh,000h	; 0525
; HABLA: verbo 89
	defb 0b7h,0beh,0bdh,0b3h,0beh,059h,000h	; 052c
; HACER: verbo 121
	defb 0b7h,0beh,0bch,0bah,0adh,079h,000h	; 0533
; HAGO: verbo 121
	defb 0b7h,0beh,0b8h,0b0h,0dfh,079h,000h	; 053a
; HAZ: verbo 121
	defb 0b7h,0beh,0a5h,0dfh,0dfh,079h,000h	; 0541
; HOJA: nombre 69
	defb 0b7h,0b0h,0b5h,0beh,0dfh,045h,002h	; 0548
; HOLA: verbo 71
	defb 0b7h,0b0h,0b3h,0beh,0dfh,047h,000h	; 054f
; I: verbo 77
	defb 0b6h,0dfh,0dfh,0dfh,0dfh,04dh,000h	; 0556
; IDOLO: nombre 58
	defb 0b6h,0bbh,0b0h,0b3h,0b0h,03ah,002h	; 055d
; INSER: verbo 131
	defb 0b6h,0b1h,0ach,0bah,0adh,083h,000h	; 0564
; INTRO: verbo 83
	defb 0b6h,0b1h,0abh,0adh,0b0h,053h,000h	; 056b
; INVEN: verbo 77
	defb 0b6h,0b1h,0a9h,0bah,0b1h,04dh,000h	; 0572
; JUNCO: nombre 55
	defb 0b5h,0aah,0b1h,0bch,0b0h,037h,002h	; 0579
; KOS: nombre 209
	defb 0b4h,0b0h,0ach,0dfh,0dfh,0d1h,002h	; 0580
; LAGO: nombre 93
	defb 0b3h,0beh,0b8h,0b0h,0dfh,05dh,002h	; 0587
; LAGUN: nombre 93
	defb 0b3h,0beh,0b8h,0aah,0b1h,05dh,002h	; 058e
; LANZA: verbo 124
	defb 0b3h,0beh,0b1h,0a5h,0beh,07ch,000h	; 0595
; LANZO: verbo 124
	defb 0b3h,0beh,0b1h,0a5h,0b0h,07ch,000h	; 059c
; LENTE: nombre 75
	defb 0b3h,0bah,0b1h,0abh,0bah,04bh,002h	; 05a3
; LEVAN: verbo 122
	defb 0b3h,0bah,0a9h,0beh,0b1h,07ah,000h	; 05aa
; LIANA: nombre 51
	defb 0b3h,0b6h,0beh,0b1h,0beh,033h,002h	; 05b1
; LOAD: verbo 86
	defb 0b3h,0b0h,0beh,0bbh,0dfh,056h,000h	; 05b8
; LOMA: nombre 84
	defb 0b3h,0b0h,0b2h,0beh,0dfh,054h,002h	; 05bf
; LOSA: nombre 76
	defb 0b3h,0b0h,0ach,0beh,0dfh,04ch,002h	; 05c6
; LOSAS: nombre 76
	defb 0b3h,0b0h,0ach,0beh,0ach,04ch,002h	; 05cd
; LR: verbo 53
	defb 0b3h,0adh,0dfh,0dfh,0dfh,035h,000h	; 05d4
; LUCHA: verbo 97
	defb 0b3h,0aah,0bch,0b7h,0beh,061h,000h	; 05db
; LUCHO: verbo 97
	defb 0b3h,0aah,0bch,0b7h,0b0h,061h,000h	; 05e2
; LUEGO: conjuncion 2
	defb 0b3h,0aah,0bah,0b8h,0b0h,002h,005h	; 05e9
; MáTAL: verbo 97
	defb 0b2h,0eah,0abh,0beh,0b3h,061h,000h	; 05f0
; M: verbo 78
	defb 0b2h,0dfh,0dfh,0dfh,0dfh,04eh,000h	; 05f7
; MALEZ: nombre 96
	defb 0b2h,0beh,0b3h,0bah,0a5h,060h,002h	; 05fe
; MANGO: nombre 67
	defb 0b2h,0beh,0b1h,0b8h,0b0h,043h,002h	; 0605
; MATA: verbo 97
	defb 0b2h,0beh,0abh,0beh,0dfh,061h,000h	; 060c
; MATAL: verbo 97
	defb 0b2h,0beh,0abh,0beh,0b3h,061h,000h	; 0613
; MATAR: verbo 97
	defb 0b2h,0beh,0abh,0beh,0adh,061h,000h	; 061a
; MATO: verbo 97
	defb 0b2h,0beh,0abh,0b0h,0dfh,061h,000h	; 0621
; MATOR: nombre 96
	defb 0b2h,0beh,0abh,0b0h,0adh,060h,002h	; 0628
; MESA: nombre 91
	defb 0b2h,0bah,0ach,0beh,0dfh,05bh,002h	; 062f
; METE: verbo 83
	defb 0b2h,0bah,0abh,0bah,0dfh,053h,000h	; 0636
; METEL: verbo 83
	defb 0b2h,0bah,0abh,0bah,0b3h,053h,000h	; 063d
; METER: verbo 83
	defb 0b2h,0bah,0abh,0bah,0adh,053h,000h	; 0644
; METO: verbo 83
	defb 0b2h,0bah,0abh,0b0h,0dfh,053h,000h	; 064b
; MIRA: verbo 78
	defb 0b2h,0b6h,0adh,0beh,0dfh,04eh,000h	; 0652
; MIRAR: verbo 78
	defb 0b2h,0b6h,0adh,0beh,0adh,04eh,000h	; 0659
; MIRO: verbo 78
	defb 0b2h,0b6h,0adh,0b0h,0dfh,04eh,000h	; 0660
; MONTí: nombre 84
	defb 0b2h,0b0h,0b1h,0abh,0e8h,054h,002h	; 0667
; MONTA: verbo 121
	defb 0b2h,0b0h,0b1h,0abh,0beh,079h,000h	; 066e
; MONTI: nombre 84
	defb 0b2h,0b0h,0b1h,0abh,0b6h,054h,002h	; 0675
; MONTO: verbo 121
	defb 0b2h,0b0h,0b1h,0abh,0b0h,079h,000h	; 067c
; MOVER: verbo 57
	defb 0b2h,0b0h,0a9h,0bah,0adh,039h,000h	; 0683
; MUEVE: verbo 57
	defb 0b2h,0aah,0bah,0a9h,0bah,039h,000h	; 068a
; MUEVO: verbo 57
	defb 0b2h,0aah,0bah,0a9h,0b0h,039h,000h	; 0691
; MUJER: nombre 150
	defb 0b2h,0aah,0b5h,0bah,0adh,096h,002h	; 0698
; N: nombre 1
	defb 0b1h,0dfh,0dfh,0dfh,0dfh,001h,002h	; 069f
; NADA: verbo 65
	defb 0b1h,0beh,0bbh,0beh,0dfh,041h,000h	; 06a6
; NADAL: verbo 65
	defb 0b1h,0beh,0bbh,0beh,0b3h,041h,000h	; 06ad
; NADAR: verbo 65
	defb 0b1h,0beh,0bbh,0beh,0adh,041h,000h	; 06b4
; NADO: verbo 65
	defb 0b1h,0beh,0bbh,0b0h,0dfh,041h,000h	; 06bb
; NE: nombre 5
	defb 0b1h,0bah,0dfh,0dfh,0dfh,005h,002h	; 06c2
; NICHO: nombre 92
	defb 0b1h,0b6h,0bch,0b7h,0b0h,05ch,002h	; 06c9
; NINFA: nombre 150
	defb 0b1h,0b6h,0b1h,0b9h,0beh,096h,002h	; 06d0
; NO: nombre 6
	defb 0b1h,0b0h,0dfh,0dfh,0dfh,006h,002h	; 06d7
; NORES: nombre 5
	defb 0b1h,0b0h,0adh,0bah,0ach,005h,002h	; 06de
; NOROE: nombre 6
	defb 0b1h,0b0h,0adh,0b0h,0bah,006h,002h	; 06e5
; NORTE: nombre 1
	defb 0b1h,0b0h,0adh,0abh,0bah,001h,002h	; 06ec
; NUDOS: nombre 94
	defb 0b1h,0aah,0bbh,0b0h,0ach,05eh,002h	; 06f3
; O: nombre 4
	defb 0b0h,0dfh,0dfh,0dfh,0dfh,004h,002h	; 06fa
; OESTE: nombre 4
	defb 0b0h,0bah,0ach,0abh,0bah,004h,002h	; 0701
; ORIFI: nombre 77
	defb 0b0h,0adh,0b6h,0b9h,0b6h,04dh,002h	; 0708
; ORILL: nombre 52
	defb 0b0h,0adh,0b6h,0b3h,0b3h,034h,002h	; 070f
; ORO: adjetivo 72
	defb 0b0h,0adh,0b0h,0dfh,0dfh,048h,003h	; 0716
; OVEJA: nombre 151
	defb 0b0h,0a9h,0bah,0b5h,0beh,097h,002h	; 071d
; P: nombre 251
	defb 0afh,0dfh,0dfh,0dfh,0dfh,0fbh,002h	; 0724
; PALA: nombre 64
	defb 0afh,0beh,0b3h,0beh,0dfh,040h,002h	; 072b
; PARED: nombre 89
	defb 0afh,0beh,0adh,0bah,0bbh,059h,002h	; 0732
; PASAD: nombre 83
	defb 0afh,0beh,0ach,0beh,0bbh,053h,002h	; 0739
; PEDIR: verbo 100
	defb 0afh,0bah,0bbh,0b6h,0adh,064h,000h	; 0740
; PEGA: verbo 97
	defb 0afh,0bah,0b8h,0beh,0dfh,061h,000h	; 0747
; PEGAR: verbo 97
	defb 0afh,0bah,0b8h,0beh,0adh,061h,000h	; 074e
; PEGO: verbo 97
	defb 0afh,0bah,0b8h,0b0h,0dfh,061h,000h	; 0755
; PIDE: verbo 100
	defb 0afh,0b6h,0bbh,0bah,0dfh,064h,000h	; 075c
; PIDO: verbo 100
	defb 0afh,0b6h,0bbh,0b0h,0dfh,064h,000h	; 0763
; PIEDR: nombre 76
	defb 0afh,0b6h,0bah,0bbh,0adh,04ch,002h	; 076a
; PISCI: nombre 86
	defb 0afh,0b6h,0ach,0bch,0b6h,056h,002h	; 0771
; PLOMA: nombre 74
	defb 0afh,0b3h,0b0h,0b2h,0beh,04ah,002h	; 0778
; POCIó: nombre 65
	defb 0afh,0b0h,0bch,0b6h,0e7h,041h,002h	; 077f
; POCIO: nombre 65
	defb 0afh,0b0h,0bch,0b6h,0b0h,041h,002h	; 0786
; PON: verbo 64
	defb 0afh,0b0h,0b1h,0dfh,0dfh,040h,000h	; 078d
; PONER: verbo 64
	defb 0afh,0b0h,0b1h,0bah,0adh,040h,000h	; 0794
; PONGO: verbo 64
	defb 0afh,0b0h,0b1h,0b8h,0b0h,040h,000h	; 079b
; PONLA: verbo 64
	defb 0afh,0b0h,0b1h,0b3h,0beh,040h,000h	; 07a2
; PONLO: verbo 64
	defb 0afh,0b0h,0b1h,0b3h,0b0h,040h,000h	; 07a9
; PONME: verbo 64
	defb 0afh,0b0h,0b1h,0b2h,0bah,040h,000h	; 07b0
; PONTE: verbo 64
	defb 0afh,0b0h,0b1h,0abh,0bah,040h,000h	; 07b7
; PREGU: verbo 89
	defb 0afh,0adh,0bah,0b8h,0aah,059h,000h	; 07be
; PRESI: verbo 57
	defb 0afh,0adh,0bah,0ach,0b6h,039h,000h	; 07c5
; QUIER: verbo 72
	defb 0aeh,0aah,0b6h,0bah,0adh,048h,000h	; 07cc
; QUITA: verbo 82
	defb 0aeh,0aah,0b6h,0abh,0beh,052h,000h	; 07d3
; QUITO: verbo 82
	defb 0aeh,0aah,0b6h,0abh,0b0h,052h,000h	; 07da
; R: verbo 78
	defb 0adh,0dfh,0dfh,0dfh,0dfh,04eh,000h	; 07e1
; RAíZ: nombre 82
	defb 0adh,0beh,0e8h,0a5h,0dfh,052h,002h	; 07e8
; RAICE: nombre 82
	defb 0adh,0beh,0b6h,0bch,0bah,052h,002h	; 07ef
; RAIZ: nombre 82
	defb 0adh,0beh,0b6h,0a5h,0dfh,052h,002h	; 07f6
; RAM: nombre 76
	defb 0adh,0beh,0b2h,0dfh,0dfh,04ch,002h	; 07fd
; REDES: verbo 78
	defb 0adh,0bah,0bbh,0bah,0ach,04eh,000h	; 0804
; REMA: verbo 114
	defb 0adh,0bah,0b2h,0beh,0dfh,072h,000h	; 080b
; REMAR: verbo 114
	defb 0adh,0bah,0b2h,0beh,0adh,072h,000h	; 0812
; REMO: verbo 114
	defb 0adh,0bah,0b2h,0b0h,0dfh,072h,000h	; 0819
; RENDI: nombre 99
	defb 0adh,0bah,0b1h,0bbh,0b6h,063h,002h	; 0820
; RETIR: verbo 57
	defb 0adh,0bah,0abh,0b6h,0adh,039h,000h	; 0827
; RINDE: verbo 79
	defb 0adh,0b6h,0b1h,0bbh,0bah,04fh,000h	; 082e
; RINDO: verbo 79
	defb 0adh,0b6h,0b1h,0bbh,0b0h,04fh,000h	; 0835
; RL: verbo 53
	defb 0adh,0b3h,0dfh,0dfh,0dfh,035h,000h	; 083c
; ROMPE: verbo 119
	defb 0adh,0b0h,0b2h,0afh,0bah,077h,000h	; 0843
; ROMPO: verbo 119
	defb 0adh,0b0h,0b2h,0afh,0b0h,077h,000h	; 084a
; RS: verbo 52
	defb 0adh,0ach,0dfh,0dfh,0dfh,034h,000h	; 0851
; SíMBO: nombre 98
	defb 0ach,0e8h,0b2h,0bdh,0b0h,062h,002h	; 0858
; S: nombre 2
	defb 0ach,0dfh,0dfh,0dfh,0dfh,002h,002h	; 085f
; SACA: verbo 84
	defb 0ach,0beh,0bch,0beh,0dfh,054h,000h	; 0866
; SACAL: verbo 84
	defb 0ach,0beh,0bch,0beh,0b3h,054h,000h	; 086d
; SACAR: verbo 84
	defb 0ach,0beh,0bch,0beh,0adh,054h,000h	; 0874
; SACO: verbo 84
	defb 0ach,0beh,0bch,0b0h,0dfh,054h,000h	; 087b
; SACRI: verbo 97
	defb 0ach,0beh,0bch,0adh,0b6h,061h,000h	; 0882
; SAL: verbo 12
	defb 0ach,0beh,0b3h,0dfh,0dfh,00ch,000h	; 0889
; SALGO: verbo 12
	defb 0ach,0beh,0b3h,0b8h,0b0h,00ch,000h	; 0890
; SALID: verbo 50
	defb 0ach,0beh,0b3h,0b6h,0bbh,032h,000h	; 0897
; SALIR: verbo 12
	defb 0ach,0beh,0b3h,0b6h,0adh,00ch,000h	; 089e
; SALTA: verbo 115
	defb 0ach,0beh,0b3h,0abh,0beh,073h,000h	; 08a5
; SALTO: verbo 115
	defb 0ach,0beh,0b3h,0abh,0b0h,073h,000h	; 08ac
; SAVE: verbo 85
	defb 0ach,0beh,0a9h,0bah,0dfh,055h,000h	; 08b3
; SE: nombre 7
	defb 0ach,0bah,0dfh,0dfh,0dfh,007h,002h	; 08ba
; SI: nombre 19
	defb 0ach,0b6h,0dfh,0dfh,0dfh,013h,002h	; 08c1
; SIMBO: nombre 98
	defb 0ach,0b6h,0b2h,0bdh,0b0h,062h,002h	; 08c8
; SO: nombre 8
	defb 0ach,0b0h,0dfh,0dfh,0dfh,008h,002h	; 08cf
; SOGA: nombre 61
	defb 0ach,0b0h,0b8h,0beh,0dfh,03dh,002h	; 08d6
; SOLTA: verbo 76
	defb 0ach,0b0h,0b3h,0abh,0beh,04ch,000h	; 08dd
; SOPLA: verbo 120
	defb 0ach,0b0h,0afh,0b3h,0beh,078h,000h	; 08e4
; SOPLO: verbo 120
	defb 0ach,0b0h,0afh,0b3h,0b0h,078h,000h	; 08eb
; SR: verbo 52
	defb 0ach,0adh,0dfh,0dfh,0dfh,034h,000h	; 08f2
; SUBE: verbo 9
	defb 0ach,0aah,0bdh,0bah,0dfh,009h,000h	; 08f9
; SUBIR: verbo 9
	defb 0ach,0aah,0bdh,0b6h,0adh,009h,000h	; 0900
; SUBO: verbo 9
	defb 0ach,0aah,0bdh,0b0h,0dfh,009h,000h	; 0907
; SUELO: nombre 97
	defb 0ach,0aah,0bah,0b3h,0b0h,061h,002h	; 090e
; SUELT: verbo 76
	defb 0ach,0aah,0bah,0b3h,0abh,04ch,000h	; 0915
; SUR: nombre 2
	defb 0ach,0aah,0adh,0dfh,0dfh,002h,002h	; 091c
; SURES: nombre 7
	defb 0ach,0aah,0adh,0bah,0ach,007h,002h	; 0923
; SUROE: nombre 8
	defb 0ach,0aah,0adh,0b0h,0bah,008h,002h	; 092a
; TúNEL: nombre 81
	defb 0abh,0e6h,0b1h,0bah,0b3h,051h,002h	; 0931
; TAPA: nombre 76
	defb 0abh,0beh,0afh,0beh,0dfh,04ch,002h	; 0938
; TECHO: nombre 72
	defb 0abh,0bah,0bch,0b7h,0b0h,048h,002h	; 093f
; TEJAD: nombre 72
	defb 0abh,0bah,0b5h,0beh,0bbh,048h,002h	; 0946
; TERMI: verbo 79
	defb 0abh,0bah,0adh,0b2h,0b6h,04fh,000h	; 094d
; TEXTO: verbo 47
	defb 0abh,0bah,0a7h,0abh,0b0h,02fh,000h	; 0954
; TIRA: verbo 125
	defb 0abh,0b6h,0adh,0beh,0dfh,07dh,000h	; 095b
; TIRAR: verbo 125
	defb 0abh,0b6h,0adh,0beh,0adh,07dh,000h	; 0962
; TIRO: verbo 125
	defb 0abh,0b6h,0adh,0b0h,0dfh,07dh,000h	; 0969
; TODO: nombre 49
	defb 0abh,0b0h,0bbh,0b0h,0dfh,031h,002h	; 0970
; TOMA: verbo 48
	defb 0abh,0b0h,0b2h,0beh,0dfh,030h,000h	; 0977
; TOME: verbo 48
	defb 0abh,0b0h,0b2h,0bah,0dfh,030h,000h	; 097e
; TRONC: nombre 50
	defb 0abh,0adh,0b0h,0b1h,0bch,032h,002h	; 0985
; TUMBA: nombre 92
	defb 0abh,0aah,0b2h,0bdh,0beh,05ch,002h	; 098c
; TUNEL: nombre 81
	defb 0abh,0aah,0b1h,0bah,0b3h,051h,002h	; 0993
; TUR: verbo 208
	defb 0abh,0aah,0adh,0dfh,0dfh,0d0h,000h	; 099a
; UNE: verbo 99
	defb 0aah,0b1h,0bah,0dfh,0dfh,063h,000h	; 09a1
; UNELA: verbo 99
	defb 0aah,0b1h,0bah,0b3h,0beh,063h,000h	; 09a8
; UNELO: verbo 99
	defb 0aah,0b1h,0bah,0b3h,0b0h,063h,000h	; 09af
; UNIR: verbo 99
	defb 0aah,0b1h,0b6h,0adh,0dfh,063h,000h	; 09b6
; UNIRL: verbo 99
	defb 0aah,0b1h,0b6h,0adh,0b3h,063h,000h	; 09bd
; UNO: verbo 99
	defb 0aah,0b1h,0b0h,0dfh,0dfh,063h,000h	; 09c4
; USALA: verbo 118
	defb 0aah,0ach,0beh,0b3h,0beh,076h,000h	; 09cb
; USALO: verbo 118
	defb 0aah,0ach,0beh,0b3h,0b0h,076h,000h	; 09d2
; USAR: verbo 118
	defb 0aah,0ach,0beh,0adh,0dfh,076h,000h	; 09d9
; USO: verbo 118
	defb 0aah,0ach,0b0h,0dfh,0dfh,076h,000h	; 09e0
; VíDRI: nombre 75
	defb 0a9h,0e8h,0bbh,0adh,0b6h,04bh,002h	; 09e7
; V: verbo 250
	defb 0a9h,0dfh,0dfh,0dfh,0dfh,0fah,000h	; 09ee
; VALE: verbo 19
	defb 0a9h,0beh,0b3h,0bah,0dfh,013h,000h	; 09f5
; VEGET: nombre 96
	defb 0a9h,0bah,0b8h,0bah,0abh,060h,002h	; 09fc
; VIDRI: nombre 75
	defb 0a9h,0b6h,0bbh,0adh,0b6h,04bh,002h	; 0a03
; VIGAS: nombre 90
	defb 0a9h,0b6h,0b8h,0beh,0ach,05ah,002h	; 0a0a
; X: verbo 50
	defb 0a7h,0dfh,0dfh,0dfh,0dfh,032h,000h	; 0a11
; XTABA: nombre 150
	defb 0a7h,0abh,0beh,0bdh,0beh,096h,002h	; 0a18
; Y: conjuncion 2
	defb 0a6h,0dfh,0dfh,0dfh,0dfh,002h,005h	; 0a1f
; fin del vocabulario
	defb 000h	; 0a26

; ===== LOS 128 TROZOS DE TEXTO QUE SE REPITEN: el bit 7 marca la ultima letra =====
DATA_trozos:
; el primero esta vacio
	defb 0ffh	; 0a27
; 128: "     "
	defb 020h,020h,020h,020h,0a0h	; 0a28
; 129: "*****"
	defb 02ah,02ah,02ah,02ah,0aah	; 0a2d
; 130: " una "
	defb 020h,075h,06eh,061h,0a0h	; 0a32
; 131: " está"
	defb 020h,065h,073h,074h,095h	; 0a37
; 132: "e la "
	defb 065h,020h,06ch,061h,0a0h	; 0a3c
; 133: "a de "
	defb 061h,020h,064h,065h,0a0h	; 0a41
; 134: "====="
	defb 03dh,03dh,03dh,03dh,0bdh	; 0a46
; 135: "o de "
	defb 06fh,020h,064h,065h,0a0h	; 0a4b
; 136: " por "
	defb 020h,070h,06fh,072h,0a0h	; 0a50
; 137: " la "
	defb 020h,06ch,061h,0a0h	; 0a55
; 138: " el "
	defb 020h,065h,06ch,0a0h	; 0a59
; 139: " un "
	defb 020h,075h,06eh,0a0h	; 0a5d
; 140: " se "
	defb 020h,073h,065h,0a0h	; 0a61
; 141: " de "
	defb 020h,064h,065h,0a0h	; 0a65
; 142: " que"
	defb 020h,071h,075h,0e5h	; 0a69
; 143: "as "
	defb 061h,073h,0a0h	; 0a6d
; 144: "te "
	defb 074h,065h,0a0h	; 0a70
; 145: "es "
	defb 065h,073h,0a0h	; 0a73
; 146: "ada"
	defb 061h,064h,0e1h	; 0a76
; 147: " en"
	defb 020h,065h,0eeh	; 0a79
; 148: "os "
	defb 06fh,073h,0a0h	; 0a7c
; 149: "a "
	defb 061h,0a0h	; 0a7f
; 150: "o "
	defb 06fh,0a0h	; 0a81
; 151: "es"
	defb 065h,0f3h	; 0a83
; 152: "er"
	defb 065h,0f2h	; 0a85
; 153: "en"
	defb 065h,0eeh	; 0a87
; 154: "al"
	defb 061h,0ech	; 0a89
; 155: "an"
	defb 061h,0eeh	; 0a8b
; 156: "ar"
	defb 061h,0f2h	; 0a8d
; 157: "as"
	defb 061h,0f3h	; 0a8f
; 158: "a."
	defb 061h,0aeh	; 0a91
; 159: "e "
	defb 065h,0a0h	; 0a93
; 160: "on"
	defb 06fh,0eeh	; 0a95
; 161: "ad"
	defb 061h,0e4h	; 0a97
; 162: "o."
	defb 06fh,0aeh	; 0a99
; 163: "ci"
	defb 063h,0e9h	; 0a9b
; 164: "or"
	defb 06fh,0f2h	; 0a9d
; 165: "os"
	defb 06fh,0f3h	; 0a9f
; 166: "tr"
	defb 074h,0f2h	; 0aa1
; 167: "ab"
	defb 061h,0e2h	; 0aa3
; 168: "de"
	defb 064h,0e5h	; 0aa5
; 169: "y "
	defb 079h,0a0h	; 0aa7
; 170: "te"
	defb 074h,0e5h	; 0aa9
; 171: "Es"
	defb 045h,0f3h	; 0aab
; 172: "ed"
	defb 065h,0e4h	; 0aad
; 173: "l "
	defb 06ch,0a0h	; 0aaf
; 174: "ac"
	defb 061h,0e3h	; 0ab1
; 175: "n "
	defb 06eh,0a0h	; 0ab3
; 176: "ti"
	defb 074h,0e9h	; 0ab5
; 177: "gu"
	defb 067h,0f5h	; 0ab7
; 178: "pi"
	defb 070h,0e9h	; 0ab9
; 179: "in"
	defb 069h,0eeh	; 0abb
; 180: "pu"
	defb 070h,0f5h	; 0abd
; 181: "ca"
	defb 063h,0e1h	; 0abf
; 182: ". "
	defb 02eh,0a0h	; 0ac1
; 183: "id"
	defb 069h,0e4h	; 0ac3
; 184: "ch"
	defb 063h,0e8h	; 0ac5
; 185: "lo"
	defb 06ch,0efh	; 0ac7
; 186: "su"
	defb 073h,0f5h	; 0ac9
; 187: ", "
	defb 02ch,0a0h	; 0acb
; 188: "s "
	defb 073h,0a0h	; 0acd
; 189: "tá"
	defb 074h,095h	; 0acf
; 190: "re"
	defb 072h,0e5h	; 0ad1
; 191: "qu"
	defb 071h,0f5h	; 0ad3
; 192: "ej"
	defb 065h,0eah	; 0ad5
; 193: "ay"
	defb 061h,0f9h	; 0ad7
; 194: "tu"
	defb 074h,0f5h	; 0ad9
; 195: "cu"
	defb 063h,0f5h	; 0adb
; 196: "ll"
	defb 06ch,0ech	; 0add
; 197: "ro"
	defb 072h,0efh	; 0adf
; 198: "ir"
	defb 069h,0f2h	; 0ae1
; 199: "br"
	defb 062h,0f2h	; 0ae3
; 200: "em"
	defb 065h,0edh	; 0ae5
; 201: "el"
	defb 065h,0ech	; 0ae7
; 202: "ri"
	defb 072h,0e9h	; 0ae9
; 203: "mu"
	defb 06dh,0f5h	; 0aeb
; 204: "ic"
	defb 069h,0e3h	; 0aed
; 205: " n"
	defb 020h,0eeh	; 0aef
; 206: "ec"
	defb 065h,0e3h	; 0af1
; 207: "A "
	defb 041h,0a0h	; 0af3
; 208: "CA"
	defb 043h,0c1h	; 0af5
; 209: "ta"
	defb 074h,0e1h	; 0af7
; 210: "la"
	defb 06ch,0e1h	; 0af9
; 211: "fu"
	defb 066h,0f5h	; 0afb
; 212: "DE"
	defb 044h,0c5h	; 0afd
; 213: "ev"
	defb 065h,0f6h	; 0aff
; 214: " a"
	defb 020h,0e1h	; 0b01
; 215: "si"
	defb 073h,0e9h	; 0b03
; 216: "ón"
	defb 018h,0eeh	; 0b05
; 217: "mo"
	defb 06dh,0efh	; 0b07
; 218: "co"
	defb 063h,0efh	; 0b09
; 219: "av"
	defb 061h,0f6h	; 0b0b
; 220: "so"
	defb 073h,0efh	; 0b0d
; 221: "SA"
	defb 053h,0c1h	; 0b0f
; 222: "di"
	defb 064h,0e9h	; 0b11
; 223: "do"
	defb 064h,0efh	; 0b13
; 224: ".."
	defb 02eh,0aeh	; 0b15
; 225: "ra"
	defb 072h,0e1h	; 0b17
; 226: "lu"
	defb 06ch,0f5h	; 0b19
; 227: "fi"
	defb 066h,0e9h	; 0b1b
; 228: "un"
	defb 075h,0eeh	; 0b1d
; 229: "ag"
	defb 061h,0e7h	; 0b1f
; 230: "  "
	defb 020h,0a0h	; 0b21
; 231: "ES"
	defb 045h,0d3h	; 0b23
; 232: "mb"
	defb 06dh,0e2h	; 0b25
; 233: "is"
	defb 069h,0f3h	; 0b27
; 234: "ha"
	defb 068h,0e1h	; 0b29
; 235: "ex"
	defb 065h,0f8h	; 0b2b
; 236: "ob"
	defb 06fh,0e2h	; 0b2d
; 237: "it"
	defb 069h,0f4h	; 0b2f
; 238: "NA"
	defb 04eh,0c1h	; 0b31
; 239: "pl"
	defb 070h,0ech	; 0b33
; 240: "ez"
	defb 065h,0fah	; 0b35
; 241: "eg"
	defb 065h,0e7h	; 0b37
; 242: "má"
	defb 06dh,095h	; 0b39
; 243: "po"
	defb 070h,0efh	; 0b3b
; 244: "ni"
	defb 06eh,0e9h	; 0b3d
; 245: "ai"
	defb 061h,0e9h	; 0b3f
; 246: "aj"
	defb 061h,0eah	; 0b41
; 247: "Su"
	defb 053h,0f5h	; 0b43
; 248: "ov"
	defb 06fh,0f6h	; 0b45
; 249: "vi"
	defb 076h,0e9h	; 0b47
; 250: "im"
	defb 069h,0edh	; 0b49
; 251: "et"
	defb 065h,0f4h	; 0b4b
; 252: " l"
	defb 020h,0ech	; 0b4d
; 253: "to"
	defb 074h,0efh	; 0b4f
; 254: "e."
	defb 065h,0aeh	; 0b51
; 255: "mi"
	defb 06dh,0e9h	; 0b53

; ===== LOS MENSAJES DEL SISTEMA: los textos, con los bits al reves =====
DATA_mensajes_del_sistema_0:
; sistema 0: Está muy oscuro para distinguir nada. / 
	defb 0bah,08ch,08bh,0eah,0dfh,092h,08ah,086h,0dfh,090h,08ch,09ch,08ah,08dh,090h,0dfh	; 0b55
	defb 08fh,09eh,08dh,09eh,0dfh,09bh,096h,08ch,08bh,096h,091h,098h,08ah,096h,08dh,0dfh	; 0b65
	defb 091h,09eh,09bh,09eh,0d1h,0f2h,0f5h	; 0b75
; sistema 1: También puedes ver 
	defb 0abh,09eh,092h,09dh,096h,0e9h,091h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,089h	; 0b7c
	defb 09ah,08dh,0dfh,0f5h	; 0b8c
; sistema 2: 
	defb 0f5h	; 0b90
; sistema 3: ir al 
	defb 096h,08dh,0dfh,09eh,093h,0dfh,0f5h	; 0b91
; sistema 4: . 
	defb 0d1h,0dfh,0f5h	; 0b98
; sistema 5: Oscuro
	defb 0b0h,08ch,09ch,08ah,08dh,090h,0f5h	; 0b9b
; sistema 6: Innecesario en esta aventura. / 
	defb 0b6h,091h,091h,09ah,09ch,09ah,08ch,09eh,08dh,096h,090h,0dfh,09ah,091h,0dfh,09ah	; 0ba2
	defb 08ch,08bh,09eh,0dfh,09eh,089h,09ah,091h,08bh,08ah,08dh,09eh,0d1h,0f2h,0f5h	; 0bb2
; sistema 7: No puedes 
	defb 0b1h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,0f5h	; 0bc1
; sistema 8: No puedes hacerlo. / 
	defb 0b1h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,097h,09eh,09ch,09ah,08dh,093h	; 0bcc
	defb 090h,0d1h,0f2h,0f5h	; 0bdc
; sistema 9: Tienes 
	defb 0abh,096h,09ah,091h,09ah,08ch,0dfh,0f5h	; 0be0
; sistema 10: No tienes nada. / 
	defb 0b1h,090h,0dfh,08bh,096h,09ah,091h,09ah,08ch,0dfh,091h,09eh,09bh,09eh,0d1h,0f2h	; 0be8
	defb 0f5h	; 0bf8
; sistema 11: Tienes puesto 
	defb 0abh,096h,09ah,091h,09ah,08ch,0dfh,08fh,08ah,09ah,08ch,08bh,090h,0dfh,0f5h	; 0bf9
; sistema 12: ? (Si/No)
	defb 0c0h,0dfh,0d7h,0ach,096h,0d0h,0b1h,090h,0d6h,0f5h	; 0c08
; sistema 13: / ¿Lo intentas otra vez? (Si/No)
	defb 0f2h,0edh,0b3h,090h,0dfh,096h,091h,08bh,09ah,091h,08bh,09eh,08ch,0dfh,090h,08bh	; 0c12
	defb 08dh,09eh,0dfh,089h,09ah,085h,0c0h,0dfh,0d7h,0ach,096h,0d0h,0b1h,090h,0d6h,0f5h	; 0c22
; sistema 14: Adios...
	defb 0beh,09bh,096h,090h,08ch,0d1h,0d1h,0d1h,0f5h	; 0c32
; sistema 15: Vale. / 
	defb 0a9h,09eh,093h,09ah,0d1h,0f2h,0f5h	; 0c3b
; sistema 16: 
	defb 0f5h	; 0c42
; sistema 17: Turno: 
	defb 0abh,08ah,08dh,091h,090h,0c5h,0dfh,0f5h	; 0c43
; sistema 18: ¿Estás seguro
	defb 0edh,0bah,08ch,08bh,0eah,08ch,0dfh,08ch,09ah,098h,08ah,08dh,090h,0f5h	; 0c4b
; sistema 19: 
	defb 0f5h	; 0c59
; sistema 20: ¡Hombre! Sólo con tus manos, ni hablar. / 
	defb 0eeh,0b7h,090h,092h,09dh,08dh,09ah,0deh,0dfh,0ach,0e7h,093h,090h,0dfh,09ch,090h	; 0c5a
	defb 091h,0dfh,08bh,08ah,08ch,0dfh,092h,09eh,091h,090h,08ch,0d3h,0dfh,091h,096h,0dfh	; 0c6a
	defb 097h,09eh,09dh,093h,09eh,08dh,0d1h,0f2h,0f5h	; 0c7a
; sistema 21: 
	defb 0f5h	; 0c83
; sistema 22: 
	defb 0f5h	; 0c84
; sistema 23: No lo llevas puesto. / 
	defb 0b1h,090h,0dfh,093h,090h,0dfh,093h,093h,09ah,089h,09eh,08ch,0dfh,08fh,08ah,09ah	; 0c85
	defb 08ch,08bh,090h,0d1h,0f2h,0f5h	; 0c95
; sistema 24: No puedes. Llevas _. / 
	defb 0b1h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0d1h,0dfh,0b3h,093h,09ah,089h,09eh	; 0c9b
	defb 08ch,0dfh,0a0h,0d1h,0f2h,0f5h	; 0cab
; sistema 25: Ya tienes _. / 
	defb 0a6h,09eh,0dfh,08bh,096h,09ah,091h,09ah,08ch,0dfh,0a0h,0d1h,0f2h,0f5h	; 0cb1
; sistema 26: ¡No está a tu alcance! / 
	defb 0eeh,0b1h,090h,0dfh,09ah,08ch,08bh,0eah,0dfh,09eh,0dfh,08bh,08ah,0dfh,09eh,093h	; 0cbf
	defb 09ch,09eh,091h,09ch,09ah,0deh,0f2h,0f5h	; 0ccf
; sistema 27: Llevas tantos cacharros que _ se te escapa de las manos. / 
	defb 0b3h,093h,09ah,089h,09eh,08ch,0dfh,08bh,09eh,091h,08bh,090h,08ch,0dfh,09ch,09eh	; 0cd7
	defb 09ch,097h,09eh,08dh,08dh,090h,08ch,0dfh,08eh,08ah,09ah,0dfh,0a0h,0dfh,08ch,09ah	; 0ce7
	defb 0dfh,08bh,09ah,0dfh,09ah,08ch,09ch,09eh,08fh,09eh,0dfh,09bh,09ah,0dfh,093h,09eh	; 0cf7
	defb 08ch,0dfh,092h,09eh,091h,090h,08ch,0d1h,0f2h,0f5h	; 0d07
; sistema 28: Pero... ¡si no lo tienes! / 
	defb 0afh,09ah,08dh,090h,0d1h,0d1h,0d1h,0dfh,0eeh,08ch,096h,0dfh,091h,090h,0dfh,093h	; 0d11
	defb 090h,0dfh,08bh,096h,09ah,091h,09ah,08ch,0deh,0f2h,0f5h	; 0d21
; sistema 29: Ya llevas _. / 
	defb 0a6h,09eh,0dfh,093h,093h,09ah,089h,09eh,08ch,0dfh,0a0h,0d1h,0f2h,0f5h	; 0d2c
; sistema 30: S
	defb 0ach,0f5h	; 0d3a
; sistema 31: N
	defb 0b1h,0f5h	; 0d3c
; sistema 32: más...
	defb 092h,0eah,08ch,0d1h,0d1h,0d1h,0f5h	; 0d3e
; sistema 33: / > 
	defb 0f2h,0c1h,0dfh,0f5h	; 0d45
; sistema 34: 
	defb 0f5h	; 0d49
; sistema 35: El tiempo pasa... / 
	defb 0bah,093h,0dfh,08bh,096h,09ah,092h,08fh,090h,0dfh,08fh,09eh,08ch,09eh,0d1h,0d1h	; 0d4a
	defb 0d1h,0f2h,0f5h	; 0d5a
; sistema 36: Coges _. / 
	defb 0bch,090h,098h,09ah,08ch,0dfh,0a0h,0d1h,0f2h,0f5h	; 0d5d
; sistema 37: Te pones _. / 
	defb 0abh,09ah,0dfh,08fh,090h,091h,09ah,08ch,0dfh,0a0h,0d1h,0f2h,0f5h	; 0d67
; sistema 38: Te quitas _. / 
	defb 0abh,09ah,0dfh,08eh,08ah,096h,08bh,09eh,08ch,0dfh,0a0h,0d1h,0f2h,0f5h	; 0d74
; sistema 39: Dejas _. / 
	defb 0bbh,09ah,095h,09eh,08ch,0dfh,0a0h,0d1h,0f2h,0f5h	; 0d82
; sistema 40: No puedes ponerte _. / 
	defb 0b1h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,08fh,090h,091h,09ah,08dh,08bh	; 0d8c
	defb 09ah,0dfh,0a0h,0d1h,0f2h,0f5h	; 0d9c
; sistema 41: No puedes quitarte _. / 
	defb 0b1h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,08eh,08ah,096h,08bh,09eh,08dh	; 0da2
	defb 08bh,09ah,0dfh,0a0h,0d1h,0f2h,0f5h	; 0db2
; sistema 42: No puedes quitarte _, porque tienes las manos llenas. / 
	defb 0b1h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,08eh,08ah,096h,08bh,09eh,08dh	; 0db9
	defb 08bh,09ah,0dfh,0a0h,0d3h,0dfh,08fh,090h,08dh,08eh,08ah,09ah,0dfh,08bh,096h,09ah	; 0dc9
	defb 091h,09ah,08ch,0dfh,093h,09eh,08ch,0dfh,092h,09eh,091h,090h,08ch,0dfh,093h,093h	; 0dd9
	defb 09ah,091h,09eh,08ch,0d1h,0f2h,0f5h	; 0de9
; sistema 43: @ pesa demasiado y se escapa de las manos. / 
	defb 0bfh,0dfh,08fh,09ah,08ch,09eh,0dfh,09bh,09ah,092h,09eh,08ch,096h,09eh,09bh,090h	; 0df0
	defb 0dfh,086h,0dfh,08ch,09ah,0dfh,09ah,08ch,09ch,09eh,08fh,09eh,0dfh,09bh,09ah,0dfh	; 0e00
	defb 093h,09eh,08ch,0dfh,092h,09eh,091h,090h,08ch,0d1h,0f2h,0f5h	; 0e10
; sistema 44: @ está en 
	defb 0bfh,0dfh,09ah,08ch,08bh,0eah,0dfh,09ah,091h,0dfh,0f5h	; 0e1c
; sistema 45: / @ no está en 
	defb 0f2h,0bfh,0dfh,091h,090h,0dfh,09ah,08ch,08bh,0eah,0dfh,09ah,091h,0dfh,0f5h	; 0e27
; sistema 46: , 
	defb 0d3h,0dfh,0f5h	; 0e36
; sistema 47: y 
	defb 0dfh,086h,0dfh,0f5h	; 0e39
; sistema 48: . 
	defb 0d1h,0dfh,0f5h	; 0e3d
; sistema 49: No tienes _. / 
	defb 0b1h,090h,0dfh,08bh,096h,09ah,091h,09ah,08ch,0dfh,0a0h,0d1h,0f2h,0f5h	; 0e40
; sistema 50: @ no lo llevas. / 
	defb 0bfh,0dfh,091h,090h,0dfh,093h,090h,0dfh,093h,093h,09ah,089h,09eh,08ch,0d1h,0f2h	; 0e4e
	defb 0f5h	; 0e5e
; sistema 51: . / 
	defb 0d1h,0f2h,0f5h	; 0e5f
; sistema 52: No hay nada de eso en 
	defb 0b1h,090h,0dfh,097h,09eh,086h,0dfh,091h,09eh,09bh,09eh,0dfh,09bh,09ah,0dfh,09ah	; 0e62
	defb 08ch,090h,0dfh,09ah,091h,0dfh,0f5h	; 0e72
; sistema 53: aire. / 
	defb 09eh,096h,08dh,09ah,0d1h,0f2h,0f5h	; 0e79
; sistema 54: C
	defb 0bch,0f5h	; 0e80
; sistema 55: D
	defb 0bbh,0f5h	; 0e82
; sistema 56: 
	defb 0f5h	; 0e84
; sistema 57: Error de entrada/salida. / 
	defb 0bah,08dh,08dh,090h,08dh,0dfh,09bh,09ah,0dfh,09ah,091h,08bh,08dh,09eh,09bh,09eh	; 0e85
	defb 0d0h,08ch,09eh,093h,096h,09bh,09eh,0d1h,0f2h,0f5h	; 0e95
; sistema 58: 
	defb 0f5h	; 0e9f
; sistema 59: Nombre erróneo. / 
	defb 0b1h,090h,092h,09dh,08dh,09ah,0dfh,09ah,08dh,08dh,0e7h,091h,09ah,090h,0d1h,0f2h	; 0ea0
	defb 0f5h	; 0eb0
; sistema 60: Nombre del fichero:
	defb 0b1h,090h,092h,09dh,08dh,09ah,0dfh,09bh,09ah,093h,0dfh,099h,096h,09ch,097h,09ah	; 0eb1
	defb 08dh,090h,0c5h,0f5h	; 0ec1
; sistema 61: Prepara la cinta... / 
	defb 0afh,08dh,09ah,08fh,09eh,08dh,09eh,0dfh,093h,09eh,0dfh,09ch,096h,091h,08bh,09eh	; 0ec5
	defb 0d1h,0d1h,0d1h,0f2h,0f5h	; 0ed5
; sistema 62: ¿Cinta o Disco? (C/D)
	defb 0edh,0bch,096h,091h,08bh,09eh,0dfh,090h,0dfh,0bbh,096h,08ch,09ch,090h,0c0h,0dfh	; 0eda
	defb 0d7h,0bch,0d0h,0bbh,0d6h,0f5h	; 0eea
; sistema 63: 
	defb 0f5h	; 0ef0
; sistema 64: 
	defb 0f5h	; 0ef1
; sistema 65: .
	defb 0d1h,0f5h	; 0ef2
; sistema 66: Dirígete a alguien para hablar. / 
	defb 0bbh,096h,08dh,0e8h,098h,09ah,08bh,09ah,0dfh,09eh,0dfh,09eh,093h,098h,08ah,096h	; 0ef4
	defb 09ah,091h,0dfh,08fh,09eh,08dh,09eh,0dfh,097h,09eh,09dh,093h,09eh,08dh,0d1h,0f2h	; 0f04
	defb 0f5h	; 0f14
; sistema 67: s
	defb 08ch,0f5h	; 0f15
; sistema 68: ".
	defb 0ddh,0d1h,0f5h	; 0f17
; sistema 69: ". / 
	defb 0ddh,0d1h,0f2h,0f5h	; 0f1a
; sistema 70: Pero... si no está. / 
	defb 0afh,09ah,08dh,090h,0d1h,0d1h,0d1h,0dfh,08ch,096h,0dfh,091h,090h,0dfh,09ah,08ch	; 0f1e
	defb 08bh,0eah,0d1h,0f2h,0f5h	; 0f2e
; sistema 71: Bebes 
	defb 0bdh,09ah,09dh,09ah,08ch,0dfh,0f5h	; 0f33
; sistema 72: Pero si no tengo eso
	defb 0afh,09ah,08dh,090h,0dfh,08ch,096h,0dfh,091h,090h,0dfh,08bh,09ah,091h,098h,090h	; 0f3a
	defb 0dfh,09ah,08ch,090h,0f5h	; 0f4a
; sistema 73: Ya está cerrad
	defb 0a6h,09eh,0dfh,09ah,08ch,08bh,0eah,0dfh,09ch,09ah,08dh,08dh,09eh,09bh,0f5h	; 0f4f
; sistema 74: te mira con extrañeza. / 
	defb 0dfh,08bh,09ah,0dfh,092h,096h,08dh,09eh,0dfh,09ch,090h,091h,0dfh,09ah,087h,08bh	; 0f5e
	defb 08dh,09eh,0e5h,09ah,085h,09eh,0d1h,0f2h,0f5h	; 0f6e
; sistema 75: Está vací
	defb 0bah,08ch,08bh,0eah,0dfh,089h,09eh,09ch,0e8h,0f5h	; 0f77
; sistema 76: Ya has cogido unas cuantas. / 
	defb 0a6h,09eh,0dfh,097h,09eh,08ch,0dfh,09ch,090h,098h,096h,09bh,090h,0dfh,08ah,091h	; 0f81
	defb 09eh,08ch,0dfh,09ch,08ah,09eh,091h,08bh,09eh,08ch,0d1h,0f2h,0f5h	; 0f91
; sistema 77: Ya has hecho una. / 
	defb 0a6h,09eh,0dfh,097h,09eh,08ch,0dfh,097h,09ah,09ch,097h,090h,0dfh,08ah,091h,09eh	; 0f9e
	defb 0d1h,0f2h,0f5h	; 0fae
; sistema 78: Está vací
	defb 0bah,08ch,08bh,0eah,0dfh,089h,09eh,09ch,0e8h,0f5h	; 0fb1
; sistema 79: Dentro hay 
	defb 0bbh,09ah,091h,08bh,08dh,090h,0dfh,097h,09eh,086h,0dfh,0f5h	; 0fbb
; sistema 80: 
	defb 0f5h	; 0fc7
; sistema 81: @ no tiene nada especialmente interesante
	defb 0bfh,0dfh,091h,090h,0dfh,08bh,096h,09ah,091h,09ah,0dfh,091h,09eh,09bh,09eh,0dfh	; 0fc8
	defb 09ah,08ch,08fh,09ah,09ch,096h,09eh,093h,092h,09ah,091h,08bh,09ah,0dfh,096h,091h	; 0fd8
	defb 08bh,09ah,08dh,09ah,08ch,09eh,091h,08bh,09ah,0f5h	; 0fe8
; sistema 82: 
	defb 0f5h	; 0ff2
; sistema 83: Las fuerzas te abandonan. No puedes seguir nadando. Te ahogas. / 
	defb 0b3h,09eh,08ch,0dfh,099h,08ah,09ah,08dh,085h,09eh,08ch,0dfh,08bh,09ah,0dfh,09eh	; 0ff3
	defb 09dh,09eh,091h,09bh,090h,091h,09eh,091h,0d1h,0dfh,0b1h,090h,0dfh,08fh,08ah,09ah	; 1003
	defb 09bh,09ah,08ch,0dfh,08ch,09ah,098h,08ah,096h,08dh,0dfh,091h,09eh,09bh,09eh,091h	; 1013
	defb 09bh,090h,0d1h,0dfh,0abh,09ah,0dfh,09eh,097h,090h,098h,09eh,08ch,0d1h,0f2h,0f5h	; 1023
; sistema 84: 
	defb 0f5h	; 1033
; sistema 85: ¿Cuál? / 
	defb 0dfh,0edh,0bch,08ah,0eah,093h,0c0h,0f2h,0f5h	; 1034
; sistema 86: @ no cabe en
	defb 0bfh,0dfh,091h,090h,0dfh,09ch,09eh,09dh,09ah,0dfh,09ah,091h,0f5h	; 103d
; sistema 87: _.
	defb 0dfh,0a0h,0d1h,0f5h	; 104a
; sistema 88: _
	defb 0a0h,0f5h	; 104e
; sistema 89: 
	defb 0f5h	; 1050
; sistema 90: n
	defb 091h,0f5h	; 1051
; sistema 91: ¡Fuuusshhh! / 
	defb 0eeh,0b9h,08ah,08ah,08ah,08ch,08ch,097h,097h,097h,0deh,0f2h,0f5h	; 1053
; sistema 92: 
	defb 0f5h	; 1060
; sistema 93: Abres _. / 
	defb 0beh,09dh,08dh,09ah,08ch,0dfh,0a0h,0d1h,0f2h,0f5h	; 1061
; sistema 94: 
	defb 0f5h	; 106b
; sistema 95: Cierras _. / 
	defb 0bch,096h,09ah,08dh,08dh,09eh,08ch,0dfh,0a0h,0d1h,0f2h,0f5h	; 106c
; sistema 96: No le ves nada de particular. / 
	defb 0b1h,090h,0dfh,093h,09ah,0dfh,089h,09ah,08ch,0dfh,091h,09eh,09bh,09eh,0dfh,09bh	; 1078
	defb 09ah,0dfh,08fh,09eh,08dh,08bh,096h,09ch,08ah,093h,09eh,08dh,0d1h,0f2h,0f5h	; 1088
; sistema 97: 
	defb 0f5h	; 1097
; sistema 98: Está cerrad
	defb 0bah,08ch,08bh,0eah,0dfh,09ch,09ah,08dh,08dh,09eh,09bh,0f5h	; 1098
; sistema 99: 
	defb 0f5h	; 10a4
; sistema 100: _.
	defb 0a0h,0d1h,0f5h	; 10a5
; sistema 101: _. / 
	defb 0a0h,0d1h,0f2h,0f5h	; 10a8
; sistema 102: a.
	defb 09eh,0d1h,0f5h	; 10ac
; sistema 103: o.
	defb 090h,0d1h,0f5h	; 10af
; sistema 104: @ está cerrad
	defb 0bfh,0dfh,09ah,08ch,08bh,0eah,0dfh,09ch,09ah,08dh,08dh,09eh,09bh,0f5h	; 10b2
; sistema 105: No puedes. 
	defb 0b1h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0d1h,0dfh,0f5h	; 10c0
; sistema 106: El cajón está fijo. / 
	defb 0bah,093h,0dfh,09ch,09eh,095h,0e7h,091h,0dfh,09ah,08ch,08bh,0eah,0dfh,099h,096h	; 10cc
	defb 095h,090h,0d1h,0f2h,0f5h	; 10dc
; sistema 107: 
	defb 0f5h	; 10e1
; sistema 108: te mira con enfado. / 
	defb 0dfh,08bh,09ah,0dfh,092h,096h,08dh,09eh,0dfh,09ch,090h,091h,0dfh,09ah,091h,099h	; 10e2
	defb 09eh,09bh,090h,0d1h,0f2h,0f5h	; 10f2
; sistema 109: dice: "
	defb 0dfh,09bh,096h,09ch,09ah,0c5h,0dfh,0ddh,0f5h	; 10f8
; sistema 110: 
	defb 0f5h	; 1101
; sistema 111: @ no me interesa
	defb 0bfh,0dfh,091h,090h,0dfh,092h,09ah,0dfh,096h,091h,08bh,09ah,08dh,09ah,08ch,09eh	; 1102
	defb 0f5h	; 1112
; sistema 112: .{12}{11}
	defb 0d1h,0f3h,0f4h,0f5h	; 1113
; sistema 113: 
	defb 0f5h	; 1117
; sistema 114: te dice: "
	defb 0dfh,08bh,09ah,0dfh,09bh,096h,09ch,09ah,0c5h,0dfh,0ddh,0f5h	; 1118
; sistema 115: 
	defb 0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh	; 1124
	defb 0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0f5h	; 1134
; sistema 116: ¡Ni hablar! / 
	defb 0eeh,0b1h,096h,0dfh,097h,09eh,09dh,093h,09eh,08dh,0deh,0f2h,0f5h	; 113d
; sistema 117: Gracias
	defb 0b8h,08dh,09eh,09ch,096h,09eh,08ch,0f5h	; 114a
; sistema 118: 
	defb 0f5h	; 1152
; sistema 119: Ya está abiert
	defb 0a6h,09eh,0dfh,09ah,08ch,08bh,0eah,0dfh,09eh,09dh,096h,09ah,08dh,08bh,0f5h	; 1153
; sistema 120: La mujer
	defb 0b3h,09eh,0dfh,092h,08ah,095h,09ah,08dh,0f5h	; 1162
; sistema 121: 
	defb 0f5h	; 116b
; sistema 122: Sobre la mesa ves 
	defb 0ach,090h,09dh,08dh,09ah,0dfh,093h,09eh,0dfh,092h,09ah,08ch,09eh,0dfh,089h,09ah	; 116c
	defb 08ch,0dfh,0f5h	; 117c
; sistema 123: 
	defb 0f5h	; 117f
; sistema 124: 
	defb 0f5h	; 1180
; sistema 125: Está abiert
	defb 0bah,08ch,08bh,0eah,0dfh,09eh,09dh,096h,09ah,08dh,08bh,0f5h	; 1181
; sistema 126: ¿Cómo? / 
	defb 0dfh,0edh,0bch,0e7h,092h,090h,0c0h,0f2h,0f5h	; 118d
; sistema 127: No te entiende. / 
	defb 0b1h,090h,0dfh,08bh,09ah,0dfh,09ah,091h,08bh,096h,09ah,091h,09bh,09ah,0d1h,0f2h	; 1196
	defb 0f5h	; 11a6
; sistema 128: Está vacío.
	defb 0bah,08ch,08bh,0eah,0dfh,089h,09eh,09ch,0e8h,090h,0d1h,0f5h	; 11a7
; sistema 129: ¿Dónde? / 
	defb 0dfh,0edh,0bbh,0e7h,091h,09bh,09ah,0c0h,0f2h,0f5h	; 11b3
; sistema 130: Te zampas _. / 
	defb 0abh,09ah,0dfh,085h,09eh,092h,08fh,09eh,08ch,0dfh,0a0h,0d1h,0f2h,0f5h	; 11bd
; sistema 131: ¡Iaahg! Vaya porquería de sabor. / 
	defb 0eeh,0b6h,09eh,09eh,097h,098h,0deh,0dfh,0a9h,09eh,086h,09eh,0dfh,08fh,090h,08dh	; 11cb
	defb 08eh,08ah,09ah,08dh,0e8h,09eh,0dfh,09bh,09ah,0dfh,08ch,09eh,09dh,090h,08dh,0d1h	; 11db
	defb 0f2h,0f5h	; 11eb
; sistema 132: No puedes. Llevas muchos trastos. / 
	defb 0b1h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0d1h,0dfh,0b3h,093h,09ah,089h,09eh	; 11ed
	defb 08ch,0dfh,092h,08ah,09ch,097h,090h,08ch,0dfh,08bh,08dh,09eh,08ch,08bh,090h,08ch	; 11fd
	defb 0d1h,0f2h,0f5h	; 120d
; sistema 133: Ya estás subido, tontón. / 
	defb 0a6h,09eh,0dfh,09ah,08ch,08bh,0eah,08ch,0dfh,08ch,08ah,09dh,096h,09bh,090h,0d3h	; 1210
	defb 0dfh,08bh,090h,091h,08bh,0e7h,091h,0d1h,0f2h,0f5h	; 1220
; sistema 134: _.
	defb 0a0h,0d1h,0f5h	; 122a
; sistema 135: De nada
	defb 0bbh,09ah,0dfh,091h,09eh,09bh,09eh,0f5h	; 122d
; sistema 136: 
	defb 0f5h	; 1235
; sistema 137: No hay ninguna salida
	defb 0b1h,090h,0dfh,097h,09eh,086h,0dfh,091h,096h,091h,098h,08ah,091h,09eh,0dfh,08ch	; 1236
	defb 09eh,093h,096h,09bh,09eh,0f5h	; 1246
; sistema 138: Las salidas posibles son 
	defb 0b3h,09eh,08ch,0dfh,08ch,09eh,093h,096h,09bh,09eh,08ch,0dfh,08fh,090h,08ch,096h	; 124c
	defb 09dh,093h,09ah,08ch,0dfh,08ch,090h,091h,0dfh,0f5h	; 125c
; sistema 139: . / 
	defb 0d1h,0f2h,0f5h	; 1266
; sistema 140: , 
	defb 0d3h,0dfh,0f5h	; 1269
; sistema 141: y 
	defb 0dfh,086h,0dfh,0f5h	; 126c
; sistema 142: La única salida es 
	defb 0b3h,09eh,0dfh,0e6h,091h,096h,09ch,09eh,0dfh,08ch,09eh,093h,096h,09bh,09eh,0dfh	; 1270
	defb 09ah,08ch,0dfh,0f5h	; 1280
; sistema 143: Norte
	defb 0b1h,090h,08dh,08bh,09ah,0f5h	; 1284
; sistema 144: Sur
	defb 0ach,08ah,08dh,0f5h	; 128a
; sistema 145: Este
	defb 0bah,08ch,08bh,09ah,0f5h	; 128e
; sistema 146: Oeste
	defb 0b0h,09ah,08ch,08bh,09ah,0f5h	; 1293
; sistema 147: Noreste
	defb 0b1h,090h,08dh,09ah,08ch,08bh,09ah,0f5h	; 1299
; sistema 148: Noroeste
	defb 0b1h,090h,08dh,090h,09ah,08ch,08bh,09ah,0f5h	; 12a1
; sistema 149: Sureste
	defb 0ach,08ah,08dh,09ah,08ch,08bh,09ah,0f5h	; 12aa
; sistema 150: Suroeste
	defb 0ach,08ah,08dh,090h,09ah,08ch,08bh,09ah,0f5h	; 12b2
; sistema 151: subir
	defb 08ch,08ah,09dh,096h,08dh,0f5h	; 12bb
; sistema 152: bajar
	defb 09dh,09eh,095h,09eh,08dh,0f5h	; 12c1
; sistema 153: entrar
	defb 09ah,091h,08bh,08dh,09eh,08dh,0f5h	; 12c7
; sistema 154: salir
	defb 08ch,09eh,093h,096h,08dh,0f5h	; 12ce
; sistema 155: saltar
	defb 08ch,09eh,093h,08bh,09eh,08dh,0f5h	; 12d4
; sistema 156: Aquí está 
	defb 0beh,08eh,08ah,0e8h,0dfh,09ah,08ch,08bh,0eah,0dfh,0f5h	; 12db
; sistema 157: Aquí están 
	defb 0beh,08eh,08ah,0e8h,0dfh,09ah,08ch,08bh,0eah,091h,0dfh,0f5h	; 12e6
; sistema 158: . 
	defb 0d1h,0dfh,0f5h	; 12f2
; sistema 159: , 
	defb 0d3h,0dfh,0f5h	; 12f5
; sistema 160: y 
	defb 0dfh,086h,0dfh,0f5h	; 12f8
; sistema 161: Hablas con 
	defb 0b7h,09eh,09dh,093h,09eh,08ch,0dfh,09ch,090h,091h,0dfh,0f5h	; 12fc
; sistema 162: Madera de balsa amarrada por lianas
	defb 0b2h,09eh,09bh,09ah,08dh,09eh,0dfh,09bh,09ah,0dfh,09dh,09eh,093h,08ch,09eh,0dfh	; 1308
	defb 09eh,092h,09eh,08dh,08dh,09eh,09bh,09eh,0dfh,08fh,090h,08dh,0dfh,093h,096h,09eh	; 1318
	defb 091h,09eh,08ch,0f5h	; 1328
; sistema 163: Un tronco excavado
	defb 0aah,091h,0dfh,08bh,08dh,090h,091h,09ch,090h,0dfh,09ah,087h,09ch,09eh,089h,09eh	; 132c
	defb 09bh,090h,0f5h	; 133c
; sistema 164: Un manojo de cañas encendidas
	defb 0aah,091h,0dfh,092h,09eh,091h,090h,095h,090h,0dfh,09bh,09ah,0dfh,09ch,09eh,0e5h	; 133f
	defb 09eh,08ch,0dfh,09ah,091h,09ch,09ah,091h,09bh,096h,09bh,09eh,08ch,0f5h	; 134f
; sistema 165: Un manojo de cañas
	defb 0aah,091h,0dfh,092h,09eh,091h,090h,095h,090h,0dfh,09bh,09ah,0dfh,09ch,09eh,0e5h	; 135d
	defb 09eh,08ch,0f5h	; 136d
; sistema 166: 
	defb 0f5h	; 1370
; sistema 167: Figura de barro de Itzán Ná, dios creador
	defb 0b9h,096h,098h,08ah,08dh,09eh,0dfh,09bh,09ah,0dfh,09dh,09eh,08dh,08dh,090h,0dfh	; 1371
	defb 09bh,09ah,0dfh,0b6h,08bh,085h,0eah,091h,0dfh,0b1h,0eah,0d3h,0dfh,09bh,096h,090h	; 1381
	defb 08ch,0dfh,09ch,08dh,09ah,09eh,09bh,090h,08dh,0f5h	; 1391
; sistema 168: Figura de basalto del dios Chac-Mool con su gorro y orejeras
	defb 0b9h,096h,098h,08ah,08dh,09eh,0dfh,09bh,09ah,0dfh,09dh,09eh,08ch,09eh,093h,08bh	; 139b
	defb 090h,0dfh,09bh,09ah,093h,0dfh,09bh,096h,090h,08ch,0dfh,0bch,097h,09eh,09ch,0d2h	; 13ab
	defb 0b2h,090h,090h,093h,0dfh,09ch,090h,091h,0dfh,08ch,08ah,0dfh,098h,090h,08dh,08dh	; 13bb
	defb 090h,0dfh,086h,0dfh,090h,08dh,09ah,095h,09ah,08dh,09eh,08ch,0f5h	; 13cb
; sistema 169: De vidrio
	defb 0bbh,09ah,0dfh,089h,096h,09bh,08dh,096h,090h,0f5h	; 13d8
; sistema 170: De madera
	defb 0bbh,09ah,0dfh,092h,09eh,09bh,09ah,08dh,09eh,0f5h	; 13e2
; sistema 171: Ves un pedazo de techo
	defb 0a9h,09ah,08ch,0dfh,08ah,091h,0dfh,08fh,09ah,09bh,09eh,085h,090h,0dfh,09bh,09ah	; 13ec
	defb 0dfh,08bh,09ah,09ch,097h,090h,0f5h	; 13fc
; sistema 172: Un cuenco de obsidiana
	defb 0aah,091h,0dfh,09ch,08ah,09ah,091h,09ch,090h,0dfh,09bh,09ah,0dfh,090h,09dh,08ch	; 1403
	defb 096h,09bh,096h,09eh,091h,09eh,0f5h	; 1413
; sistema 173: Cuchillo ceremonial Maya
	defb 0bch,08ah,09ch,097h,096h,093h,093h,090h,0dfh,09ch,09ah,08dh,09ah,092h,090h,091h	; 141a
	defb 096h,09eh,093h,0dfh,0b2h,09eh,086h,09eh,0f5h	; 142a
; sistema 174: Corto y fuerte palo
	defb 0bch,090h,08dh,08bh,090h,0dfh,086h,0dfh,099h,08ah,09ah,08dh,08bh,09ah,0dfh,08fh	; 1433
	defb 09eh,093h,090h,0f5h	; 1443
; sistema 175: Helicoidal y nacarada
	defb 0b7h,09ah,093h,096h,09ch,090h,096h,09bh,09eh,093h,0dfh,086h,0dfh,091h,09eh,09ch	; 1447
	defb 09eh,08dh,09eh,09bh,09eh,0f5h	; 1457
; sistema 176: Fuerte hoja de pala
	defb 0b9h,08ah,09ah,08dh,08bh,09ah,0dfh,097h,090h,095h,09eh,0dfh,09bh,09ah,0dfh,08fh	; 145d
	defb 09eh,093h,09eh,0f5h	; 146d
; sistema 177: Corto cáñamo trenzado
	defb 0bch,090h,08dh,08bh,090h,0dfh,09ch,0eah,0e5h,09eh,092h,090h,0dfh,08bh,08dh,09ah	; 1471
	defb 091h,085h,09eh,09bh,090h,0f5h	; 1481
; sistema 178: Grueso y translúcido
	defb 0b8h,08dh,08ah,09ah,08ch,090h,0dfh,086h,0dfh,08bh,08dh,09eh,091h,08ch,093h,0e6h	; 1487
	defb 09ch,096h,09bh,090h,0f5h	; 1497
; sistema 179: 
	defb 0f5h	; 149c
; sistema 180: Es una ovejita
	defb 0bah,08ch,0dfh,08ah,091h,09eh,0dfh,090h,089h,09ah,095h,096h,08bh,09eh,0f5h	; 149d
; sistema 181: Resistente cuerda con un plomo en un extremo
	defb 0adh,09ah,08ch,096h,08ch,08bh,09ah,091h,08bh,09ah,0dfh,09ch,08ah,09ah,08dh,09bh	; 14ac
	defb 09eh,0dfh,09ch,090h,091h,0dfh,08ah,091h,0dfh,08fh,093h,090h,092h,090h,0dfh,09ah	; 14bc
	defb 091h,0dfh,08ah,091h,0dfh,09ah,087h,08bh,08dh,09ah,092h,090h,0f5h	; 14cc
; sistema 182: Figura de oro de Itzán Ná, dios creador
	defb 0b9h,096h,098h,08ah,08dh,09eh,0dfh,09bh,09ah,0dfh,090h,08dh,090h,0dfh,09bh,09ah	; 14d9
	defb 0dfh,0b6h,08bh,085h,0eah,091h,0dfh,0b1h,0eah,0d3h,0dfh,09bh,096h,090h,08ch,0dfh	; 14e9
	defb 09ch,08dh,09ah,09eh,09bh,090h,08dh,0f5h	; 14f9
; sistema 183: Bastante secas
	defb 0bdh,09eh,08ch,08bh,09eh,091h,08bh,09ah,0dfh,08ch,09ah,09ch,09eh,08ch,0f5h	; 1501
; sistema 184: Un montón de raices ardiendo
	defb 0aah,091h,0dfh,092h,090h,091h,08bh,0e7h,091h,0dfh,09bh,09ah,0dfh,08dh,09eh,096h	; 1510
	defb 09ch,09ah,08ch,0dfh,09eh,08dh,09bh,096h,09ah,091h,09bh,090h,0f5h	; 1520
; sistema 185: Mango de madera y hoja de metal
	defb 0b2h,09eh,091h,098h,090h,0dfh,09bh,09ah,0dfh,092h,09eh,09bh,09ah,08dh,09eh,0dfh	; 152d
	defb 086h,0dfh,097h,090h,095h,09eh,0dfh,09bh,09ah,0dfh,092h,09ah,08bh,09eh,093h,0f5h	; 153d
; sistema 186: De madera
	defb 0bbh,09ah,0dfh,092h,09eh,09bh,09ah,08dh,09eh,0f5h	; 154d
; sistema 187: Estás rodeado de agua
	defb 0bah,08ch,08bh,0eah,08ch,0dfh,08dh,090h,09bh,09ah,09eh,09bh,090h,0dfh,09bh,09ah	; 1557
	defb 0dfh,09eh,098h,08ah,09eh,0f5h	; 1567

; ===== LOS MENSAJES DEL SISTEMA: donde esta cada texto =====
DATA_mensajes_del_sistema:
; donde empieza cada uno
	defw 00b55h,00b7ch,00b90h,00b91h,00b98h,00b9bh,00ba2h,00bc1h	; 156d
	defw 00bcch,00be0h,00be8h,00bf9h,00c08h,00c12h,00c32h,00c3bh	; 157d
	defw 00c42h,00c43h,00c4bh,00c59h,00c5ah,00c83h,00c84h,00c85h	; 158d
	defw 00c9bh,00cb1h,00cbfh,00cd7h,00d11h,00d2ch,00d3ah,00d3ch	; 159d
	defw 00d3eh,00d45h,00d49h,00d4ah,00d5dh,00d67h,00d74h,00d82h	; 15ad
	defw 00d8ch,00da2h,00db9h,00df0h,00e1ch,00e27h,00e36h,00e39h	; 15bd
	defw 00e3dh,00e40h,00e4eh,00e5fh,00e62h,00e79h,00e80h,00e82h	; 15cd
	defw 00e84h,00e85h,00e9fh,00ea0h,00eb1h,00ec5h,00edah,00ef0h	; 15dd
	defw 00ef1h,00ef2h,00ef4h,00f15h,00f17h,00f1ah,00f1eh,00f33h	; 15ed
	defw 00f3ah,00f4fh,00f5eh,00f77h,00f81h,00f9eh,00fb1h,00fbbh	; 15fd
	defw 00fc7h,00fc8h,00ff2h,00ff3h,01033h,01034h,0103dh,0104ah	; 160d
	defw 0104eh,01050h,01051h,01053h,01060h,01061h,0106bh,0106ch	; 161d
	defw 01078h,01097h,01098h,010a4h,010a5h,010a8h,010ach,010afh	; 162d
	defw 010b2h,010c0h,010cch,010e1h,010e2h,010f8h,01101h,01102h	; 163d
	defw 01113h,01117h,01118h,01124h,0113dh,0114ah,01152h,01153h	; 164d
	defw 01162h,0116bh,0116ch,0117fh,01180h,01181h,0118dh,01196h	; 165d
	defw 011a7h,011b3h,011bdh,011cbh,011edh,01210h,0122ah,0122dh	; 166d
	defw 01235h,01236h,0124ch,01266h,01269h,0126ch,01270h,01284h	; 167d
	defw 0128ah,0128eh,01293h,01299h,012a1h,012aah,012b2h,012bbh	; 168d
	defw 012c1h,012c7h,012ceh,012d4h,012dbh,012e6h,012f2h,012f5h	; 169d
	defw 012f8h,012fch,01308h,0132ch,0133fh,0135dh,01370h,01371h	; 16ad
	defw 0139bh,013d8h,013e2h,013ech,01403h,0141ah,01433h,01447h	; 16bd
	defw 0145dh,01471h,01487h,0149ch,0149dh,014ach,014d9h,01501h	; 16cd
	defw 01510h,0152dh,0154dh,01557h	; 16dd

; ===== LOS MENSAJES: los textos, con los bits al reves =====
DATA_mensajes_0:
; mensaje 0: Viajas desde Tulum por un canal subterraneo.{12}{11}Al rato ves la luz de la salida que se acerca. Te deslizas por la pequeña caida al final
; del tunel.{12}{11}Clave de acceso:
	defb 0a9h,096h,09eh,095h,09eh,08ch,0dfh,09bh,09ah,08ch,09bh,09ah,0dfh,0abh,08ah,093h	; 16e5
	defb 08ah,092h,0dfh,08fh,090h,08dh,0dfh,08ah,091h,0dfh,09ch,09eh,091h,09eh,093h,0dfh	; 16f5
	defb 08ch,08ah,09dh,08bh,09ah,08dh,08dh,09eh,091h,09ah,090h,0d1h,0f3h,0f4h,0beh,093h	; 1705
	defb 0dfh,08dh,09eh,08bh,090h,0dfh,089h,09ah,08ch,0dfh,093h,09eh,0dfh,093h,08ah,085h	; 1715
	defb 0dfh,09bh,09ah,0dfh,093h,09eh,0dfh,08ch,09eh,093h,096h,09bh,09eh,0dfh,08eh,08ah	; 1725
	defb 09ah,0dfh,08ch,09ah,0dfh,09eh,09ch,09ah,08dh,09ch,09eh,0d1h,0dfh,0abh,09ah,0dfh	; 1735
	defb 09bh,09ah,08ch,093h,096h,085h,09eh,08ch,0dfh,08fh,090h,08dh,0dfh,093h,09eh,0dfh	; 1745
	defb 08fh,09ah,08eh,08ah,09ah,0e5h,09eh,0dfh,09ch,09eh,096h,09bh,09eh,0dfh,09eh,093h	; 1755
	defb 0dfh,099h,096h,091h,09eh,093h,0dfh,09bh,09ah,093h,0dfh,08bh,08ah,091h,09ah,093h	; 1765
	defb 0d1h,0f3h,0f4h,0bch,093h,09eh,089h,09ah,0dfh,09bh,09ah,0dfh,09eh,09ch,09ch,09ah	; 1775
	defb 08ch,090h,0c5h,0f5h	; 1785
; mensaje 1: / Templos Sagrados II-(c) Aventuras AD 1990.
	defb 0f2h,0abh,09ah,092h,08fh,093h,090h,08ch,0dfh,0ach,09eh,098h,08dh,09eh,09bh,090h	; 1789
	defb 08ch,0dfh,0b6h,0b6h,0d2h,0d7h,09ch,0d6h,0dfh,0beh,089h,09ah,091h,08bh,08ah,08dh	; 1799
	defb 09eh,08ch,0dfh,0beh,0bbh,0dfh,0ceh,0c6h,0c6h,0cfh,0d1h,0f5h	; 17a9
; mensaje 2: Te meces suavemente sobre tu embarcación.
	defb 0abh,09ah,0dfh,092h,09ah,09ch,09ah,08ch,0dfh,08ch,08ah,09eh,089h,09ah,092h,09ah	; 17b5
	defb 091h,08bh,09ah,0dfh,08ch,090h,09dh,08dh,09ah,0dfh,08bh,08ah,0dfh,09ah,092h,09dh	; 17c5
	defb 09eh,08dh,09ch,09eh,09ch,096h,0e7h,091h,0d1h,0f5h	; 17d5
; mensaje 3: Estás nadando.
	defb 0bah,08ch,08bh,0eah,08ch,0dfh,091h,09eh,09bh,09eh,091h,09bh,090h,0d1h,0f5h	; 17df
; mensaje 4: La balsa se deshace y quedas flotando.
	defb 0b3h,09eh,0dfh,09dh,09eh,093h,08ch,09eh,0dfh,08ch,09ah,0dfh,09bh,09ah,08ch,097h	; 17ee
	defb 09eh,09ch,09ah,0dfh,086h,0dfh,08eh,08ah,09ah,09bh,09eh,08ch,0dfh,099h,093h,090h	; 17fe
	defb 08bh,09eh,091h,09bh,090h,0d1h,0f5h	; 180e
; mensaje 5: Los nudos se aflojan y la balsa comienza a perder rigidez.
	defb 0b3h,090h,08ch,0dfh,091h,08ah,09bh,090h,08ch,0dfh,08ch,09ah,0dfh,09eh,099h,093h	; 1815
	defb 090h,095h,09eh,091h,0dfh,086h,0dfh,093h,09eh,0dfh,09dh,09eh,093h,08ch,09eh,0dfh	; 1825
	defb 09ch,090h,092h,096h,09ah,091h,085h,09eh,0dfh,09eh,0dfh,08fh,09ah,08dh,09bh,09ah	; 1835
	defb 08dh,0dfh,08dh,096h,098h,096h,09bh,09ah,085h,0d1h,0f5h	; 1845
; mensaje 6: Las lianas se sueltan. ¡La balsa se está deshaciendo!
	defb 0b3h,09eh,08ch,0dfh,093h,096h,09eh,091h,09eh,08ch,0dfh,08ch,09ah,0dfh,08ch,08ah	; 1850
	defb 09ah,093h,08bh,09eh,091h,0d1h,0dfh,0eeh,0b3h,09eh,0dfh,09dh,09eh,093h,08ch,09eh	; 1860
	defb 0dfh,08ch,09ah,0dfh,09ah,08ch,08bh,0eah,0dfh,09bh,09ah,08ch,097h,09eh,09ch,096h	; 1870
	defb 09ah,091h,09bh,090h,0deh,0f5h	; 1880
; mensaje 7: Saltas y el impulso hace que _ empiece a alejarse.
	defb 0ach,09eh,093h,08bh,09eh,08ch,0dfh,086h,0dfh,09ah,093h,0dfh,096h,092h,08fh,08ah	; 1886
	defb 093h,08ch,090h,0dfh,097h,09eh,09ch,09ah,0dfh,08eh,08ah,09ah,0dfh,0a0h,0dfh,09ah	; 1896
	defb 092h,08fh,096h,09ah,09ch,09ah,0dfh,09eh,0dfh,09eh,093h,09ah,095h,09eh,08dh,08ch	; 18a6
	defb 09ah,0d1h,0f5h	; 18b6
; mensaje 8: La agarras antes de que se aleje mucho.
	defb 0b3h,09eh,0dfh,09eh,098h,09eh,08dh,08dh,09eh,08ch,0dfh,09eh,091h,08bh,09ah,08ch	; 18b9
	defb 0dfh,09bh,09ah,0dfh,08eh,08ah,09ah,0dfh,08ch,09ah,0dfh,09eh,093h,09ah,095h,09ah	; 18c9
	defb 0dfh,092h,08ah,09ch,097h,090h,0d1h,0f5h	; 18d9
; mensaje 9: Tienes asida _.
	defb 0abh,096h,09ah,091h,09ah,08ch,0dfh,09eh,08ch,096h,09bh,09eh,0dfh,0a0h,0d1h,0f5h	; 18e1
; mensaje 10: @ se aleja.
	defb 0bfh,0dfh,08ch,09ah,0dfh,09eh,093h,09ah,095h,09eh,0d1h,0f5h	; 18f1
; mensaje 11: Subes de nuevo a _.
	defb 0ach,08ah,09dh,09ah,08ch,0dfh,09bh,09ah,0dfh,091h,08ah,09ah,089h,090h,0dfh,09eh	; 18fd
	defb 0dfh,0a0h,0d1h,0f5h	; 190d
; mensaje 12: Con las manos es inútil.
	defb 0bch,090h,091h,0dfh,093h,09eh,08ch,0dfh,092h,09eh,091h,090h,08ch,0dfh,09ah,08ch	; 1911
	defb 0dfh,096h,091h,0e6h,08bh,096h,093h,0d1h,0f5h	; 1921
; mensaje 13: Empujas _
	defb 0bah,092h,08fh,08ah,095h,09eh,08ch,0dfh,0a0h,0f5h	; 192a
; mensaje 14: encallándola en la costa.
	defb 0dfh,09ah,091h,09ch,09eh,093h,093h,0eah,091h,09bh,090h,093h,09eh,0dfh,09ah,091h	; 1934
	defb 0dfh,093h,09eh,0dfh,09ch,090h,08ch,08bh,09eh,0d1h,0f5h	; 1944
; mensaje 15: @ está encallada en la orilla.
	defb 0bfh,0dfh,09ah,08ch,08bh,0eah,0dfh,09ah,091h,09ch,09eh,093h,093h,09eh,09bh,09eh	; 194f
	defb 0dfh,09ah,091h,0dfh,093h,09eh,0dfh,090h,08dh,096h,093h,093h,09eh,0d1h,0f5h	; 195f
; mensaje 16: La embarcación flota cerca de ti.
	defb 0b3h,09eh,0dfh,09ah,092h,09dh,09eh,08dh,09ch,09eh,09ch,096h,0e7h,091h,0dfh,099h	; 196e
	defb 093h,090h,08bh,09eh,0dfh,09ch,09ah,08dh,09ch,09eh,0dfh,09bh,09ah,0dfh,08bh,096h	; 197e
	defb 0d1h,0f5h	; 198e
; mensaje 17: No puedes atarlos.
	defb 0b1h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,09eh,08bh,09eh,08dh,093h,090h	; 1990
	defb 08ch,0d1h,0f5h	; 19a0
; mensaje 18: Las abejas te siguen picando.
	defb 0b3h,09eh,08ch,0dfh,09eh,09dh,09ah,095h,09eh,08ch,0dfh,08bh,09ah,0dfh,08ch,096h	; 19a3
	defb 098h,08ah,09ah,091h,0dfh,08fh,096h,09ch,09eh,091h,09bh,090h,0d1h,0f5h	; 19b3
; mensaje 19: Oyes un zumbido.{12}{11}Unas abejas se acercan y te pican.
	defb 0b0h,086h,09ah,08ch,0dfh,08ah,091h,0dfh,085h,08ah,092h,09dh,096h,09bh,090h,0d1h	; 19c1
	defb 0f3h,0f4h,0aah,091h,09eh,08ch,0dfh,09eh,09dh,09ah,095h,09eh,08ch,0dfh,08ch,09ah	; 19d1
	defb 0dfh,09eh,09ch,09ah,08dh,09ch,09eh,091h,0dfh,086h,0dfh,08bh,09ah,0dfh,08fh,096h	; 19e1
	defb 09ch,09eh,091h,0d1h,0f5h	; 19f1
; mensaje 20: Terminas intoxicado por tantos picotazos de abeja.
	defb 0abh,09ah,08dh,092h,096h,091h,09eh,08ch,0dfh,096h,091h,08bh,090h,087h,096h,09ch	; 19f6
	defb 09eh,09bh,090h,0dfh,08fh,090h,08dh,0dfh,08bh,09eh,091h,08bh,090h,08ch,0dfh,08fh	; 1a06
	defb 096h,09ch,090h,08bh,09eh,085h,090h,08ch,0dfh,09bh,09ah,0dfh,09eh,09dh,09ah,095h	; 1a16
	defb 09eh,0d1h,0f5h	; 1a26
; mensaje 21: Más abejas acuden al ataque.
	defb 0b2h,0eah,08ch,0dfh,09eh,09dh,09ah,095h,09eh,08ch,0dfh,09eh,09ch,08ah,09bh,09ah	; 1a29
	defb 091h,0dfh,09eh,093h,0dfh,09eh,08bh,09eh,08eh,08ah,09ah,0d1h,0f5h	; 1a39
; mensaje 22: El humo espanta las abejas.
	defb 0bah,093h,0dfh,097h,08ah,092h,090h,0dfh,09ah,08ch,08fh,09eh,091h,08bh,09eh,0dfh	; 1a46
	defb 093h,09eh,08ch,0dfh,09eh,09dh,09ah,095h,09eh,08ch,0d1h,0f5h	; 1a56
; mensaje 23: Las abejas te detienen a picotazos.
	defb 0b3h,09eh,08ch,0dfh,09eh,09dh,09ah,095h,09eh,08ch,0dfh,08bh,09ah,0dfh,09bh,09ah	; 1a62
	defb 08bh,096h,09ah,091h,09ah,091h,0dfh,09eh,0dfh,08fh,096h,09ch,090h,08bh,09eh,085h	; 1a72
	defb 090h,08ch,0d1h,0f5h	; 1a82
; mensaje 24: Cavas hasta llegar a una zona más blanda.
	defb 0bch,09eh,089h,09eh,08ch,0dfh,097h,09eh,08ch,08bh,09eh,0dfh,093h,093h,09ah,098h	; 1a86
	defb 09eh,08dh,0dfh,09eh,0dfh,08ah,091h,09eh,0dfh,085h,090h,091h,09eh,0dfh,092h,0eah	; 1a96
	defb 08ch,0dfh,09dh,093h,09eh,091h,09bh,09eh,0d1h,0f5h	; 1aa6
; mensaje 25: Descubres la entrada a un pasadizo.
	defb 0bbh,09ah,08ch,09ch,08ah,09dh,08dh,09ah,08ch,0dfh,093h,09eh,0dfh,09ah,091h,08bh	; 1ab0
	defb 08dh,09eh,09bh,09eh,0dfh,09eh,0dfh,08ah,091h,0dfh,08fh,09eh,08ch,09eh,09bh,096h	; 1ac0
	defb 085h,090h,0d1h,0f5h	; 1ad0
; mensaje 26: Te falta algo más adecuado.
	defb 0abh,09ah,0dfh,099h,09eh,093h,08bh,09eh,0dfh,09eh,093h,098h,090h,0dfh,092h,0eah	; 1ad4
	defb 08ch,0dfh,09eh,09bh,09ah,09ch,08ah,09eh,09bh,090h,0d1h,0f5h	; 1ae4
; mensaje 27: Apartas algunas piedras del derrumbe.
	defb 0beh,08fh,09eh,08dh,08bh,09eh,08ch,0dfh,09eh,093h,098h,08ah,091h,09eh,08ch,0dfh	; 1af0
	defb 08fh,096h,09ah,09bh,08dh,09eh,08ch,0dfh,09bh,09ah,093h,0dfh,09bh,09ah,08dh,08dh	; 1b00
	defb 08ah,092h,09dh,09ah,0d1h,0f5h	; 1b10
; mensaje 28: Te sepultas vivo.
	defb 0abh,09ah,0dfh,08ch,09ah,08fh,08ah,093h,08bh,09eh,08ch,0dfh,089h,096h,089h,090h	; 1b16
	defb 0d1h,0f5h	; 1b26
; mensaje 29: Tapas de nuevo el tunel.
	defb 0abh,09eh,08fh,09eh,08ch,0dfh,09bh,09ah,0dfh,091h,08ah,09ah,089h,090h,0dfh,09ah	; 1b28
	defb 093h,0dfh,08bh,08ah,091h,09ah,093h,0d1h,0f5h	; 1b38
; mensaje 30: Un derrumbe bloquea el paso. 
	defb 0aah,091h,0dfh,09bh,09ah,08dh,08dh,08ah,092h,09dh,09ah,0dfh,09dh,093h,090h,08eh	; 1b41
	defb 08ah,09ah,09eh,0dfh,09ah,093h,0dfh,08fh,09eh,08ch,090h,0d1h,0dfh,0f5h	; 1b51
; mensaje 31: Al fondo hay un derrumbe con algunas piedras retiradas. 
	defb 0beh,093h,0dfh,099h,090h,091h,09bh,090h,0dfh,097h,09eh,086h,0dfh,08ah,091h,0dfh	; 1b5f
	defb 09bh,09ah,08dh,08dh,08ah,092h,09dh,09ah,0dfh,09ch,090h,091h,0dfh,09eh,093h,098h	; 1b6f
	defb 08ah,091h,09eh,08ch,0dfh,08fh,096h,09ah,09bh,08dh,09eh,08ch,0dfh,08dh,09ah,08bh	; 1b7f
	defb 096h,08dh,09eh,09bh,09eh,08ch,0d1h,0dfh,0f5h	; 1b8f
; mensaje 32: Hay un pasadizo en medio.
	defb 0b7h,09eh,086h,0dfh,08ah,091h,0dfh,08fh,09eh,08ch,09eh,09bh,096h,085h,090h,0dfh	; 1b98
	defb 09ah,091h,0dfh,092h,09ah,09bh,096h,090h,0d1h,0f5h	; 1ba8
; mensaje 33: Vale. Cavas sin conseguir nada nuevo.
	defb 0a9h,09eh,093h,09ah,0d1h,0dfh,0bch,09eh,089h,09eh,08ch,0dfh,08ch,096h,091h,0dfh	; 1bb2
	defb 09ch,090h,091h,08ch,09ah,098h,08ah,096h,08dh,0dfh,091h,09eh,09bh,09eh,0dfh,091h	; 1bc2
	defb 08ah,09ah,089h,090h,0d1h,0f5h	; 1bd2
; mensaje 34: Sobre el tejado ves 
	defb 0ach,090h,09dh,08dh,09ah,0dfh,09ah,093h,0dfh,08bh,09ah,095h,09eh,09bh,090h,0dfh	; 1bd8
	defb 089h,09ah,08ch,0dfh,0f5h	; 1be8
; mensaje 35: Pesa demasiado.
	defb 0afh,09ah,08ch,09eh,0dfh,09bh,09ah,092h,09eh,08ch,096h,09eh,09bh,090h,0d1h,0f5h	; 1bed
; mensaje 36: La rompes en mil pedazos, el fondo queda entero.
	defb 0b3h,09eh,0dfh,08dh,090h,092h,08fh,09ah,08ch,0dfh,09ah,091h,0dfh,092h,096h,093h	; 1bfd
	defb 0dfh,08fh,09ah,09bh,09eh,085h,090h,08ch,0d3h,0dfh,09ah,093h,0dfh,099h,090h,091h	; 1c0d
	defb 09bh,090h,0dfh,08eh,08ah,09ah,09bh,09eh,0dfh,09ah,091h,08bh,09ah,08dh,090h,0d1h	; 1c1d
	defb 0f5h	; 1c2d
; mensaje 37: Lo trituras molecularmente.
	defb 0b3h,090h,0dfh,08bh,08dh,096h,08bh,08ah,08dh,09eh,08ch,0dfh,092h,090h,093h,09ah	; 1c2e
	defb 09ch,08ah,093h,09eh,08dh,092h,09ah,091h,08bh,09ah,0d1h,0f5h	; 1c3e
; mensaje 38: Usas la base de la botella como lente y enciendes _. 
	defb 0aah,08ch,09eh,08ch,0dfh,093h,09eh,0dfh,09dh,09eh,08ch,09ah,0dfh,09bh,09ah,0dfh	; 1c4a
	defb 093h,09eh,0dfh,09dh,090h,08bh,09ah,093h,093h,09eh,0dfh,09ch,090h,092h,090h,0dfh	; 1c5a
	defb 093h,09ah,091h,08bh,09ah,0dfh,086h,0dfh,09ah,091h,09ch,096h,09ah,091h,09bh,09ah	; 1c6a
	defb 08ch,0dfh,0a0h,0d1h,0dfh,0f5h	; 1c7a
; mensaje 39: No hay suficiente luz.
	defb 0b1h,090h,0dfh,097h,09eh,086h,0dfh,08ch,08ah,099h,096h,09ch,096h,09ah,091h,08bh	; 1c80
	defb 09ah,0dfh,093h,08ah,085h,0d1h,0f5h	; 1c90
; mensaje 40: Haces una antorcha con las cañas.
	defb 0b7h,09eh,09ch,09ah,08ch,0dfh,08ah,091h,09eh,0dfh,09eh,091h,08bh,090h,08dh,09ch	; 1c97
	defb 097h,09eh,0dfh,09ch,090h,091h,0dfh,093h,09eh,08ch,0dfh,09ch,09eh,0e5h,09eh,08ch	; 1ca7
	defb 0d1h,0f5h	; 1cb7
; mensaje 41: Soplas la caracola 
	defb 0ach,090h,08fh,093h,09eh,08ch,0dfh,093h,09eh,0dfh,09ch,09eh,08dh,09eh,09ch,090h	; 1cb9
	defb 093h,09eh,0dfh,0f5h	; 1cc9
; mensaje 42: y te lo pasas pipa.
	defb 086h,0dfh,08bh,09ah,0dfh,093h,090h,0dfh,08fh,09eh,08ch,09eh,08ch,0dfh,08fh,096h	; 1ccd
	defb 08fh,09eh,0d1h,0f5h	; 1cdd
; mensaje 43: y la sólida pared de la pirámide se desvanece dejando frente a ti un abismo.
	defb 086h,0dfh,093h,09eh,0dfh,08ch,0e7h,093h,096h,09bh,09eh,0dfh,08fh,09eh,08dh,09ah	; 1ce1
	defb 09bh,0dfh,09bh,09ah,0dfh,093h,09eh,0dfh,08fh,096h,08dh,0eah,092h,096h,09bh,09ah	; 1cf1
	defb 0dfh,08ch,09ah,0dfh,09bh,09ah,08ch,089h,09eh,091h,09ah,09ch,09ah,0dfh,09bh,09ah	; 1d01
	defb 095h,09eh,091h,09bh,090h,0dfh,099h,08dh,09ah,091h,08bh,09ah,0dfh,09eh,0dfh,08bh	; 1d11
	defb 096h,0dfh,08ah,091h,0dfh,09eh,09dh,096h,08ch,092h,090h,0d1h,0f5h	; 1d21
; mensaje 44: Saltas al vacío con gran valor.{12}{11}Flotas suavemente hasta el fondo.
	defb 0ach,09eh,093h,08bh,09eh,08ch,0dfh,09eh,093h,0dfh,089h,09eh,09ch,0e8h,090h,0dfh	; 1d2e
	defb 09ch,090h,091h,0dfh,098h,08dh,09eh,091h,0dfh,089h,09eh,093h,090h,08dh,0d1h,0f3h	; 1d3e
	defb 0f4h,0b9h,093h,090h,08bh,09eh,08ch,0dfh,08ch,08ah,09eh,089h,09ah,092h,09ah,091h	; 1d4e
	defb 08bh,09ah,0dfh,097h,09eh,08ch,08bh,09eh,0dfh,09ah,093h,0dfh,099h,090h,091h,09bh	; 1d5e
	defb 090h,0d1h,0f5h	; 1d6e
; mensaje 45: Una losa cierra la puerta del nicho.
	defb 0aah,091h,09eh,0dfh,093h,090h,08ch,09eh,0dfh,09ch,096h,09ah,08dh,08dh,09eh,0dfh	; 1d71
	defb 093h,09eh,0dfh,08fh,08ah,09ah,08dh,08bh,09eh,0dfh,09bh,09ah,093h,0dfh,091h,096h	; 1d81
	defb 09ch,097h,090h,0d1h,0f5h	; 1d91
; mensaje 46: El humo de la antorcha llena el lugar.
	defb 0bah,093h,0dfh,097h,08ah,092h,090h,0dfh,09bh,09ah,0dfh,093h,09eh,0dfh,09eh,091h	; 1d96
	defb 08bh,090h,08dh,09ch,097h,09eh,0dfh,093h,093h,09ah,091h,09eh,0dfh,09ah,093h,0dfh	; 1da6
	defb 093h,08ah,098h,09eh,08dh,0d1h,0f5h	; 1db6
; mensaje 47: El espeso humo te asfixia.
	defb 0bah,093h,0dfh,09ah,08ch,08fh,09ah,08ch,090h,0dfh,097h,08ah,092h,090h,0dfh,08bh	; 1dbd
	defb 09ah,0dfh,09eh,08ch,099h,096h,087h,096h,09eh,0d1h,0f5h	; 1dcd
; mensaje 48: Un rayito de luz entra por una rendija en la pared. 
	defb 0aah,091h,0dfh,08dh,09eh,086h,096h,08bh,090h,0dfh,09bh,09ah,0dfh,093h,08ah,085h	; 1dd8
	defb 0dfh,09ah,091h,08bh,08dh,09eh,0dfh,08fh,090h,08dh,0dfh,08ah,091h,09eh,0dfh,08dh	; 1de8
	defb 09ah,091h,09bh,096h,095h,09eh,0dfh,09ah,091h,0dfh,093h,09eh,0dfh,08fh,09eh,08dh	; 1df8
	defb 09ah,09bh,0d1h,0dfh,0f5h	; 1e08
; mensaje 49: La luz entra a raudales por la losa abierta. 
	defb 0b3h,09eh,0dfh,093h,08ah,085h,0dfh,09ah,091h,08bh,08dh,09eh,0dfh,09eh,0dfh,08dh	; 1e0d
	defb 09eh,08ah,09bh,09eh,093h,09ah,08ch,0dfh,08fh,090h,08dh,0dfh,093h,09eh,0dfh,093h	; 1e1d
	defb 090h,08ch,09eh,0dfh,09eh,09dh,096h,09ah,08dh,08bh,09eh,0d1h,0dfh,0f5h	; 1e2d
; mensaje 50: Es una losa grande. 
	defb 0bah,08ch,0dfh,08ah,091h,09eh,0dfh,093h,090h,08ch,09eh,0dfh,098h,08dh,09eh,091h	; 1e3b
	defb 09bh,09ah,0d1h,0dfh,0f5h	; 1e4b
; mensaje 51: Está suelta.
	defb 0bah,08ch,08bh,0eah,0dfh,08ch,08ah,09ah,093h,08bh,09eh,0d1h,0f5h	; 1e50
; mensaje 52: Al arrastrarte desnivelas la losa.
	defb 0beh,093h,0dfh,09eh,08dh,08dh,09eh,08ch,08bh,08dh,09eh,08dh,08bh,09ah,0dfh,09bh	; 1e5d
	defb 09ah,08ch,091h,096h,089h,09ah,093h,09eh,08ch,0dfh,093h,09eh,0dfh,093h,090h,08ch	; 1e6d
	defb 09eh,0d1h,0f5h	; 1e7d
; mensaje 53: La losa se cierra. 
	defb 0b3h,09eh,0dfh,093h,090h,08ch,09eh,0dfh,08ch,09ah,0dfh,09ch,096h,09ah,08dh,08dh	; 1e80
	defb 09eh,0d1h,0dfh,0f5h	; 1e90
; mensaje 54: Vale. Oyes un chasquido...{12}{11}Y una losa cede y se entreabre.
	defb 0a9h,09eh,093h,09ah,0d1h,0dfh,0b0h,086h,09ah,08ch,0dfh,08ah,091h,0dfh,09ch,097h	; 1e94
	defb 09eh,08ch,08eh,08ah,096h,09bh,090h,0d1h,0d1h,0d1h,0f3h,0f4h,0a6h,0dfh,08ah,091h	; 1ea4
	defb 09eh,0dfh,093h,090h,08ch,09eh,0dfh,09ch,09ah,09bh,09ah,0dfh,086h,0dfh,08ch,09ah	; 1eb4
	defb 0dfh,09ah,091h,08bh,08dh,09ah,09eh,09dh,08dh,09ah,0d1h,0f5h	; 1ec4
; mensaje 55: Con un chirrido, la losa cede.
	defb 0bch,090h,091h,0dfh,08ah,091h,0dfh,09ch,097h,096h,08dh,08dh,096h,09bh,090h,0d3h	; 1ed0
	defb 0dfh,093h,09eh,0dfh,093h,090h,08ch,09eh,0dfh,09ch,09ah,09bh,09ah,0d1h,0f5h	; 1ee0
; mensaje 56: Hay un curioso orificio.
	defb 0b7h,09eh,086h,0dfh,08ah,091h,0dfh,09ch,08ah,08dh,096h,090h,08ch,090h,0dfh,090h	; 1eef
	defb 08dh,096h,099h,096h,09ch,096h,090h,0d1h,0f5h	; 1eff
; mensaje 57: Circular y con dos salientes a los lados.
	defb 0bch,096h,08dh,09ch,08ah,093h,09eh,08dh,0dfh,086h,0dfh,09ch,090h,091h,0dfh,09bh	; 1f08
	defb 090h,08ch,0dfh,08ch,09eh,093h,096h,09ah,091h,08bh,09ah,08ch,0dfh,09eh,0dfh,093h	; 1f18
	defb 090h,08ch,0dfh,093h,09eh,09bh,090h,08ch,0d1h,0f5h	; 1f28
; mensaje 58: En la pared del fondo hay una entrada. 
	defb 0bah,091h,0dfh,093h,09eh,0dfh,08fh,09eh,08dh,09ah,09bh,0dfh,09bh,09ah,093h,0dfh	; 1f32
	defb 099h,090h,091h,09bh,090h,0dfh,097h,09eh,086h,0dfh,08ah,091h,09eh,0dfh,09ah,091h	; 1f42
	defb 08bh,08dh,09eh,09bh,09eh,0d1h,0dfh,0f5h	; 1f52
; mensaje 59: Con habilidad haces una pala.
	defb 0bch,090h,091h,0dfh,097h,09eh,09dh,096h,093h,096h,09bh,09eh,09bh,0dfh,097h,09eh	; 1f5a
	defb 09ch,09ah,08ch,0dfh,08ah,091h,09eh,0dfh,08fh,09eh,093h,09eh,0d1h,0f5h	; 1f6a
; mensaje 60: Está muy alto.
	defb 0bah,08ch,08bh,0eah,0dfh,092h,08ah,086h,0dfh,09eh,093h,08bh,090h,0d1h,0f5h	; 1f78
; mensaje 61: La losa bascula.
	defb 0b3h,09eh,0dfh,093h,090h,08ch,09eh,0dfh,09dh,09eh,08ch,09ch,08ah,093h,09eh,0d1h	; 1f87
	defb 0f5h	; 1f97
; mensaje 62: Hay una nube de abejas en esta zona
	defb 0b7h,09eh,086h,0dfh,08ah,091h,09eh,0dfh,091h,08ah,09dh,09ah,0dfh,09bh,09ah,0dfh	; 1f98
	defb 09eh,09dh,09ah,095h,09eh,08ch,0dfh,09ah,091h,0dfh,09ah,08ch,08bh,09eh,0dfh,085h	; 1fa8
	defb 090h,091h,09eh,0f5h	; 1fb8
; mensaje 63: pero el humo las mantiene a raya. 
	defb 0dfh,08fh,09ah,08dh,090h,0dfh,09ah,093h,0dfh,097h,08ah,092h,090h,0dfh,093h,09eh	; 1fbc
	defb 08ch,0dfh,092h,09eh,091h,08bh,096h,09ah,091h,09ah,0dfh,09eh,0dfh,08dh,09eh,086h	; 1fcc
	defb 09eh,0d1h,0dfh,0f5h	; 1fdc
; mensaje 64: Es una abeja Maya.
	defb 0bah,08ch,0dfh,08ah,091h,09eh,0dfh,09eh,09dh,09ah,095h,09eh,0dfh,0b2h,09eh,086h	; 1fe0
	defb 09eh,0d1h,0f5h	; 1ff0
; mensaje 65: De las paredes emergen unas raices secas.
	defb 0bbh,09ah,0dfh,093h,09eh,08ch,0dfh,08fh,09eh,08dh,09ah,09bh,09ah,08ch,0dfh,09ah	; 1ff3
	defb 092h,09ah,08dh,098h,09ah,091h,0dfh,08ah,091h,09eh,08ch,0dfh,08dh,09eh,096h,09ch	; 2003
	defb 09ah,08ch,0dfh,08ch,09ah,09ch,09eh,08ch,0d1h,0f5h	; 2013
; mensaje 66: De tierra apisonada.
	defb 0bbh,09ah,0dfh,08bh,096h,09ah,08dh,08dh,09eh,0dfh,09eh,08fh,096h,08ch,090h,091h	; 201d
	defb 09eh,09bh,09eh,0d1h,0f5h	; 202d
; mensaje 67: Ves un pasadizo. 
	defb 0a9h,09ah,08ch,0dfh,08ah,091h,0dfh,08fh,09eh,08ch,09eh,09bh,096h,085h,090h,0d1h	; 2032
	defb 0dfh,0f5h	; 2042
; mensaje 68: Contiene una poción mágica.
	defb 0dfh,0bch,090h,091h,08bh,096h,09ah,091h,09ah,0dfh,08ah,091h,09eh,0dfh,08fh,090h	; 2044
	defb 09ch,096h,0e7h,091h,0dfh,092h,0eah,098h,096h,09ch,09eh,0d1h,0f5h	; 2054
; mensaje 69: Es Maya y llena de símbolos.
	defb 0bah,08ch,0dfh,0b2h,09eh,086h,09eh,0dfh,086h,0dfh,093h,093h,09ah,091h,09eh,0dfh	; 2061
	defb 09bh,09ah,0dfh,08ch,0e8h,092h,09dh,090h,093h,090h,08ch,0d1h,0f5h	; 2071
; mensaje 70: Totalmente deteriorados.
	defb 0abh,090h,08bh,09eh,093h,092h,09ah,091h,08bh,09ah,0dfh,09bh,09ah,08bh,09ah,08dh	; 207e
	defb 096h,090h,08dh,09eh,09bh,090h,08ch,0d1h,0f5h	; 208e
; mensaje 71: Quetzpalín, el caimán sagrado de la piscina, recibe otra ofrenda.
	defb 0aeh,08ah,09ah,08bh,085h,08fh,09eh,093h,0e8h,091h,0d3h,0dfh,09ah,093h,0dfh,09ch	; 2097
	defb 09eh,096h,092h,0eah,091h,0dfh,08ch,09eh,098h,08dh,09eh,09bh,090h,0dfh,09bh,09ah	; 20a7
	defb 0dfh,093h,09eh,0dfh,08fh,096h,08ch,09ch,096h,091h,09eh,0d3h,0dfh,08dh,09ah,09ch	; 20b7
	defb 096h,09dh,09ah,0dfh,090h,08bh,08dh,09eh,0dfh,090h,099h,08dh,09ah,091h,09bh,09eh	; 20c7
	defb 0d1h,0f5h	; 20d7
; mensaje 72: Giras la plomada sobre tu cabeza. 
	defb 0b8h,096h,08dh,09eh,08ch,0dfh,093h,09eh,0dfh,08fh,093h,090h,092h,09eh,09bh,09eh	; 20d9
	defb 0dfh,08ch,090h,09dh,08dh,09ah,0dfh,08bh,08ah,0dfh,09ch,09eh,09dh,09ah,085h,09eh	; 20e9
	defb 0d1h,0dfh,0f5h	; 20f9
; mensaje 73: La plomada pasa rozando la escalera.
	defb 0b3h,09eh,0dfh,08fh,093h,090h,092h,09eh,09bh,09eh,0dfh,08fh,09eh,08ch,09eh,0dfh	; 20fc
	defb 08dh,090h,085h,09eh,091h,09bh,090h,0dfh,093h,09eh,0dfh,09ah,08ch,09ch,09eh,093h	; 210c
	defb 09ah,08dh,09eh,0d1h,0f5h	; 211c
; mensaje 74: ¡Al fin! La plomada se engancha a la escalera.
	defb 0eeh,0beh,093h,0dfh,099h,096h,091h,0deh,0dfh,0b3h,09eh,0dfh,08fh,093h,090h,092h	; 2121
	defb 09eh,09bh,09eh,0dfh,08ch,09ah,0dfh,09ah,091h,098h,09eh,091h,09ch,097h,09eh,0dfh	; 2131
	defb 09eh,0dfh,093h,09eh,0dfh,09ah,08ch,09ch,09eh,093h,09ah,08dh,09eh,0d1h,0f5h	; 2141
; mensaje 75: La plomada está enganchada a la escalera. 
	defb 0b3h,09eh,0dfh,08fh,093h,090h,092h,09eh,09bh,09eh,0dfh,09ah,08ch,08bh,0eah,0dfh	; 2150
	defb 09ah,091h,098h,09eh,091h,09ch,097h,09eh,09bh,09eh,0dfh,09eh,0dfh,093h,09eh,0dfh	; 2160
	defb 09ah,08ch,09ch,09eh,093h,09ah,08dh,09eh,0d1h,0dfh,0f5h	; 2170
; mensaje 76: La plomada se suelta.
	defb 0b3h,09eh,0dfh,08fh,093h,090h,092h,09eh,09bh,09eh,0dfh,08ch,09ah,0dfh,08ch,08ah	; 217b
	defb 09ah,093h,08bh,09eh,0d1h,0f5h	; 218b
; mensaje 77: De un tirón arrastras la escalera. Queda atravesada sobre la piscina. 
	defb 0bbh,09ah,0dfh,08ah,091h,0dfh,08bh,096h,08dh,0e7h,091h,0dfh,09eh,08dh,08dh,09eh	; 2191
	defb 08ch,08bh,08dh,09eh,08ch,0dfh,093h,09eh,0dfh,09ah,08ch,09ch,09eh,093h,09ah,08dh	; 21a1
	defb 09eh,0d1h,0dfh,0aeh,08ah,09ah,09bh,09eh,0dfh,09eh,08bh,08dh,09eh,089h,09ah,08ch	; 21b1
	defb 09eh,09bh,09eh,0dfh,08ch,090h,09dh,08dh,09ah,0dfh,093h,09eh,0dfh,08fh,096h,08ch	; 21c1
	defb 09ch,096h,091h,09eh,0d1h,0dfh,0f5h	; 21d1
; mensaje 78: Al otro lado de la piscina hay una escalera apoyada en la pared. 
	defb 0beh,093h,0dfh,090h,08bh,08dh,090h,0dfh,093h,09eh,09bh,090h,0dfh,09bh,09ah,0dfh	; 21d8
	defb 093h,09eh,0dfh,08fh,096h,08ch,09ch,096h,091h,09eh,0dfh,097h,09eh,086h,0dfh,08ah	; 21e8
	defb 091h,09eh,0dfh,09ah,08ch,09ch,09eh,093h,09ah,08dh,09eh,0dfh,09eh,08fh,090h,086h	; 21f8
	defb 09eh,09bh,09eh,0dfh,09ah,091h,0dfh,093h,09eh,0dfh,08fh,09eh,08dh,09ah,09bh,0d1h	; 2208
	defb 0dfh,0f5h	; 2218
; mensaje 79: Algo brilla sobre la Estela. 
	defb 0beh,093h,098h,090h,0dfh,09dh,08dh,096h,093h,093h,09eh,0dfh,08ch,090h,09dh,08dh	; 221a
	defb 09ah,0dfh,093h,09eh,0dfh,0bah,08ch,08bh,09ah,093h,09eh,0d1h,0dfh,0f5h	; 222a
; mensaje 80: @ está atravesada sobre la piscina. 
	defb 0bfh,0dfh,09ah,08ch,08bh,0eah,0dfh,09eh,08bh,08dh,09eh,089h,09ah,08ch,09eh,09bh	; 2238
	defb 09eh,0dfh,08ch,090h,09dh,08dh,09ah,0dfh,093h,09eh,0dfh,08fh,096h,08ch,09ch,096h	; 2248
	defb 091h,09eh,0d1h,0dfh,0f5h	; 2258
; mensaje 81: La oveja se escapa.
	defb 0b3h,09eh,0dfh,090h,089h,09ah,095h,09eh,0dfh,08ch,09ah,0dfh,09ah,08ch,09ch,09eh	; 225d
	defb 08fh,09eh,0d1h,0f5h	; 226d
; mensaje 82: La escalera está apoyada a la Estela. 
	defb 0b3h,09eh,0dfh,09ah,08ch,09ch,09eh,093h,09ah,08dh,09eh,0dfh,09ah,08ch,08bh,0eah	; 2271
	defb 0dfh,09eh,08fh,090h,086h,09eh,09bh,09eh,0dfh,09eh,0dfh,093h,09eh,0dfh,0bah,08ch	; 2281
	defb 08bh,09ah,093h,09eh,0d1h,0dfh,0f5h	; 2291
; mensaje 83: Te bajas.
	defb 0abh,09ah,0dfh,09dh,09eh,095h,09eh,08ch,0d1h,0f5h	; 2298
; mensaje 84: Estás subido en _. 
	defb 0bah,08ch,08bh,0eah,08ch,0dfh,08ch,08ah,09dh,096h,09bh,090h,0dfh,09ah,091h,0dfh	; 22a2
	defb 0a0h,0d1h,0dfh,0f5h	; 22b2
; mensaje 85: Te subes.
	defb 0abh,09ah,0dfh,08ch,08ah,09dh,09ah,08ch,0d1h,0f5h	; 22b6
; mensaje 86: No llegas al suelo.
	defb 0b1h,090h,0dfh,093h,093h,09ah,098h,09eh,08ch,0dfh,09eh,093h,0dfh,08ch,08ah,09ah	; 22c0
	defb 093h,090h,0d1h,0f5h	; 22d0
; mensaje 87: La oveja se estremece.
	defb 0b3h,09eh,0dfh,090h,089h,09ah,095h,09eh,0dfh,08ch,09ah,0dfh,09ah,08ch,08bh,08dh	; 22d4
	defb 09ah,092h,09ah,09ch,09ah,0d1h,0f5h	; 22e4
; mensaje 88: {12}{11}La oveja se convierte en polvo y forma en el aire la imagen de una bella mujer.
	defb 0f3h,0f4h,0b3h,09eh,0dfh,090h,089h,09ah,095h,09eh,0dfh,08ch,09ah,0dfh,09ch,090h	; 22eb
	defb 091h,089h,096h,09ah,08dh,08bh,09ah,0dfh,09ah,091h,0dfh,08fh,090h,093h,089h,090h	; 22fb
	defb 0dfh,086h,0dfh,099h,090h,08dh,092h,09eh,0dfh,09ah,091h,0dfh,09ah,093h,0dfh,09eh	; 230b
	defb 096h,08dh,09ah,0dfh,093h,09eh,0dfh,096h,092h,09eh,098h,09ah,091h,0dfh,09bh,09ah	; 231b
	defb 0dfh,08ah,091h,09eh,0dfh,09dh,09ah,093h,093h,09eh,0dfh,092h,08ah,095h,09ah,08dh	; 232b
	defb 0d1h,0f5h	; 233b
; mensaje 89: La oveja se tumba en el círculo.
	defb 0b3h,09eh,0dfh,090h,089h,09ah,095h,09eh,0dfh,08ch,09ah,0dfh,08bh,08ah,092h,09dh	; 233d
	defb 09eh,0dfh,09ah,091h,0dfh,09ah,093h,0dfh,09ch,0e8h,08dh,09ch,08ah,093h,090h,0d1h	; 234d
	defb 0f5h	; 235d
; mensaje 90: ¡Algo te lo impide!
	defb 0eeh,0beh,093h,098h,090h,0dfh,08bh,09ah,0dfh,093h,090h,0dfh,096h,092h,08fh,096h	; 235e
	defb 09bh,09ah,0deh,0f5h	; 236e
; mensaje 91: Muy pesada y sólida. Tiene un cajón. 
	defb 0b2h,08ah,086h,0dfh,08fh,09ah,08ch,09eh,09bh,09eh,0dfh,086h,0dfh,08ch,0e7h,093h	; 2372
	defb 096h,09bh,09eh,0d1h,0dfh,0abh,096h,09ah,091h,09ah,0dfh,08ah,091h,0dfh,09ch,09eh	; 2382
	defb 095h,0e7h,091h,0d1h,0dfh,0f5h	; 2392
; mensaje 92: @ parpadea.
	defb 0bfh,0dfh,08fh,09eh,08dh,08fh,09eh,09bh,09ah,09eh,0d1h,0f5h	; 2398
; mensaje 93: @ se consume por completo.
	defb 0bfh,0dfh,08ch,09ah,0dfh,09ch,090h,091h,08ch,08ah,092h,09ah,0dfh,08fh,090h,08dh	; 23a4
	defb 0dfh,09ch,090h,092h,08fh,093h,09ah,08bh,090h,0d1h,0f5h	; 23b4
; mensaje 94: Las candentes raices te queman. 
	defb 0b3h,09eh,08ch,0dfh,09ch,09eh,091h,09bh,09ah,091h,08bh,09ah,08ch,0dfh,08dh,09eh	; 23bf
	defb 096h,09ch,09ah,08ch,0dfh,08bh,09ah,0dfh,08eh,08ah,09ah,092h,09eh,091h,0d1h,0dfh	; 23cf
	defb 0f5h	; 23df
; mensaje 95: Las cañas ardiendo te queman.
	defb 0b3h,09eh,08ch,0dfh,09ch,09eh,0e5h,09eh,08ch,0dfh,09eh,08dh,09bh,096h,09ah,091h	; 23e0
	defb 09bh,090h,0dfh,08bh,09ah,0dfh,08eh,08ah,09ah,092h,09eh,091h,0d1h,0f5h	; 23f0
; mensaje 96: Nadas hacia la cercana costa.
	defb 0b1h,09eh,09bh,09eh,08ch,0dfh,097h,09eh,09ch,096h,09eh,0dfh,093h,09eh,0dfh,09ch	; 23fe
	defb 09ah,08dh,09ch,09eh,091h,09eh,0dfh,09ch,090h,08ch,08bh,09eh,0d1h,0f5h	; 240e
; mensaje 97: Sobre la estela hay un Idolo de Oro.
	defb 0ach,090h,09dh,08dh,09ah,0dfh,093h,09eh,0dfh,09ah,08ch,08bh,09ah,093h,09eh,0dfh	; 241c
	defb 097h,09eh,086h,0dfh,08ah,091h,0dfh,0b6h,09bh,090h,093h,090h,0dfh,09bh,09ah,0dfh	; 242c
	defb 0b0h,08dh,090h,0d1h,0f5h	; 243c
; mensaje 98: @ resbala y cae al suelo.
	defb 0bfh,0dfh,08dh,09ah,08ch,09dh,09eh,093h,09eh,0dfh,086h,0dfh,09ch,09eh,09ah,0dfh	; 2441
	defb 09eh,093h,0dfh,08ch,08ah,09ah,093h,090h,0d1h,0f5h	; 2451
; mensaje 99: Te estimula un poco.
	defb 0abh,09ah,0dfh,09ah,08ch,08bh,096h,092h,08ah,093h,09eh,0dfh,08ah,091h,0dfh,08fh	; 245b
	defb 090h,09ch,090h,0d1h,0f5h	; 246b
; mensaje 100: La oveja despierta y te mira.
	defb 0b3h,09eh,0dfh,090h,089h,09ah,095h,09eh,0dfh,09bh,09ah,08ch,08fh,096h,09ah,08dh	; 2470
	defb 08bh,09eh,0dfh,086h,0dfh,08bh,09ah,0dfh,092h,096h,08dh,09eh,0d1h,0f5h	; 2480
; mensaje 101: Empiezas a hundirte en el cenagoso fondo.
	defb 0bah,092h,08fh,096h,09ah,085h,09eh,08ch,0dfh,09eh,0dfh,097h,08ah,091h,09bh,096h	; 248e
	defb 08dh,08bh,09ah,0dfh,09ah,091h,0dfh,09ah,093h,0dfh,09ch,09ah,091h,09eh,098h,090h	; 249e
	defb 08ch,090h,0dfh,099h,090h,091h,09bh,090h,0d1h,0f5h	; 24ae
; mensaje 102: {12}{11}¡Te hundes agitándote como una rana atrapada! Pero tus esfuerzos son en vano y acabas siendo succionado por el pútrido
; légamo.{12}{11}Lo último que percibes  es un obsceno y baboso "spurrrt" que cierra tu tumba.
	defb 0f3h,0f4h,0eeh,0abh,09ah,0dfh,097h,08ah,091h,09bh,09ah,08ch,0dfh,09eh,098h,096h	; 24b8
	defb 08bh,0eah,091h,09bh,090h,08bh,09ah,0dfh,09ch,090h,092h,090h,0dfh,08ah,091h,09eh	; 24c8
	defb 0dfh,08dh,09eh,091h,09eh,0dfh,09eh,08bh,08dh,09eh,08fh,09eh,09bh,09eh,0deh,0dfh	; 24d8
	defb 0afh,09ah,08dh,090h,0dfh,08bh,08ah,08ch,0dfh,09ah,08ch,099h,08ah,09ah,08dh,085h	; 24e8
	defb 090h,08ch,0dfh,08ch,090h,091h,0dfh,09ah,091h,0dfh,089h,09eh,091h,090h,0dfh,086h	; 24f8
	defb 0dfh,09eh,09ch,09eh,09dh,09eh,08ch,0dfh,08ch,096h,09ah,091h,09bh,090h,0dfh,08ch	; 2508
	defb 08ah,09ch,09ch,096h,090h,091h,09eh,09bh,090h,0dfh,08fh,090h,08dh,0dfh,09ah,093h	; 2518
	defb 0dfh,08fh,0e6h,08bh,08dh,096h,09bh,090h,0dfh,093h,0e9h,098h,09eh,092h,090h,0d1h	; 2528
	defb 0f3h,0f4h,0b3h,090h,0dfh,0e6h,093h,08bh,096h,092h,090h,0dfh,08eh,08ah,09ah,0dfh	; 2538
	defb 08fh,09ah,08dh,09ch,096h,09dh,09ah,08ch,0dfh,0dfh,09ah,08ch,0dfh,08ah,091h,0dfh	; 2548
	defb 090h,09dh,08ch,09ch,09ah,091h,090h,0dfh,086h,0dfh,09dh,09eh,09dh,090h,08ch,090h	; 2558
	defb 0dfh,0ddh,08ch,08fh,08ah,08dh,08dh,08dh,08bh,0ddh,0dfh,08eh,08ah,09ah,0dfh,09ch	; 2568
	defb 096h,09ah,08dh,08dh,09eh,0dfh,08bh,08ah,0dfh,08bh,08ah,092h,09dh,09eh,0d1h,0f5h	; 2578
; mensaje 103: En la orilla hay una barca encallada. 
	defb 0bah,091h,0dfh,093h,09eh,0dfh,090h,08dh,096h,093h,093h,09eh,0dfh,097h,09eh,086h	; 2588
	defb 0dfh,08ah,091h,09eh,0dfh,09dh,09eh,08dh,09ch,09eh,0dfh,09ah,091h,09ch,09eh,093h	; 2598
	defb 093h,09eh,09bh,09eh,0d1h,0dfh,0f5h	; 25a8
; mensaje 104: La embarcación flota cerca. 
	defb 0b3h,09eh,0dfh,09ah,092h,09dh,09eh,08dh,09ch,09eh,09ch,096h,0e7h,091h,0dfh,099h	; 25af
	defb 093h,090h,08bh,09eh,0dfh,09ch,09ah,08dh,09ch,09eh,0d1h,0dfh,0f5h	; 25bf
; mensaje 105: Estás subido en _. 
	defb 0bah,08ch,08bh,0eah,08ch,0dfh,08ch,08ah,09dh,096h,09bh,090h,0dfh,09ah,091h,0dfh	; 25cc
	defb 0a0h,0d1h,0dfh,0f5h	; 25dc
; mensaje 106: Abandonas la embarcación.
	defb 0beh,09dh,09eh,091h,09bh,090h,091h,09eh,08ch,0dfh,093h,09eh,0dfh,09ah,092h,09dh	; 25e0
	defb 09eh,08dh,09ch,09eh,09ch,096h,0e7h,091h,0d1h,0f5h	; 25f0
; mensaje 107: Tu impulso hace que la barca empiece a moverse.
	defb 0abh,08ah,0dfh,096h,092h,08fh,08ah,093h,08ch,090h,0dfh,097h,09eh,09ch,09ah,0dfh	; 25fa
	defb 08eh,08ah,09ah,0dfh,093h,09eh,0dfh,09dh,09eh,08dh,09ch,09eh,0dfh,09ah,092h,08fh	; 260a
	defb 096h,09ah,09ch,09ah,0dfh,09eh,0dfh,092h,090h,089h,09ah,08dh,08ch,09ah,0d1h,0f5h	; 261a
; mensaje 108: De un empujón desencallas la barca. 
	defb 0bbh,09ah,0dfh,08ah,091h,0dfh,09ah,092h,08fh,08ah,095h,0e7h,091h,0dfh,09bh,09ah	; 262a
	defb 08ch,09ah,091h,09ch,09eh,093h,093h,09eh,08ch,0dfh,093h,09eh,0dfh,09dh,09eh,08dh	; 263a
	defb 09ch,09eh,0d1h,0dfh,0f5h	; 264a
; mensaje 109: Subes a la barca.
	defb 0ach,08ah,09dh,09ah,08ch,0dfh,09eh,0dfh,093h,09eh,0dfh,09dh,09eh,08dh,09ch,09eh	; 264f
	defb 0d1h,0f5h	; 265f
; mensaje 110: Saltas al agua.
	defb 0ach,09eh,093h,08bh,09eh,08ch,0dfh,09eh,093h,0dfh,09eh,098h,08ah,09eh,0d1h,0f5h	; 2661
; mensaje 111: La corriente te arrastra...{12}{11}
	defb 0b3h,09eh,0dfh,09ch,090h,08dh,08dh,096h,09ah,091h,08bh,09ah,0dfh,08bh,09ah,0dfh	; 2671
	defb 09eh,08dh,08dh,09eh,08ch,08bh,08dh,09eh,0d1h,0d1h,0d1h,0f3h,0f4h,0f5h	; 2681
; mensaje 112: Sacrificas a la ovejita. 
	defb 0ach,09eh,09ch,08dh,096h,099h,096h,09ch,09eh,08ch,0dfh,09eh,0dfh,093h,09eh,0dfh	; 268f
	defb 090h,089h,09ah,095h,096h,08bh,09eh,0d1h,0dfh,0f5h	; 269f
; mensaje 113: Luego se desvanece.
	defb 0dfh,0b3h,08ah,09ah,098h,090h,0dfh,08ch,09ah,0dfh,09bh,09ah,08ch,089h,09eh,091h	; 26a9
	defb 09ah,09ch,09ah,0d1h,0f5h	; 26b9
; mensaje 114: {12}{11}Arcanas fuerzas actúan sobre la selva invasora.{12}{11}El Sabke Real resurge y el camino al Oeste queda abierto.
	defb 0f3h,0f4h,0beh,08dh,09ch,09eh,091h,09eh,08ch,0dfh,099h,08ah,09ah,08dh,085h,09eh	; 26be
	defb 08ch,0dfh,09eh,09ch,08bh,0e6h,09eh,091h,0dfh,08ch,090h,09dh,08dh,09ah,0dfh,093h	; 26ce
	defb 09eh,0dfh,08ch,09ah,093h,089h,09eh,0dfh,096h,091h,089h,09eh,08ch,090h,08dh,09eh	; 26de
	defb 0d1h,0f3h,0f4h,0bah,093h,0dfh,0ach,09eh,09dh,094h,09ah,0dfh,0adh,09ah,09eh,093h	; 26ee
	defb 0dfh,08dh,09ah,08ch,08ah,08dh,098h,09ah,0dfh,086h,0dfh,09ah,093h,0dfh,09ch,09eh	; 26fe
	defb 092h,096h,091h,090h,0dfh,09eh,093h,0dfh,0b0h,09ah,08ch,08bh,09ah,0dfh,08eh,08ah	; 270e
	defb 09ah,09bh,09eh,0dfh,09eh,09dh,096h,09ah,08dh,08bh,090h,0d1h,0f5h	; 271e
; mensaje 115: La plomada cae a la piscina.
	defb 0b3h,09eh,0dfh,08fh,093h,090h,092h,09eh,09bh,09eh,0dfh,09ch,09eh,09ah,0dfh,09eh	; 272b
	defb 0dfh,093h,09eh,0dfh,08fh,096h,08ch,09ch,096h,091h,09eh,0d1h,0f5h	; 273b
; mensaje 116: Bajo una Ceiba, espera una mujer. 
	defb 0bdh,09eh,095h,090h,0dfh,08ah,091h,09eh,0dfh,0bch,09ah,096h,09dh,09eh,0d3h,0dfh	; 2748
	defb 09ah,08ch,08fh,09ah,08dh,09eh,0dfh,08ah,091h,09eh,0dfh,092h,08ah,095h,09ah,08dh	; 2758
	defb 0d1h,0dfh,0f5h	; 2768
; mensaje 117: Es Xtabai, ninfa de los bosques. La viste al hacer el sacrificio.
	defb 0bah,08ch,0dfh,0a7h,08bh,09eh,09dh,09eh,096h,0d3h,0dfh,091h,096h,091h,099h,09eh	; 276b
	defb 0dfh,09bh,09ah,0dfh,093h,090h,08ch,0dfh,09dh,090h,08ch,08eh,08ah,09ah,08ch,0d1h	; 277b
	defb 0dfh,0b3h,09eh,0dfh,089h,096h,08ch,08bh,09ah,0dfh,09eh,093h,0dfh,097h,09eh,09ch	; 278b
	defb 09ah,08dh,0dfh,09ah,093h,0dfh,08ch,09eh,09ch,08dh,096h,099h,096h,09ch,096h,090h	; 279b
	defb 0d1h,0f5h	; 27ab
; mensaje 118: Chapoteas en aguas muy poco profundas. {12}{11}Te yergues majestuoso y...
	defb 0bch,097h,09eh,08fh,090h,08bh,09ah,09eh,08ch,0dfh,09ah,091h,0dfh,09eh,098h,08ah	; 27ad
	defb 09eh,08ch,0dfh,092h,08ah,086h,0dfh,08fh,090h,09ch,090h,0dfh,08fh,08dh,090h,099h	; 27bd
	defb 08ah,091h,09bh,09eh,08ch,0d1h,0dfh,0f3h,0f4h,0abh,09ah,0dfh,086h,09ah,08dh,098h	; 27cd
	defb 08ah,09ah,08ch,0dfh,092h,09eh,095h,09ah,08ch,08bh,08ah,090h,08ch,090h,0dfh,086h	; 27dd
	defb 0d1h,0d1h,0d1h,0f5h	; 27ed
; mensaje 119: Ya lo estás haciendo.
	defb 0a6h,09eh,0dfh,093h,090h,0dfh,09ah,08ch,08bh,0eah,08ch,0dfh,097h,09eh,09ch,096h	; 27f1
	defb 09ah,091h,09bh,090h,0d1h,0f5h	; 2801
; mensaje 120: Demasiado fuertes.
	defb 0bbh,09ah,092h,09eh,08ch,096h,09eh,09bh,090h,0dfh,099h,08ah,09ah,08dh,08bh,09ah	; 2807
	defb 08ch,0d1h,0f5h	; 2817
; mensaje 121: Grámineas de fino tallo.
	defb 0b8h,08dh,0eah,092h,096h,091h,09ah,09eh,08ch,0dfh,09bh,09ah,0dfh,099h,096h,091h	; 281a
	defb 090h,0dfh,08bh,09eh,093h,093h,090h,0d1h,0f5h	; 282a
; mensaje 122: Está dormida.
	defb 0dfh,0bah,08ch,08bh,0eah,0dfh,09bh,090h,08dh,092h,096h,09bh,09eh,0d1h,0f5h	; 2833
; mensaje 123: Está despierta.
	defb 0dfh,0bah,08ch,08bh,0eah,0dfh,09bh,09ah,08ch,08fh,096h,09ah,08dh,08bh,09eh,0d1h	; 2842
	defb 0f5h	; 2852
; mensaje 124: Devolveré el verdadero Itzán Ná a su sitio de honor. 
	defb 0bbh,09ah,089h,090h,093h,089h,09ah,08dh,0e9h,0dfh,09ah,093h,0dfh,089h,09ah,08dh	; 2853
	defb 09bh,09eh,09bh,09ah,08dh,090h,0dfh,0b6h,08bh,085h,0eah,091h,0dfh,0b1h,0eah,0dfh	; 2863
	defb 09eh,0dfh,08ch,08ah,0dfh,08ch,096h,08bh,096h,090h,0dfh,09bh,09ah,0dfh,097h,090h	; 2873
	defb 091h,090h,08dh,0d1h,0dfh,0f5h	; 2883
; mensaje 125: Y furiosa ante la imagen ofensiva para Itzán Na, se convierte en un torbellino que te arrastra por la selva.
	defb 0a6h,0dfh,099h,08ah,08dh,096h,090h,08ch,09eh,0dfh,09eh,091h,08bh,09ah,0dfh,093h	; 2889
	defb 09eh,0dfh,096h,092h,09eh,098h,09ah,091h,0dfh,090h,099h,09ah,091h,08ch,096h,089h	; 2899
	defb 09eh,0dfh,08fh,09eh,08dh,09eh,0dfh,0b6h,08bh,085h,0eah,091h,0dfh,0b1h,09eh,0d3h	; 28a9
	defb 0dfh,08ch,09ah,0dfh,09ch,090h,091h,089h,096h,09ah,08dh,08bh,09ah,0dfh,09ah,091h	; 28b9
	defb 0dfh,08ah,091h,0dfh,08bh,090h,08dh,09dh,09ah,093h,093h,096h,091h,090h,0dfh,08eh	; 28c9
	defb 08ah,09ah,0dfh,08bh,09ah,0dfh,09eh,08dh,08dh,09eh,08ch,08bh,08dh,09eh,0dfh,08fh	; 28d9
	defb 090h,08dh,0dfh,093h,09eh,0dfh,08ch,09ah,093h,089h,09eh,0d1h,0f5h	; 28e9
; mensaje 126: Xtabai se va y te deja el paso franco.
	defb 0a7h,08bh,09eh,09dh,09eh,096h,0dfh,08ch,09ah,0dfh,089h,09eh,0dfh,086h,0dfh,08bh	; 28f6
	defb 09ah,0dfh,09bh,09ah,095h,09eh,0dfh,09ah,093h,0dfh,08fh,09eh,08ch,090h,0dfh,099h	; 2906
	defb 08dh,09eh,091h,09ch,090h,0d1h,0f5h	; 2916
; mensaje 127: @ se hunde entre las aguas.
	defb 0bfh,0dfh,08ch,09ah,0dfh,097h,08ah,091h,09bh,09ah,0dfh,09ah,091h,08bh,08dh,09ah	; 291d
	defb 0dfh,093h,09eh,08ch,0dfh,09eh,098h,08ah,09eh,08ch,0d1h,0f5h	; 292d
; mensaje 128: Entre la maleza ves la hoja de una pala.
	defb 0bah,091h,08bh,08dh,09ah,0dfh,093h,09eh,0dfh,092h,09eh,093h,09ah,085h,09eh,0dfh	; 2939
	defb 089h,09ah,08ch,0dfh,093h,09eh,0dfh,097h,090h,095h,09eh,0dfh,09bh,09ah,0dfh,08ah	; 2949
	defb 091h,09eh,0dfh,08fh,09eh,093h,09eh,0d1h,0f5h	; 2959
; mensaje 129: Tropiezas y te desnucas.
	defb 0abh,08dh,090h,08fh,096h,09ah,085h,09eh,08ch,0dfh,086h,0dfh,08bh,09ah,0dfh,09bh	; 2962
	defb 09ah,08ch,091h,08ah,09ch,09eh,08ch,0d1h,0f5h	; 2972
; mensaje 130: Xtabai lo coge y se aparta prudentemente.
	defb 0a7h,08bh,09eh,09dh,09eh,096h,0dfh,093h,090h,0dfh,09ch,090h,098h,09ah,0dfh,086h	; 297b
	defb 0dfh,08ch,09ah,0dfh,09eh,08fh,09eh,08dh,08bh,09eh,0dfh,08fh,08dh,08ah,09bh,09ah	; 298b
	defb 091h,08bh,09ah,092h,09ah,091h,08bh,09ah,0d1h,0f5h	; 299b
; mensaje 131: {12}{11}Sin protección en el Sakbe, la selva se cierra.
	defb 0f3h,0f4h,0ach,096h,091h,0dfh,08fh,08dh,090h,08bh,09ah,09ch,09ch,096h,0e7h,091h	; 29a5
	defb 0dfh,09ah,091h,0dfh,09ah,093h,0dfh,0ach,09eh,094h,09dh,09ah,0d3h,0dfh,093h,09eh	; 29b5
	defb 0dfh,08ch,09ah,093h,089h,09eh,0dfh,08ch,09ah,0dfh,09ch,096h,09ah,08dh,08dh,09eh	; 29c5
	defb 0d1h,0f5h	; 29d5
; mensaje 132: No puedes pasar si no me das tu objeto más preciado
	defb 0b1h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,08fh,09eh,08ch,09eh,08dh,0dfh	; 29d7
	defb 08ch,096h,0dfh,091h,090h,0dfh,092h,09ah,0dfh,09bh,09eh,08ch,0dfh,08bh,08ah,0dfh	; 29e7
	defb 090h,09dh,095h,09ah,08bh,090h,0dfh,092h,0eah,08ch,0dfh,08fh,08dh,09ah,09ch,096h	; 29f7
	defb 09eh,09bh,090h,0f5h	; 2a07
; mensaje 133: No alcanzas a ver el fondo.
	defb 0b1h,090h,0dfh,09eh,093h,09ch,09eh,091h,085h,09eh,08ch,0dfh,09eh,0dfh,089h,09ah	; 2a0b
	defb 08dh,0dfh,09ah,093h,0dfh,099h,090h,091h,09bh,090h,0d1h,0f5h	; 2a1b
; mensaje 134: Lugar de reposo real excavado en piedra.
	defb 0b3h,08ah,098h,09eh,08dh,0dfh,09bh,09ah,0dfh,08dh,09ah,08fh,090h,08ch,090h,0dfh	; 2a27
	defb 08dh,09ah,09eh,093h,0dfh,09ah,087h,09ch,09eh,089h,09eh,09bh,090h,0dfh,09ah,091h	; 2a37
	defb 0dfh,08fh,096h,09ah,09bh,08dh,09eh,0d1h,0f5h	; 2a47
; mensaje 135: Hay siniestras sombras bajo las sucias aguas.
	defb 0b7h,09eh,086h,0dfh,08ch,096h,091h,096h,09ah,08ch,08bh,08dh,09eh,08ch,0dfh,08ch	; 2a50
	defb 090h,092h,09dh,08dh,09eh,08ch,0dfh,09dh,09eh,095h,090h,0dfh,093h,09eh,08ch,0dfh	; 2a60
	defb 08ch,08ah,09ch,096h,09eh,08ch,0dfh,09eh,098h,08ah,09eh,08ch,0d1h,0f5h	; 2a70
; mensaje 136: Son un nido de escorpiones.{12}{11}Furiosos te atacan.
	defb 0ach,090h,091h,0dfh,08ah,091h,0dfh,091h,096h,09bh,090h,0dfh,09bh,09ah,0dfh,09ah	; 2a7e
	defb 08ch,09ch,090h,08dh,08fh,096h,090h,091h,09ah,08ch,0d1h,0f3h,0f4h,0b9h,08ah,08dh	; 2a8e
	defb 096h,090h,08ch,090h,08ch,0dfh,08bh,09ah,0dfh,09eh,08bh,09eh,09ch,09eh,091h,0d1h	; 2a9e
	defb 0f5h	; 2aae
; mensaje 137: Frondoso árbol sagrado Maya.
	defb 0b9h,08dh,090h,091h,09bh,090h,08ch,090h,0dfh,0eah,08dh,09dh,090h,093h,0dfh,08ch	; 2aaf
	defb 09eh,098h,08dh,09eh,09bh,090h,0dfh,0b2h,09eh,086h,09eh,0d1h,0f5h	; 2abf
; mensaje 138: Antiguo lugar de sacrificios aún manchado de sangre.
	defb 0beh,091h,08bh,096h,098h,08ah,090h,0dfh,093h,08ah,098h,09eh,08dh,0dfh,09bh,09ah	; 2acc
	defb 0dfh,08ch,09eh,09ch,08dh,096h,099h,096h,09ch,096h,090h,08ch,0dfh,09eh,0e6h,091h	; 2adc
	defb 0dfh,092h,09eh,091h,09ch,097h,09eh,09bh,090h,0dfh,09bh,09ah,0dfh,08ch,09eh,091h	; 2aec
	defb 098h,08dh,09ah,0d1h,0f5h	; 2afc
; mensaje 139: Intentas meterlo pero no cabe en el estrecho orificio.
	defb 0b6h,091h,08bh,09ah,091h,08bh,09eh,08ch,0dfh,092h,09ah,08bh,09ah,08dh,093h,090h	; 2b01
	defb 0dfh,08fh,09ah,08dh,090h,0dfh,091h,090h,0dfh,09ch,09eh,09dh,09ah,0dfh,09ah,091h	; 2b11
	defb 0dfh,09ah,093h,0dfh,09ah,08ch,08bh,08dh,09ah,09ch,097h,090h,0dfh,090h,08dh,096h	; 2b21
	defb 099h,096h,09ch,096h,090h,0d1h,0f5h	; 2b31
; mensaje 140: El ídolo está en el orificio. 
	defb 0bah,093h,0dfh,0e8h,09bh,090h,093h,090h,0dfh,09ah,08ch,08bh,0eah,0dfh,09ah,091h	; 2b38
	defb 0dfh,09ah,093h,0dfh,090h,08dh,096h,099h,096h,09ch,096h,090h,0d1h,0dfh,0f5h	; 2b48
; mensaje 141: La ovejita espera dentro del círculo.
	defb 0b3h,09eh,0dfh,090h,089h,09ah,095h,096h,08bh,09eh,0dfh,09ah,08ch,08fh,09ah,08dh	; 2b57
	defb 09eh,0dfh,09bh,09ah,091h,08bh,08dh,090h,0dfh,09bh,09ah,093h,0dfh,09ch,0e8h,08dh	; 2b67
	defb 09ch,08ah,093h,090h,0d1h,0f5h	; 2b77
; mensaje 142: Llevas mucho peso, te ahogas.
	defb 0b3h,093h,09ah,089h,09eh,08ch,0dfh,092h,08ah,09ch,097h,090h,0dfh,08fh,09ah,08ch	; 2b7d
	defb 090h,0d3h,0dfh,08bh,09ah,0dfh,09eh,097h,090h,098h,09eh,08ch,0d1h,0f5h	; 2b8d
; mensaje 143: Sólo un dios te permitirá franquear el paso.
	defb 0ach,0e7h,093h,090h,0dfh,08ah,091h,0dfh,09bh,096h,090h,08ch,0dfh,08bh,09ah,0dfh	; 2b9b
	defb 08fh,09ah,08dh,092h,096h,08bh,096h,08dh,0eah,0dfh,099h,08dh,09eh,091h,08eh,08ah	; 2bab
	defb 09ah,09eh,08dh,0dfh,09ah,093h,0dfh,08fh,09eh,08ch,090h,0d1h,0f5h	; 2bbb
; mensaje 144: Xtabai se hace translúcida. Cuando te calmas, aparece de nuevo.
	defb 0a7h,08bh,09eh,09dh,09eh,096h,0dfh,08ch,09ah,0dfh,097h,09eh,09ch,09ah,0dfh,08bh	; 2bc8
	defb 08dh,09eh,091h,08ch,093h,0e6h,09ch,096h,09bh,09eh,0d1h,0dfh,0bch,08ah,09eh,091h	; 2bd8
	defb 09bh,090h,0dfh,08bh,09ah,0dfh,09ch,09eh,093h,092h,09eh,08ch,0d3h,0dfh,09eh,08fh	; 2be8
	defb 09eh,08dh,09ah,09ch,09ah,0dfh,09bh,09ah,0dfh,091h,08ah,09ah,089h,090h,0d1h,0f5h	; 2bf8
; mensaje 145: Xtabai te sonrie agradecida.
	defb 0a7h,08bh,09eh,09dh,09eh,096h,0dfh,08bh,09ah,0dfh,08ch,090h,091h,08dh,096h,09ah	; 2c08
	defb 0dfh,09eh,098h,08dh,09eh,09bh,09ah,09ch,096h,09bh,09eh,0d1h,0f5h	; 2c18
; mensaje 146: Xtabai te mira con extrañeza.
	defb 0a7h,08bh,09eh,09dh,09eh,096h,0dfh,08bh,09ah,0dfh,092h,096h,08dh,09eh,0dfh,09ch	; 2c25
	defb 090h,091h,0dfh,09ah,087h,08bh,08dh,09eh,0e5h,09ah,085h,09eh,0d1h,0f5h	; 2c35
; mensaje 147: Has entrado mediante una clave falsa.{12}{11}
	defb 0b7h,09eh,08ch,0dfh,09ah,091h,08bh,08dh,09eh,09bh,090h,0dfh,092h,09ah,09bh,096h	; 2c43
	defb 09eh,091h,08bh,09ah,0dfh,08ah,091h,09eh,0dfh,09ch,093h,09eh,089h,09ah,0dfh,099h	; 2c53
	defb 09eh,093h,08ch,09eh,0d1h,0f3h,0f4h,0f5h	; 2c63
; mensaje 148: Son muchas y muy rápidas.
	defb 0ach,090h,091h,0dfh,092h,08ah,09ch,097h,09eh,08ch,0dfh,086h,0dfh,092h,08ah,086h	; 2c6b
	defb 0dfh,08dh,0eah,08fh,096h,09bh,09eh,08ch,0d1h,0f5h	; 2c7b

; ===== LOS MENSAJES: donde esta cada texto =====
DATA_mensajes:
; donde empieza cada uno
	defw 016e5h,01789h,017b5h,017dfh,017eeh,01815h,01850h,01886h	; 2c85
	defw 018b9h,018e1h,018f1h,018fdh,01911h,0192ah,01934h,0194fh	; 2c95
	defw 0196eh,01990h,019a3h,019c1h,019f6h,01a29h,01a46h,01a62h	; 2ca5
	defw 01a86h,01ab0h,01ad4h,01af0h,01b16h,01b28h,01b41h,01b5fh	; 2cb5
	defw 01b98h,01bb2h,01bd8h,01bedh,01bfdh,01c2eh,01c4ah,01c80h	; 2cc5
	defw 01c97h,01cb9h,01ccdh,01ce1h,01d2eh,01d71h,01d96h,01dbdh	; 2cd5
	defw 01dd8h,01e0dh,01e3bh,01e50h,01e5dh,01e80h,01e94h,01ed0h	; 2ce5
	defw 01eefh,01f08h,01f32h,01f5ah,01f78h,01f87h,01f98h,01fbch	; 2cf5
	defw 01fe0h,01ff3h,0201dh,02032h,02044h,02061h,0207eh,02097h	; 2d05
	defw 020d9h,020fch,02121h,02150h,0217bh,02191h,021d8h,0221ah	; 2d15
	defw 02238h,0225dh,02271h,02298h,022a2h,022b6h,022c0h,022d4h	; 2d25
	defw 022ebh,0233dh,0235eh,02372h,02398h,023a4h,023bfh,023e0h	; 2d35
	defw 023feh,0241ch,02441h,0245bh,02470h,0248eh,024b8h,02588h	; 2d45
	defw 025afh,025cch,025e0h,025fah,0262ah,0264fh,02661h,02671h	; 2d55
	defw 0268fh,026a9h,026beh,0272bh,02748h,0276bh,027adh,027f1h	; 2d65
	defw 02807h,0281ah,02833h,02842h,02853h,02889h,028f6h,0291dh	; 2d75
	defw 02939h,02962h,0297bh,029a5h,029d7h,02a0bh,02a27h,02a50h	; 2d85
	defw 02a7eh,02aafh,02acch,02b01h,02b38h,02b57h,02b7dh,02b9bh	; 2d95
	defw 02bc8h,02c08h,02c25h,02c43h,02c6bh	; 2da5

; ===== LOS OBJETOS: los textos, con los bits al reves =====
DATA_nombres_de_objetos_0:
; objeto 0: una balsa
	defb 08ah,091h,09eh,0dfh,09dh,09eh,093h,08ch,09eh,0f5h	; 2daf
; objeto 1: una barca
	defb 08ah,091h,09eh,0dfh,09dh,09eh,08dh,09ch,09eh,0f5h	; 2db9
; objeto 2: un manojo de cañas encendidas.
	defb 08ah,091h,0dfh,092h,09eh,091h,090h,095h,090h,0dfh,09bh,09ah,0dfh,09ch,09eh,0e5h	; 2dc3
	defb 09eh,08ch,0dfh,09ah,091h,09ch,09ah,091h,09bh,096h,09bh,09eh,08ch,0d1h,0f5h	; 2dd3
; objeto 3: un manojo de cañas.
	defb 08ah,091h,0dfh,092h,09eh,091h,090h,095h,090h,0dfh,09bh,09ah,0dfh,09ch,09eh,0e5h	; 2de2
	defb 09eh,08ch,0d1h,0f5h	; 2df2
; objeto 4: una mesa.
	defb 08ah,091h,09eh,0dfh,092h,09ah,08ch,09eh,0d1h,0f5h	; 2df6
; objeto 5: un Idolo de barro.
	defb 08ah,091h,0dfh,0b6h,09bh,090h,093h,090h,0dfh,09bh,09ah,0dfh,09dh,09eh,08dh,08dh	; 2e00
	defb 090h,0d1h,0f5h	; 2e10
; objeto 6: un Idolo de basalto
	defb 08ah,091h,0dfh,0b6h,09bh,090h,093h,090h,0dfh,09bh,09ah,0dfh,09dh,09eh,08ch,09eh	; 2e13
	defb 093h,08bh,090h,0f5h	; 2e23
; objeto 7: una botella.
	defb 08ah,091h,09eh,0dfh,09dh,090h,08bh,09ah,093h,093h,09eh,0d1h,0f5h	; 2e27
; objeto 8: un cajón.
	defb 08ah,091h,0dfh,09ch,09eh,095h,0e7h,091h,0d1h,0f5h	; 2e34
; objeto 9: un agujero en el techo.
	defb 08ah,091h,0dfh,09eh,098h,08ah,095h,09ah,08dh,090h,0dfh,09ah,091h,0dfh,09ah,093h	; 2e3e
	defb 0dfh,08bh,09ah,09ch,097h,090h,0d1h,0f5h	; 2e4e
; objeto 10: un cazo.
	defb 08ah,091h,0dfh,09ch,09eh,085h,090h,0d1h,0f5h	; 2e56
; objeto 11: un cuchillo ceremonial.
	defb 08ah,091h,0dfh,09ch,08ah,09ch,097h,096h,093h,093h,090h,0dfh,09ch,09ah,08dh,09ah	; 2e5f
	defb 092h,090h,091h,096h,09eh,093h,0d1h,0f5h	; 2e6f
; objeto 12: un mango de una pala.
	defb 08ah,091h,0dfh,092h,09eh,091h,098h,090h,0dfh,09bh,09ah,0dfh,08ah,091h,09eh,0dfh	; 2e77
	defb 08fh,09eh,093h,09eh,0d1h,0f5h	; 2e87
; objeto 13: una caracola.
	defb 08ah,091h,09eh,0dfh,09ch,09eh,08dh,09eh,09ch,090h,093h,09eh,0d1h,0f5h	; 2e8d
; objeto 14: una hoja de una pala
	defb 08ah,091h,09eh,0dfh,097h,090h,095h,09eh,0dfh,09bh,09ah,0dfh,08ah,091h,09eh,0dfh	; 2e9b
	defb 08fh,09eh,093h,09eh,0f5h	; 2eab
; objeto 15: un trozo de soga
	defb 08ah,091h,0dfh,08bh,08dh,090h,085h,090h,0dfh,09bh,09ah,0dfh,08ch,090h,098h,09eh	; 2eb0
	defb 0f5h	; 2ec0
; objeto 16: un fondo de botella
	defb 08ah,091h,0dfh,099h,090h,091h,09bh,090h,0dfh,09bh,09ah,0dfh,09dh,090h,08bh,09ah	; 2ec1
	defb 093h,093h,09eh,0f5h	; 2ed1
; objeto 17: una oveja atada con una cuerda
	defb 08ah,091h,09eh,0dfh,090h,089h,09ah,095h,09eh,0dfh,09eh,08bh,09eh,09bh,09eh,0dfh	; 2ed5
	defb 09ch,090h,091h,0dfh,08ah,091h,09eh,0dfh,09ch,08ah,09ah,08dh,09bh,09eh,0f5h	; 2ee5
; objeto 18: una oveja
	defb 08ah,091h,09eh,0dfh,090h,089h,09ah,095h,09eh,0f5h	; 2ef4
; objeto 19: una plomada
	defb 08ah,091h,09eh,0dfh,08fh,093h,090h,092h,09eh,09bh,09eh,0f5h	; 2efe
; objeto 20: un Idolo dorado
	defb 08ah,091h,0dfh,0b6h,09bh,090h,093h,090h,0dfh,09bh,090h,08dh,09eh,09bh,090h,0f5h	; 2f0a
; objeto 21: un montón de raices secas
	defb 08ah,091h,0dfh,092h,090h,091h,08bh,0e7h,091h,0dfh,09bh,09ah,0dfh,08dh,09eh,096h	; 2f1a
	defb 09ch,09ah,08ch,0dfh,08ch,09ah,09ch,09eh,08ch,0f5h	; 2f2a
; objeto 22: un manojo de raices ardiendo
	defb 08ah,091h,0dfh,092h,09eh,091h,090h,095h,090h,0dfh,09bh,09ah,0dfh,08dh,09eh,096h	; 2f34
	defb 09ch,09ah,08ch,0dfh,09eh,08dh,09bh,096h,09ah,091h,09bh,090h,0f5h	; 2f44
; objeto 23: una pala
	defb 08ah,091h,09eh,0dfh,08fh,09eh,093h,09eh,0f5h	; 2f51
; objeto 24: una escalera
	defb 08ah,091h,09eh,0dfh,09ah,08ch,09ch,09eh,093h,09ah,08dh,09eh,0f5h	; 2f5a

; ===== LOS OBJETOS: donde esta cada texto =====
DATA_nombres_de_objetos:
; donde empieza cada uno
	defw 02dafh,02db9h,02dc3h,02de2h,02df6h,02e00h,02e13h,02e27h	; 2f67
	defw 02e34h,02e3eh,02e56h,02e5fh,02e77h,02e8dh,02e9bh,02eb0h	; 2f77
	defw 02ec1h,02ed5h,02ef4h,02efeh,02f0ah,02f1ah,02f34h,02f51h	; 2f87
	defw 02f5ah	; 2f97

; ===== LAS LOCALIDADES: los textos, con los bits al reves =====
DATA_localidades_0:
; localidad 0: **************************************** /  /         TEMPLOS SAGRADOS II PARTE /         ======================== /  /        Dirección:
; Andrés Samudio /  /               Programación: /  /            Juan Luis Cervera /  /            Juan Manuel Medina /  /                
; Gráficos: /  /            José Luis Masmano /  /              Carlos Marqués /  /                Paco Zarco /  / 
; **************************************** / 
	defb 0dfh,07eh,07eh,07eh,07eh,07eh,07eh,07eh,07eh,0f2h,0f2h,07fh,019h,0dfh,0abh,0bah	; 2f99
	defb 0b2h,0afh,0b3h,0b0h,0ach,0dfh,022h,0b8h,0adh,0beh,0bbh,0b0h,0ach,0dfh,0b6h,0b6h	; 2fa9
	defb 0dfh,0afh,0beh,0adh,0abh,0bah,0f2h,07fh,019h,0dfh,079h,079h,079h,079h,0c2h,0c2h	; 2fb9
	defb 0c2h,0c2h,0f2h,0f2h,07fh,019h,0bbh,096h,041h,09ch,05ch,027h,0c5h,0dfh,0beh,091h	; 2fc9
	defb 09bh,08dh,0e9h,043h,0ach,09eh,034h,021h,090h,0f2h,0f2h,07fh,07fh,019h,019h,0afh	; 2fd9
	defb 03ah,098h,01eh,092h,09eh,05ch,027h,0c5h,0f2h,0f2h,07fh,07fh,0dfh,0b5h,08ah,064h	; 2fe9
	defb 0dfh,0b3h,08ah,096h,043h,0bch,067h,089h,067h,09eh,0f2h,0f2h,07fh,07fh,0dfh,0b5h	; 2ff9
	defb 08ah,064h,0dfh,0b2h,064h,08ah,09ah,052h,0b2h,053h,04ch,09eh,0f2h,0f2h,07fh,07fh	; 3009
	defb 07fh,0dfh,0b8h,08dh,0eah,099h,033h,05ah,0c5h,0f2h,0f2h,07fh,07fh,0dfh,0b5h,05ah	; 3019
	defb 0e9h,0dfh,0b3h,08ah,096h,043h,0b2h,062h,092h,064h,090h,0f2h,0f2h,07fh,07fh,019h	; 3029
	defb 0dfh,0bch,063h,093h,06bh,0b2h,063h,040h,0e9h,08ch,0f2h,0f2h,07fh,07fh,07fh,0afh	; 3039
	defb 051h,069h,0a5h,063h,025h,0f2h,0f2h,0dfh,07eh,07eh,07eh,07eh,07eh,07eh,07eh,07eh	; 3049
	defb 0f2h,0f5h	; 3059
; localidad 1: 
	defb 0f5h	; 305b
; localidad 2: 
	defb 0f5h	; 305c
; localidad 3: 
	defb 0f5h	; 305d
; localidad 4: 
	defb 0f5h	; 305e
; localidad 5: 
	defb 0f5h	; 305f
; localidad 6: 
	defb 0f5h	; 3060
; localidad 7: ¡Estás muerto!
	defb 0eeh,054h,042h,043h,034h,067h,002h,0deh,0f5h	; 3061
; localidad 8: 
	defb 0f5h	; 306a
; localidad 9: Te hayas encaramado sobre el techo de la caseta
	defb 0abh,060h,097h,03eh,070h,066h,09ch,063h,09eh,092h,05eh,069h,023h,09dh,041h,075h	; 306b
	defb 055h,047h,069h,09bh,07bh,09ch,062h,09ah,02eh,0f5h	; 307b
; localidad 10: El agua es fría y está rizada por la brisa. Escasa vegetación la rodea
	defb 0bah,052h,09eh,04eh,06ah,06eh,099h,08dh,0e8h,06ah,086h,07ch,0dfh,035h,085h,06dh	; 3085
	defb 077h,093h,06ah,038h,016h,061h,0dfh,054h,09ch,062h,06ah,089h,00eh,09ah,02eh,05ch	; 3095
	defb 027h,076h,03ah,057h,09eh,0f5h	; 30a5
; localidad 11: Te encuentras rodeado de juncos y cañas de todo tipo
	defb 0abh,09ah,06ch,03ch,066h,059h,070h,03ah,057h,05eh,078h,095h,01bh,09ch,06bh,056h	; 30ab
	defb 04ah,0e5h,062h,072h,002h,09bh,069h,04fh,00ch,0f5h	; 30bb
; localidad 12: Estás en la zona pantanosa que rodea la laguna de Macanxoc. Sólo juncos y cañas resisten el inclemente sol
	defb 054h,042h,08ch,06ch,076h,085h,05fh,06ah,08fh,064h,08bh,064h,05ah,09eh,071h,0dfh	; 30c5
	defb 03ah,057h,09eh,076h,02dh,04eh,091h,07ah,0b2h,051h,064h,087h,090h,09ch,049h,0ach	; 30d5
	defb 0e7h,093h,069h,095h,01bh,09ch,06bh,056h,04ah,0e5h,070h,08dh,068h,016h,08bh,066h	; 30e5
	defb 075h,04ch,09ch,093h,037h,066h,06fh,023h,093h,0f5h	; 30f5
; localidad 13: Esta parte de Cobá está muy deteriorada. Enormes bloques marcan lo que antaño fueran paredes. Al Norte hay una casucha de madera
	defb 054h,08bh,06ah,08fh,063h,055h,072h,0bch,013h,0eah,07ch,0dfh,034h,056h,057h,08bh	; 30ff
	defb 067h,096h,05bh,06dh,049h,0bah,091h,05bh,092h,06eh,09dh,046h,040h,06eh,092h,063h	; 310f
	defb 09ch,064h,0dfh,046h,071h,0dfh,064h,02eh,0e5h,069h,02ch,067h,064h,0dfh,08fh,063h	; 311f
	defb 053h,068h,049h,0beh,052h,0b1h,05bh,06fh,097h,03eh,07dh,09ch,062h,08ah,047h,07ah	; 312f
	defb 092h,05eh,067h,09eh,0f5h	; 313f
; localidad 14: La lomita no es un fenómeno geológico natural. Parece haber sido apilada por los primitivos habitantes. Escasa vegetación cubre sus flancos
	defb 0b3h,06ah,046h,092h,012h,06ah,091h,069h,068h,074h,099h,066h,0e7h,092h,066h,069h	; 3144
	defb 098h,09ah,090h,093h,0e7h,098h,033h,069h,091h,09eh,03dh,08dh,065h,049h,0afh,063h	; 3154
	defb 031h,060h,097h,058h,067h,0dfh,08ch,048h,069h,09eh,04dh,093h,06dh,077h,093h,06bh	; 3164
	defb 08fh,035h,000h,04fh,089h,06bh,097h,058h,012h,064h,08bh,068h,049h,054h,09ch,062h	; 3174
	defb 06ah,089h,00eh,09ah,02eh,05ch,0e7h,050h,03ch,038h,060h,045h,043h,099h,093h,064h	; 3184
	defb 09ch,05ah,0f5h	; 3194
; localidad 15: Esta casucha ha permanecido abandonada por varios años. A través del roto tejado se ve el cielo. Cerca a una pared hay una mesa de trabajo
	defb 054h,08bh,06ah,09ch,062h,08ah,047h,06ah,097h,06ah,08fh,067h,092h,064h,09ah,05ch	; 3197
	defb 09bh,069h,058h,064h,09bh,05fh,06dh,077h,089h,063h,096h,06bh,09eh,0e5h,05ah,049h	; 31a7
	defb 030h,059h,024h,0e9h,043h,057h,052h,03ah,08bh,069h,055h,095h,05eh,090h,073h,089h	; 31b7
	defb 09ah,075h,05ch,036h,05dh,0dfh,0bch,067h,09ch,06ah,09eh,07dh,08fh,063h,053h,0dfh	; 31c7
	defb 097h,03eh,07dh,092h,068h,07ah,059h,058h,009h,090h,0f5h	; 31d7
; localidad 16: Desde aquí puedes ver una parte del complejo de Cobá. Al Noroeste, están la Pirámide y el Palacete. Más cerca está la Plaza Central y hacia
; el Este y Oeste, las lagunetas
	defb 0bbh,068h,09bh,060h,09eh,040h,0e8h,0dfh,04bh,053h,06eh,089h,067h,07dh,08fh,063h	; 31e2
	defb 06fh,057h,052h,025h,092h,010h,03fh,078h,0bch,013h,0eah,049h,0beh,052h,0b1h,05bh	; 31f2
	defb 090h,068h,055h,0d3h,07ch,091h,076h,0afh,039h,0eah,092h,048h,060h,086h,075h,0afh	; 3202
	defb 065h,051h,09ah,055h,049h,0b2h,0eah,043h,09ch,067h,04ah,07ch,076h,0afh,02dh,085h	; 3212
	defb 06ah,0bch,066h,059h,065h,0dfh,056h,015h,05ch,09eh,075h,054h,06fh,056h,0b0h,068h	; 3222
	defb 055h,044h,093h,070h,02dh,04eh,091h,004h,062h,0f5h	; 3232
; localidad 17: Estás en un pasadizo descendente, obviamente artificial
	defb 054h,042h,08ch,06ch,074h,08fh,062h,05eh,096h,085h,069h,09bh,068h,09ch,066h,09bh	; 323c
	defb 066h,055h,044h,013h,006h,09eh,092h,066h,06fh,063h,04fh,01ch,05ch,065h,0f5h	; 324c
; localidad 18: Estás en un minúsculo nicho, apenas puedes moverte
	defb 054h,042h,08ch,06ch,074h,092h,04ch,0e6h,08ch,03ch,093h,069h,00bh,047h,090h,044h	; 325b
	defb 09eh,08fh,066h,070h,04bh,053h,06eh,026h,089h,067h,055h,0f5h	; 326b
; localidad 19: En esta zona hay bloques por todas partes pero lo que llama la atención es una imponente estela Maya
	defb 0bah,050h,068h,08bh,06ah,085h,05fh,06ah,015h,056h,09dh,046h,040h,068h,077h,002h	; 3277
	defb 09bh,070h,08fh,063h,08bh,06eh,08fh,067h,069h,046h,071h,0dfh,03bh,09eh,092h,09eh	; 3287
	defb 076h,09eh,08bh,066h,05ch,0e7h,050h,068h,07dh,005h,08fh,05fh,066h,06fh,068h,055h	; 3297
	defb 093h,06ah,0b2h,03eh,09eh,0f5h	; 32a7
; localidad 20: Esta explanada sirvió de mercado pero ahora solo quedan las rocas del suelo. Hacia el Norte quedan los restos de un palacete
	defb 054h,08bh,06ah,014h,010h,064h,06dh,0dfh,08ch,039h,006h,0e7h,072h,092h,067h,09ch	; 32ad
	defb 05eh,069h,08fh,067h,069h,09eh,097h,05bh,06ah,023h,046h,071h,09bh,064h,003h,070h	; 32bd
	defb 03ah,09ch,070h,057h,052h,045h,036h,05dh,0dfh,0b7h,09eh,05ch,09eh,075h,0b1h,05bh	; 32cd
	defb 055h,071h,09bh,064h,003h,06bh,08dh,068h,08bh,06bh,057h,074h,08fh,065h,051h,09ah	; 32dd
	defb 055h,0f5h	; 32ed
; localidad 21: Esta estancia del palacete es la única que conserva el techo. En la semipenumbra ves una puerta a cada lado y al frente una pared de enormes
; bloques
	defb 054h,08bh,06ah,068h,08bh,064h,05ch,06ah,057h,052h,08fh,065h,051h,09ah,06fh,068h	; 32ef
	defb 076h,0e6h,00bh,04ah,071h,0dfh,09ch,05fh,08ch,067h,089h,09eh,075h,055h,047h,05dh	; 32ff
	defb 0dfh,0bah,091h,076h,08ch,037h,096h,08fh,066h,08ah,092h,038h,06ah,089h,068h,07dh	; 330f
	defb 04bh,067h,08bh,06ah,06ah,09ch,06dh,003h,05eh,069h,056h,065h,0dfh,099h,08dh,066h	; 331f
	defb 055h,07dh,08fh,063h,053h,072h,066h,05bh,092h,06eh,09dh,046h,040h,068h,0f5h	; 332f
; localidad 22: En este lugar, de oscuros rincones y bajo techo, hay una atmósfera mágica y terrible
	defb 0bah,050h,068h,06fh,01dh,098h,063h,0d3h,072h,05ah,03ch,08dh,06bh,08dh,04ch,09ch	; 333e
	defb 05fh,06eh,056h,09dh,009h,069h,055h,047h,090h,044h,097h,03eh,07dh,09eh,08bh,092h	; 334e
	defb 0e7h,08ch,099h,067h,06ah,00dh,098h,033h,06ah,056h,08bh,067h,035h,09dh,093h,09ah	; 335e
	defb 0f5h	; 336e
; localidad 23: Es un recinto cerrado por tres de sus lados. El suelo es de roca pura y en el centro destaca un círculo
	defb 054h,074h,041h,05ch,091h,08bh,069h,09ch,067h,08dh,05eh,090h,077h,059h,068h,072h	; 336f
	defb 045h,043h,093h,05eh,05ah,049h,0bah,052h,045h,036h,069h,068h,072h,03ah,09ch,06ah	; 337f
	defb 04bh,08dh,06ah,086h,06ch,075h,09ch,066h,059h,069h,09bh,068h,08bh,051h,09eh,074h	; 338f
	defb 09ch,0e8h,08dh,03ch,046h,0f5h	; 339f
; localidad 24: La explanada central llega hasta la gran pirámide. Al Sur queda una altísima pared y al Norte el Palacete
	defb 0b3h,06ah,014h,010h,064h,06dh,0dfh,09ch,066h,059h,065h,0dfh,03bh,00eh,06ah,097h	; 33a5
	defb 062h,02eh,076h,098h,08dh,064h,0dfh,04dh,08dh,0eah,000h,057h,049h,0beh,052h,008h	; 33b5
	defb 08dh,071h,09bh,09eh,07dh,065h,08bh,0e8h,028h,092h,06ah,08fh,063h,053h,0dfh,056h	; 33c5
	defb 065h,0dfh,0b1h,05bh,055h,075h,0afh,065h,051h,09ah,055h,0f5h	; 33d5
; localidad 25: Los nichos y las plataformas de esta estancia sugieren que fue un lugar de reposo
	defb 0b3h,06bh,00bh,047h,06bh,056h,093h,070h,08fh,02dh,02eh,099h,05bh,092h,062h,072h	; 33e1
	defb 068h,08bh,06ah,068h,08bh,064h,05ch,06ah,045h,098h,096h,067h,066h,071h,0dfh,02ch	; 33f1
	defb 09ah,074h,01dh,098h,063h,072h,041h,08fh,05ah,090h,0f5h	; 3401
; localidad 26: Llegas a una terraza a media altura de la pirámide. En la pared están grabados varios moluscos y otra fauna marina
	defb 0b3h,093h,00eh,070h,09eh,07dh,08bh,067h,01eh,085h,06ah,06ah,092h,053h,096h,06ah	; 340c
	defb 065h,03dh,08dh,06ah,09bh,07bh,04dh,08dh,0eah,000h,057h,049h,0bah,091h,076h,08fh	; 341c
	defb 063h,053h,07ch,050h,098h,08dh,058h,05eh,06bh,089h,063h,096h,06bh,026h,01dh,08ch	; 342c
	defb 09ch,06bh,056h,090h,059h,06ah,099h,09eh,01bh,06ah,092h,063h,04ch,09eh,0f5h	; 343c
; localidad 27: En lo alto de las ruinas de Cobá. Hacia el Sur se extiende la laguna de Sacakal y al Este y tras las ruinas, la de Macanxoc. Lo demás es
; selva
	defb 0bah,050h,093h,069h,065h,08bh,078h,093h,070h,08dh,08ah,04ch,062h,072h,0bch,013h	; 344b
	defb 0eah,049h,0b7h,09eh,05ch,09eh,075h,008h,08dh,073h,014h,04fh,066h,09bh,07bh,02dh	; 345b
	defb 04eh,091h,07ah,0ach,051h,09eh,094h,065h,0dfh,056h,065h,0dfh,054h,06fh,056h,059h	; 346b
	defb 070h,093h,070h,08dh,08ah,04ch,062h,044h,093h,07ah,0b2h,051h,064h,087h,090h,09ch	; 347b
	defb 049h,0b3h,069h,057h,00dh,043h,06eh,08ch,036h,089h,09eh,0f5h	; 348b
; localidad 28: Algunas piedras, invadidas por la selva, marcan las antiguas paredes. Al Norte queda la pirámide, al Sur la laguna y al Este la única entrada
; a una explanada
	defb 0beh,093h,04eh,091h,070h,04dh,053h,08dh,062h,044h,04ch,089h,05eh,048h,062h,077h	; 3497
	defb 093h,06ah,08ch,036h,089h,09eh,044h,092h,063h,09ch,064h,003h,070h,064h,04fh,04eh	; 34a7
	defb 070h,08fh,063h,053h,068h,049h,0beh,052h,0b1h,05bh,055h,071h,09bh,09eh,076h,04dh	; 34b7
	defb 08dh,0eah,000h,057h,044h,065h,0dfh,008h,08dh,076h,02dh,04eh,091h,06ah,056h,065h	; 34c7
	defb 0dfh,054h,08bh,07bh,0e6h,00bh,04ah,06ch,059h,06dh,029h,07dh,014h,010h,064h,06dh	; 34d7
	defb 0f5h	; 34e7
; localidad 29: La orillas de esta laguneta, rodeada por fuertes juncos de totora, son menos fangosas
	defb 0b3h,06ah,05bh,096h,03bh,062h,072h,068h,08bh,06ah,02dh,04eh,091h,09ah,02eh,044h	; 34e8
	defb 03ah,057h,06dh,077h,02ch,067h,08bh,06eh,095h,01bh,09ch,05ah,072h,002h,08bh,05bh	; 34f8
	defb 09eh,044h,08ch,05fh,0dfh,092h,066h,06bh,099h,064h,098h,05ah,062h,0f5h	; 3508
; localidad 30: De lo que antes fuera sitio de reposo real sólo queda un vacío nicho central
	defb 0bbh,060h,046h,071h,0dfh,064h,08bh,06eh,02ch,067h,06ah,028h,04fh,078h,041h,08fh	; 3516
	defb 05ah,069h,041h,065h,0dfh,08ch,0e7h,046h,071h,09bh,09eh,074h,089h,051h,0e8h,069h	; 3526
	defb 00bh,047h,069h,09ch,066h,059h,065h,0f5h	; 3536
; localidad 31: 
	defb 0f5h	; 353e
; localidad 32: Te encuentras en un pequeño espacio mortuorio
	defb 0abh,09ah,06ch,03ch,066h,059h,070h,066h,074h,08fh,09ah,040h,09ah,0e5h,069h,068h	; 353f
	defb 08fh,09eh,05ch,069h,092h,05bh,03dh,05bh,096h,090h,0f5h	; 354f
; localidad 33: Sobre el Sabke Real, calzada de piedra que va al Oeste
	defb 0ach,013h,041h,075h,0ach,058h,094h,060h,0adh,09ah,065h,044h,09ch,065h,085h,05eh	; 355a
	defb 07ah,04dh,053h,01eh,071h,0dfh,089h,06ah,065h,0dfh,0b0h,068h,055h,0f5h	; 356a
; localidad 34: El Sabke atraviesa ahora una pacífica zona boscosa
	defb 0bah,052h,0ach,058h,094h,060h,09eh,059h,024h,096h,068h,06ah,09eh,097h,05bh,09eh	; 3578
	defb 07dh,08fh,051h,0e8h,099h,033h,06ah,085h,05fh,06ah,09dh,05ah,09ch,05ah,09eh,0f5h	; 3588
; localidad 35: Frente a una piscina con agua sucia
	defb 0b9h,08dh,066h,06fh,09eh,07dh,04dh,08ch,05ch,091h,06ah,09ch,05fh,029h,04eh,06ah	; 3598
	defb 045h,05ch,09eh,0f5h	; 35a8
; localidad 36: En este lago de templadas aguas hay una fuerte corriente
	defb 0bah,050h,068h,06fh,02dh,098h,078h,055h,092h,010h,05eh,070h,09eh,04eh,070h,097h	; 35ac
	defb 03eh,07dh,02ch,067h,06fh,09ch,05bh,035h,066h,055h,0f5h	; 35bc
; localidad 37: Desde el Sabke, al fondo de un valle, se ve la mítica Chichén Itzá, meta final de tus aventuras.{12}{11}Pero eso será otra historia..
	defb 0bbh,068h,057h,075h,0ach,058h,094h,09ah,044h,065h,0dfh,099h,05fh,09bh,078h,08ah	; 35c7
	defb 050h,089h,065h,093h,09ah,0d3h,073h,089h,07bh,092h,0e8h,04fh,09ch,06ah,0bch,097h	; 35d7
	defb 096h,047h,0e9h,050h,0b6h,08bh,085h,0eah,044h,092h,004h,06ah,099h,04ch,065h,072h	; 35e7
	defb 03dh,043h,024h,066h,03dh,08dh,062h,0d1h,0f3h,0f4h,0afh,067h,069h,068h,069h,08ch	; 35f7
	defb 067h,0eah,0dfh,090h,059h,06ah,097h,016h,08bh,05bh,096h,061h,0d1h,0f5h	; 3607
; localidad 38: Estás en el lado Este de la Piscina
	defb 054h,042h,08ch,06ch,075h,093h,05eh,069h,054h,06fh,09bh,07bh,0afh,016h,05ch,091h	; 3615
	defb 09eh,0f5h	; 3625
; localidad 39: Está flanqueado por altas paredes rocosas llenas de matorrales
	defb 054h,042h,0dfh,099h,093h,064h,040h,09ah,05eh,090h,077h,065h,08bh,070h,08fh,063h	; 3627
	defb 053h,06eh,03ah,09ch,05ah,070h,03bh,066h,062h,072h,092h,09eh,08bh,05bh,08dh,065h	; 3637
	defb 068h,0f5h	; 3647
; localidad 40: Ves un profundo abismo
	defb 0a9h,068h,074h,08fh,03ah,02ch,091h,09bh,069h,058h,016h,026h,0f5h	; 3649
; localidad 41: 
	defb 0f5h	; 3656
; localidad 42: 
	defb 0f5h	; 3657
; localidad 43: 
	defb 0f5h	; 3658
; localidad 44: 
	defb 0f5h	; 3659
; localidad 45: LAGUNETA DE MACANXOC
	defb 0b3h,0beh,0b8h,0aah,0b1h,0bah,0abh,030h,02bh,0dfh,0b2h,0beh,02fh,0b1h,0a7h,0b0h	; 365a
	defb 0bch,0f5h	; 366a
; localidad 46: ORILLA
	defb 0b0h,0adh,0b6h,0b3h,0b3h,0beh,0f5h	; 366c
; localidad 47: PANTANO
	defb 0afh,0beh,0b1h,0abh,0beh,0b1h,0b0h,0f5h	; 3673
; localidad 48: RUINAS ESTE
	defb 0adh,0aah,0b6h,011h,0ach,0dfh,018h,0abh,0bah,0f5h	; 367b
; localidad 49: FRENTE A UN MONTICULO
	defb 0b9h,0adh,0bah,0b1h,0abh,0bah,0dfh,030h,0aah,0b1h,0dfh,0b2h,0b0h,0b1h,0abh,0b6h	; 3685
	defb 0bch,0aah,0b3h,0b0h,0f5h	; 3695
; localidad 50: CASA DE LOS EXCAVADORES
	defb 02fh,0ach,030h,02bh,0dfh,0b3h,0b0h,0ach,0dfh,0bah,0a7h,02fh,0a9h,0beh,0bbh,0b0h	; 369a
	defb 0adh,018h,0f5h	; 36aa
; localidad 51: SOBRE EL MONTICULO
	defb 0ach,0b0h,0bdh,0adh,0bah,0dfh,0bah,0b3h,0dfh,0b2h,0b0h,0b1h,0abh,0b6h,0bch,0aah	; 36ad
	defb 0b3h,0b0h,0f5h	; 36bd
; localidad 52: PASADIZO
	defb 0afh,0beh,022h,0bbh,0b6h,0a5h,0b0h,0f5h	; 36c0
; localidad 53: CAMARA
	defb 02fh,0b2h,0beh,0adh,0beh,0f5h	; 36c8
; localidad 54: RUINAS
	defb 0adh,0aah,0b6h,011h,0ach,0f5h	; 36ce
; localidad 55: PLAZA ESTE
	defb 0afh,0b3h,0beh,0a5h,030h,018h,0abh,0bah,0f5h	; 36d4
; localidad 56: SALON CUBIERTO
	defb 022h,0b3h,0b0h,0b1h,0dfh,0bch,0aah,0bdh,0b6h,0bah,0adh,0abh,0b0h,0f5h	; 36dd
; localidad 57: SALA DE RITOS
	defb 022h,0b3h,030h,02bh,0dfh,0adh,0b6h,0abh,0b0h,0ach,0f5h	; 36eb
; localidad 58: EXPLANADA DE SACRIFICIOS
	defb 0bah,0a7h,0afh,0b3h,0beh,011h,0bbh,030h,02bh,0dfh,022h,0bch,0adh,0b6h,0b9h,0b6h	; 36f6
	defb 0bch,0b6h,0b0h,0ach,0f5h	; 3706
; localidad 59: PLAZA OESTE
	defb 0afh,0b3h,0beh,0a5h,030h,0b0h,018h,0abh,0bah,0f5h	; 370b
; localidad 60: ESTANCIAS
	defb 018h,0abh,0beh,0b1h,0bch,0b6h,0beh,0ach,0f5h	; 3715
; localidad 61: DESCANSILLO
	defb 02bh,0ach,02fh,0b1h,0ach,0b6h,0b3h,0b3h,0b0h,0f5h	; 371e
; localidad 62: ARRIBA DE LA PIRAMIDE
	defb 0beh,0adh,0adh,0b6h,0bdh,030h,02bh,0dfh,0b3h,030h,0afh,0b6h,0adh,0beh,0b2h,0b6h	; 3728
	defb 02bh,0f5h	; 3738
; localidad 63: RUINAS OESTE
	defb 0adh,0aah,0b6h,011h,0ach,0dfh,0b0h,018h,0abh,0bah,0f5h	; 373a
; localidad 64: ORILLA DE SACAKAL
	defb 0b0h,0adh,0b6h,0b3h,0b3h,030h,02bh,0dfh,022h,02fh,0b4h,0beh,0b3h,0f5h	; 3745
; localidad 65: TUMBA VIOLADA
	defb 0abh,0aah,0b2h,0bdh,030h,0a9h,0b6h,0b0h,0b3h,0beh,0bbh,0beh,0f5h	; 3753
; localidad 66: 
	defb 0f5h	; 3760
; localidad 67: NICHO
	defb 0b1h,0b6h,0bch,0b7h,0b0h,0f5h	; 3761
; localidad 68: CAMINO DE SABKE
	defb 02fh,0b2h,0b6h,0b1h,0b0h,0dfh,02bh,0dfh,022h,0bdh,0b4h,0bah,0f5h	; 3767
; localidad 69: CAMINO DE SABKE
	defb 02fh,0b2h,0b6h,0b1h,0b0h,0dfh,02bh,0dfh,022h,0bdh,0b4h,0bah,0f5h	; 3774
; localidad 70: PISCINA
	defb 0afh,0b6h,0ach,0bch,0b6h,011h,0f5h	; 3781
; localidad 71: LAGUNA DE SACAKAL
	defb 0b3h,0beh,0b8h,0aah,0b1h,030h,02bh,0dfh,022h,02fh,0b4h,0beh,0b3h,0f5h	; 3788
; localidad 72: CAMINO DE SABKE
	defb 02fh,0b2h,0b6h,0b1h,0b0h,0dfh,02bh,0dfh,022h,0bdh,0b4h,0bah,0f5h	; 3796
; localidad 73: PISCINA
	defb 0afh,0b6h,0ach,0bch,0b6h,011h,0f5h	; 37a3
; localidad 74: CANALES
	defb 02fh,011h,0b3h,018h,0f5h	; 37aa
; localidad 75: CANALES
	defb 02fh,011h,0b3h,018h,0f5h	; 37af
; localidad 76: 
	defb 0f5h	; 37b4
; localidad 77: 
	defb 0f5h	; 37b5

; ===== LAS LOCALIDADES: donde esta cada texto =====
DATA_localidades:
; donde empieza cada uno
	defw 02f99h,0305bh,0305ch,0305dh,0305eh,0305fh,03060h,03061h	; 37b6
	defw 0306ah,0306bh,03085h,030abh,030c5h,030ffh,03144h,03197h	; 37c6
	defw 031e2h,0323ch,0325bh,03277h,032adh,032efh,0333eh,0336fh	; 37d6
	defw 033a5h,033e1h,0340ch,0344bh,03497h,034e8h,03516h,0353eh	; 37e6
	defw 0353fh,0355ah,03578h,03598h,035ach,035c7h,03615h,03627h	; 37f6
	defw 03649h,03656h,03657h,03658h,03659h,0365ah,0366ch,03673h	; 3806
	defw 0367bh,03685h,0369ah,036adh,036c0h,036c8h,036ceh,036d4h	; 3816
	defw 036ddh,036ebh,036f6h,0370bh,03715h,0371eh,03728h,0373ah	; 3826
	defw 03745h,03753h,03760h,03761h,03767h,03774h,03781h,03788h	; 3836
	defw 03796h,037a3h,037aah,037afh,037b4h,037b5h	; 3846
; desde 0: nada
	defb 0ffh	; 3852
; desde 1: nada
	defb 0ffh	; 3853
; desde 2: nada
	defb 0ffh	; 3854
; desde 3: nada
	defb 0ffh	; 3855
; desde 4: AB a 15
	defb 00ah,00fh,0ffh	; 3856
; desde 5: nada
	defb 0ffh	; 3859
; desde 6: nada
	defb 0ffh	; 385a
; desde 7: nada
	defb 0ffh	; 385b
; desde 8: nada
	defb 0ffh	; 385c
; desde 9: AB a 15
	defb 00ah,00fh,0ffh	; 385d
; desde 10: nada
	defb 0ffh	; 3860
; desde 11: O a 12, E a 10
	defb 004h,00ch,003h,00ah,0ffh	; 3861
; desde 12: O a 13, N a 12, S a 12, E a 11, NE a 12, NO a 12, SE a 12, SO a 12
	defb 004h,00dh,001h,00ch,002h,00ch,003h,00bh,005h,00ch,006h,00ch,007h,00ch,008h,00ch	; 3866
	defb 0ffh	; 3876
; desde 13: E a 12, S a 14, N a 15, O a 19, ENTRA a 15
	defb 003h,00ch,002h,00eh,001h,00fh,004h,013h,00bh,00fh,0ffh	; 3877
; desde 14: N a 13, AR a 16
	defb 001h,00dh,009h,010h,0ffh	; 3882
; desde 15: S a 13, SAL a 13, AB a 15, AR a 9
	defb 002h,00dh,00ch,00dh,00ah,00fh,009h,009h,0ffh	; 3887
; desde 16: AB a 14, ENTRA a 17
	defb 00ah,00eh,00bh,011h,0ffh	; 3890
; desde 17: SAL a 16, ENTRA a 18
	defb 00ch,010h,00bh,012h,0ffh	; 3895
; desde 18: SAL a 17
	defb 00ch,011h,0ffh	; 389a
; desde 19: N a 20, E a 13
	defb 001h,014h,003h,00dh,0ffh	; 389d
; desde 20: S a 19, N a 21, O a 24, ENTRA a 21
	defb 002h,013h,001h,015h,004h,018h,00bh,015h,0ffh	; 38a2
; desde 21: O a 25, S a 20, E a 35, ENTRA a 22, SAL a 20
	defb 004h,019h,002h,014h,003h,023h,00bh,016h,00ch,014h,0ffh	; 38ab
; desde 22: SAL a 21
	defb 00ch,015h,0ffh	; 38b6
; desde 23: O a 28
	defb 004h,01ch,0ffh	; 38b9
; desde 24: AR a 26, SO a 28, E a 20, N a 21, ENTRA a 21
	defb 009h,01ah,008h,01ch,003h,014h,001h,015h,00bh,015h,0ffh	; 38bc
; desde 25: E a 21
	defb 003h,015h,0ffh	; 38c7
; desde 26: AR a 27, AB a 24
	defb 009h,01bh,00ah,018h,0ffh	; 38ca
; desde 27: AB a 26
	defb 00ah,01ah,0ffh	; 38cf
; desde 28: E a 23, NE a 24, S a 29, O a 33
	defb 003h,017h,005h,018h,002h,01dh,004h,021h,0ffh	; 38d2
; desde 29: N a 28, AB a 29
	defb 001h,01ch,00ah,01dh,0ffh	; 38db
; desde 30: ENTRA a 32
	defb 00bh,020h,0ffh	; 38e0
; desde 31: nada
	defb 0ffh	; 38e3
; desde 32: SAL a 23
	defb 00ch,017h,0ffh	; 38e4
; desde 33: E a 28, O a 34
	defb 003h,01ch,004h,022h,0ffh	; 38e7
; desde 34: E a 33, O a 37
	defb 003h,021h,004h,025h,0ffh	; 38ec
; desde 35: O a 21
	defb 004h,015h,0ffh	; 38f1
; desde 36: nada
	defb 0ffh	; 38f4
; desde 37: E a 34
	defb 003h,022h,0ffh	; 38f5
; desde 38: nada
	defb 0ffh	; 38f8
; desde 39: nada
	defb 0ffh	; 38f9
; desde 40: nada
	defb 0ffh	; 38fa
; desde 41: nada
	defb 0ffh	; 38fb
; desde 42: nada
	defb 0ffh	; 38fc
; desde 43: nada
	defb 0ffh	; 38fd
; desde 44: nada
	defb 0ffh	; 38fe
; desde 45: nada
	defb 0ffh	; 38ff
; desde 46: nada
	defb 0ffh	; 3900
; desde 47: nada
	defb 0ffh	; 3901
; desde 48: nada
	defb 0ffh	; 3902
; desde 49: nada
	defb 0ffh	; 3903
; desde 50: nada
	defb 0ffh	; 3904
; desde 51: nada
	defb 0ffh	; 3905
; desde 52: nada
	defb 0ffh	; 3906
; desde 53: nada
	defb 0ffh	; 3907
; desde 54: nada
	defb 0ffh	; 3908
; desde 55: nada
	defb 0ffh	; 3909
; desde 56: nada
	defb 0ffh	; 390a
; desde 57: nada
	defb 0ffh	; 390b
; desde 58: nada
	defb 0ffh	; 390c
; desde 59: nada
	defb 0ffh	; 390d
; desde 60: nada
	defb 0ffh	; 390e
; desde 61: nada
	defb 0ffh	; 390f
; desde 62: nada
	defb 0ffh	; 3910
; desde 63: nada
	defb 0ffh	; 3911
; desde 64: nada
	defb 0ffh	; 3912
; desde 65: nada
	defb 0ffh	; 3913
; desde 66: nada
	defb 0ffh	; 3914
; desde 67: nada
	defb 0ffh	; 3915
; desde 68: nada
	defb 0ffh	; 3916
; desde 69: nada
	defb 0ffh	; 3917
; desde 70: nada
	defb 0ffh	; 3918
; desde 71: nada
	defb 0ffh	; 3919
; desde 72: nada
	defb 0ffh	; 391a
; desde 73: nada
	defb 0ffh	; 391b
; desde 74: nada
	defb 0ffh	; 391c
; desde 75: nada
	defb 0ffh	; 391d
; desde 76: nada
	defb 0ffh	; 391e
; desde 77: nada
	defb 0ffh	; 391f

; ===== LAS CONEXIONES: palabra y localidad =====
DATA_conexiones:
; donde empieza la de cada localidad
	defw 03852h,03853h,03854h,03855h,03856h,03859h,0385ah,0385bh	; 3920
	defw 0385ch,0385dh,03860h,03861h,03866h,03877h,03882h,03887h	; 3930
	defw 03890h,03895h,0389ah,0389dh,038a2h,038abh,038b6h,038b9h	; 3940
	defw 038bch,038c7h,038cah,038cfh,038d2h,038dbh,038e0h,038e3h	; 3950
	defw 038e4h,038e7h,038ech,038f1h,038f4h,038f5h,038f8h,038f9h	; 3960
	defw 038fah,038fbh,038fch,038fdh,038feh,038ffh,03900h,03901h	; 3970
	defw 03902h,03903h,03904h,03905h,03906h,03907h,03908h,03909h	; 3980
	defw 0390ah,0390bh,0390ch,0390dh,0390eh,0390fh,03910h,03911h	; 3990
	defw 03912h,03913h,03914h,03915h,03916h,03917h,03918h,03919h	; 39a0
	defw 0391ah,0391bh,0391ch,0391dh,0391eh,0391fh	; 39b0

; ===== EL NOMBRE Y EL ADJETIVO DE CADA OBJETO =====
DATA_palabras_de_objetos:
	defb 0ffh,0ffh	; 39bc
	defb 036h,0ffh	; 39be
	defb 04fh,0ffh	; 39c0
	defb 037h,0ffh	; 39c2
	defb 05bh,0ffh	; 39c4
	defb 03ah,046h	; 39c6
	defb 03ah,047h	; 39c8
	defb 03eh,0ffh	; 39ca
	defb 047h,0ffh	; 39cc
	defb 048h,0ffh	; 39ce
	defb 041h,0ffh	; 39d0
	defb 042h,0ffh	; 39d2
	defb 043h,0ffh	; 39d4
	defb 044h,0ffh	; 39d6
	defb 045h,0ffh	; 39d8
	defb 03dh,0ffh	; 39da
	defb 04bh,0ffh	; 39dc
	defb 0ffh,0ffh	; 39de
	defb 097h,0ffh	; 39e0
	defb 04ah,0ffh	; 39e2
	defb 03ah,048h	; 39e4
	defb 052h,0ffh	; 39e6
	defb 052h,0ffh	; 39e8
	defb 040h,0ffh	; 39ea
	defb 055h,0ffh	; 39ec

; ===== LO QUE PESA: bit 6, guarda cosas; bit 7, se puede poner =====
DATA_pesos:
	defb 001h,041h,001h,001h,07bh,001h,001h,001h,041h,041h,001h,001h,001h,001h,001h,001h	; 39ee
	defb 001h,001h,00ah,001h,001h,001h,001h,001h,00ah	; 39fe

; ===== LAS DIECISEIS CLASES DE CADA OBJETO, que pone el autor y mira HASAT (solo en la version 2) =====
DATA_clases_de_objetos:
; 3: la 14
; 5: la 13, la 15
; 6: la 13, la 15
; 7: la 15
; 8: la 13, la 15
; 9: la 13
; 10: la 13, la 15
; 11: la 13, la 15
; 12: la 13
; 15: la 15
; 16: la 13, la 15
; 19: la 15
; 20: la 13, la 15
; 21: la 13
; 22: la 13
	defb 000h,000h	; 3a07
	defb 000h,000h	; 3a09
	defb 000h,000h	; 3a0b
	defb 040h,000h	; 3a0d
	defb 000h,000h	; 3a0f
	defb 0a0h,000h	; 3a11
	defb 0a0h,000h	; 3a13
	defb 080h,000h	; 3a15
	defb 0a0h,000h	; 3a17
	defb 020h,000h	; 3a19
	defb 0a0h,000h	; 3a1b
	defb 0a0h,000h	; 3a1d
	defb 020h,000h	; 3a1f
	defb 000h,000h	; 3a21
	defb 000h,000h	; 3a23
	defb 080h,000h	; 3a25
	defb 0a0h,000h	; 3a27
	defb 000h,000h	; 3a29
	defb 000h,000h	; 3a2b
	defb 080h,000h	; 3a2d
	defb 0a0h,000h	; 3a2f
	defb 020h,000h	; 3a31
	defb 020h,000h	; 3a33
	defb 000h,000h	; 3a35
	defb 000h,000h	; 3a37

; ===== DONDE EMPIEZA CADA OBJETO: 252 en ninguna parte, 253 puesto, 254 encima =====
DATA_donde_empiezan:
; 0 una balsa: en ninguna parte
; 1 una barca: en ninguna parte
; 2 un manojo de cañas encendidas.: en ninguna parte
; 3 un manojo de cañas.: en ninguna parte
; 4 una mesa.: en ninguna parte
; 5 un Idolo de barro.: 18
; 6 un Idolo de basalto: 32
; 7 una botella.: 9
; 8 un cajón.: en ninguna parte
; 9 un agujero en el techo.: en ninguna parte
; 10 un cazo.: 22
; 11 un cuchillo ceremonial.: 22
; 12 un mango de una pala.: 25
; 13 una caracola.: 38
; 14 una hoja de una pala: en ninguna parte
; 15 un trozo de soga: 20
; 16 un fondo de botella: en ninguna parte
; 17 una oveja atada con una cuerda: en ninguna parte
; 18 una oveja: 18
; 19 una plomada: 8
; 20 un Idolo dorado: en ninguna parte
; 21 un montón de raices secas: en ninguna parte
; 22 un manojo de raices ardiendo: en ninguna parte
; 23 una pala: en ninguna parte
; 24 una escalera: en ninguna parte
	defb 0fch,0fch,0fch,0fch,0fch,012h,020h,009h,0fch,0fch,016h,016h,019h,026h,0fch,014h	; 3a39
	defb 0fch,0fch,012h,008h,0fch,0fch,0fch,0fch,0fch,0ffh	; 3a49
; 0, _ _: AT 0; WINDOW 1; WINAT 0,0; WINSIZE 31,53; CLS; CENTRE; DESC 0; ANYKEY; CLS; PROCESS 6; PROCESS 25; GOTO 10
	defb 000h,000h,04eh,001h,052h,000h,000h,06bh,01fh,035h,01dh,06dh,013h,000h,018h,01dh	; 3a53
	defb 04bh,006h,04bh,019h,025h,00ah,0ffh	; 3a63
; 0, _ _: ATGT 39; MES 0
	defb 002h,027h,04dh,000h,0ffh	; 3a6a
; 0, _ _: AT 7; ZERO 252; PICTURE 7; CLEAR 75; PROCESS 19; WINDOW 7; CLS; WINDOW 1; END
	defb 000h,007h,00bh,0fch,054h,007h,030h,04bh,04bh,013h,04eh,007h,01dh,04eh,001h,015h	; 3a6f
	defb 0ffh	; 3a7f
; 0, _ _: AT 7; DESC 7; ANYKEY; END
	defb 000h,007h,013h,007h,018h,015h,0ffh	; 3a80
; 0, _ _: CLEAR 0; NOTAT 30; NOTAT 17; NOTAT 18; SKIP 1
	defb 030h,000h,001h,01eh,001h,011h,001h,012h,074h,001h,0ffh	; 3a87
; 0, _ _: SET 0
	defb 02fh,000h,0ffh	; 3a92
; 0, _ _: CLEAR 28; NOTZERO 0; ABSENT 2; SET 28
	defb 030h,01ch,00ch,000h,005h,002h,02fh,01ch,0ffh	; 3a95
; 0, _ _: LET 2,2; NOTAT 36; NOTAT 29; NOTAT 39; COPYFF 38,2
	defb 033h,002h,002h,001h,024h,001h,01dh,001h,027h,07dh,026h,002h,0ffh	; 3a9e
; 0, _ _: AT 1; LET 2,2; NOTEQ 171,29; NOTEQ 171,36; NOTEQ 171,39; COPYFF 171,2
	defb 000h,001h,033h,002h,002h,04fh,0abh,01dh,04fh,0abh,024h,04fh,0abh,027h,07dh,0abh	; 3aab
	defb 002h,0ffh	; 3abb
; 0, _ _: AT 11; LET 2,10
	defb 000h,00bh,033h,002h,00ah,0ffh	; 3abd
; 0, _ _: AT 38; LET 2,35
	defb 000h,026h,033h,002h,023h,0ffh	; 3ac3
; 0, _ _: ZERO 252; ZERO 28; NOTZERO 2; NOTSAME 2,75; PICTURE @2; PROCESS 19; WINDOW 0; PROCESS 18; COPYFF 2,75; SKIP 2
	defb 00bh,0fch,00bh,01ch,00ch,002h,050h,002h,04bh,0d4h,002h,04bh,013h,04eh,000h,04bh	; 3ac9
	defb 012h,07dh,002h,04bh,074h,002h,0ffh	; 3ad9
; 0, _ _: NOTZERO 75; NOTSAME 2,75; PROCESS 20; PROCESS 22
	defb 00ch,04bh,050h,002h,04bh,04bh,014h,04bh,016h,0ffh	; 3ae0
; 0, _ _: NOTZERO 75; NOTZERO 28; PROCESS 20; PROCESS 22
	defb 00ch,04bh,00ch,01ch,04bh,014h,04bh,016h,0ffh	; 3aea
; 0, _ _: WINDOW 3; PRINTAT 0,0; SYSMESS 115; TAB 0
	defb 04eh,003h,063h,000h,000h,036h,073h,076h,000h,0ffh	; 3af3
; 0, _ _: AT 9; DESC 50
	defb 000h,009h,013h,032h,0ffh	; 3afd
; 0, _ _: AT 1; COPYFF 171,2; PLUS 2,35; DESC @2
	defb 000h,001h,07dh,0abh,002h,031h,002h,023h,093h,002h,0ffh	; 3b02
; 0, _ _: GT 38,9; LT 38,40; ZERO 28; COPYFF 38,2; PLUS 2,35; DESC @2
	defb 00eh,026h,009h,00fh,026h,028h,00bh,01ch,07dh,026h,002h,031h,002h,023h,093h,002h	; 3b0d
	defb 0ffh	; 3b1d
; 0, _ _: NOTZERO 28; SYSMESS 5
	defb 00ch,01ch,036h,005h,0ffh	; 3b1e
; 0, _ _: CLEAR 76; WINDOW 1; COPYFF 171,2; NOTAT 1; COPYFF 38,2; NOTZERO 28; SYSMESS 0
	defb 030h,04ch,04eh,001h,07dh,0abh,002h,001h,001h,07dh,026h,002h,00ch,01ch,036h,000h	; 3b23
	defb 0ffh	; 3b33
; 0, _ _: AT 26; LET 2,26; NOTZERO 152; LET 2,40
	defb 000h,01ah,033h,002h,01ah,00ch,098h,033h,002h,028h,0ffh	; 3b34
; 0, _ _: ZERO 28; DESC @2
	defb 00bh,01ch,093h,002h,0ffh	; 3b3f
; 0, _ _: ZERO 28; PROCESS 3
	defb 00bh,01ch,04bh,003h,0ffh	; 3b44
; 0, _ _: PROCESS 1
	defb 04bh,001h,0ffh	; 3b49

; ----- proceso 0: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_0:
; _ _
	defb 0ffh,0ffh,053h,03ah	; 3b4c
; _ _
	defb 0ffh,0ffh,06ah,03ah	; 3b50
; _ _
	defb 0ffh,0ffh,06fh,03ah	; 3b54
; _ _
	defb 0ffh,0ffh,080h,03ah	; 3b58
; _ _
	defb 0ffh,0ffh,087h,03ah	; 3b5c
; _ _
	defb 0ffh,0ffh,092h,03ah	; 3b60
; _ _
	defb 0ffh,0ffh,095h,03ah	; 3b64
; _ _
	defb 0ffh,0ffh,09eh,03ah	; 3b68
; _ _
	defb 0ffh,0ffh,0abh,03ah	; 3b6c
; _ _
	defb 0ffh,0ffh,0bdh,03ah	; 3b70
; _ _
	defb 0ffh,0ffh,0c3h,03ah	; 3b74
; _ _
	defb 0ffh,0ffh,0c9h,03ah	; 3b78
; _ _
	defb 0ffh,0ffh,0e0h,03ah	; 3b7c
; _ _
	defb 0ffh,0ffh,0eah,03ah	; 3b80
; _ _
	defb 0ffh,0ffh,0f3h,03ah	; 3b84
; _ _
	defb 0ffh,0ffh,0fdh,03ah	; 3b88
; _ _
	defb 0ffh,0ffh,002h,03bh	; 3b8c
; _ _
	defb 0ffh,0ffh,00dh,03bh	; 3b90
; _ _
	defb 0ffh,0ffh,01eh,03bh	; 3b94
; _ _
	defb 0ffh,0ffh,023h,03bh	; 3b98
; _ _
	defb 0ffh,0ffh,034h,03bh	; 3b9c
; _ _
	defb 0ffh,0ffh,03fh,03bh	; 3ba0
; _ _
	defb 0ffh,0ffh,044h,03bh	; 3ba4
; _ _
	defb 0ffh,0ffh,049h,03bh	; 3ba8
; fin del proceso 0
	defb 000h,000h	; 3bac
; 1, _ _: PROCESS 7; MINUS 77,1; EQ 77,1; SYSMESS 107; GOTO 7; SET 76; RESTART
	defb 04bh,007h,032h,04dh,001h,00dh,04dh,001h,036h,06bh,025h,007h,02fh,04ch,075h,0ffh	; 3bae
; 1, _ _: PROCESS 4
	defb 04bh,004h,0ffh	; 3bbe
; 1, _ _: PARSE 0; PROCESS 2; REDO
	defb 049h,000h,04bh,002h,06ch,0ffh	; 3bc1
; 1, _ _: NOUN2 251; LT 34,250; EQ 71,255; COPYFF 69,71; COPYFF 70,72
	defb 045h,0fbh,00fh,022h,0fah,00dh,047h,0ffh,07dh,045h,047h,07dh,046h,048h,0ffh	; 3bc7
; 1, _ _: NOUN2 251; LT 34,250; COPYFF 34,69; SYNONYM 255,251
	defb 045h,0fbh,00fh,022h,0fah,07dh,022h,045h,024h,0ffh,0fbh,0ffh	; 3bd6
; 1, _ _: NOUN2 251; LT 45,250; COPYFF 45,72
	defb 045h,0fbh,00fh,02dh,0fah,07dh,02dh,048h,0ffh	; 3be2
; 1, _ P: LT 33,250; COPYFF 33,68
	defb 00fh,021h,0fah,07dh,021h,044h,0ffh	; 3beb
; 1, _ P: LT 35,250; COPYFF 35,70
	defb 00fh,023h,0fah,07dh,023h,046h,0ffh	; 3bf2
; 1, _ P: LT 44,250; COPYFF 44,71; LT 45,250; COPYFF 45,72
	defb 00fh,02ch,0fah,07dh,02ch,047h,00fh,02dh,0fah,07dh,02dh,048h,0ffh	; 3bf9
; 1, _ P: SYNONYM 250,255; SET 34
	defb 024h,0fah,0ffh,02fh,022h,0ffh	; 3c06
; 1, V _: COPYFF 68,33; EQ 34,255; COPYFF 69,34; COPYFF 70,35; COPYFF 71,44; COPYFF 72,45
	defb 07dh,044h,021h,00dh,022h,0ffh,07dh,045h,022h,07dh,046h,023h,07dh,047h,02ch,07dh	; 3c0c
	defb 048h,02dh,0ffh	; 3c1c
; 1, V _: COPYFF 73,36; COPYFF 74,43; SKIP 1
	defb 07dh,049h,024h,07dh,04ah,02bh,074h,001h,0ffh	; 3c1f
; 1, _ _: COPYFF 33,68; COPYFF 34,69; COPYFF 44,71; COPYFF 35,70; COPYFF 45,72; COPYFF 36,73; COPYFF 43,74
	defb 07dh,021h,044h,07dh,022h,045h,07dh,02ch,047h,07dh,023h,046h,07dh,02dh,048h,07dh	; 3c28
	defb 024h,049h,07dh,02bh,04ah,0ffh	; 3c38
; 1, DA _: GT 34,149; LT 34,152; COPYFF 34,2; COPYFF 44,34; COPYFF 2,44
	defb 00eh,022h,095h,00fh,022h,098h,07dh,022h,002h,07dh,02ch,022h,07dh,002h,02ch,0ffh	; 3c3e
; 1, PEDIR _: GT 34,149; LT 34,152; COPYFF 34,2; COPYFF 44,34; COPYFF 2,44
	defb 00eh,022h,095h,00fh,022h,098h,07dh,022h,002h,07dh,02ch,022h,07dh,002h,02ch,0ffh	; 3c4e
; 1, _ _: EQ 31,255; PLUS 32,1; CLEAR 31; SKIP 1
	defb 00dh,01fh,0ffh,031h,020h,001h,030h,01fh,074h,001h,0ffh	; 3c5e
; 1, _ _: PLUS 31,1
	defb 031h,01fh,001h,0ffh	; 3c69
; 1, _ _: WHATO
	defb 064h,0ffh	; 3c6d
; 1, _ _: EQ 34,150; EQ 33,255; SYNONYM 89,255
	defb 00dh,022h,096h,00dh,021h,0ffh,024h,059h,0ffh,0ffh	; 3c6f
; 1, APOYA LIANA: SYNONYM 98,94
	defb 024h,062h,05eh,0ffh	; 3c79
; 1, UNE TRONC: SYNONYM 98,94
	defb 024h,062h,05eh,0ffh	; 3c7d
; 1, APOYA TRONC: SYNONYM 98,94
	defb 024h,062h,05eh,0ffh	; 3c81
; 1, ENCEN FUEGO: SYNONYM 121,56
	defb 024h,079h,038h,0ffh	; 3c85
; 1, ARMA FUEGO: PRESENT 21; SYNONYM 116,82
	defb 004h,015h,024h,074h,052h,0ffh	; 3c89
; 1, ARMA FUEGO: PRESENT 3; SYNONYM 116,55
	defb 004h,003h,024h,074h,037h,0ffh	; 3c8f
; 1, DESCR _: PREP 2; SYNONYM 80,255
	defb 044h,002h,024h,050h,0ffh,0ffh	; 3c95
; 1, QUITA LOSA: SYNONYM 57,76
	defb 024h,039h,04ch,0ffh	; 3c9b
; 1, APART BALSA: AT 29; SYNONYM 129,54
	defb 000h,01dh,024h,081h,036h,0ffh	; 3c9f
; 1, SALTA _: AT 29; SYNONYM 65,255
	defb 000h,01dh,024h,041h,0ffh,0ffh	; 3ca5
; 1, PON _: PREP 2; SYNONYM 83,255
	defb 044h,002h,024h,053h,0ffh,0ffh	; 3cab
; 1, ABAND _: PREP 2; SYNONYM 83,255
	defb 044h,002h,024h,053h,0ffh,0ffh	; 3cb1
; 1, ABAND _: NOUN2 87; PREP 2; SKIP 2
	defb 045h,057h,044h,002h,074h,002h,0ffh	; 3cb7
; 1, ABAND _: NOUN2 91; PREP 2; SYNONYM 83,255
	defb 045h,05bh,044h,002h,024h,053h,0ffh,0ffh	; 3cbe
; 1, ABAND _: NOUN2 71; PREP 2; SYNONYM 83,255
	defb 045h,047h,044h,002h,024h,053h,0ffh,0ffh	; 3cc6
; 1, _ BAMBú: PRESENT 2; SYNONYM 255,79
	defb 004h,002h,024h,0ffh,04fh,0ffh	; 3cce
; 1, ESTIR CUERD: PREP 3; SYNONYM 125,61
	defb 044h,003h,024h,07dh,03dh,0ffh	; 3cd4
; 1, SACA _: NOUN2 92; AT 25; SYNONYM 80,92
	defb 045h,05ch,000h,019h,024h,050h,05ch,0ffh	; 3cda
; 1, INTRO _: NOUN2 92; AT 25; SYNONYM 80,92
	defb 045h,05ch,000h,019h,024h,050h,05ch,0ffh	; 3ce2
; 1, ENTRA NICHO: AT 25; SYNONYM 80,92
	defb 000h,019h,024h,050h,05ch,0ffh	; 3cea
; 1, CRUZA ESCAL: AT 35; NOTZERO 160; SYNONYM 126,86
	defb 000h,023h,00ch,0a0h,024h,07eh,056h,0ffh	; 3cf0
; 1, CRUZA ESCAL: AT 38; NOTZERO 160; SYNONYM 126,86
	defb 000h,026h,00ch,0a0h,024h,07eh,056h,0ffh	; 3cf8
; 1, INTRO BORRE: NOUN2 102; SYNONYM 76,151
	defb 045h,066h,024h,04ch,097h,0ffh	; 3d00
; 1, PON BORRE: NOUN2 102; SYNONYM 76,151
	defb 045h,066h,024h,04ch,097h,0ffh	; 3d06
; 1, AGARR TODO: NOUN2 91; SYNONYM 84,49
	defb 045h,05bh,024h,054h,031h,0ffh	; 3d0c
; 1, AGARR TODO: AT 15; DESTROY 8; DESTROY 4
	defb 000h,00fh,02bh,008h,02bh,004h,0ffh	; 3d12
; 1, SOPLA _: NOTEQ 34,68; NOTEQ 44,68; SKIP 1
	defb 04fh,022h,044h,04fh,02ch,044h,074h,001h,0ffh	; 3d19
; 1, SOPLA _: EQ 44,68; COPYFF 44,34; COPYFF 44,46; COPYFF 45,35; COPYFF 45,47; SET 44; SET 45
	defb 00dh,02ch,044h,07dh,02ch,022h,07dh,02ch,02eh,07dh,02dh,023h,07dh,02dh,02fh,02fh	; 3d22
	defb 02ch,02fh,02dh,0ffh	; 3d32
; 1, _ _: AT 26; GT 33,8; LT 33,11; CLEAR 152
	defb 000h,01ah,00eh,021h,008h,00fh,021h,00bh,030h,098h,0ffh	; 3d36
; 1, _ _: NOTZERO 164; LT 33,9; CLEAR 164; MESSAGE 83
	defb 00ch,0a4h,00fh,021h,009h,030h,0a4h,026h,053h,0ffh	; 3d41
; 1, _ _: AT 15; NOTZERO 196; LT 33,9; CLEAR 196; MESSAGE 83
	defb 000h,00fh,00ch,0c4h,00fh,021h,009h,030h,0c4h,026h,053h,0ffh	; 3d4b
; 1, AGARR íDOLO: SKIP 1
	defb 074h,001h,0ffh	; 3d57
; 1, AGARR _: NOTZERO 164; MESSAGE 86; REDO
	defb 00ch,0a4h,026h,056h,06ch,0ffh	; 3d5a
; 1, _ _: PROCESS 5; ISDONE; REDO
	defb 04bh,005h,072h,06ch,0ffh	; 3d60
; 1, _ _: COPYFF 38,2; MOVE 2; PROCESS 30; ISNDONE; COPYFF 2,38; RESTART
	defb 07dh,026h,002h,06ah,002h,04bh,01eh,073h,07dh,002h,026h,075h,0ffh	; 3d65
; 1, _ _: NEWTEXT; GT 33,13; SYSMESS 8; REDO
	defb 05ch,00eh,021h,00dh,036h,008h,06ch,0ffh	; 3d72
; 1, _ _: SYSMESS 7; LT 33,9; SYSMESS 3
	defb 036h,007h,00fh,021h,009h,036h,003h,0ffh	; 3d7a
; 1, _ _: COPYFF 33,2; PLUS 2,142; SYSMESS @2; SYSMESS 4; PROCESS 10; REDO
	defb 07dh,021h,002h,031h,002h,08eh,0b6h,002h,036h,004h,04bh,00ah,06ch,0ffh	; 3d82

; ----- proceso 1: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_1:
; _ _
	defb 0ffh,0ffh,0aeh,03bh	; 3d90
; _ _
	defb 0ffh,0ffh,0beh,03bh	; 3d94
; _ _
	defb 0ffh,0ffh,0c1h,03bh	; 3d98
; _ _
	defb 0ffh,0ffh,0c7h,03bh	; 3d9c
; _ _
	defb 0ffh,0ffh,0d6h,03bh	; 3da0
; _ _
	defb 0ffh,0ffh,0e2h,03bh	; 3da4
; _ P
	defb 0ffh,0fbh,0ebh,03bh	; 3da8
; _ P
	defb 0ffh,0fbh,0f2h,03bh	; 3dac
; _ P
	defb 0ffh,0fbh,0f9h,03bh	; 3db0
; _ P
	defb 0ffh,0fbh,006h,03ch	; 3db4
; V _
	defb 0fah,0ffh,00ch,03ch	; 3db8
; V _
	defb 0fah,0ffh,01fh,03ch	; 3dbc
; _ _
	defb 0ffh,0ffh,028h,03ch	; 3dc0
; DA _
	defb 030h,0ffh,03eh,03ch	; 3dc4
; PEDIR _
	defb 064h,0ffh,04eh,03ch	; 3dc8
; _ _
	defb 0ffh,0ffh,05eh,03ch	; 3dcc
; _ _
	defb 0ffh,0ffh,069h,03ch	; 3dd0
; _ _
	defb 0ffh,0ffh,06dh,03ch	; 3dd4
; _ _
	defb 0ffh,0ffh,06fh,03ch	; 3dd8
; APOYA LIANA
	defb 062h,033h,079h,03ch	; 3ddc
; UNE TRONC
	defb 063h,032h,07dh,03ch	; 3de0
; APOYA TRONC
	defb 062h,032h,081h,03ch	; 3de4
; ENCEN FUEGO
	defb 074h,038h,085h,03ch	; 3de8
; ARMA FUEGO
	defb 079h,038h,089h,03ch	; 3dec
; ARMA FUEGO
	defb 079h,038h,08fh,03ch	; 3df0
; DESCR _
	defb 04eh,0ffh,095h,03ch	; 3df4
; QUITA LOSA
	defb 052h,04ch,09bh,03ch	; 3df8
; APART BALSA
	defb 039h,036h,09fh,03ch	; 3dfc
; SALTA _
	defb 073h,0ffh,0a5h,03ch	; 3e00
; PON _
	defb 040h,0ffh,0abh,03ch	; 3e04
; ABAND _
	defb 04ch,0ffh,0b1h,03ch	; 3e08
; ABAND _
	defb 04ch,0ffh,0b7h,03ch	; 3e0c
; ABAND _
	defb 04ch,0ffh,0beh,03ch	; 3e10
; ABAND _
	defb 04ch,0ffh,0c6h,03ch	; 3e14
; _ BAMBú
	defb 0ffh,037h,0ceh,03ch	; 3e18
; ESTIR CUERD
	defb 07dh,03dh,0d4h,03ch	; 3e1c
; SACA _
	defb 054h,0ffh,0dah,03ch	; 3e20
; INTRO _
	defb 053h,0ffh,0e2h,03ch	; 3e24
; ENTRA NICHO
	defb 00bh,05ch,0eah,03ch	; 3e28
; CRUZA ESCAL
	defb 07eh,055h,0f0h,03ch	; 3e2c
; CRUZA ESCAL
	defb 07eh,055h,0f8h,03ch	; 3e30
; INTRO BORRE
	defb 053h,097h,000h,03dh	; 3e34
; PON BORRE
	defb 040h,097h,006h,03dh	; 3e38
; AGARR TODO
	defb 04bh,031h,00ch,03dh	; 3e3c
; AGARR TODO
	defb 04bh,031h,012h,03dh	; 3e40
; SOPLA _
	defb 078h,0ffh,019h,03dh	; 3e44
; SOPLA _
	defb 078h,0ffh,022h,03dh	; 3e48
; _ _
	defb 0ffh,0ffh,036h,03dh	; 3e4c
; _ _
	defb 0ffh,0ffh,041h,03dh	; 3e50
; _ _
	defb 0ffh,0ffh,04bh,03dh	; 3e54
; AGARR íDOLO
	defb 04bh,03ah,057h,03dh	; 3e58
; AGARR _
	defb 04bh,0ffh,05ah,03dh	; 3e5c
; _ _
	defb 0ffh,0ffh,060h,03dh	; 3e60
; _ _
	defb 0ffh,0ffh,065h,03dh	; 3e64
; _ _
	defb 0ffh,0ffh,072h,03dh	; 3e68
; _ _
	defb 0ffh,0ffh,07ah,03dh	; 3e6c
; _ _
	defb 0ffh,0ffh,082h,03dh	; 3e70
; fin del proceso 1
	defb 000h,000h	; 3e74
; 2, _ _: SYSMESS 6
	defb 036h,006h,0ffh	; 3e76

; ----- proceso 2: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_2:
; _ _
	defb 0ffh,0ffh,076h,03eh	; 3e79
; fin del proceso 2
	defb 000h,000h	; 3e7d
; 3, _ _: AT 12; GT 33,8; SKIP 3
	defb 000h,00ch,00eh,021h,008h,074h,003h,0ffh	; 3e7f
; 3, _ _: CLEAR 2
	defb 030h,002h,0ffh	; 3e87
; 3, _ _: ISAT @2,12; SETCO @2; PLACE @2,0; EQ 2,3; DESTROY 3
	defb 0b7h,002h,00ch,0b8h,002h,0aeh,002h,000h,00dh,002h,003h,02bh,003h,0ffh	; 3e8a
; 3, _ _: NOTEQ 2,24; PLUS 2,1; SKIP 254
	defb 04fh,002h,018h,031h,002h,001h,074h,0feh,0ffh	; 3e98
; 3, _ _: SYSMESS 4; AT 37; NEWLINE; END
	defb 036h,004h,000h,025h,034h,015h,0ffh	; 3ea1
; 3, _ _: AT 33; CLEAR 195
	defb 000h,021h,030h,0c3h,0ffh	; 3ea8
; 3, _ _: AT 21; EQ 155,2; MES 58
	defb 000h,015h,00dh,09bh,002h,04dh,03ah,0ffh	; 3ead
; 3, _ _: AT 21; NOTZERO 193; MES 140
	defb 000h,015h,00ch,0c1h,04dh,08ch,0ffh	; 3eb5
; 3, _ _: AT 36; MESSAGE 111; GOTO 39; RESTART
	defb 000h,024h,026h,06fh,025h,027h,075h,0ffh	; 3ebc
; 3, _ _: AT 39; MESSAGE 111; CLEAR 183; CLEAR 180; CLEAR 181; GOTO 10; RESTART
	defb 000h,027h,026h,06fh,030h,0b7h,030h,0b4h,030h,0b5h,025h,00ah,075h,0ffh	; 3ec4
; 3, _ _: AT 23; CLEAR 152; NOTZERO 153; MES 53; CLEAR 153
	defb 000h,017h,030h,098h,00ch,099h,04dh,035h,030h,099h,0ffh	; 3ed2
; 3, _ _: AT 11; ZERO 181; MESSAGE 118; MESSAGE 102; GOTO 7; RESTART
	defb 000h,00bh,00bh,0b5h,026h,076h,026h,066h,025h,007h,075h,0ffh	; 3edd
; 3, _ _: AT 1; SETCO 1; MES 105; SKIP 6
	defb 000h,001h,038h,001h,04dh,069h,074h,006h,0ffh	; 3ee9
; 3, _ _: NOTAT 10; NOTAT 11; SKIP 5
	defb 001h,00ah,001h,00bh,074h,005h,0ffh	; 3ef2
; 3, _ _: EQ 180,2; SETCO @182; MES 15; SPACE
	defb 00dh,0b4h,002h,0b8h,0b6h,04dh,00fh,039h,0ffh	; 3ef9
; 3, _ _: EQ 180,3; ZERO 181; SETCO @182; MES 16; SPACE
	defb 00dh,0b4h,003h,00bh,0b5h,0b8h,0b6h,04dh,010h,039h,0ffh	; 3f02
; 3, _ _: ZERO 181; MES 3
	defb 00bh,0b5h,04dh,003h,0ffh	; 3f0d
; 3, _ _: EQ 181,1; SETCO @182; MES 9
	defb 00dh,0b5h,001h,0b8h,0b6h,04dh,009h,0ffh	; 3f12
; 3, _ _: EQ 181,2; SETCO @182; MES 105
	defb 00dh,0b5h,002h,0b8h,0b6h,04dh,069h,0ffh	; 3f1a
; 3, _ _: AT 27; ISAT 20,252; MES 79
	defb 000h,01bh,037h,014h,0fch,04dh,04fh,0ffh	; 3f22
; 3, _ _: AT 16; ISAT 20,252; MES 79
	defb 000h,010h,037h,014h,0fch,04dh,04fh,0ffh	; 3f2a
; 3, _ _: AT 16; NOTZERO 148; MES 67
	defb 000h,010h,00ch,094h,04dh,043h,0ffh	; 3f32
; 3, _ _: AT 17; ZERO 149; MES 30
	defb 000h,011h,00bh,095h,04dh,01eh,0ffh	; 3f39
; 3, _ _: AT 17; NOTZERO 149; MES 31
	defb 000h,011h,00ch,095h,04dh,01fh,0ffh	; 3f40
; 3, _ _: AT 14; MES 62; ABSENT 2; ABSENT 22; SYSMESS 51; SKIP 1
	defb 000h,00eh,04dh,03eh,005h,002h,005h,016h,036h,033h,074h,001h,0ffh	; 3f47
; 3, _ _: AT 14; MES 63
	defb 000h,00eh,04dh,03fh,0ffh	; 3f54
; 3, _ _: AT 35; ZERO 160; ISAT 24,252; MES 78
	defb 000h,023h,00bh,0a0h,037h,018h,0fch,04dh,04eh,0ffh	; 3f59
; 3, _ _: AT 35; NOTZERO 160; SETCO 24; MES 80
	defb 000h,023h,00ch,0a0h,038h,018h,04dh,050h,0ffh	; 3f63
; 3, _ _: AT 35; NOTZERO 159; MES 75
	defb 000h,023h,00ch,09fh,04dh,04bh,0ffh	; 3f6c
; 3, _ _: AT 38; NOTZERO 160; SETCO 24; MES 80
	defb 000h,026h,00ch,0a0h,038h,018h,04dh,050h,0ffh	; 3f73
; 3, _ _: NOTZERO 164; DESTROY 24
	defb 00ch,0a4h,02bh,018h,0ffh	; 3f7c
; 3, _ _: AT 32; ZERO 153; MES 48
	defb 000h,020h,00bh,099h,04dh,030h,0ffh	; 3f81
; 3, _ _: AT 32; NOTZERO 153; MES 49
	defb 000h,020h,00ch,099h,04dh,031h,0ffh	; 3f88
; 3, _ _: NOTAT 29; SKIP 3
	defb 001h,01dh,074h,003h,0ffh	; 3f8f
; 3, _ _: ZERO 154; ZERO 170; MES 103
	defb 00bh,09ah,00bh,0aah,04dh,067h,0ffh	; 3f94
; 3, _ _: ZERO 154; NOTZERO 170; MES 104
	defb 00bh,09ah,00ch,0aah,04dh,068h,0ffh	; 3f9b
; 3, _ _: ZERO 154; AT 1; SETCO 1; MES 105
	defb 00bh,09ah,000h,001h,038h,001h,04dh,069h,0ffh	; 3fa2
; 3, _ _: AT 34; ZERO 178; MES 116
	defb 000h,022h,00bh,0b2h,04dh,074h,0ffh	; 3fab
; 3, _ _: AT 18; ZERO 149; MES 30
	defb 000h,012h,00bh,095h,04dh,01eh,0ffh	; 3fb2
; 3, _ _: ZERO 28; DESTROY 8; DESTROY 4; LISTOBJ; PLACE 8,15; PLACE 4,15
	defb 00bh,01ch,02bh,008h,02bh,004h,03ch,02eh,008h,00fh,02eh,004h,00fh,0ffh	; 3fb9
; 3, _ _: AT 19; NOTZERO 162; MES 82; NOTZERO 164; SETCO 24; MES 84; CREATE 24
	defb 000h,013h,00ch,0a2h,04dh,052h,00ch,0a4h,038h,018h,04dh,054h,02ch,018h,0ffh	; 3fc7
; 3, _ _: AT 15; NOTZERO 196; SETCO 4; MES 84
	defb 000h,00fh,00ch,0c4h,038h,004h,04dh,054h,0ffh	; 3fd6
; 3, _ _: AT 19; NOTZERO 164; ISAT 20,252; MES 97
	defb 000h,013h,00ch,0a4h,037h,014h,0fch,04dh,061h,0ffh	; 3fdf
; 3, _ _: AT 13; CARRIED 18; ZERO 158; MES 88; MES 113; PLACE 18,0
	defb 000h,00dh,008h,012h,00bh,09eh,04dh,058h,04dh,071h,02eh,012h,000h,0ffh	; 3fe9
; 3, _ _: AT 23; NOTZERO 194; MES 141
	defb 000h,017h,00ch,0c2h,04dh,08dh,0ffh	; 3ff7
; 3, _ _: NEWLINE; AT 11; NOTEQ 180,2; LET 180,2; SETCO @182; MES 13; MESSAGE 14
	defb 034h,000h,00bh,04fh,0b4h,002h,033h,0b4h,002h,0b8h,0b6h,04dh,00dh,026h,00eh,0ffh	; 3ffe

; ----- proceso 3: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_3:
; _ _
	defb 0ffh,0ffh,07fh,03eh	; 400e
; _ _
	defb 0ffh,0ffh,087h,03eh	; 4012
; _ _
	defb 0ffh,0ffh,08ah,03eh	; 4016
; _ _
	defb 0ffh,0ffh,098h,03eh	; 401a
; _ _
	defb 0ffh,0ffh,0a1h,03eh	; 401e
; _ _
	defb 0ffh,0ffh,0a8h,03eh	; 4022
; _ _
	defb 0ffh,0ffh,0adh,03eh	; 4026
; _ _
	defb 0ffh,0ffh,0b5h,03eh	; 402a
; _ _
	defb 0ffh,0ffh,0bch,03eh	; 402e
; _ _
	defb 0ffh,0ffh,0c4h,03eh	; 4032
; _ _
	defb 0ffh,0ffh,0d2h,03eh	; 4036
; _ _
	defb 0ffh,0ffh,0ddh,03eh	; 403a
; _ _
	defb 0ffh,0ffh,0e9h,03eh	; 403e
; _ _
	defb 0ffh,0ffh,0f2h,03eh	; 4042
; _ _
	defb 0ffh,0ffh,0f9h,03eh	; 4046
; _ _
	defb 0ffh,0ffh,002h,03fh	; 404a
; _ _
	defb 0ffh,0ffh,00dh,03fh	; 404e
; _ _
	defb 0ffh,0ffh,012h,03fh	; 4052
; _ _
	defb 0ffh,0ffh,01ah,03fh	; 4056
; _ _
	defb 0ffh,0ffh,022h,03fh	; 405a
; _ _
	defb 0ffh,0ffh,02ah,03fh	; 405e
; _ _
	defb 0ffh,0ffh,032h,03fh	; 4062
; _ _
	defb 0ffh,0ffh,039h,03fh	; 4066
; _ _
	defb 0ffh,0ffh,040h,03fh	; 406a
; _ _
	defb 0ffh,0ffh,047h,03fh	; 406e
; _ _
	defb 0ffh,0ffh,054h,03fh	; 4072
; _ _
	defb 0ffh,0ffh,059h,03fh	; 4076
; _ _
	defb 0ffh,0ffh,063h,03fh	; 407a
; _ _
	defb 0ffh,0ffh,06ch,03fh	; 407e
; _ _
	defb 0ffh,0ffh,073h,03fh	; 4082
; _ _
	defb 0ffh,0ffh,07ch,03fh	; 4086
; _ _
	defb 0ffh,0ffh,081h,03fh	; 408a
; _ _
	defb 0ffh,0ffh,088h,03fh	; 408e
; _ _
	defb 0ffh,0ffh,08fh,03fh	; 4092
; _ _
	defb 0ffh,0ffh,094h,03fh	; 4096
; _ _
	defb 0ffh,0ffh,09bh,03fh	; 409a
; _ _
	defb 0ffh,0ffh,0a2h,03fh	; 409e
; _ _
	defb 0ffh,0ffh,0abh,03fh	; 40a2
; _ _
	defb 0ffh,0ffh,0b2h,03fh	; 40a6
; _ _
	defb 0ffh,0ffh,0b9h,03fh	; 40aa
; _ _
	defb 0ffh,0ffh,0c7h,03fh	; 40ae
; _ _
	defb 0ffh,0ffh,0d6h,03fh	; 40b2
; _ _
	defb 0ffh,0ffh,0dfh,03fh	; 40b6
; _ _
	defb 0ffh,0ffh,0e9h,03fh	; 40ba
; _ _
	defb 0ffh,0ffh,0f7h,03fh	; 40be
; _ _
	defb 0ffh,0ffh,0feh,03fh	; 40c2
; fin del proceso 3
	defb 000h,000h	; 40c6
; 4, _ _: PLACE 8,15; PLACE 4,15
	defb 02eh,008h,00fh,02eh,004h,00fh,0ffh	; 40c8
; 4, _ _: AT 12; CLEAR 181
	defb 000h,00ch,030h,0b5h,0ffh	; 40cf
; 4, _ _: ISNOTAT 18,23; CLEAR 194
	defb 058h,012h,017h,030h,0c2h,0ffh	; 40d4
; 4, _ _: AT 34; ZERO 178; ZERO 195; SYSMESS 120; SYSMESS 114; MES 132; SYSMESS 69
	defb 000h,022h,00bh,0b2h,00bh,0c3h,036h,078h,036h,072h,04dh,084h,036h,045h,0ffh	; 40da
; 4, _ _: AT 34; PLUS 195,1
	defb 000h,022h,031h,0c3h,001h,0ffh	; 40e9
; 4, _ _: AT 10; ZERO 181; WEIGHT 2; GT 2,3; MESSAGE 142; GOTO 7; RESTART
	defb 000h,00ah,00bh,0b5h,05eh,002h,00eh,002h,003h,026h,08eh,025h,007h,075h,0ffh	; 40ef
; 4, _ _: AT 18; NOTZERO 149; CLEAR 192
	defb 000h,012h,00ch,095h,030h,0c0h,0ffh	; 40fe
; 4, _ _: AT 18; ZERO 149; PLUS 192,1
	defb 000h,012h,00bh,095h,031h,0c0h,001h,0ffh	; 4105
; 4, _ _: AT 18; EQ 192,3; MESSAGE 46
	defb 000h,012h,00dh,0c0h,003h,026h,02eh,0ffh	; 410d
; 4, _ _: AT 18; EQ 192,6; PRESENT 2; MESSAGE 47; GOTO 7; RESTART
	defb 000h,012h,00dh,0c0h,006h,004h,002h,026h,02fh,025h,007h,075h,0ffh	; 4115
; 4, _ _: ZERO 28; CLEAR 191
	defb 00bh,01ch,030h,0bfh,0ffh	; 4122
; 4, _ _: NOTZERO 28; PLUS 191,1; EQ 191,5; MESSAGE 129; GOTO 7; RESTART
	defb 00ch,01ch,031h,0bfh,001h,00dh,0bfh,005h,026h,081h,025h,007h,075h,0ffh	; 4127
; 4, _ _: CLEAR 2
	defb 030h,002h,0ffh	; 4135
; 4, _ _: ISAT @2,10; SETCO @2; MESSAGE 127; PLACE @2,0; EQ 2,3; DESTROY 3
	defb 0b7h,002h,00ah,0b8h,002h,026h,07fh,0aeh,002h,000h,00dh,002h,003h,02bh,003h,0ffh	; 4138
; 4, _ _: NOTEQ 2,24; PLUS 2,1; SKIP 254
	defb 04fh,002h,018h,031h,002h,001h,074h,0feh,0ffh	; 4148
; 4, _ _: NOTAT 10; SKIP 5
	defb 001h,00ah,074h,005h,0ffh	; 4151
; 4, _ _: ZERO 181; PLUS 184,1; EQ 184,10; SYSMESS 83; GOTO 7; SET 76; RESTART
	defb 00bh,0b5h,031h,0b8h,001h,00dh,0b8h,00ah,036h,053h,025h,007h,02fh,04ch,075h,0ffh	; 4156
; 4, _ _: ZERO 182; NOTZERO 180; NOTEQ 180,2; MINUS 185,1; ZERO 185; MESSAGE 4; CLEAR 180; CLEAR 181
	defb 00bh,0b6h,00ch,0b4h,04fh,0b4h,002h,032h,0b9h,001h,00bh,0b9h,026h,004h,030h,0b4h	; 4166
	defb 030h,0b5h,0ffh	; 4176
; 4, _ _: ZERO 182; EQ 180,1; EQ 185,8; MESSAGE 5
	defb 00bh,0b6h,00dh,0b4h,001h,00dh,0b9h,008h,026h,005h,0ffh	; 4179
; 4, _ _: ZERO 182; NOTZERO 180; LT 185,4; MESSAGE 6
	defb 00bh,0b6h,00ch,0b4h,00fh,0b9h,004h,026h,006h,0ffh	; 4184
; 4, _ _: NOTZERO 180; NOTEQ 180,2; ZERO 181; MINUS 183,1; ZERO 183; SETCO @182; MESSAGE 10; CLEAR 180; CLEAR 181
	defb 00ch,0b4h,04fh,0b4h,002h,00bh,0b5h,032h,0b7h,001h,00bh,0b7h,0b8h,0b6h,026h,00ah	; 418e
	defb 030h,0b4h,030h,0b5h,0ffh	; 419e
; 4, _ _: NOTAT 12; CLEAR 177; SKIP 2
	defb 001h,00ch,030h,0b1h,074h,002h,0ffh	; 41a3
; 4, _ _: PLUS 177,1; EQ 177,5; MESSAGE 102; GOTO 7; RESTART
	defb 031h,0b1h,001h,00dh,0b1h,005h,026h,066h,025h,007h,075h,0ffh	; 41aa
; 4, _ _: EQ 177,3; MESSAGE 101
	defb 00dh,0b1h,003h,026h,065h,0ffh	; 41b6
; 4, _ _: NOTAT 14; SKIP 6
	defb 001h,00eh,074h,006h,0ffh	; 41bc
; 4, _ _: PRESENT 2; SKIP 5
	defb 004h,002h,074h,005h,0ffh	; 41c1
; 4, _ _: PRESENT 22; SKIP 4
	defb 004h,016h,074h,004h,0ffh	; 41c6
; 4, _ _: NOTZERO 145; MESSAGE 18; PLUS 145,1
	defb 00ch,091h,026h,012h,031h,091h,001h,0ffh	; 41cb
; 4, _ _: ZERO 145; PLUS 145,1; MESSAGE 19
	defb 00bh,091h,031h,091h,001h,026h,013h,0ffh	; 41d3
; 4, _ _: EQ 145,4; MESSAGE 21
	defb 00dh,091h,004h,026h,015h,0ffh	; 41db
; 4, _ _: EQ 145,7; MESSAGE 20; GOTO 7; RESTART
	defb 00dh,091h,007h,026h,014h,025h,007h,075h,0ffh	; 41e1
; 4, _ _: NOTAT 14; MINUS 144,1; EQ 144,1; CLEAR 145
	defb 001h,00eh,032h,090h,001h,00dh,090h,001h,030h,091h,0ffh	; 41ea
; 4, _ _: NOTAT 14; ZERO 144; LET 144,17
	defb 001h,00eh,00bh,090h,033h,090h,011h,0ffh	; 41f5
; 4, _ _: NOTZERO 176; NOTEQ 176,1; MINUS 176,1
	defb 00ch,0b0h,04fh,0b0h,001h,032h,0b0h,001h,0ffh	; 41fd
; 4, _ _: PRESENT 18; EQ 176,1; CLEAR 176; MES 88; MESSAGE 113; PLACE 18,0
	defb 004h,012h,00dh,0b0h,001h,030h,0b0h,04dh,058h,026h,071h,02eh,012h,000h,0ffh	; 4206
; 4, _ _: EQ 176,11; PRESENT 18; MESSAGE 87
	defb 00dh,0b0h,00bh,004h,012h,026h,057h,0ffh	; 4215
; 4, _ _: ISNOTAT 2,252; MINUS 166,1; SKIP 1
	defb 058h,002h,0fch,032h,0a6h,001h,074h,001h,0ffh	; 421d
; 4, _ _: SKIP 4
	defb 074h,004h,0ffh	; 4226
; 4, _ _: EQ 166,4; PRESENT 2; SETCO 2; MESSAGE 92
	defb 00dh,0a6h,004h,004h,002h,038h,002h,026h,05ch,0ffh	; 4229
; 4, _ _: ZERO 166; PRESENT 2; SETCO 2; MESSAGE 93; NOTAT 30; NOTAT 17; NOTAT 18; SKIP 1
	defb 00bh,0a6h,004h,002h,038h,002h,026h,05dh,001h,01eh,001h,011h,001h,012h,074h,001h	; 4233
	defb 0ffh	; 4243
; 4, _ _: ZERO 166; PRESENT 2; PLACE 2,252; PLACE 3,252; LET 166,1; ANYKEY; RESTART
	defb 00bh,0a6h,004h,002h,02eh,002h,0fch,02eh,003h,0fch,033h,0a6h,001h,018h,075h,0ffh	; 4244
; 4, _ _: ZERO 166; PLACE 2,252; PLACE 3,252; LET 166,1
	defb 00bh,0a6h,02eh,002h,0fch,02eh,003h,0fch,033h,0a6h,001h,0ffh	; 4254
; 4, _ _: ISNOTAT 22,252; MINUS 167,1; SKIP 1
	defb 058h,016h,0fch,032h,0a7h,001h,074h,001h,0ffh	; 4260
; 4, _ _: SKIP 3
	defb 074h,003h,0ffh	; 4269
; 4, _ _: EQ 167,4; PRESENT 22; SETCO 22; MESSAGE 92
	defb 00dh,0a7h,004h,004h,016h,038h,016h,026h,05ch,0ffh	; 426c
; 4, _ _: ZERO 167; PRESENT 22; SETCO 22; MESSAGE 93
	defb 00bh,0a7h,004h,016h,038h,016h,026h,05dh,0ffh	; 4276
; 4, _ _: ZERO 167; PLACE 22,0
	defb 00bh,0a7h,02eh,016h,000h,0ffh	; 427f
; 4, _ _: NOTAT 1; SET 171
	defb 001h,001h,02fh,0abh,0ffh	; 4285
; 4, _ _: AT 1; CLEAR 172
	defb 000h,001h,030h,0ach,0ffh	; 428a
; 4, _ _: NOTZERO 172; MINUS 172,1; ZERO 172; SET 154; AT 29; SETCO 1; MESSAGE 10
	defb 00ch,0ach,032h,0ach,001h,00bh,0ach,02fh,09ah,000h,01dh,038h,001h,026h,00ah,0ffh	; 428f
; 4, _ _: SET 173; NOTEQ 171,36; NOTEQ 171,39; CLEAR 173
	defb 02fh,0adh,04fh,0abh,024h,04fh,0abh,027h,030h,0adh,0ffh	; 429f
; 4, _ _: NOTAT 36; NOTAT 39; ZERO 173; SKIP 3
	defb 001h,024h,001h,027h,00bh,0adh,074h,003h,0ffh	; 42aa
; 4, _ _: COPYFF 38,3; LET 64,38; AT 1; COPYFF 171,3; LET 64,171
	defb 07dh,026h,003h,033h,040h,026h,000h,001h,07dh,0abh,003h,033h,040h,0abh,0ffh	; 42b3
; 4, _ _: PLUS 174,1; LET 2,39; EQ 3,39; LET 2,10
	defb 031h,0aeh,001h,033h,002h,027h,00dh,003h,027h,033h,002h,00ah,0ffh	; 42c2
; 4, _ _: EQ 174,3; MESSAGE 111; COPYBF @64,2; CLEAR 174; CLEAR 183; LET 180,1; LET 181,2; LET 182,1; SET 154; RESTART
	defb 00dh,0aeh,003h,026h,06fh,0feh,040h,002h,030h,0aeh,030h,0b7h,033h,0b4h,001h,033h	; 42cf
	defb 0b5h,002h,033h,0b6h,001h,02fh,09ah,075h,0ffh	; 42df
; 4, _ _: AT 32; PRESENT 2; NOTZERO 190; MESSAGE 47; GOTO 7; RESTART
	defb 000h,020h,004h,002h,00ch,0beh,026h,02fh,025h,007h,075h,0ffh	; 42e8
; 4, _ _: AT 32; PRESENT 2; ZERO 190; MESSAGE 46; PLUS 190,1
	defb 000h,020h,004h,002h,00bh,0beh,026h,02eh,031h,0beh,001h,0ffh	; 42f4
; 4, _ _: AT 34; NOTCARR 6; MESSAGE 131; GOTO 7; RESTART
	defb 000h,022h,009h,006h,026h,083h,025h,007h,075h,0ffh	; 4300

; ----- proceso 4: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_4:
; _ _
	defb 0ffh,0ffh,0c8h,040h	; 430a
; _ _
	defb 0ffh,0ffh,0cfh,040h	; 430e
; _ _
	defb 0ffh,0ffh,0d4h,040h	; 4312
; _ _
	defb 0ffh,0ffh,0dah,040h	; 4316
; _ _
	defb 0ffh,0ffh,0e9h,040h	; 431a
; _ _
	defb 0ffh,0ffh,0efh,040h	; 431e
; _ _
	defb 0ffh,0ffh,0feh,040h	; 4322
; _ _
	defb 0ffh,0ffh,005h,041h	; 4326
; _ _
	defb 0ffh,0ffh,00dh,041h	; 432a
; _ _
	defb 0ffh,0ffh,015h,041h	; 432e
; _ _
	defb 0ffh,0ffh,022h,041h	; 4332
; _ _
	defb 0ffh,0ffh,027h,041h	; 4336
; _ _
	defb 0ffh,0ffh,035h,041h	; 433a
; _ _
	defb 0ffh,0ffh,038h,041h	; 433e
; _ _
	defb 0ffh,0ffh,048h,041h	; 4342
; _ _
	defb 0ffh,0ffh,051h,041h	; 4346
; _ _
	defb 0ffh,0ffh,056h,041h	; 434a
; _ _
	defb 0ffh,0ffh,066h,041h	; 434e
; _ _
	defb 0ffh,0ffh,079h,041h	; 4352
; _ _
	defb 0ffh,0ffh,084h,041h	; 4356
; _ _
	defb 0ffh,0ffh,08eh,041h	; 435a
; _ _
	defb 0ffh,0ffh,0a3h,041h	; 435e
; _ _
	defb 0ffh,0ffh,0aah,041h	; 4362
; _ _
	defb 0ffh,0ffh,0b6h,041h	; 4366
; _ _
	defb 0ffh,0ffh,0bch,041h	; 436a
; _ _
	defb 0ffh,0ffh,0c1h,041h	; 436e
; _ _
	defb 0ffh,0ffh,0c6h,041h	; 4372
; _ _
	defb 0ffh,0ffh,0cbh,041h	; 4376
; _ _
	defb 0ffh,0ffh,0d3h,041h	; 437a
; _ _
	defb 0ffh,0ffh,0dbh,041h	; 437e
; _ _
	defb 0ffh,0ffh,0e1h,041h	; 4382
; _ _
	defb 0ffh,0ffh,0eah,041h	; 4386
; _ _
	defb 0ffh,0ffh,0f5h,041h	; 438a
; _ _
	defb 0ffh,0ffh,0fdh,041h	; 438e
; _ _
	defb 0ffh,0ffh,006h,042h	; 4392
; _ _
	defb 0ffh,0ffh,015h,042h	; 4396
; _ _
	defb 0ffh,0ffh,01dh,042h	; 439a
; _ _
	defb 0ffh,0ffh,026h,042h	; 439e
; _ _
	defb 0ffh,0ffh,029h,042h	; 43a2
; _ _
	defb 0ffh,0ffh,033h,042h	; 43a6
; _ _
	defb 0ffh,0ffh,044h,042h	; 43aa
; _ _
	defb 0ffh,0ffh,054h,042h	; 43ae
; _ _
	defb 0ffh,0ffh,060h,042h	; 43b2
; _ _
	defb 0ffh,0ffh,069h,042h	; 43b6
; _ _
	defb 0ffh,0ffh,06ch,042h	; 43ba
; _ _
	defb 0ffh,0ffh,076h,042h	; 43be
; _ _
	defb 0ffh,0ffh,07fh,042h	; 43c2
; _ _
	defb 0ffh,0ffh,085h,042h	; 43c6
; _ _
	defb 0ffh,0ffh,08ah,042h	; 43ca
; _ _
	defb 0ffh,0ffh,08fh,042h	; 43ce
; _ _
	defb 0ffh,0ffh,09fh,042h	; 43d2
; _ _
	defb 0ffh,0ffh,0aah,042h	; 43d6
; _ _
	defb 0ffh,0ffh,0b3h,042h	; 43da
; _ _
	defb 0ffh,0ffh,0c2h,042h	; 43de
; _ _
	defb 0ffh,0ffh,0cfh,042h	; 43e2
; _ _
	defb 0ffh,0ffh,0e8h,042h	; 43e6
; _ _
	defb 0ffh,0ffh,0f4h,042h	; 43ea
; _ _
	defb 0ffh,0ffh,000h,043h	; 43ee
; fin del proceso 4
	defb 000h,000h	; 43f2
; 5, AD _: MESSAGE 1; DONE
	defb 026h,001h,016h,0ffh	; 43f4
; 5, DIBUJ _: CLEAR 252; RESTART
	defb 030h,0fch,075h,0ffh	; 43f8
; 5, TEXTO _: SET 252; PROCESS 22; RESTART
	defb 02fh,0fch,04bh,016h,075h,0ffh	; 43fc
; 5, RS _: SYNONYM 85,76
	defb 024h,055h,04ch,0ffh	; 4402
; 5, LR _: SYNONYM 86,76
	defb 024h,056h,04ch,0ffh	; 4406
; 5, GRABA LOSA: RAMSAVE; SYSMESS 15; DONE
	defb 03eh,036h,00fh,016h,0ffh	; 440a
; 5, GRABA _: SAVE 0; DONE
	defb 019h,000h,016h,0ffh	; 440f
; 5, CARGA LOSA: RAMLOAD 255; PROCESS 22; RESTART
	defb 03fh,0ffh,04bh,016h,075h,0ffh	; 4413
; 5, CARGA LOSA: NOTDONE
	defb 067h,0ffh	; 4419
; 5, CARGA _: PROCESS 21; PROCESS 22; RESTART
	defb 04bh,015h,04bh,016h,075h,0ffh	; 441b
; 5, ACABA _: SYSMESS 18; QUIT; END
	defb 036h,012h,014h,015h,0ffh	; 4421
; 5, ACABA _: DONE
	defb 016h,0ffh	; 4426
; 5, SALID _: PROCESS 10; DONE
	defb 04bh,00ah,016h,0ffh	; 4428
; 5, ESPER _: SYSMESS 35; DONE
	defb 036h,023h,016h,0ffh	; 442c
; 5, O _: AT 34; ZERO 178; ZERO 187; SYSMESS 120; SYSMESS 114; MES 132; SYSMESS 69; DONE
	defb 000h,022h,00bh,0b2h,00bh,0bbh,036h,078h,036h,072h,04dh,084h,036h,045h,016h,0ffh	; 4430
; 5, O _: AT 34; ZERO 187; NOTDONE
	defb 000h,022h,00bh,0bbh,067h,0ffh	; 4440
; 5, AR _: AT 19; ZERO 164; NOTZERO 162; WEIGHT 2; GT 2,3; SYSMESS 132; DONE
	defb 000h,013h,00bh,0a4h,00ch,0a2h,05eh,002h,00eh,002h,003h,036h,084h,016h,0ffh	; 4446
; 5, _ _: NOTCARR 18; SKIP 4
	defb 009h,012h,074h,004h,0ffh	; 4455
; 5, AR _: AT 19; MESSAGE 90; DONE
	defb 000h,013h,026h,05ah,016h,0ffh	; 445a
; 5, SALTA _: AT 26; MESSAGE 90; DONE
	defb 000h,01ah,026h,05ah,016h,0ffh	; 4460
; 5, CRUZA PISCI: AT 35; NOTZERO 160; MESSAGE 90; DONE
	defb 000h,023h,00ch,0a0h,026h,05ah,016h,0ffh	; 4466
; 5, AR MESA: AT 15; MESSAGE 90; DONE
	defb 000h,00fh,026h,05ah,016h,0ffh	; 446e
; 5, ABRE _: PROCESS 28
	defb 04bh,01ch,0ffh	; 4474
; 5, CERRA _: PROCESS 28
	defb 04bh,01ch,0ffh	; 4477
; 5, ABAND TODO: DOALL 254
	defb 055h,0feh,0ffh	; 447a
; 5, ABAND _: AT 15; NOTZERO 196; CARRIED @51; PLACE @51,4; SYSMESS 44; SETCO 4; SYSMESS 134; NEWLINE; DONE
	defb 000h,00fh,00ch,0c4h,088h,033h,0aeh,033h,004h,036h,02ch,038h,004h,036h,086h,034h	; 447d
	defb 016h,0ffh	; 448d
; 5, ABAND BALSA: AT 11; SETCO @182; SYSMESS 39; EQ 181,1; CLEAR 181; RESTART
	defb 000h,00bh,0b8h,0b6h,036h,027h,00dh,0b5h,001h,030h,0b5h,075h,0ffh	; 448f
; 5, ABAND BALSA: AT 1; EQ 171,11; GOTO 11
	defb 000h,001h,00dh,0abh,00bh,025h,00bh,0ffh	; 449c
; 5, ABAND BALSA: AT 11; EQ 181,2; CLEAR 181; GOTO 12; RESTART
	defb 000h,00bh,00dh,0b5h,002h,030h,0b5h,025h,00ch,075h,0ffh	; 44a4
; 5, ABAND BALSA: AT 10; EQ 181,1; SETCO @182; SYSMESS 39; AT 10; CLEAR 181; LET 183,3; LET 180,3; DONE
	defb 000h,00ah,00dh,0b5h,001h,0b8h,0b6h,036h,027h,000h,00ah,030h,0b5h,033h,0b7h,003h	; 44af
	defb 033h,0b4h,003h,016h,0ffh	; 44bf
; 5, ABAND BALSA: AT 10; EQ 181,2; SYNONYM 65,255
	defb 000h,00ah,00dh,0b5h,002h,024h,041h,0ffh,0ffh	; 44c4
; 5, _ _: NOTAT 35; NOTAT 38; SKIP 2
	defb 001h,023h,001h,026h,074h,002h,0ffh	; 44cd
; 5, ABAND PLOMA: CARRIED 19; NOTZERO 159; MESSAGE 115; DESTROY 19; CLEAR 159; DONE
	defb 008h,013h,00ch,09fh,026h,073h,02bh,013h,030h,09fh,016h,0ffh	; 44d4
; 5, ABAND ESCAL: CARRIED 24; MESSAGE 80; DESTROY 24; SET 160; DONE
	defb 008h,018h,026h,050h,02bh,018h,02fh,0a0h,016h,0ffh	; 44e0
; 5, APOYA ESCAL: NOUN2 87; AT 19; CARRIED 24; SET 162; CREATE 24; MESSAGE 82; DONE
	defb 045h,057h,000h,013h,008h,018h,02fh,0a2h,02ch,018h,026h,052h,016h,0ffh	; 44ea
; 5, APOYA ESCAL: AT 19; CARRIED 24; SYSMESS 129; DONE
	defb 000h,013h,008h,018h,036h,081h,016h,0ffh	; 44f8
; 5, ABAND BORRE: NOUN2 102; AT 23; CARRIED 18; CREATE 18; MESSAGE 89; SET 194; DONE
	defb 045h,066h,000h,017h,008h,012h,02ch,012h,026h,059h,02fh,0c2h,016h,0ffh	; 4500
; 5, ABAND BORRE: AT 23; CARRIED 18; PROCESS 31; DONE
	defb 000h,017h,008h,012h,04bh,01fh,016h,0ffh	; 450e
; 5, ABAND BORRE: EQ 38,19; SKIP 3
	defb 00dh,026h,013h,074h,003h,0ffh	; 4516
; 5, ABAND BORRE: EQ 38,9; SKIP 2
	defb 00dh,026h,009h,074h,002h,0ffh	; 451c
; 5, ABAND BORRE: GT 38,16; LT 38,19; SKIP 1
	defb 00eh,026h,010h,00fh,026h,013h,074h,001h,0ffh	; 4522
; 5, ABAND BORRE: CARRIED 18; NOTZERO 158; PROCESS 31; DONE
	defb 008h,012h,00ch,09eh,04bh,01fh,016h,0ffh	; 452b
; 5, ABAND CAZO: AT 19; NOTZERO 164; CARRIED 10; SET 169
	defb 000h,013h,00ch,0a4h,008h,00ah,02fh,0a9h,0ffh	; 4533
; 5, ABAND _: AT 19; NOTZERO 164; CARRIED @51; MESSAGE 98; PLACE @51,255; DONE
	defb 000h,013h,00ch,0a4h,088h,033h,026h,062h,0aeh,033h,0ffh,016h,0ffh	; 453c
; 5, ABAND _: AUTOD; SKIP 1
	defb 020h,074h,001h,0ffh	; 4549
; 5, ABAND _: NOTDONE
	defb 067h,0ffh	; 454d
; 5, ABAND _: DONE
	defb 016h,0ffh	; 454f
; 5, INTRO AGUJE: NOTDONE
	defb 067h,0ffh	; 4551
; 5, INTRO MESA: NOTDONE
	defb 067h,0ffh	; 4553
; 5, INTRO _: NOUN2 77; AT 21; SYNONYM 131,255
	defb 045h,04dh,000h,015h,024h,083h,0ffh,0ffh	; 4555
; 5, INTRO _: NOUN2 71; AT 15; ZERO 151; SYSMESS 98; SYSMESS 103; DONE
	defb 045h,047h,000h,00fh,00bh,097h,036h,062h,036h,067h,016h,0ffh	; 455d
; 5, INTRO _: PROCESS 23; NOTEQ 44,54; SKIP 3
	defb 04bh,017h,04fh,02ch,036h,074h,003h,0ffh	; 4569
; 5, INTRO _: AT 1; SKIP 4
	defb 000h,001h,074h,004h,0ffh	; 4571
; 5, INTRO _: ATGT 9; ATLT 12; EQ 182,1; NOTZERO 180; SKIP 3
	defb 002h,009h,003h,00ch,00dh,0b6h,001h,00ch,0b4h,074h,003h,0ffh	; 4576
; 5, INTRO _: AT 29; ZERO 154; SKIP 2
	defb 000h,01dh,00bh,09ah,074h,002h,0ffh	; 4582
; 5, INTRO _: NOUN2 54; AT 10; EQ 182,1; NOTZERO 180; SKIP 1
	defb 045h,036h,000h,00ah,00dh,0b6h,001h,00ch,0b4h,074h,001h,0ffh	; 4589
; 5, INTRO _: ABSENT @25; SYSMESS 26; NEWTEXT; DONE
	defb 085h,019h,036h,01ah,05ch,016h,0ffh	; 4595
; 5, INTRO _: ZERO 26; NEWTEXT; NOTDONE
	defb 00bh,01ah,05ch,067h,0ffh	; 459c
; 5, INTRO _: SAME 51,25; NEWTEXT; NOTDONE
	defb 04ch,033h,019h,05ch,067h,0ffh	; 45a1
; 5, INTRO TODO: DOALL 254
	defb 055h,0feh,0ffh	; 45a7
; 5, INTRO _: NOTCARR @51; NEWTEXT; NOTDONE
	defb 089h,033h,05ch,067h,0ffh	; 45aa
; 5, INTRO _: HASAT 159; HASNAT 7; SYSMESS 86; COPYFF 25,51; SYSMESS 87; NEWLINE; DONE
	defb 03ah,09fh,03bh,007h,036h,056h,07dh,019h,033h,036h,057h,034h,016h,0ffh	; 45af
; 5, INTRO _: AUTOP @25; DONE
	defb 0e8h,019h,016h,0ffh	; 45bd
; 5, SACA íDOLO: NOUN2 77; AT 21; NOTZERO 193; SETCO 6; PROCESS 29; ISNDONE; CLEAR 193; DONE
	defb 045h,04dh,000h,015h,00ch,0c1h,038h,006h,04bh,01dh,073h,030h,0c1h,016h,0ffh	; 45c1
; 5, SACA _: PROCESS 23; ZERO 26; NEWTEXT; NOTDONE
	defb 04bh,017h,00bh,01ah,05ch,067h,0ffh	; 45d0
; 5, SACA _: NOUN2 71; AT 15; ZERO 151; SYSMESS 98; SYSMESS 103; DONE
	defb 045h,047h,000h,00fh,00bh,097h,036h,062h,036h,067h,016h,0ffh	; 45d7
; 5, SACA _: NOTEQ 44,54; SKIP 3
	defb 04fh,02ch,036h,074h,003h,0ffh	; 45e3
; 5, SACA _: AT 1; SKIP 4
	defb 000h,001h,074h,004h,0ffh	; 45e9
; 5, SACA _: ATGT 9; ATLT 12; EQ 182,1; NOTZERO 180; SKIP 3
	defb 002h,009h,003h,00ch,00dh,0b6h,001h,00ch,0b4h,074h,003h,0ffh	; 45ee
; 5, SACA _: AT 29; ZERO 154; SKIP 2
	defb 000h,01dh,00bh,09ah,074h,002h,0ffh	; 45fa
; 5, SACA _: NOUN2 54; AT 10; EQ 182,1; NOTZERO 180; SKIP 1
	defb 045h,036h,000h,00ah,00dh,0b6h,001h,00ch,0b4h,074h,001h,0ffh	; 4601
; 5, SACA _: ABSENT @25; SYSMESS 26; NEWTEXT; DONE
	defb 085h,019h,036h,01ah,05ch,016h,0ffh	; 460d
; 5, SACA AGUJE: NOTDONE
	defb 067h,0ffh	; 4614
; 5, SACA TODO: DOALL @25
	defb 0d5h,019h,0ffh	; 4616
; 5, SACA _: AUTOT @25; DONE
	defb 0e9h,019h,016h,0ffh	; 4619
; 5, SACA _: NOTDONE
	defb 067h,0ffh	; 461d
; 5, _ _: GT 33,12; NOTZERO 0; ABSENT 2; SYSMESS 0; DONE
	defb 00eh,021h,00ch,00ch,000h,005h,002h,036h,000h,016h,0ffh	; 461f
; 5, AGARR BAMBú: AT 11; ABSENT 3; MESSAGE 120; DONE
	defb 000h,00bh,005h,003h,026h,078h,016h,0ffh	; 462a
; 5, AGARR MESA: AT 15; MESSAGE 35; DONE
	defb 000h,00fh,026h,023h,016h,0ffh	; 4632
; 5, AGARR CAJóN: AT 15; SYSMESS 106; DONE
	defb 000h,00fh,036h,06ah,016h,0ffh	; 4638
; 5, AGARR AGUJE: NOTDONE
	defb 067h,0ffh	; 463e
; 5, AGARR TODO: DOALL 255
	defb 055h,0ffh,0ffh	; 4640
; 5, AGARR HOJA: EQ 171,39; NOTZERO 188; ISAT 14,252; SETCO 14; PROCESS 29; DONE
	defb 00dh,0abh,027h,00ch,0bch,037h,00eh,0fch,038h,00eh,04bh,01dh,016h,0ffh	; 4643
; 5, AGARR BALSA: EQ 180,3; ZERO 181; LET 181,1; SETCO @182; MESSAGE 8; DONE
	defb 00dh,0b4h,003h,00bh,0b5h,033h,0b5h,001h,0b8h,0b6h,026h,008h,016h,0ffh	; 4651
; 5, AGARR BALSA: EQ 181,1; SETCO @182; SYSMESS 25; DONE
	defb 00dh,0b5h,001h,0b8h,0b6h,036h,019h,016h,0ffh	; 465f
; 5, AGARR BAMBú: AT 12; ISAT 3,252; PROCESS 29; DONE
	defb 000h,00ch,037h,003h,0fch,04bh,01dh,016h,0ffh	; 4668
; 5, AGARR BAMBú: ISAT 3,255; GET 3; DONE
	defb 037h,003h,0ffh,028h,003h,016h,0ffh	; 4671
; 5, AGARR BAMBú: AT 12; ISAT 3,0; SYSMESS 76; DONE
	defb 000h,00ch,037h,003h,000h,036h,04ch,016h,0ffh	; 4678
; 5, AGARR RAíZ: ISAT 22,255; SYSMESS 105; MESSAGE 94; DONE
	defb 037h,016h,0ffh,036h,069h,026h,05eh,016h,0ffh	; 4681
; 5, AGARR ESCAL: NOTAT 35; NOTAT 38; SKIP 2
	defb 001h,023h,001h,026h,074h,002h,0ffh	; 468a
; 5, AGARR ESCAL: ISAT 24,252; NOTZERO 160; SETCO 24; PROCESS 29; ISNDONE; CLEAR 160; DONE
	defb 037h,018h,0fch,00ch,0a0h,038h,018h,04bh,01dh,073h,030h,0a0h,016h,0ffh	; 4691
; 5, AGARR ESCAL: ISAT 24,255; DESTROY 24; DONE
	defb 037h,018h,0ffh,02bh,018h,016h,0ffh	; 469f
; 5, AGARR ESCAL: AT 19; NOTZERO 164; NOTDONE
	defb 000h,013h,00ch,0a4h,067h,0ffh	; 46a6
; 5, AGARR ESCAL: AT 19; NOTZERO 162; GET 24; CLEAR 162; DONE
	defb 000h,013h,00ch,0a2h,028h,018h,030h,0a2h,016h,0ffh	; 46ac
; 5, AGARR ESCAL: NOTCARR 24; PRESENT 24; SETCO 24; PROCESS 29; ISNDONE; CLEAR 162; DONE
	defb 009h,018h,004h,018h,038h,018h,04bh,01dh,073h,030h,0a2h,016h,0ffh	; 46b6
; 5, AGARR BORRE: PRESENT 18; ZERO 176; SETCO 18; PROCESS 29; ISNDONE; LET 176,36; DONE
	defb 004h,012h,00bh,0b0h,038h,012h,04bh,01dh,073h,033h,0b0h,024h,016h,0ffh	; 46c3
; 5, AGARR BORRE: PRESENT 18; ZERO 176; DONE
	defb 004h,012h,00bh,0b0h,016h,0ffh	; 46d1
; 5, AGARR íDOLO: NOUN2 77; AT 21; NOTZERO 193; SETCO 6; PROCESS 29; ISNDONE; CLEAR 193; DONE
	defb 045h,04dh,000h,015h,00ch,0c1h,038h,006h,04bh,01dh,073h,030h,0c1h,016h,0ffh	; 46d7
; 5, AGARR íDOLO: AT 19; NOTZERO 164; ISAT 20,252; SETCO 20; PROCESS 29; DONE
	defb 000h,013h,00ch,0a4h,037h,014h,0fch,038h,014h,04bh,01dh,016h,0ffh	; 46e6
; 5, AGARR _: AT 15; NOTZERO 151; ISAT @51,8; PROCESS 29; DONE
	defb 000h,00fh,00ch,097h,0b7h,033h,008h,04bh,01dh,016h,0ffh	; 46f3
; 5, AGARR _: AT 15; ISAT @51,4; PROCESS 29; DONE
	defb 000h,00fh,0b7h,033h,004h,04bh,01dh,016h,0ffh	; 46fe
; 5, AGARR _: AUTOG; DONE
	defb 01fh,016h,0ffh	; 4707
; 5, AGARR _: NOTDONE
	defb 067h,0ffh	; 470a
; 5, DESCR _: RESTART
	defb 075h,0ffh	; 470c
; 5, EX _: PREP 2; HASAT 31; PROCESS 27; NEWLINE; DONE
	defb 044h,002h,03ah,01fh,04bh,01bh,034h,016h,0ffh	; 470e
; 5, EX _: PROCESS 26; ISNDONE; SYSMESS 96
	defb 04bh,01ah,073h,036h,060h,0ffh	; 4717
; 5, I _: NOTZERO 0; ABSENT 2; SYSMESS 0; NEWLINE; DONE
	defb 00ch,000h,005h,002h,036h,000h,034h,016h,0ffh	; 471d
; 5, I _: ZERO 1; SYSMESS 10; DONE
	defb 00bh,001h,036h,00ah,016h,0ffh	; 4726
; 5, I _: NOTZERO 1; SYSMESS 9; LISTAT 254; NEWLINE; DONE
	defb 00ch,001h,036h,009h,04ah,0feh,034h,016h,0ffh	; 472c
; 5, ATACA MUJER: ZERO 178; MESSAGE 144; DONE
	defb 00bh,0b2h,026h,090h,016h,0ffh	; 4735
; 5, DECIR MUJER: NOTZERO 178; SYSMESS 70; DONE
	defb 00ch,0b2h,036h,046h,016h,0ffh	; 473b
; 5, DECIR _: EQ 34,255; AT 34; ZERO 178; SYNONYM 89,150
	defb 00dh,022h,0ffh,000h,022h,00bh,0b2h,024h,059h,096h,0ffh	; 4741
; 5, DECIR MUJER: AT 34; ZERO 178; PROCESS 32; ISDONE; DONE
	defb 000h,022h,00bh,0b2h,04bh,020h,072h,016h,0ffh	; 474c
; 5, DECIR _: SYSMESS 66; DONE
	defb 036h,042h,016h,0ffh	; 4755
; 5, DECIR MUJER: NOTDONE
	defb 067h,0ffh	; 4759
; 5, DA CAZO: PRESENT 18; LET 44,151
	defb 004h,012h,033h,02ch,097h,0ffh	; 475b
; 5, DA CAZO: NOUN2 151; CARRIED 10; PRESENT 18; ZERO 169; SET 169; MESSAGE 100; SET 158; DONE
	defb 045h,097h,008h,00ah,004h,012h,00bh,0a9h,02fh,0a9h,026h,064h,02fh,09eh,016h,0ffh	; 4761
; 5, DA CAZO: NOUN2 151; CARRIED 10; NOTZERO 169; SYSMESS 128; NEWLINE; DONE
	defb 045h,097h,008h,00ah,00ch,0a9h,036h,080h,034h,016h,0ffh	; 4771
; 5, DA _: NOTCARR @51; SYSMESS 28; DONE
	defb 089h,033h,036h,01ch,016h,0ffh	; 477c
; 5, DA _: NOTZERO 178; SYSMESS 70; DONE
	defb 00ch,0b2h,036h,046h,016h,0ffh	; 4782
; 5, DA _: NOTAT 34; SYSMESS 70; DONE
	defb 001h,022h,036h,046h,016h,0ffh	; 4788
; 5, DA _: NOTEQ 44,150; NOTDONE
	defb 04fh,02ch,096h,067h,0ffh	; 478e
; 5, DA íDOLO: ZERO 178; PROCESS 33; GT 2,1; EQ 35,255; SYSMESS 85; DONE
	defb 00bh,0b2h,04bh,021h,00eh,002h,001h,00dh,023h,0ffh,036h,055h,016h,0ffh	; 4793
; 5, DA íDOLO: ZERO 178; EQ 51,6; MESSAGE 130; DESTROY 6; DONE
	defb 00bh,0b2h,00dh,033h,006h,026h,082h,02bh,006h,016h,0ffh	; 47a1
; 5, DA _: ZERO 178; SYSMESS 120; SYSMESS 114; LET 2,111
	defb 00bh,0b2h,036h,078h,036h,072h,033h,002h,06fh,0ffh	; 47ac
; 5, DA íDOLO: ZERO 178; EQ 51,5; SYSMESS 117; SYSMESS 69; MESSAGE 124; SET 187; DESTROY 5; MESSAGE 126; SET 178; DONE
	defb 00bh,0b2h,00dh,033h,005h,036h,075h,036h,045h,026h,07ch,02fh,0bbh,02bh,005h,026h	; 47b6
	defb 07eh,02fh,0b2h,016h,0ffh	; 47c6
; 5, DA íDOLO: ZERO 178; EQ 51,20; SYSMESS 117; SYSMESS 69; DESTROY 20; MESSAGE 125; ANYKEY; GOTO 7; RESTART
	defb 00bh,0b2h,00dh,033h,014h,036h,075h,036h,045h,02bh,014h,026h,07dh,018h,025h,007h	; 47cb
	defb 075h,0ffh	; 47db
; 5, DA _: SYSMESS @2; SYSMESS 69; DONE
	defb 0b6h,002h,036h,045h,016h,0ffh	; 47dd
; 5, PEDIR _: NOTEQ 44,150; NOTDONE
	defb 04fh,02ch,096h,067h,0ffh	; 47e3
; 5, PEDIR _: NOTAT 34; NOTDONE
	defb 001h,022h,067h,0ffh	; 47e8
; 5, PEDIR _: NOTZERO 178; NOTDONE
	defb 00ch,0b2h,067h,0ffh	; 47ec
; 5, PEDIR _: NOTEQ 54,3; SYSMESS 120; SYSMESS 114; SYSMESS 72; SYSMESS 69; DONE
	defb 04fh,036h,003h,036h,078h,036h,072h,036h,048h,036h,045h,016h,0ffh	; 47f0
; 5, _ _: NOTAT 11; NOTAT 10; NOTEQ 171,10; NOTEQ 171,11; SKIP 24
	defb 001h,00bh,001h,00ah,04fh,0abh,00ah,04fh,0abh,00bh,074h,018h,0ffh	; 47fd
; 5, AR _: EQ 181,2; SYSMESS 133; DONE
	defb 00dh,0b5h,002h,036h,085h,016h,0ffh	; 480a
; 5, AR _: NOTZERO 180; NOTEQ 181,2; EQ 182,1; COPYFF 38,171; GOTO 1
	defb 00ch,0b4h,04fh,0b5h,002h,00dh,0b6h,001h,07dh,026h,0abh,025h,001h,0ffh	; 4811
; 5, AR _: NOTZERO 180; NOTEQ 181,2; LET 181,2; SETCO @182; MESSAGE 11; DONE
	defb 00ch,0b4h,04fh,0b5h,002h,033h,0b5h,002h,0b8h,0b6h,026h,00bh,016h,0ffh	; 481f
; 5, _ _: NOTAT 10; NOTEQ 171,10; SKIP 12
	defb 001h,00ah,04fh,0abh,00ah,074h,00ch,0ffh	; 482d
; 5, NADA COSTA: EQ 181,1; SYNONYM 57,54
	defb 00dh,0b5h,001h,024h,039h,036h,0ffh	; 4835
; 5, NADA COSTA: LT 181,2; GOTO 11; RESTART
	defb 00fh,0b5h,002h,025h,00bh,075h,0ffh	; 483c
; 5, NADA _: ZERO 181; MESSAGE 119; DONE
	defb 00bh,0b5h,026h,077h,016h,0ffh	; 4843
; 5, NADA _: SYNONYM 115,255
	defb 024h,073h,0ffh,0ffh	; 4849
; 5, AB _: SYNONYM 115,255
	defb 024h,073h,0ffh,0ffh	; 484d
; 5, SALTA _: NOTEQ 181,2; NOTDONE
	defb 04fh,0b5h,002h,067h,0ffh	; 4851
; 5, SALTA _: NOTZERO 180; EQ 181,2; CLEAR 181; GOTO 10; LET 183,3; LET 180,3; SETCO @182; MESSAGE 7; DONE
	defb 00ch,0b4h,00dh,0b5h,002h,030h,0b5h,025h,00ah,033h,0b7h,003h,033h,0b4h,003h,0b8h	; 4856
	defb 0b6h,026h,007h,016h,0ffh	; 4866
; 5, SALTA _: NOTDONE
	defb 067h,0ffh	; 486b
; 5, REMA _: MESSAGE 12
	defb 026h,00ch,0ffh	; 486d
; 5, APART BALSA: EQ 180,3; EQ 181,1; SETCO @182; MES 13; SYSMESS 112; GOTO 11; RESTART
	defb 00dh,0b4h,003h,00dh,0b5h,001h,0b8h,0b6h,04dh,00dh,036h,070h,025h,00bh,075h,0ffh	; 4870
; 5, APOYA NUDOS: ZERO 182; NOTZERO 180; MESSAGE 17; DONE
	defb 00bh,0b6h,00ch,0b4h,026h,011h,016h,0ffh	; 4880
; 5, _ _: SKIP 8
	defb 074h,008h,0ffh	; 4888
; 5, AB _: EQ 181,2; SYNONYM 4,255
	defb 00dh,0b5h,002h,024h,004h,0ffh,0ffh	; 488b
; 5, SALTA _: EQ 181,2; SYNONYM 4,255
	defb 00dh,0b5h,002h,024h,004h,0ffh,0ffh	; 4892
; 5, APOYA NUDOS: ZERO 182; MESSAGE 17; DONE
	defb 00bh,0b6h,026h,011h,016h,0ffh	; 4899
; 5, O _: AT 1; GOTO @171; MESSAGE 106; NOTDONE
	defb 000h,001h,0a5h,0abh,026h,06ah,067h,0ffh	; 489f
; 5, E _: AT 1; GOTO @171; MESSAGE 106; CLEAR 181; CLEAR 180; NOTDONE
	defb 000h,001h,0a5h,0abh,026h,06ah,030h,0b5h,030h,0b4h,067h,0ffh	; 48a7
; 5, NADA _: EQ 181,2; MESSAGE 118; MESSAGE 102; GOTO 7; RESTART
	defb 00dh,0b5h,002h,026h,076h,026h,066h,025h,007h,075h,0ffh	; 48b3
; 5, O _: AT 11; EQ 181,2; EQ 180,2; MESSAGE 106; NOTDONE
	defb 000h,00bh,00dh,0b5h,002h,00dh,0b4h,002h,026h,06ah,067h,0ffh	; 48be
; 5, E _: AT 11; CLEAR 181; CLEAR 180; NOTDONE
	defb 000h,00bh,030h,0b5h,030h,0b4h,067h,0ffh	; 48ca
; 5, ATACA ABEJA: AT 14; MESSAGE 148; DONE
	defb 000h,00eh,026h,094h,016h,0ffh	; 48d2
; 5, ENCEN BAMBú: NOTEQ 44,75; PRESENT 3; SYSMESS 126; DONE
	defb 04fh,02ch,04bh,004h,003h,036h,07eh,016h,0ffh	; 48d8
; 5, ENCEN RAíZ: NOTEQ 44,75; PRESENT 21; SYSMESS 126; DONE
	defb 04fh,02ch,04bh,004h,015h,036h,07eh,016h,0ffh	; 48e1
; 5, ENCEN _: NOTAT 17; NOTAT 18; NOTAT 21; NOTAT 22; NOTAT 30; NOTAT 32; NOTAT 25; NOTAT 10; NOTAT 11; SKIP 2
	defb 001h,011h,001h,012h,001h,015h,001h,016h,001h,01eh,001h,020h,001h,019h,001h,00ah	; 48ea
	defb 001h,00bh,074h,002h,0ffh	; 48fa
; 5, ENCEN BAMBú: CARRIED 16; PRESENT 3; MESSAGE 39; DONE
	defb 008h,010h,004h,003h,026h,027h,016h,0ffh	; 48ff
; 5, ENCEN RAíZ: CARRIED 16; PRESENT 21; MESSAGE 39; DONE
	defb 008h,010h,004h,015h,026h,027h,016h,0ffh	; 4907
; 5, ENCEN BAMBú: CARRIED 16; PRESENT 3; SETCO 3; MES 38; LET 166,12; MESSAGE 40; AT 14; MESSAGE 22
	defb 008h,010h,004h,003h,038h,003h,04dh,026h,033h,0a6h,00ch,026h,028h,000h,00eh,026h	; 490f
	defb 016h,0ffh	; 491f
; 5, ENCEN BAMBú: CARRIED 16; PRESENT 3; SWAP 3,2; PLACE 3,0; DONE
	defb 008h,010h,004h,003h,02dh,003h,002h,02eh,003h,000h,016h,0ffh	; 4921
; 5, ENCEN RAíZ: CARRIED 21; CARRIED 16; SETCO 21; MESSAGE 38; LET 167,10; MES 94; SETCO 22; SYSMESS 39; AT 14; MESSAGE 22
	defb 008h,015h,008h,010h,038h,015h,026h,026h,033h,0a7h,00ah,04dh,05eh,038h,016h,036h	; 492d
	defb 027h,000h,00eh,026h,016h,0ffh	; 493d
; 5, ENCEN RAíZ: CARRIED 21; CARRIED 16; PLACE 21,0; PLACE 22,255; DONE
	defb 008h,015h,008h,010h,02eh,015h,000h,02eh,016h,0ffh,016h,0ffh	; 4943
; 5, ENCEN RAíZ: PRESENT 21; CARRIED 16; SETCO 21; MESSAGE 38; AT 14; MESSAGE 22
	defb 004h,015h,008h,010h,038h,015h,026h,026h,000h,00eh,026h,016h,0ffh	; 494f
; 5, ENCEN RAíZ: PRESENT 21; CARRIED 16; CREATE 22; PLACE 21,0; LET 167,10; DONE
	defb 004h,015h,008h,010h,02ch,016h,02eh,015h,000h,033h,0a7h,00ah,016h,0ffh	; 495c
; 5, ENCEN RAíZ: NOTDONE
	defb 067h,0ffh	; 496a
; 5, ENCEN BAMBú: NOTDONE
	defb 067h,0ffh	; 496c
; 5, APAGA ANTOR: PRESENT 2; SYSMESS 105; MESSAGE 95; DONE
	defb 004h,002h,036h,069h,026h,05fh,016h,0ffh	; 496e
; 5, AB _: AT 16; SET 146; NOTDONE
	defb 000h,010h,02fh,092h,067h,0ffh	; 4976
; 5, S _: AT 13; CLEAR 146; NOTDONE
	defb 000h,00dh,030h,092h,067h,0ffh	; 497c
; 5, AR _: AT 14; NOTCARR 2; ABSENT 22; ZERO 146; MESSAGE 23; DONE
	defb 000h,00eh,009h,002h,005h,016h,00bh,092h,026h,017h,016h,0ffh	; 4982
; 5, N _: AT 14; NOTCARR 2; ABSENT 22; NOTZERO 146; MESSAGE 23; DONE
	defb 000h,00eh,009h,002h,005h,016h,00ch,092h,026h,017h,016h,0ffh	; 498e
; 5, CAVA _: AT 16; CARRIED 23; PLUS 147,1
	defb 000h,010h,008h,017h,031h,093h,001h,0ffh	; 499a
; 5, CAVA _: AT 16; NOTCARR 23; MESSAGE 26; DONE
	defb 000h,010h,009h,017h,026h,01ah,016h,0ffh	; 49a2
; 5, CAVA _: AT 16; EQ 147,1; MESSAGE 24
	defb 000h,010h,00dh,093h,001h,026h,018h,0ffh	; 49aa
; 5, CAVA _: AT 16; EQ 147,2; MESSAGE 25; SET 148
	defb 000h,010h,00dh,093h,002h,026h,019h,02fh,094h,0ffh	; 49b2
; 5, CAVA _: AT 16; GT 147,2; MESSAGE 33
	defb 000h,010h,00eh,093h,002h,026h,021h,0ffh	; 49bc
; 5, ENTRA _: AT 16; NOTZERO 148; GOTO 17; RESTART
	defb 000h,010h,00ch,094h,025h,011h,075h,0ffh	; 49c4
; 5, AB AGUJE: AT 16; NOTZERO 148; GOTO 17; RESTART
	defb 000h,010h,00ch,094h,025h,011h,075h,0ffh	; 49cc
; 5, AB _: AT 16; NOTZERO 157; MESSAGE 23
	defb 000h,010h,00ch,09dh,026h,017h,0ffh	; 49d4
; 5, AB _: AT 16; GOTO 14; RESTART
	defb 000h,010h,025h,00eh,075h,0ffh	; 49db
; 5, ARMA PALA: CARRIED 14; CARRIED 12; DESTROY 14; DESTROY 12; PLACE 23,254; MESSAGE 59; DONE
	defb 008h,00eh,008h,00ch,02bh,00eh,02bh,00ch,02eh,017h,0feh,026h,03bh,016h,0ffh	; 49e1
; 5, APART LOSA: AT 17; ZERO 149; MESSAGE 27; SET 149; DONE
	defb 000h,011h,00bh,095h,026h,01bh,02fh,095h,016h,0ffh	; 49f0
; 5, APART LOSA: AT 17; MESSAGE 29; CLEAR 149; DONE
	defb 000h,011h,026h,01dh,030h,095h,016h,0ffh	; 49fa
; 5, APART LOSA: AT 18; NOTZERO 149; MESSAGE 28; CLEAR 149; DONE
	defb 000h,012h,00ch,095h,026h,01ch,030h,095h,016h,0ffh	; 4a02
; 5, APART LOSA: AT 18; ZERO 149; MESSAGE 27; SET 149; CLEAR 192; DONE
	defb 000h,012h,00bh,095h,026h,01bh,02fh,095h,030h,0c0h,016h,0ffh	; 4a0c
; 5, ENTRA _: AT 17; NOTZERO 149; NOTZERO 150; GOTO 18; RESTART
	defb 000h,011h,00ch,095h,00ch,096h,025h,012h,075h,0ffh	; 4a18
; 5, AR MESA: NOTZERO 196; SYSMESS 133; DONE
	defb 00ch,0c4h,036h,085h,016h,0ffh	; 4a22
; 5, AR MESA: AT 15; ZERO 196; SET 196; SETCO 4; MESSAGE 84; DONE
	defb 000h,00fh,00bh,0c4h,02fh,0c4h,038h,004h,026h,054h,016h,0ffh	; 4a28
; 5, SAL _: AT 15; NOTZERO 196; CLEAR 196; MESSAGE 83; NOTDONE
	defb 000h,00fh,00ch,0c4h,030h,0c4h,026h,053h,067h,0ffh	; 4a34
; 5, AR _: AT 15; NOTZERO 196; NOTDONE
	defb 000h,00fh,00ch,0c4h,067h,0ffh	; 4a3e
; 5, AB _: AT 15; NOTZERO 196; CLEAR 196; MESSAGE 83; DONE
	defb 000h,00fh,00ch,0c4h,030h,0c4h,026h,053h,016h,0ffh	; 4a44
; 5, ROMPE BOTEL: CARRIED 7; MESSAGE 36; CREATE 16; DESTROY 7; DONE
	defb 008h,007h,026h,024h,02ch,010h,02bh,007h,016h,0ffh	; 4a4e
; 5, ROMPE BASE: CARRIED 16; MESSAGE 37; DESTROY 16; DONE
	defb 008h,010h,026h,025h,02bh,010h,016h,0ffh	; 4a58
; 5, SOPLA CARAC: CARRIED 13; MES 41
	defb 008h,00dh,04dh,029h,0ffh	; 4a60
; 5, SOPLA CARAC: AT 26; ZERO 152; CARRIED 13; MESSAGE 43; SET 152; DONE
	defb 000h,01ah,00bh,098h,008h,00dh,026h,02bh,02fh,098h,016h,0ffh	; 4a65
; 5, SOPLA CARAC: CARRIED 13; MESSAGE 42; DONE
	defb 008h,00dh,026h,02ah,016h,0ffh	; 4a71
; 5, SOPLA _: NOTEQ 34,68; SYSMESS 91; DONE
	defb 04fh,022h,044h,036h,05bh,016h,0ffh	; 4a77
; 5, SALTA _: AT 26; NOTZERO 152; MESSAGE 44; ANYKEY; GOTO 30; RESTART
	defb 000h,01ah,00ch,098h,026h,02ch,018h,025h,01eh,075h,0ffh	; 4a7e
; 5, ENTRA _: AT 30; GOTO 32; MESSAGE 45; ANYKEY; RESTART
	defb 000h,01eh,025h,020h,026h,02dh,018h,075h,0ffh	; 4a89
; 5, APART LOSA: AT 32; ZERO 153; MESSAGE 61; SET 153; DONE
	defb 000h,020h,00bh,099h,026h,03dh,02fh,099h,016h,0ffh	; 4a92
; 5, SAL _: AT 32; NOTZERO 153; MESSAGE 52; GOTO 23; ANYKEY; RESTART
	defb 000h,020h,00ch,099h,026h,034h,025h,017h,018h,075h,0ffh	; 4a9c
; 5, INSER íDOLO: AT 21; PROCESS 33; ZERO 2; SYSMESS 28; DONE
	defb 000h,015h,04bh,021h,00bh,002h,036h,01ch,016h,0ffh	; 4aa7
; 5, INSER íDOLO: AT 21; PROCESS 33; NOTZERO 2; ABSENT 2; SYSMESS 0; DONE
	defb 000h,015h,04bh,021h,00ch,002h,005h,002h,036h,000h,016h,0ffh	; 4ab1
; 5, INSER íDOLO: AT 21; PROCESS 33; GT 2,1; EQ 35,255; SYSMESS 85; DONE
	defb 000h,015h,04bh,021h,00eh,002h,001h,00dh,023h,0ffh,036h,055h,016h,0ffh	; 4abd
; 5, INSER íDOLO: AT 21; EQ 51,6; LET 35,71
	defb 000h,015h,00dh,033h,006h,033h,023h,047h,0ffh	; 4acb
; 5, INSER íDOLO: AT 21; EQ 35,71; CARRIED 6; ZERO 155; MESSAGE 54; LET 155,1; SET 193; PLACE 6,0; DONE
	defb 000h,015h,00dh,023h,047h,008h,006h,00bh,09bh,026h,036h,033h,09bh,001h,02fh,0c1h	; 4ad4
	defb 02eh,006h,000h,016h,0ffh	; 4ae4
; 5, INSER íDOLO: AT 21; NOTEQ 35,71; CARRIED @51; MESSAGE 139; DONE
	defb 000h,015h,04fh,023h,047h,088h,033h,026h,08bh,016h,0ffh	; 4ae9
; 5, INSER _: CARRIED @51; ABSENT 2; SYSMESS 0; DONE
	defb 088h,033h,005h,002h,036h,000h,016h,0ffh	; 4af4
; 5, INSER _: CARRIED @51; MESSAGE 139; DONE
	defb 088h,033h,026h,08bh,016h,0ffh	; 4afc
; 5, INSER _: NOTCARR @51; SYSMESS 28; DONE
	defb 089h,033h,036h,01ch,016h,0ffh	; 4b02
; 5, INSER _: NOTDONE
	defb 067h,0ffh	; 4b08
; 5, APART LOSA: AT 21; EQ 155,1; MESSAGE 55; LET 155,2; DONE
	defb 000h,015h,00dh,09bh,001h,026h,037h,033h,09bh,002h,016h,0ffh	; 4b0a
; 5, BEBER CAZO: CARRIED 10; ZERO 169; MESSAGE 99; SET 169; DONE
	defb 008h,00ah,00bh,0a9h,026h,063h,02fh,0a9h,016h,0ffh	; 4b16
; 5, BEBER CAZO: CARRIED 10; SYSMESS 105; SYSMESS 78; SYSMESS 103; NEWLINE; DONE
	defb 008h,00ah,036h,069h,036h,04eh,036h,067h,034h,016h,0ffh	; 4b20
; 5, ATACA BORRE: ABSENT 18; NOTDONE
	defb 005h,012h,067h,0ffh	; 4b2b
; 5, ATACA BORRE: NOTCARR 11; NOTDONE
	defb 009h,00bh,067h,0ffh	; 4b2f
; 5, ATACA BORRE: PLACE 18,0; MES 112
	defb 02eh,012h,000h,04dh,070h,0ffh	; 4b33
; 5, ATACA BORRE: AT 23; NOTZERO 194; MES 88; MES 113; MESSAGE 114; SET 175; DONE
	defb 000h,017h,00ch,0c2h,04dh,058h,04dh,071h,026h,072h,02fh,0afh,016h,0ffh	; 4b39
; 5, ATACA BORRE: MES 88; MESSAGE 113; DONE
	defb 04dh,058h,026h,071h,016h,0ffh	; 4b47
; 5, GIRA PLOMA: NOTAT 35; CARRIED 19; MESSAGE 72; DONE
	defb 001h,023h,008h,013h,026h,048h,016h,0ffh	; 4b4d
; 5, _ _: NOTAT 35; SKIP 16
	defb 001h,023h,074h,010h,0ffh	; 4b55
; 5, CRUZA ESCAL: ZERO 160; NOTDONE
	defb 00bh,0a0h,067h,0ffh	; 4b5a
; 5, CRUZA PISCI: NOTZERO 160; GOTO 38; RESTART
	defb 00ch,0a0h,025h,026h,075h,0ffh	; 4b5e
; 5, CRUZA PISCI: ZERO 160; SYNONYM 65,255
	defb 00bh,0a0h,024h,041h,0ffh,0ffh	; 4b64
; 5, SALTA _: SYNONYM 65,255
	defb 024h,041h,0ffh,0ffh	; 4b6a
; 5, AB _: SYNONYM 65,255
	defb 024h,041h,0ffh,0ffh	; 4b6e
; 5, NADA _: MESSAGE 71; GOTO 7; RESTART
	defb 026h,047h,025h,007h,075h,0ffh	; 4b72
; 5, _ _: NOTCARR 19; SKIP 7
	defb 009h,013h,074h,007h,0ffh	; 4b78
; 5, O _: NOTZERO 159; CLEAR 159; MESSAGE 76; NOTDONE
	defb 00ch,09fh,030h,09fh,026h,04ch,067h,0ffh	; 4b7d
; 5, GIRA PLOMA: NOTZERO 159; CLEAR 159; MESSAGE 76; DONE
	defb 00ch,09fh,030h,09fh,026h,04ch,016h,0ffh	; 4b85
; 5, GIRA PLOMA: MES 72
	defb 04dh,048h,0ffh	; 4b8d
; 5, GIRA PLOMA: ISAT 24,252; ZERO 160; PLUS 161,1; NOTEQ 161,3; MES 73
	defb 037h,018h,0fch,00bh,0a0h,031h,0a1h,001h,04fh,0a1h,003h,04dh,049h,0ffh	; 4b90
; 5, GIRA PLOMA: EQ 161,3; ZERO 160; MESSAGE 74; SET 159; CLEAR 161; DONE
	defb 00dh,0a1h,003h,00bh,0a0h,026h,04ah,02fh,09fh,030h,0a1h,016h,0ffh	; 4b9e
; 5, GIRA PLOMA: NEWLINE
	defb 034h,0ffh	; 4bab
; 5, ESTIR PLOMA: CARRIED 19; SYNONYM 125,61
	defb 008h,013h,024h,07dh,03dh,0ffh	; 4bad
; 5, ESTIR CUERD: NOTZERO 159; MES 77; SET 160; MESSAGE 76; CLEAR 159; DONE
	defb 00ch,09fh,04dh,04dh,02fh,0a0h,026h,04ch,030h,09fh,016h,0ffh	; 4bb3
; 5, ESTIR CUERD: NOTDONE
	defb 067h,0ffh	; 4bbf
; 5, CRUZA ESCAL: AT 38; ZERO 160; NOTDONE
	defb 000h,026h,00bh,0a0h,067h,0ffh	; 4bc1
; 5, CRUZA PISCI: AT 38; NOTZERO 160; GOTO 35; RESTART
	defb 000h,026h,00ch,0a0h,025h,023h,075h,0ffh	; 4bc7
; 5, CRUZA PISCI: AT 38; ZERO 160; SYNONYM 65,255
	defb 000h,026h,00bh,0a0h,024h,041h,0ffh,0ffh	; 4bcf
; 5, SALTA _: AT 38; SYNONYM 65,255
	defb 000h,026h,024h,041h,0ffh,0ffh	; 4bd7
; 5, NADA _: AT 38; MESSAGE 71; GOTO 7; RESTART
	defb 000h,026h,026h,047h,025h,007h,075h,0ffh	; 4bdd
; 5, AR _: AT 19; NOTZERO 162; ZERO 164; MESSAGE 85; SET 164; DONE
	defb 000h,013h,00ch,0a2h,00bh,0a4h,026h,055h,02fh,0a4h,016h,0ffh	; 4be5
; 5, AB _: AT 19; NOTZERO 164; CLEAR 164; MESSAGE 83; DONE
	defb 000h,013h,00ch,0a4h,030h,0a4h,026h,053h,016h,0ffh	; 4bf1
; 5, AR _: AT 19; NOTZERO 164; SYSMESS 133; DONE
	defb 000h,013h,00ch,0a4h,036h,085h,016h,0ffh	; 4bfb
; 5, _ _: NOTAT 29; NOTAT 36; NOTAT 1; SKIP 10
	defb 001h,01dh,001h,024h,001h,001h,074h,00ah,0ffh	; 4c03
; 5, AR _: ZERO 154; ZERO 170; NOTAT 1; COPYFF 38,171; GOTO 1; MESSAGE 109; DONE
	defb 00bh,09ah,00bh,0aah,001h,001h,07dh,026h,0abh,025h,001h,026h,06dh,016h,0ffh	; 4c0c
; 5, AR _: ZERO 154; NOTZERO 170; NOTAT 1; MESSAGE 107; ANYKEY; GOTO 1; LET 171,36; RESTART
	defb 00bh,09ah,00ch,0aah,001h,001h,026h,06bh,018h,025h,001h,033h,0abh,024h,075h,0ffh	; 4c1b
; 5, ABAND BALSA: AT 1; SYNONYM 10,255
	defb 000h,001h,024h,00ah,0ffh,0ffh	; 4c2b
; 5, AB _: ZERO 154; ZERO 170; AT 1; GOTO @171; MESSAGE 106; DONE
	defb 00bh,09ah,00bh,0aah,000h,001h,0a5h,0abh,026h,06ah,016h,0ffh	; 4c31
; 5, AB _: AT 1; SYNONYM 65,255
	defb 000h,001h,024h,041h,0ffh,0ffh	; 4c3d
; 5, N _: ZERO 154; ZERO 170; AT 1; EQ 171,29; GOTO @171; MESSAGE 106; NOTDONE
	defb 00bh,09ah,00bh,0aah,000h,001h,00dh,0abh,01dh,0a5h,0abh,026h,06ah,067h,0ffh	; 4c43
; 5, BOTA BALSA: AT 29; ZERO 154; ZERO 170; NOTAT 1; SET 170; MES 108; MESSAGE 104; LET 172,5; DONE
	defb 000h,01dh,00bh,09ah,00bh,0aah,001h,001h,02fh,0aah,04dh,06ch,026h,068h,033h,0ach	; 4c52
	defb 005h,016h,0ffh	; 4c62
; 5, SALTA _: SYNONYM 65,255
	defb 024h,041h,0ffh,0ffh	; 4c65
; 5, NADA _: AT 1; GOTO @171; MESSAGE 106; RESTART
	defb 000h,001h,0a5h,0abh,026h,06ah,075h,0ffh	; 4c69
; 5, NADA _: AT 29; GOTO 36; RESTART
	defb 000h,01dh,025h,024h,075h,0ffh	; 4c71
; 5, AR _: NOTDONE
	defb 067h,0ffh	; 4c77
; 5, NADA _: NOTDONE
	defb 067h,0ffh	; 4c79

; ----- proceso 5: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_5:
; AD _
	defb 038h,0ffh,0f4h,043h	; 4c7b
; DIBUJ _
	defb 02eh,0ffh,0f8h,043h	; 4c7f
; TEXTO _
	defb 02fh,0ffh,0fch,043h	; 4c83
; RS _
	defb 034h,0ffh,002h,044h	; 4c87
; LR _
	defb 035h,0ffh,006h,044h	; 4c8b
; GRABA LOSA
	defb 055h,04ch,00ah,044h	; 4c8f
; GRABA _
	defb 055h,0ffh,00fh,044h	; 4c93
; CARGA LOSA
	defb 056h,04ch,013h,044h	; 4c97
; CARGA LOSA
	defb 056h,04ch,019h,044h	; 4c9b
; CARGA _
	defb 056h,0ffh,01bh,044h	; 4c9f
; ACABA _
	defb 04fh,0ffh,021h,044h	; 4ca3
; ACABA _
	defb 04fh,0ffh,026h,044h	; 4ca7
; SALID _
	defb 032h,0ffh,028h,044h	; 4cab
; ESPER _
	defb 028h,0ffh,02ch,044h	; 4caf
; O _
	defb 004h,0ffh,030h,044h	; 4cb3
; O _
	defb 004h,0ffh,040h,044h	; 4cb7
; AR _
	defb 009h,0ffh,046h,044h	; 4cbb
; _ _
	defb 0ffh,0ffh,055h,044h	; 4cbf
; AR _
	defb 009h,0ffh,05ah,044h	; 4cc3
; SALTA _
	defb 073h,0ffh,060h,044h	; 4cc7
; CRUZA PISCI
	defb 07eh,056h,066h,044h	; 4ccb
; AR MESA
	defb 009h,05bh,06eh,044h	; 4ccf
; ABRE _
	defb 05ah,0ffh,074h,044h	; 4cd3
; CERRA _
	defb 05bh,0ffh,077h,044h	; 4cd7
; ABAND TODO
	defb 04ch,031h,07ah,044h	; 4cdb
; ABAND _
	defb 04ch,0ffh,07dh,044h	; 4cdf
; ABAND BALSA
	defb 04ch,036h,08fh,044h	; 4ce3
; ABAND BALSA
	defb 04ch,036h,09ch,044h	; 4ce7
; ABAND BALSA
	defb 04ch,036h,0a4h,044h	; 4ceb
; ABAND BALSA
	defb 04ch,036h,0afh,044h	; 4cef
; ABAND BALSA
	defb 04ch,036h,0c4h,044h	; 4cf3
; _ _
	defb 0ffh,0ffh,0cdh,044h	; 4cf7
; ABAND PLOMA
	defb 04ch,04ah,0d4h,044h	; 4cfb
; ABAND ESCAL
	defb 04ch,055h,0e0h,044h	; 4cff
; APOYA ESCAL
	defb 062h,055h,0eah,044h	; 4d03
; APOYA ESCAL
	defb 062h,055h,0f8h,044h	; 4d07
; ABAND BORRE
	defb 04ch,097h,000h,045h	; 4d0b
; ABAND BORRE
	defb 04ch,097h,00eh,045h	; 4d0f
; ABAND BORRE
	defb 04ch,097h,016h,045h	; 4d13
; ABAND BORRE
	defb 04ch,097h,01ch,045h	; 4d17
; ABAND BORRE
	defb 04ch,097h,022h,045h	; 4d1b
; ABAND BORRE
	defb 04ch,097h,02bh,045h	; 4d1f
; ABAND CAZO
	defb 04ch,041h,033h,045h	; 4d23
; ABAND _
	defb 04ch,0ffh,03ch,045h	; 4d27
; ABAND _
	defb 04ch,0ffh,049h,045h	; 4d2b
; ABAND _
	defb 04ch,0ffh,04dh,045h	; 4d2f
; ABAND _
	defb 04ch,0ffh,04fh,045h	; 4d33
; INTRO AGUJE
	defb 053h,048h,051h,045h	; 4d37
; INTRO MESA
	defb 053h,05bh,053h,045h	; 4d3b
; INTRO _
	defb 053h,0ffh,055h,045h	; 4d3f
; INTRO _
	defb 053h,0ffh,05dh,045h	; 4d43
; INTRO _
	defb 053h,0ffh,069h,045h	; 4d47
; INTRO _
	defb 053h,0ffh,071h,045h	; 4d4b
; INTRO _
	defb 053h,0ffh,076h,045h	; 4d4f
; INTRO _
	defb 053h,0ffh,082h,045h	; 4d53
; INTRO _
	defb 053h,0ffh,089h,045h	; 4d57
; INTRO _
	defb 053h,0ffh,095h,045h	; 4d5b
; INTRO _
	defb 053h,0ffh,09ch,045h	; 4d5f
; INTRO _
	defb 053h,0ffh,0a1h,045h	; 4d63
; INTRO TODO
	defb 053h,031h,0a7h,045h	; 4d67
; INTRO _
	defb 053h,0ffh,0aah,045h	; 4d6b
; INTRO _
	defb 053h,0ffh,0afh,045h	; 4d6f
; INTRO _
	defb 053h,0ffh,0bdh,045h	; 4d73
; SACA íDOLO
	defb 054h,03ah,0c1h,045h	; 4d77
; SACA _
	defb 054h,0ffh,0d0h,045h	; 4d7b
; SACA _
	defb 054h,0ffh,0d7h,045h	; 4d7f
; SACA _
	defb 054h,0ffh,0e3h,045h	; 4d83
; SACA _
	defb 054h,0ffh,0e9h,045h	; 4d87
; SACA _
	defb 054h,0ffh,0eeh,045h	; 4d8b
; SACA _
	defb 054h,0ffh,0fah,045h	; 4d8f
; SACA _
	defb 054h,0ffh,001h,046h	; 4d93
; SACA _
	defb 054h,0ffh,00dh,046h	; 4d97
; SACA AGUJE
	defb 054h,048h,014h,046h	; 4d9b
; SACA TODO
	defb 054h,031h,016h,046h	; 4d9f
; SACA _
	defb 054h,0ffh,019h,046h	; 4da3
; SACA _
	defb 054h,0ffh,01dh,046h	; 4da7
; _ _
	defb 0ffh,0ffh,01fh,046h	; 4dab
; AGARR BAMBú
	defb 04bh,037h,02ah,046h	; 4daf
; AGARR MESA
	defb 04bh,05bh,032h,046h	; 4db3
; AGARR CAJóN
	defb 04bh,047h,038h,046h	; 4db7
; AGARR AGUJE
	defb 04bh,048h,03eh,046h	; 4dbb
; AGARR TODO
	defb 04bh,031h,040h,046h	; 4dbf
; AGARR HOJA
	defb 04bh,045h,043h,046h	; 4dc3
; AGARR BALSA
	defb 04bh,036h,051h,046h	; 4dc7
; AGARR BALSA
	defb 04bh,036h,05fh,046h	; 4dcb
; AGARR BAMBú
	defb 04bh,037h,068h,046h	; 4dcf
; AGARR BAMBú
	defb 04bh,037h,071h,046h	; 4dd3
; AGARR BAMBú
	defb 04bh,037h,078h,046h	; 4dd7
; AGARR RAíZ
	defb 04bh,052h,081h,046h	; 4ddb
; AGARR ESCAL
	defb 04bh,055h,08ah,046h	; 4ddf
; AGARR ESCAL
	defb 04bh,055h,091h,046h	; 4de3
; AGARR ESCAL
	defb 04bh,055h,09fh,046h	; 4de7
; AGARR ESCAL
	defb 04bh,055h,0a6h,046h	; 4deb
; AGARR ESCAL
	defb 04bh,055h,0ach,046h	; 4def
; AGARR ESCAL
	defb 04bh,055h,0b6h,046h	; 4df3
; AGARR BORRE
	defb 04bh,097h,0c3h,046h	; 4df7
; AGARR BORRE
	defb 04bh,097h,0d1h,046h	; 4dfb
; AGARR íDOLO
	defb 04bh,03ah,0d7h,046h	; 4dff
; AGARR íDOLO
	defb 04bh,03ah,0e6h,046h	; 4e03
; AGARR _
	defb 04bh,0ffh,0f3h,046h	; 4e07
; AGARR _
	defb 04bh,0ffh,0feh,046h	; 4e0b
; AGARR _
	defb 04bh,0ffh,007h,047h	; 4e0f
; AGARR _
	defb 04bh,0ffh,00ah,047h	; 4e13
; DESCR _
	defb 04eh,0ffh,00ch,047h	; 4e17
; EX _
	defb 050h,0ffh,00eh,047h	; 4e1b
; EX _
	defb 050h,0ffh,017h,047h	; 4e1f
; I _
	defb 04dh,0ffh,01dh,047h	; 4e23
; I _
	defb 04dh,0ffh,026h,047h	; 4e27
; I _
	defb 04dh,0ffh,02ch,047h	; 4e2b
; ATACA MUJER
	defb 061h,096h,035h,047h	; 4e2f
; DECIR MUJER
	defb 059h,096h,03bh,047h	; 4e33
; DECIR _
	defb 059h,0ffh,041h,047h	; 4e37
; DECIR MUJER
	defb 059h,096h,04ch,047h	; 4e3b
; DECIR _
	defb 059h,0ffh,055h,047h	; 4e3f
; DECIR MUJER
	defb 059h,096h,059h,047h	; 4e43
; DA CAZO
	defb 030h,041h,05bh,047h	; 4e47
; DA CAZO
	defb 030h,041h,061h,047h	; 4e4b
; DA CAZO
	defb 030h,041h,071h,047h	; 4e4f
; DA _
	defb 030h,0ffh,07ch,047h	; 4e53
; DA _
	defb 030h,0ffh,082h,047h	; 4e57
; DA _
	defb 030h,0ffh,088h,047h	; 4e5b
; DA _
	defb 030h,0ffh,08eh,047h	; 4e5f
; DA íDOLO
	defb 030h,03ah,093h,047h	; 4e63
; DA íDOLO
	defb 030h,03ah,0a1h,047h	; 4e67
; DA _
	defb 030h,0ffh,0ach,047h	; 4e6b
; DA íDOLO
	defb 030h,03ah,0b6h,047h	; 4e6f
; DA íDOLO
	defb 030h,03ah,0cbh,047h	; 4e73
; DA _
	defb 030h,0ffh,0ddh,047h	; 4e77
; PEDIR _
	defb 064h,0ffh,0e3h,047h	; 4e7b
; PEDIR _
	defb 064h,0ffh,0e8h,047h	; 4e7f
; PEDIR _
	defb 064h,0ffh,0ech,047h	; 4e83
; PEDIR _
	defb 064h,0ffh,0f0h,047h	; 4e87
; _ _
	defb 0ffh,0ffh,0fdh,047h	; 4e8b
; AR _
	defb 009h,0ffh,00ah,048h	; 4e8f
; AR _
	defb 009h,0ffh,011h,048h	; 4e93
; AR _
	defb 009h,0ffh,01fh,048h	; 4e97
; _ _
	defb 0ffh,0ffh,02dh,048h	; 4e9b
; NADA COSTA
	defb 041h,034h,035h,048h	; 4e9f
; NADA COSTA
	defb 041h,034h,03ch,048h	; 4ea3
; NADA _
	defb 041h,0ffh,043h,048h	; 4ea7
; NADA _
	defb 041h,0ffh,049h,048h	; 4eab
; AB _
	defb 00ah,0ffh,04dh,048h	; 4eaf
; SALTA _
	defb 073h,0ffh,051h,048h	; 4eb3
; SALTA _
	defb 073h,0ffh,056h,048h	; 4eb7
; SALTA _
	defb 073h,0ffh,06bh,048h	; 4ebb
; REMA _
	defb 072h,0ffh,06dh,048h	; 4ebf
; APART BALSA
	defb 039h,036h,070h,048h	; 4ec3
; APOYA NUDOS
	defb 062h,05eh,080h,048h	; 4ec7
; _ _
	defb 0ffh,0ffh,088h,048h	; 4ecb
; AB _
	defb 00ah,0ffh,08bh,048h	; 4ecf
; SALTA _
	defb 073h,0ffh,092h,048h	; 4ed3
; APOYA NUDOS
	defb 062h,05eh,099h,048h	; 4ed7
; O _
	defb 004h,0ffh,09fh,048h	; 4edb
; E _
	defb 003h,0ffh,0a7h,048h	; 4edf
; NADA _
	defb 041h,0ffh,0b3h,048h	; 4ee3
; O _
	defb 004h,0ffh,0beh,048h	; 4ee7
; E _
	defb 003h,0ffh,0cah,048h	; 4eeb
; ATACA ABEJA
	defb 061h,04eh,0d2h,048h	; 4eef
; ENCEN BAMBú
	defb 074h,037h,0d8h,048h	; 4ef3
; ENCEN RAíZ
	defb 074h,052h,0e1h,048h	; 4ef7
; ENCEN _
	defb 074h,0ffh,0eah,048h	; 4efb
; ENCEN BAMBú
	defb 074h,037h,0ffh,048h	; 4eff
; ENCEN RAíZ
	defb 074h,052h,007h,049h	; 4f03
; ENCEN BAMBú
	defb 074h,037h,00fh,049h	; 4f07
; ENCEN BAMBú
	defb 074h,037h,021h,049h	; 4f0b
; ENCEN RAíZ
	defb 074h,052h,02dh,049h	; 4f0f
; ENCEN RAíZ
	defb 074h,052h,043h,049h	; 4f13
; ENCEN RAíZ
	defb 074h,052h,04fh,049h	; 4f17
; ENCEN RAíZ
	defb 074h,052h,05ch,049h	; 4f1b
; ENCEN RAíZ
	defb 074h,052h,06ah,049h	; 4f1f
; ENCEN BAMBú
	defb 074h,037h,06ch,049h	; 4f23
; APAGA ANTOR
	defb 082h,04fh,06eh,049h	; 4f27
; AB _
	defb 00ah,0ffh,076h,049h	; 4f2b
; S _
	defb 002h,0ffh,07ch,049h	; 4f2f
; AR _
	defb 009h,0ffh,082h,049h	; 4f33
; N _
	defb 001h,0ffh,08eh,049h	; 4f37
; CAVA _
	defb 075h,0ffh,09ah,049h	; 4f3b
; CAVA _
	defb 075h,0ffh,0a2h,049h	; 4f3f
; CAVA _
	defb 075h,0ffh,0aah,049h	; 4f43
; CAVA _
	defb 075h,0ffh,0b2h,049h	; 4f47
; CAVA _
	defb 075h,0ffh,0bch,049h	; 4f4b
; ENTRA _
	defb 00bh,0ffh,0c4h,049h	; 4f4f
; AB AGUJE
	defb 00ah,048h,0cch,049h	; 4f53
; AB _
	defb 00ah,0ffh,0d4h,049h	; 4f57
; AB _
	defb 00ah,0ffh,0dbh,049h	; 4f5b
; ARMA PALA
	defb 079h,040h,0e1h,049h	; 4f5f
; APART LOSA
	defb 039h,04ch,0f0h,049h	; 4f63
; APART LOSA
	defb 039h,04ch,0fah,049h	; 4f67
; APART LOSA
	defb 039h,04ch,002h,04ah	; 4f6b
; APART LOSA
	defb 039h,04ch,00ch,04ah	; 4f6f
; ENTRA _
	defb 00bh,0ffh,018h,04ah	; 4f73
; AR MESA
	defb 009h,05bh,022h,04ah	; 4f77
; AR MESA
	defb 009h,05bh,028h,04ah	; 4f7b
; SAL _
	defb 00ch,0ffh,034h,04ah	; 4f7f
; AR _
	defb 009h,0ffh,03eh,04ah	; 4f83
; AB _
	defb 00ah,0ffh,044h,04ah	; 4f87
; ROMPE BOTEL
	defb 077h,03eh,04eh,04ah	; 4f8b
; ROMPE BASE
	defb 077h,04bh,058h,04ah	; 4f8f
; SOPLA CARAC
	defb 078h,044h,060h,04ah	; 4f93
; SOPLA CARAC
	defb 078h,044h,065h,04ah	; 4f97
; SOPLA CARAC
	defb 078h,044h,071h,04ah	; 4f9b
; SOPLA _
	defb 078h,0ffh,077h,04ah	; 4f9f
; SALTA _
	defb 073h,0ffh,07eh,04ah	; 4fa3
; ENTRA _
	defb 00bh,0ffh,089h,04ah	; 4fa7
; APART LOSA
	defb 039h,04ch,092h,04ah	; 4fab
; SAL _
	defb 00ch,0ffh,09ch,04ah	; 4faf
; INSER íDOLO
	defb 083h,03ah,0a7h,04ah	; 4fb3
; INSER íDOLO
	defb 083h,03ah,0b1h,04ah	; 4fb7
; INSER íDOLO
	defb 083h,03ah,0bdh,04ah	; 4fbb
; INSER íDOLO
	defb 083h,03ah,0cbh,04ah	; 4fbf
; INSER íDOLO
	defb 083h,03ah,0d4h,04ah	; 4fc3
; INSER íDOLO
	defb 083h,03ah,0e9h,04ah	; 4fc7
; INSER _
	defb 083h,0ffh,0f4h,04ah	; 4fcb
; INSER _
	defb 083h,0ffh,0fch,04ah	; 4fcf
; INSER _
	defb 083h,0ffh,002h,04bh	; 4fd3
; INSER _
	defb 083h,0ffh,008h,04bh	; 4fd7
; APART LOSA
	defb 039h,04ch,00ah,04bh	; 4fdb
; BEBER CAZO
	defb 080h,041h,016h,04bh	; 4fdf
; BEBER CAZO
	defb 080h,041h,020h,04bh	; 4fe3
; ATACA BORRE
	defb 061h,097h,02bh,04bh	; 4fe7
; ATACA BORRE
	defb 061h,097h,02fh,04bh	; 4feb
; ATACA BORRE
	defb 061h,097h,033h,04bh	; 4fef
; ATACA BORRE
	defb 061h,097h,039h,04bh	; 4ff3
; ATACA BORRE
	defb 061h,097h,047h,04bh	; 4ff7
; GIRA PLOMA
	defb 07ch,04ah,04dh,04bh	; 4ffb
; _ _
	defb 0ffh,0ffh,055h,04bh	; 4fff
; CRUZA ESCAL
	defb 07eh,055h,05ah,04bh	; 5003
; CRUZA PISCI
	defb 07eh,056h,05eh,04bh	; 5007
; CRUZA PISCI
	defb 07eh,056h,064h,04bh	; 500b
; SALTA _
	defb 073h,0ffh,06ah,04bh	; 500f
; AB _
	defb 00ah,0ffh,06eh,04bh	; 5013
; NADA _
	defb 041h,0ffh,072h,04bh	; 5017
; _ _
	defb 0ffh,0ffh,078h,04bh	; 501b
; O _
	defb 004h,0ffh,07dh,04bh	; 501f
; GIRA PLOMA
	defb 07ch,04ah,085h,04bh	; 5023
; GIRA PLOMA
	defb 07ch,04ah,08dh,04bh	; 5027
; GIRA PLOMA
	defb 07ch,04ah,090h,04bh	; 502b
; GIRA PLOMA
	defb 07ch,04ah,09eh,04bh	; 502f
; GIRA PLOMA
	defb 07ch,04ah,0abh,04bh	; 5033
; ESTIR PLOMA
	defb 07dh,04ah,0adh,04bh	; 5037
; ESTIR CUERD
	defb 07dh,03dh,0b3h,04bh	; 503b
; ESTIR CUERD
	defb 07dh,03dh,0bfh,04bh	; 503f
; CRUZA ESCAL
	defb 07eh,055h,0c1h,04bh	; 5043
; CRUZA PISCI
	defb 07eh,056h,0c7h,04bh	; 5047
; CRUZA PISCI
	defb 07eh,056h,0cfh,04bh	; 504b
; SALTA _
	defb 073h,0ffh,0d7h,04bh	; 504f
; NADA _
	defb 041h,0ffh,0ddh,04bh	; 5053
; AR _
	defb 009h,0ffh,0e5h,04bh	; 5057
; AB _
	defb 00ah,0ffh,0f1h,04bh	; 505b
; AR _
	defb 009h,0ffh,0fbh,04bh	; 505f
; _ _
	defb 0ffh,0ffh,003h,04ch	; 5063
; AR _
	defb 009h,0ffh,00ch,04ch	; 5067
; AR _
	defb 009h,0ffh,01bh,04ch	; 506b
; ABAND BALSA
	defb 04ch,036h,02bh,04ch	; 506f
; AB _
	defb 00ah,0ffh,031h,04ch	; 5073
; AB _
	defb 00ah,0ffh,03dh,04ch	; 5077
; N _
	defb 001h,0ffh,043h,04ch	; 507b
; BOTA BALSA
	defb 081h,036h,052h,04ch	; 507f
; SALTA _
	defb 073h,0ffh,065h,04ch	; 5083
; NADA _
	defb 041h,0ffh,069h,04ch	; 5087
; NADA _
	defb 041h,0ffh,071h,04ch	; 508b
; AR _
	defb 009h,0ffh,077h,04ch	; 508f
; NADA _
	defb 041h,0ffh,079h,04ch	; 5093
; fin del proceso 5
	defb 000h,000h	; 5097
; 6, _ _: WINDOW 2; WINAT 1,0; WINSIZE 14,127; WINDOW 3; WINAT 0,0; WINSIZE 1,127; MODE 2; PROCESS 22
	defb 04eh,002h,052h,001h,000h,06bh,00eh,07fh,04eh,003h,052h,000h,000h,06bh,001h,07fh	; 5099
	defb 051h,002h,04bh,016h,0ffh	; 50a9
; 6, _ _: CLEAR 253
	defb 030h,0fdh,0ffh	; 50ae
; 6, _ _: NOTEQ 253,29; NOTEQ 253,62; CLEAR @253
	defb 04fh,0fdh,01dh,04fh,0fdh,03eh,0b0h,0fdh,0ffh	; 50b1
; 6, _ _: PLUS 253,1; LT 253,253; SKIP 254
	defb 031h,0fdh,001h,00fh,0fdh,0fdh,074h,0feh,0ffh	; 50ba
; 6, _ _: RESET; LET 42,2; CLEAR 48; LET 53,64; HASNAT 246
	defb 07fh,033h,02ah,002h,030h,030h,033h,035h,040h,03bh,0f6h,0ffh	; 50c3
; 6, _ _: LET 52,34; LET 37,6; LET 68,78
	defb 033h,034h,022h,033h,025h,006h,033h,044h,04eh,0ffh	; 50cf
; 6, _ _: LET 180,1; LET 181,2; CLEAR 182; LET 185,20
	defb 033h,0b4h,001h,033h,0b5h,002h,030h,0b6h,033h,0b9h,014h,0ffh	; 50d9

; ----- proceso 6: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_6:
; _ _
	defb 0ffh,0ffh,099h,050h	; 50e5
; _ _
	defb 0ffh,0ffh,0aeh,050h	; 50e9
; _ _
	defb 0ffh,0ffh,0b1h,050h	; 50ed
; _ _
	defb 0ffh,0ffh,0bah,050h	; 50f1
; _ _
	defb 0ffh,0ffh,0c3h,050h	; 50f5
; _ _
	defb 0ffh,0ffh,0cfh,050h	; 50f9
; _ _
	defb 0ffh,0ffh,0d9h,050h	; 50fd
; fin del proceso 6
	defb 000h,000h	; 5101
; 7, _ _: WINDOW 3; PRINTAT 0,24; HASNAT 247; TAB 44
	defb 04eh,003h,063h,000h,018h,03bh,0f7h,076h,02ch,0ffh	; 5103
; 7, _ _: SPACE; SYSMESS 17; DPRINT 31; WINDOW 1; NOTDONE
	defb 039h,036h,011h,01bh,01fh,04eh,001h,067h,0ffh	; 510d

; ----- proceso 7: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_7:
; _ _
	defb 0ffh,0ffh,003h,051h	; 5116
; _ _
	defb 0ffh,0ffh,00dh,051h	; 511a
; fin del proceso 7
	defb 000h,000h	; 511e
; 8, _ _: ZERO 1; NEWLINE; NOTDONE
	defb 00bh,001h,034h,067h,0ffh	; 5120
; 8, _ _: SPACE; SYSMESS 84; PROCESS 9
	defb 039h,036h,054h,04bh,009h,0ffh	; 5125

; ----- proceso 8: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_8:
; _ _
	defb 0ffh,0ffh,020h,051h	; 512b
; _ _
	defb 0ffh,0ffh,025h,051h	; 512f
; fin del proceso 8
	defb 000h,000h	; 5133
; 9, _ _: CLEAR 2
	defb 030h,002h,0ffh	; 5135
; 9, _ _: CARRIED @2; CREATE @2
	defb 088h,002h,0ach,002h,0ffh	; 5138
; 9, _ _: PLUS 2,1; LT 2,24; SKIP 254
	defb 031h,002h,001h,00fh,002h,018h,074h,0feh,0ffh	; 513d

; ----- proceso 9: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_9:
; _ _
	defb 0ffh,0ffh,035h,051h	; 5146
; _ _
	defb 0ffh,0ffh,038h,051h	; 514a
; _ _
	defb 0ffh,0ffh,03dh,051h	; 514e
; fin del proceso 9
	defb 000h,000h	; 5152
; 10, _ _: NOTZERO 28; SYSMESS 0; DONE
	defb 00ch,01ch,036h,000h,016h,0ffh	; 5154
; 10, _ _: LET 2,187; ZERO 173; NOTEQ 171,10; LET 2,137
	defb 033h,002h,0bbh,00bh,0adh,04fh,0abh,00ah,033h,002h,089h,0ffh	; 515a
; 10, _ _: CLEAR 3; LET 33,1; PROCESS 11; GT 3,1; SYSMESS 141
	defb 030h,003h,033h,021h,001h,04bh,00bh,00eh,003h,001h,036h,08dh,0ffh	; 5166
; 10, _ _: EQ 3,1; SYSMESS 142
	defb 00dh,003h,001h,036h,08eh,0ffh	; 5173
; 10, _ _: SYSMESS @2; SYSMESS 139
	defb 0b6h,002h,036h,08bh,0ffh	; 5179

; ----- proceso 10: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_10:
; _ _
	defb 0ffh,0ffh,054h,051h	; 517e
; _ _
	defb 0ffh,0ffh,05ah,051h	; 5182
; _ _
	defb 0ffh,0ffh,066h,051h	; 5186
; _ _
	defb 0ffh,0ffh,073h,051h	; 518a
; _ _
	defb 0ffh,0ffh,079h,051h	; 518e
; fin del proceso 10
	defb 000h,000h	; 5192
; 11, _ _: COPYFF 38,65; AT 1; COPYFF 171,65
	defb 07dh,026h,041h,000h,001h,07dh,0abh,041h,0ffh	; 5194
; 11, _ _: COPYFF 65,64; MOVE 64; PROCESS 30; ISNDONE; PROCESS 12
	defb 07dh,041h,040h,06ah,040h,04bh,01eh,073h,04bh,00ch,0ffh	; 519d
; 11, _ _: PLUS 33,1; LT 33,13; REDO
	defb 031h,021h,001h,00fh,021h,00dh,06ch,0ffh	; 51a8

; ----- proceso 11: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_11:
; _ _
	defb 0ffh,0ffh,094h,051h	; 51b0
; _ _
	defb 0ffh,0ffh,09dh,051h	; 51b4
; _ _
	defb 0ffh,0ffh,0a8h,051h	; 51b8
; fin del proceso 11
	defb 000h,000h	; 51bc
; 12, _ _: EQ 3,1; SYSMESS 138
	defb 00dh,003h,001h,036h,08ah,0ffh	; 51be
; 12, _ _: GT 3,1; SYSMESS 140
	defb 00eh,003h,001h,036h,08ch,0ffh	; 51c4
; 12, _ _: NOTZERO 3; SYSMESS @2
	defb 00ch,003h,0b6h,002h,0ffh	; 51ca
; 12, _ _: COPYFF 33,2; PLUS 2,142; PLUS 3,1
	defb 07dh,021h,002h,031h,002h,08eh,031h,003h,001h,0ffh	; 51cf

; ----- proceso 12: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_12:
; _ _
	defb 0ffh,0ffh,0beh,051h	; 51d9
; _ _
	defb 0ffh,0ffh,0c4h,051h	; 51dd
; _ _
	defb 0ffh,0ffh,0cah,051h	; 51e1
; _ _
	defb 0ffh,0ffh,0cfh,051h	; 51e5
; fin del proceso 12
	defb 000h,000h	; 51e9
; 13, _ _: EQ 51,255; NOTDONE
	defb 00dh,033h,0ffh,067h,0ffh	; 51eb
; 13, _ _: ABSENT @51; SYSMESS 26; DONE
	defb 085h,033h,036h,01ah,016h,0ffh	; 51f0
; 13, _ _: COPYFF 51,2; PLUS 2,162; SYSMESS @2; SYSMESS 65
	defb 07dh,033h,002h,031h,002h,0a2h,0b6h,002h,036h,041h,0ffh	; 51f6
; 13, _ BORRE: ZERO 158; MESSAGE 122; DONE
	defb 00bh,09eh,026h,07ah,016h,0ffh	; 5201
; 13, _ BORRE: NOTZERO 158; MESSAGE 123; DONE
	defb 00ch,09eh,026h,07bh,016h,0ffh	; 5207
; 13, _ CAZO: ZERO 169; MESSAGE 68; DONE
	defb 00bh,0a9h,026h,044h,016h,0ffh	; 520d
; 13, _ _: HASAT 31; SPACE; PROCESS 27
	defb 03ah,01fh,039h,04bh,01bh,0ffh	; 5213
; 13, _ _: NEWLINE
	defb 034h,0ffh	; 5219

; ----- proceso 13: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_13:
; _ _
	defb 0ffh,0ffh,0ebh,051h	; 521b
; _ _
	defb 0ffh,0ffh,0f0h,051h	; 521f
; _ _
	defb 0ffh,0ffh,0f6h,051h	; 5223
; _ BORRE
	defb 0ffh,097h,001h,052h	; 5227
; _ BORRE
	defb 0ffh,097h,007h,052h	; 522b
; _ CAZO
	defb 0ffh,041h,00dh,052h	; 522f
; _ _
	defb 0ffh,0ffh,013h,052h	; 5233
; _ _
	defb 0ffh,0ffh,019h,052h	; 5237
; fin del proceso 13
	defb 000h,000h	; 523b
; 14, _ _: NOTDONE
	defb 067h,0ffh	; 523d

; ----- proceso 14: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_14:
; _ _
	defb 0ffh,0ffh,03dh,052h	; 523f
; fin del proceso 14
	defb 000h,000h	; 5243
; 15, _ _: SYSMESS 95; SYSMESS 51
	defb 036h,05fh,036h,033h,0ffh	; 5245

; ----- proceso 15: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_15:
; _ _
	defb 0ffh,0ffh,045h,052h	; 524a
; fin del proceso 15
	defb 000h,000h	; 524e
; 16, _ _: SYSMESS 93; SYSMESS 51
	defb 036h,05dh,036h,033h,0ffh	; 5250

; ----- proceso 16: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_16:
; _ _
	defb 0ffh,0ffh,050h,052h	; 5255
; fin del proceso 16
	defb 000h,000h	; 5259
; 17, _ _: HASAT 6; SYSMESS 90
	defb 03ah,006h,036h,05ah,0ffh	; 525b

; ----- proceso 17: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_17:
; _ _
	defb 0ffh,0ffh,05bh,052h	; 5260
; fin del proceso 17
	defb 000h,000h	; 5264
; 18, _ _: DISPLAY @28
	defb 09ch,01ch,0ffh	; 5266

; ----- proceso 18: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_18:
; _ _
	defb 0ffh,0ffh,066h,052h	; 5269
; fin del proceso 18
	defb 000h,000h	; 526d
; 19, _ _: ZERO 75; PROCESS 20; WINDOW 1; CLS; WINAT 15,0; WINSIZE 10,127
	defb 00bh,04bh,04bh,014h,04eh,001h,01dh,052h,00fh,000h,06bh,00ah,07fh,0ffh	; 526f

; ----- proceso 19: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_19:
; _ _
	defb 0ffh,0ffh,06fh,052h	; 527d
; fin del proceso 19
	defb 000h,000h	; 5281
; 20, _ _: NOTZERO 76; ANYKEY; CLEAR 76
	defb 00ch,04ch,018h,030h,04ch,0ffh	; 5283

; ----- proceso 20: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_20:
; _ _
	defb 0ffh,0ffh,083h,052h	; 5289
; fin del proceso 20
	defb 000h,000h	; 528d
; 21, _ _: LOAD 0
	defb 01ah,000h,0ffh	; 528f

; ----- proceso 21: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_21:
; _ _
	defb 0ffh,0ffh,08fh,052h	; 5292
; fin del proceso 21
	defb 000h,000h	; 5296
; 22, _ _: WINDOW 2; CLS; WINDOW 3; CLS; WINDOW 1; WINAT 2,0; WINSIZE 23,127; CLS; CLEAR 75
	defb 04eh,002h,01dh,04eh,003h,01dh,04eh,001h,052h,002h,000h,06bh,017h,07fh,01dh,030h	; 5298
	defb 04bh,0ffh	; 52a8

; ----- proceso 22: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_22:
; _ _
	defb 0ffh,0ffh,098h,052h	; 52aa
; fin del proceso 22
	defb 000h,000h	; 52ae
; 23, _ _: PROCESS 24; COPYFF 51,25; COPYFF 54,27; COPYFF 56,26; COPYFF 58,39; COPYFF 59,40; WHATO; NOTDONE
	defb 04bh,018h,07dh,033h,019h,07dh,036h,01bh,07dh,038h,01ah,07dh,03ah,027h,07dh,03bh	; 52b0
	defb 028h,064h,067h,0ffh	; 52c0

; ----- proceso 23: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_23:
; _ _
	defb 0ffh,0ffh,0b0h,052h	; 52c4
; fin del proceso 23
	defb 000h,000h	; 52c8
; 24, _ _: COPYFF 34,2; COPYFF 35,3; COPYFF 44,34; COPYFF 45,35; WHATO; COPYFF 2,34; COPYFF 3,35
	defb 07dh,022h,002h,07dh,023h,003h,07dh,02ch,022h,07dh,02dh,023h,064h,07dh,002h,022h	; 52ca
	defb 07dh,003h,023h,0ffh	; 52da

; ----- proceso 24: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_24:
; _ _
	defb 0ffh,0ffh,0cah,052h	; 52de
; fin del proceso 24
	defb 000h,000h	; 52e2
; 25, _ _: NOTZERO 254; DONE
	defb 00ch,0feh,016h,0ffh	; 52e4
; 25, _ _: MESSAGE 0; NEWTEXT; PARSE 0
	defb 026h,000h,05ch,049h,000h,0ffh	; 52e8
; 25, ACABA _: SYSMESS 18; QUIT; END
	defb 036h,012h,014h,015h,0ffh	; 52ee
; 25, ACABA _: REDO
	defb 06ch,0ffh	; 52f3
; 25, TUR KOS: ADJECT1 210; CLS; SET 254; NEWTEXT; DONE
	defb 010h,0d2h,01dh,02fh,0feh,05ch,016h,0ffh	; 52f5
; 25, _ _: CLEAR 180; CLEAR 181; CLEAR 183; CLEAR 185; MESSAGE 147
	defb 030h,0b4h,030h,0b5h,030h,0b7h,030h,0b9h,026h,093h,0ffh	; 52fd

; ----- proceso 25: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_25:
; _ _
	defb 0ffh,0ffh,0e4h,052h	; 5308
; _ _
	defb 0ffh,0ffh,0e8h,052h	; 530c
; ACABA _
	defb 04fh,0ffh,0eeh,052h	; 5310
; ACABA _
	defb 04fh,0ffh,0f3h,052h	; 5314
; TUR KOS
	defb 0d0h,0d1h,0f5h,052h	; 5318
; _ _
	defb 0ffh,0ffh,0fdh,052h	; 531c
; fin del proceso 25
	defb 000h,000h	; 5320
; 26, _ BAMBú: GT 38,10; LT 38,13; MESSAGE 121; DONE
	defb 00eh,026h,00ah,00fh,026h,00dh,026h,079h,016h,0ffh	; 5322
; 26, _ MALEZ: GT 38,9; LT 38,13; RESTART; DONE
	defb 00eh,026h,009h,00fh,026h,00dh,075h,016h,0ffh	; 532c
; 26, _ BAMBú: AT 36; MESSAGE 121; DONE
	defb 000h,024h,026h,079h,016h,0ffh	; 5335
; 26, _ BALSA: NOTAT 10; NOTAT 11; SKIP 2
	defb 001h,00ah,001h,00bh,074h,002h,0ffh	; 533b
; 26, _ BALSA: NOTZERO 180; LET 2,162; ADD 182,2; SYSMESS @2; SYSMESS 51; DONE
	defb 00ch,0b4h,033h,002h,0a2h,047h,0b6h,002h,0b6h,002h,036h,033h,016h,0ffh	; 5342
; 26, _ BALSA: SYSMESS 70; DONE
	defb 036h,046h,016h,0ffh	; 5350
; 26, _ BALSA: AT 1; SKIP 3
	defb 000h,001h,074h,003h,0ffh	; 5354
; 26, _ BALSA: ATGT 9; ATLT 12; EQ 182,1; SKIP 2
	defb 002h,009h,003h,00ch,00dh,0b6h,001h,074h,002h,0ffh	; 5359
; 26, _ BALSA: AT 29; ZERO 154; SKIP 1
	defb 000h,01dh,00bh,09ah,074h,001h,0ffh	; 5363
; 26, _ BALSA: SKIP 1
	defb 074h,001h,0ffh	; 536a
; 26, _ BALSA: SYSMESS 163; SYSMESS 4; PROCESS 27; NEWLINE; DONE
	defb 036h,0a3h,036h,004h,04bh,01bh,034h,016h,0ffh	; 536d
; 26, _ LAGO: AT 10; RESTART
	defb 000h,00ah,075h,0ffh	; 5376
; 26, _ LAGO: AT 11; RESTART
	defb 000h,00bh,075h,0ffh	; 537a
; 26, _ LAGO: NOTEQ 171,29; NOTEQ 171,11; AT 1; RESTART
	defb 04fh,0abh,01dh,04fh,0abh,00bh,000h,001h,075h,0ffh	; 537e
; 26, _ AGUJE: AT 15; MESSAGE 60; DONE
	defb 000h,00fh,026h,03ch,016h,0ffh	; 5388
; 26, _ AGUJE: AT 9; SYSMESS 171; SYSMESS 51; DONE
	defb 000h,009h,036h,0abh,036h,033h,016h,0ffh	; 538e
; 26, _ ABEJA: AT 14; MESSAGE 64; DONE
	defb 000h,00eh,026h,040h,016h,0ffh	; 5396
; 26, _ DERRU: AT 17; ZERO 149; MESSAGE 30; DONE
	defb 000h,011h,00bh,095h,026h,01eh,016h,0ffh	; 539c
; 26, _ DERRU: AT 17; MESSAGE 32; SET 150; DONE
	defb 000h,011h,026h,020h,02fh,096h,016h,0ffh	; 53a4
; 26, _ PASAD: AT 17; ISAT 21,252; MESSAGE 65; CREATE 21; DONE
	defb 000h,011h,037h,015h,0fch,026h,041h,02ch,015h,016h,0ffh	; 53ac
; 26, _ PASAD: AT 17; RESTART
	defb 000h,011h,075h,0ffh	; 53b7
; 26, _ SUELO: AT 16; SYNONYM 255,84
	defb 000h,010h,024h,0ffh,054h,0ffh	; 53bb
; 26, _ LOMA: AT 16; ZERO 148; MESSAGE 66; DONE
	defb 000h,010h,00bh,094h,026h,042h,016h,0ffh	; 53c1
; 26, _ LOMA: AT 16; MESSAGE 67; DONE
	defb 000h,010h,026h,043h,016h,0ffh	; 53c9
; 26, _ LOMA: AT 14; RESTART
	defb 000h,00eh,075h,0ffh	; 53cf
; 26, _ ESTEL: AT 19; MES 69; NOTZERO 164; ISAT 20,252; SPACE; MES 97
	defb 000h,013h,04dh,045h,00ch,0a4h,037h,014h,0fch,039h,04dh,061h,0ffh	; 53d3
; 26, _ ESTEL: AT 19; NEWLINE; DONE
	defb 000h,013h,034h,016h,0ffh	; 53e0
; 26, _ SíMBO: AT 19; MESSAGE 70; DONE
	defb 000h,013h,026h,046h,016h,0ffh	; 53e5
; 26, _ CASA: AT 15; RESTART
	defb 000h,00fh,075h,0ffh	; 53eb
; 26, _ MESA: NOTAT 15; SKIP 2
	defb 001h,00fh,074h,002h,0ffh	; 53ef
; 26, _ MESA: MES 91; SETCO 4; GT 55,59; SYSMESS 122; LISTAT 4; NEWLINE; DONE
	defb 04dh,05bh,038h,004h,00eh,037h,03bh,036h,07ah,04ah,004h,034h,016h,0ffh	; 53f4
; 26, _ MESA: NEWLINE; DONE
	defb 034h,016h,0ffh	; 5402
; 26, _ NICHO: AT 32; RESTART
	defb 000h,020h,075h,0ffh	; 5405
; 26, _ NICHO: AT 30; MESSAGE 134; DONE
	defb 000h,01eh,026h,086h,016h,0ffh	; 5409
; 26, _ NICHO: AT 25; MESSAGE 136; GOTO 7; RESTART
	defb 000h,019h,026h,088h,025h,007h,075h,0ffh	; 540f
; 26, _ LAGO: AT 10; RESTART
	defb 000h,00ah,075h,0ffh	; 5417
; 26, _ RENDI: AT 32; ZERO 153; MESSAGE 48; DONE
	defb 000h,020h,00bh,099h,026h,030h,016h,0ffh	; 541b
; 26, _ PARED: AT 32; ZERO 153; MES 50; MESSAGE 51; DONE
	defb 000h,020h,00bh,099h,04dh,032h,026h,033h,016h,0ffh	; 5423
; 26, _ PARED: AT 32; MESSAGE 49; DONE
	defb 000h,020h,026h,031h,016h,0ffh	; 542d
; 26, _ MUJER: AT 34; ZERO 178; MESSAGE 117; DONE
	defb 000h,022h,00bh,0b2h,026h,075h,016h,0ffh	; 5433
; 26, _ MUJER: SYSMESS 70; DONE
	defb 036h,046h,016h,0ffh	; 543b
; 26, _ MALEZ: EQ 171,39; ISAT 14,252; MESSAGE 128; SET 188; DONE
	defb 00dh,0abh,027h,037h,00eh,0fch,026h,080h,02fh,0bch,016h,0ffh	; 543f
; 26, _ PARED: AT 21; EQ 155,2; MESSAGE 58; DONE
	defb 000h,015h,00dh,09bh,002h,026h,03ah,016h,0ffh	; 544b
; 26, _ PARED: AT 21; ABSENT 2; SYSMESS 0; DONE
	defb 000h,015h,005h,002h,036h,000h,016h,0ffh	; 5454
; 26, _ PARED: AT 21; NOTZERO 193; MESSAGE 140; DONE
	defb 000h,015h,00ch,0c1h,026h,08ch,016h,0ffh	; 545c
; 26, _ PARED: AT 21; MESSAGE 56; DONE
	defb 000h,015h,026h,038h,016h,0ffh	; 5464
; 26, _ ORIFI: AT 21; ABSENT 2; SYSMESS 0; DONE
	defb 000h,015h,005h,002h,036h,000h,016h,0ffh	; 546a
; 26, _ ORIFI: AT 21; ZERO 193; MESSAGE 57; DONE
	defb 000h,015h,00bh,0c1h,026h,039h,016h,0ffh	; 5472
; 26, _ ORIFI: AT 21; NOTZERO 193; MESSAGE 140; DONE
	defb 000h,015h,00ch,0c1h,026h,08ch,016h,0ffh	; 547a
; 26, _ LOSA: AT 21; EQ 155,1; MESSAGE 51; DONE
	defb 000h,015h,00dh,09bh,001h,026h,033h,016h,0ffh	; 5482
; 26, _ ABISM: AT 26; NOTZERO 152; MESSAGE 133; DONE
	defb 000h,01ah,00ch,098h,026h,085h,016h,0ffh	; 548b
; 26, _ PISCI: AT 35; MESSAGE 135; DONE
	defb 000h,023h,026h,087h,016h,0ffh	; 5493
; 26, _ PISCI: AT 38; MESSAGE 135; DONE
	defb 000h,026h,026h,087h,016h,0ffh	; 5499
; 26, _ CEIBA: AT 34; MESSAGE 137; DONE
	defb 000h,022h,026h,089h,016h,0ffh	; 549f
; 26, _ CíRCU: AT 23; MES 138; NOTZERO 194; MESSAGE 141; DONE
	defb 000h,017h,04dh,08ah,00ch,0c2h,026h,08dh,016h,0ffh	; 54a5
; 26, _ CíRCU: AT 23; NEWLINE; DONE
	defb 000h,017h,034h,016h,0ffh	; 54af
; 26, _ _: PROCESS 13
	defb 04bh,00dh,0ffh	; 54b4

; ----- proceso 26: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_26:
; _ BAMBú
	defb 0ffh,037h,022h,053h	; 54b7
; _ MALEZ
	defb 0ffh,060h,02ch,053h	; 54bb
; _ BAMBú
	defb 0ffh,037h,035h,053h	; 54bf
; _ BALSA
	defb 0ffh,036h,03bh,053h	; 54c3
; _ BALSA
	defb 0ffh,036h,042h,053h	; 54c7
; _ BALSA
	defb 0ffh,036h,050h,053h	; 54cb
; _ BALSA
	defb 0ffh,036h,054h,053h	; 54cf
; _ BALSA
	defb 0ffh,036h,059h,053h	; 54d3
; _ BALSA
	defb 0ffh,036h,063h,053h	; 54d7
; _ BALSA
	defb 0ffh,036h,06ah,053h	; 54db
; _ BALSA
	defb 0ffh,036h,06dh,053h	; 54df
; _ LAGO
	defb 0ffh,05dh,076h,053h	; 54e3
; _ LAGO
	defb 0ffh,05dh,07ah,053h	; 54e7
; _ LAGO
	defb 0ffh,05dh,07eh,053h	; 54eb
; _ AGUJE
	defb 0ffh,048h,088h,053h	; 54ef
; _ AGUJE
	defb 0ffh,048h,08eh,053h	; 54f3
; _ ABEJA
	defb 0ffh,04eh,096h,053h	; 54f7
; _ DERRU
	defb 0ffh,050h,09ch,053h	; 54fb
; _ DERRU
	defb 0ffh,050h,0a4h,053h	; 54ff
; _ PASAD
	defb 0ffh,053h,0ach,053h	; 5503
; _ PASAD
	defb 0ffh,053h,0b7h,053h	; 5507
; _ SUELO
	defb 0ffh,061h,0bbh,053h	; 550b
; _ LOMA
	defb 0ffh,054h,0c1h,053h	; 550f
; _ LOMA
	defb 0ffh,054h,0c9h,053h	; 5513
; _ LOMA
	defb 0ffh,054h,0cfh,053h	; 5517
; _ ESTEL
	defb 0ffh,057h,0d3h,053h	; 551b
; _ ESTEL
	defb 0ffh,057h,0e0h,053h	; 551f
; _ SíMBO
	defb 0ffh,062h,0e5h,053h	; 5523
; _ CASA
	defb 0ffh,058h,0ebh,053h	; 5527
; _ MESA
	defb 0ffh,05bh,0efh,053h	; 552b
; _ MESA
	defb 0ffh,05bh,0f4h,053h	; 552f
; _ MESA
	defb 0ffh,05bh,002h,054h	; 5533
; _ NICHO
	defb 0ffh,05ch,005h,054h	; 5537
; _ NICHO
	defb 0ffh,05ch,009h,054h	; 553b
; _ NICHO
	defb 0ffh,05ch,00fh,054h	; 553f
; _ LAGO
	defb 0ffh,05dh,017h,054h	; 5543
; _ RENDI
	defb 0ffh,063h,01bh,054h	; 5547
; _ PARED
	defb 0ffh,059h,023h,054h	; 554b
; _ PARED
	defb 0ffh,059h,02dh,054h	; 554f
; _ MUJER
	defb 0ffh,096h,033h,054h	; 5553
; _ MUJER
	defb 0ffh,096h,03bh,054h	; 5557
; _ MALEZ
	defb 0ffh,060h,03fh,054h	; 555b
; _ PARED
	defb 0ffh,059h,04bh,054h	; 555f
; _ PARED
	defb 0ffh,059h,054h,054h	; 5563
; _ PARED
	defb 0ffh,059h,05ch,054h	; 5567
; _ PARED
	defb 0ffh,059h,064h,054h	; 556b
; _ ORIFI
	defb 0ffh,04dh,06ah,054h	; 556f
; _ ORIFI
	defb 0ffh,04dh,072h,054h	; 5573
; _ ORIFI
	defb 0ffh,04dh,07ah,054h	; 5577
; _ LOSA
	defb 0ffh,04ch,082h,054h	; 557b
; _ ABISM
	defb 0ffh,064h,08bh,054h	; 557f
; _ PISCI
	defb 0ffh,056h,093h,054h	; 5583
; _ PISCI
	defb 0ffh,056h,099h,054h	; 5587
; _ CEIBA
	defb 0ffh,065h,09fh,054h	; 558b
; _ CíRCU
	defb 0ffh,066h,0a5h,054h	; 558f
; _ CíRCU
	defb 0ffh,066h,0afh,054h	; 5593
; _ _
	defb 0ffh,0ffh,0b4h,054h	; 5597
; fin del proceso 26
	defb 000h,000h	; 559b
; 27, _ CAJóN: ZERO 151; SYSMESS 98; SYSMESS 103; DONE
	defb 00bh,097h,036h,062h,036h,067h,016h,0ffh	; 559d
; 27, _ CAJóN: EQ 55,1; SYSMESS 78; SYSMESS 103; DONE
	defb 00dh,037h,001h,036h,04eh,036h,067h,016h,0ffh	; 55a5
; 27, _ BALSA: EQ 55,1; SYSMESS 75; SYSMESS 102; DONE
	defb 00dh,037h,001h,036h,04bh,036h,066h,016h,0ffh	; 55ae
; 27, _ _: SYSMESS 79; LISTAT @51
	defb 036h,04fh,0cah,033h,0ffh	; 55b7

; ----- proceso 27: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_27:
; _ CAJóN
	defb 0ffh,047h,09dh,055h	; 55bc
; _ CAJóN
	defb 0ffh,047h,0a5h,055h	; 55c0
; _ BALSA
	defb 0ffh,036h,0aeh,055h	; 55c4
; _ _
	defb 0ffh,0ffh,0b7h,055h	; 55c8
; fin del proceso 27
	defb 000h,000h	; 55cc
; 28, ABRE CAJóN: AT 15; ZERO 151; SET 151; SETCO 8; SYSMESS 93; DONE
	defb 000h,00fh,00bh,097h,02fh,097h,038h,008h,036h,05dh,016h,0ffh	; 55ce
; 28, ABRE CAJóN: AT 15; SYSMESS 119; SYSMESS 103; NEWLINE; DONE
	defb 000h,00fh,036h,077h,036h,067h,034h,016h,0ffh	; 55da
; 28, CERRA CAJóN: AT 15; NOTZERO 151; CLEAR 151; SETCO 8; SYSMESS 95; DONE
	defb 000h,00fh,00ch,097h,030h,097h,038h,008h,036h,05fh,016h,0ffh	; 55e3
; 28, CERRA CAJóN: AT 15; SYSMESS 73; SYSMESS 103; NEWLINE; DONE
	defb 000h,00fh,036h,049h,036h,067h,034h,016h,0ffh	; 55ef

; ----- proceso 28: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_28:
; ABRE CAJóN
	defb 05ah,047h,0ceh,055h	; 55f8
; ABRE CAJóN
	defb 05ah,047h,0dah,055h	; 55fc
; CERRA CAJóN
	defb 05bh,047h,0e3h,055h	; 5600
; CERRA CAJóN
	defb 05bh,047h,0efh,055h	; 5604
; fin del proceso 28
	defb 000h,000h	; 5608
; 29, _ _: CREATE @51; GET @51; NOTDONE
	defb 0ach,033h,0a8h,033h,067h,0ffh	; 560a

; ----- proceso 29: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_29:
; _ _
	defb 0ffh,0ffh,00ah,056h	; 5610
; fin del proceso 29
	defb 000h,000h	; 5614
; 30, O _: AT 11; EQ 181,2; EQ 180,2; NOTDONE
	defb 000h,00bh,00dh,0b5h,002h,00dh,0b4h,002h,067h,0ffh	; 5616
; 30, O _: AT 11; DONE
	defb 000h,00bh,016h,0ffh	; 5620
; 30, ENTRA _: AT 16; ZERO 148; DONE
	defb 000h,010h,00bh,094h,016h,0ffh	; 5624
; 30, ENTRA _: AT 17; ZERO 28; NOTZERO 149; NOTZERO 150; NOTDONE
	defb 000h,011h,00bh,01ch,00ch,095h,00ch,096h,067h,0ffh	; 562a
; 30, ENTRA _: AT 17; DONE
	defb 000h,011h,016h,0ffh	; 5634
; 30, SAL _: AT 18; ZERO 149; DONE
	defb 000h,012h,00bh,095h,016h,0ffh	; 5638
; 30, O _: AT 28; ZERO 175; DONE
	defb 000h,01ch,00bh,0afh,016h,0ffh	; 563e
; 30, SAL _: AT 32; ZERO 153; DONE
	defb 000h,020h,00bh,099h,016h,0ffh	; 5644
; 30, AB _: AT 29; NOTAT 1; DONE
	defb 000h,01dh,001h,001h,016h,0ffh	; 564a
; 30, ENTRA _: AT 21; NOTEQ 155,2; DONE
	defb 000h,015h,04fh,09bh,002h,016h,0ffh	; 5650
; 30, AB _: AT 15; ZERO 196; DONE
	defb 000h,00fh,00bh,0c4h,016h,0ffh	; 5657
; 30, AR _: AT 15; ZERO 196; DONE
	defb 000h,00fh,00bh,0c4h,016h,0ffh	; 565d

; ----- proceso 30: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_30:
; O _
	defb 004h,0ffh,016h,056h	; 5663
; O _
	defb 004h,0ffh,020h,056h	; 5667
; ENTRA _
	defb 00bh,0ffh,024h,056h	; 566b
; ENTRA _
	defb 00bh,0ffh,02ah,056h	; 566f
; ENTRA _
	defb 00bh,0ffh,034h,056h	; 5673
; SAL _
	defb 00ch,0ffh,038h,056h	; 5677
; O _
	defb 004h,0ffh,03eh,056h	; 567b
; SAL _
	defb 00ch,0ffh,044h,056h	; 567f
; AB _
	defb 00ah,0ffh,04ah,056h	; 5683
; ENTRA _
	defb 00bh,0ffh,050h,056h	; 5687
; AB _
	defb 00ah,0ffh,057h,056h	; 568b
; AR _
	defb 009h,0ffh,05dh,056h	; 568f
; fin del proceso 30
	defb 000h,000h	; 5693
; 31, _ _: PLACE 18,19; MESSAGE 81; DONE
	defb 02eh,012h,013h,026h,051h,016h,0ffh	; 5695

; ----- proceso 31: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_31:
; _ _
	defb 0ffh,0ffh,095h,056h	; 569c
; fin del proceso 31
	defb 000h,000h	; 56a0
; 32, _ _: COPYFF 34,2; PARSE 1
	defb 07dh,022h,002h,049h,001h,0ffh	; 56a2
; 32, _ _: COPYFF 2,44; WHATO
	defb 07dh,002h,02ch,064h,0ffh	; 56a8
; 32, DAME _: SYNONYM 100,255; NOTDONE
	defb 024h,064h,0ffh,067h,0ffh	; 56ad
; 32, DA _: SYNONYM 48,255; NOTDONE
	defb 024h,030h,0ffh,067h,0ffh	; 56b2
; 32, BUENA _: MESSAGE 145; DONE
	defb 026h,091h,016h,0ffh	; 56b7
; 32, AYUDA _: MESSAGE 143; DONE
	defb 026h,08fh,016h,0ffh	; 56bb
; 32, _ _: MESSAGE 146; DONE
	defb 026h,092h,016h,0ffh	; 56bf

; ----- proceso 32: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_32:
; _ _
	defb 0ffh,0ffh,0a2h,056h	; 56c3
; _ _
	defb 0ffh,0ffh,0a8h,056h	; 56c7
; DAME _
	defb 036h,0ffh,0adh,056h	; 56cb
; DA _
	defb 030h,0ffh,0b2h,056h	; 56cf
; BUENA _
	defb 047h,0ffh,0b7h,056h	; 56d3
; AYUDA _
	defb 048h,0ffh,0bbh,056h	; 56d7
; _ _
	defb 0ffh,0ffh,0bfh,056h	; 56db
; fin del proceso 32
	defb 000h,000h	; 56df
; 33, _ _: CLEAR 2; CARRIED 6; PLUS 2,1
	defb 030h,002h,008h,006h,031h,002h,001h,0ffh	; 56e1
; 33, _ _: CARRIED 20; PLUS 2,1
	defb 008h,014h,031h,002h,001h,0ffh	; 56e9
; 33, _ _: CARRIED 5; PLUS 2,1
	defb 008h,005h,031h,002h,001h,0ffh	; 56ef

; ----- proceso 33: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_33:
; _ _
	defb 0ffh,0ffh,0e1h,056h	; 56f5
; _ _
	defb 0ffh,0ffh,0e9h,056h	; 56f9
; _ _
	defb 0ffh,0ffh,0efh,056h	; 56fd
; fin del proceso 33
	defb 000h,000h	; 5701

; ===== LOS PROCESOS =====
DATA_procesos:
; donde empieza cada uno
	defw 03b4ch,03d90h,03e79h,0400eh,0430ah,04c7bh,050e5h,05116h	; 5703
	defw 0512bh,05146h,0517eh,051b0h,051d9h,0521bh,0523fh,0524ah	; 5713
	defw 05255h,05260h,05269h,0527dh,05289h,05292h,052aah,052c4h	; 5723
	defw 052deh,05308h,054b7h,055bch,055f8h,05610h,05663h,0569ch	; 5733
	defw 056c3h,056f5h	; 5743
