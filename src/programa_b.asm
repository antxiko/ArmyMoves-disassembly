; ==========================================================================
; ARMY MOVES - MSX (Dinamic) - el programa de la segunda parte (fichero prspe, cara B)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x082dc


; ======================================================================
; CODIGO 0x82dc..0x82df  (3 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL PROGRAMA DE LA SEGUNDA PARTE =====
; Escrito en BASIC y pasado por un compilador, como el de la primera. Los comentarios con una sentencia son la traduccion de
; vuelta (tools/basic.py). El soldado recorre 36 salas: 0-7 la selva, 8-19 el cuartel por fuera y 20-35 el cuartel por dentro,
; cuatro pisos de cuatro salas. El juego termina en la puerta de la caja fuerte.
; ----------------------------------------------------------------------
inicio:
	jp prepara		;82dc   ; BLOAD"cas:",R entra por aqui

; ----------------------------------------------------------------------
; DATOS entrada_basic: Seis bytes que deja el compilador: call 0x9088 / jp
;   0xD178. No los ejecuta nadie
;   0x82df..0x82e5  (6 bytes)
DATA_entrada_basic:
	defb 0cdh,088h,090h,0c3h,078h,0d1h	; 82df

; ======================================================================
; CODIGO 0x82e5..0x84e7  (514 bytes)
; ======================================================================


prepara:
	call 0d358h		;82e5   ; GOSUB arranca   ()
	ld hl,0de3ah		;82e8   ; opcion_mandos
	ex de,hl			;82eb
	ld a,01ah		;82ec
	ld (de),a			;82ee   ; POKE 0xDE3A (opcion_mandos), 26
	ld hl,0d1cch		;82ef   ; fuente
	ex de,hl			;82f2
	ld hl,0b734h		;82f3   ; letras
	call 0d193h		;82f6   ; DOKE &fuente, &letras
	ld hl,0ab6eh		;82f9   ; op_filas_de_color
	ex de,hl			;82fc
	ld a,000h		;82fd
	ld (de),a			;82ff   ; POKE 0xAB6E (op_filas_de_color), 0
	ld hl,0ab5ah		;8300   ; op_guarda_color
	ex de,hl			;8303
	ld a,0c9h		;8304
	ld (de),a			;8306   ; POKE 0xAB5A (op_guarda_color), 201
	ld hl,0d2feh		;8307   ; op_copia_color
	ex de,hl			;830a
	ld a,0c9h		;830b
	ld (de),a			;830d   ; POKE 0xD2FE (op_copia_color), 201
	ld hl,0d53dh		;830e   ; op_relleno
	ex de,hl			;8311
	ld a,0f1h		;8312
	ld (de),a			;8314   ; POKE 0xD53D (op_relleno), 241
	ld hl,0c896h		;8315   ; buferColores
	ld bc,00186h		;8318
	call 0d184h		;831b   ; FILL desde &buferColores, 390 bytes
	ld hl,0d53dh		;831e   ; op_relleno
	ex de,hl			;8321
	ld a,000h		;8322
	ld (de),a			;8324   ; POKE 0xD53D (op_relleno), 0
	ld hl,0d1b6h		;8325   ; bufPatrones
	ex de,hl			;8328
	ld hl,0bc66h		;8329   ; buferPatrones
	call 0d193h		;832c   ; DOKE &bufPatrones, &buferPatrones
	ld hl,0d1b8h		;832f   ; bufColores
	ex de,hl			;8332
	ld hl,0c896h		;8333   ; buferColores
	call 0d193h		;8336   ; DOKE &bufColores, &buferColores
	ld hl,0d1b5h		;8339   ; anchoBufer
	ex de,hl			;833c
	ld a,01eh		;833d
	ld (de),a			;833f   ; POKE 0xD1B5 (anchoBufer), 30
	ld hl,0de3fh		;8340   ; intentos
	ex de,hl			;8343
	ld a,005h		;8344
	ld (de),a			;8346   ; POKE 0xDE3F (intentos), 5
	ld hl,0de40h		;8347   ; clave_dada
	ex de,hl			;834a
	ld a,000h		;834b
	ld (de),a			;834d   ; POKE 0xDE40 (clave_dada), 0
	ld hl,0b7cfh		;834e   ; ordenesMarcador
	ld bc,00063h		;8351
	add hl,bc			;8354
	ex de,hl			;8355
	ld a,001h		;8356
	ld (de),a			;8358   ; POKE 0xB832 (piezaDelRotulo), 1
	ld hl,0de26h		;8359   ; cajaSoldado
	ex de,hl			;835c
	ld a,001h		;835d
	ld (de),a			;835f   ; POKE 0xDE26 (cajaSoldado), 1
	inc de			;8360
	ld a,000h		;8361
	ld (de),a			;8363   ; POKE 0xDE27, 0
	inc de			;8364
	ld a,000h		;8365
	ld (de),a			;8367   ; POKE 0xDE28, 0
	inc de			;8368
	ld a,000h		;8369
	ld (de),a			;836b   ; POKE 0xDE29, 0
	inc de			;836c
	ld a,000h		;836d
	ld (de),a			;836f   ; POKE 0xDE2A, 0
	inc de			;8370
	ld a,0ffh		;8371
	ld (de),a			;8373   ; POKE 0xDE2B, 255
	ld hl,0de1ch		;8374   ; cajaPajaro
	ex de,hl			;8377
	ld a,001h		;8378
	ld (de),a			;837a   ; POKE 0xDE1C (cajaPajaro), 1
	inc de			;837b
	ld a,000h		;837c
	ld (de),a			;837e   ; POKE 0xDE1D, 0
	inc de			;837f
	ld a,000h		;8380
	ld (de),a			;8382   ; POKE 0xDE1E, 0
	inc de			;8383
	ld a,018h		;8384
	ld (de),a			;8386   ; POKE 0xDE1F, 24
	inc de			;8387
	ld a,008h		;8388
	ld (de),a			;838a   ; POKE 0xDE20, 8
	inc de			;838b
	ld a,0ffh		;838c
	ld (de),a			;838e   ; POKE 0xDE21, 255
	jp al_menu		;838f   ; GOTO al_menu

; ----------------------------------------------------------------------
; ===== EL BUCLE DE LA PARTIDA =====
; Una vuelta: emboscadas, soldado, suelo, granadas, balas, enemigos, tiros, pajaros, teclas, cambio de sala y volcado
; ----------------------------------------------------------------------
bucle:
	call nada		;8392   ; GOSUB nada
	ld a,(0cea4h)		;8395   ; saliendo
	or a			;8398
	jp nz,bucle_soldado		;8399   ; IF saliendo <> 0 GOTO bucle_soldado
	call puestos_todos		;839c   ; GOSUB puestos_todos
bucle_soldado:
	call choca_soldado		;839f   ; GOSUB choca_soldado
	call lleva_soldado		;83a2   ; GOSUB lleva_soldado
	call recorta_x		;83a5   ; GOSUB recorta_x
	call mide_soldado		;83a8   ; GOSUB mide_soldado
	ld hl,0de27h		;83ab
	ex de,hl			;83ae
	ld a,(0cea6h)		;83af   ; solY
	ld (de),a			;83b2   ; POKE 0xDE27, solY
	inc de			;83b3
	ld a,(0cea8h)		;83b4   ; solXvista
	ld (de),a			;83b7   ; POKE 0xDE28, solXvista
	inc de			;83b8
	ld a,(0d0a0h)		;83b9   ; alto
	ld (de),a			;83bc   ; POKE 0xDE29, alto
	inc de			;83bd
	ld a,(0d0a2h)		;83be   ; ancho
	ld (de),a			;83c1   ; POKE 0xDE2A, ancho
	ld a,(0ceaah)		;83c2   ; cayendo
	or a			;83c5
	jp nz,bucle_tiros		;83c6   ; IF cayendo <> 0 GOTO bucle_tiros
	call mira_el_suelo		;83c9   ; GOSUB mira_el_suelo
bucle_tiros:
	call granadas_todas		;83cc   ; GOSUB granadas_todas
	call lee_disparo		;83cf   ; GOSUB lee_disparo
	ld hl,07ec7h		;83d2   ; balas
	ld (0ceach),hl		;83d5   ; pBalas = &balas
	ld a,000h		;83d8
	ld (0ceaeh),a		;83da   ; deEnemigos = 0
	call balas_todas		;83dd   ; GOSUB balas_todas
	ld a,(0ceb0h)		;83e0   ; sala
	ld e,a			;83e3
	ld a,007h		;83e4
	cp e			;83e6
	jp nc,bucle_granada_ene		;83e7   ; IF sala <= 7 GOTO bucle_granada_ene
	call mueve_soldados		;83ea   ; GOSUB mueve_soldados
bucle_granada_ene:
	ld a,(0ceb2h)		;83ed   ; granadaEne
	or a			;83f0
	jp z,bucle_explosion		;83f1   ; IF granadaEne = 0 GOTO bucle_explosion
	call mueve_granada_ene		;83f4   ; GOSUB mueve_granada_ene
bucle_explosion:
	ld a,(0ceb4h)		;83f7   ; explosionGrande
	or a			;83fa
	jp z,bucle_pajaros		;83fb   ; IF explosionGrande = 0 GOTO bucle_pajaros
	call columna_de_agua		;83fe   ; GOSUB columna_de_agua
bucle_pajaros:
	ld a,(0ceb0h)		;8401   ; sala
	ld e,a			;8404
	ld a,006h		;8405
	cp e			;8407
	jp c,bucle_pajaros_2		;8408   ; IF sala > 6 GOTO bucle_pajaros_2
	call saca_pajaro		;840b   ; GOSUB saca_pajaro
bucle_pajaros_2:
	ld a,(0ceb6h)		;840e   ; pajaro
	or a			;8411
	jp z,bucle_final		;8412   ; IF pajaro = 0 GOTO bucle_final
	call pajaros		;8415   ; GOSUB pajaros
bucle_final:
	ld a,(0ceb8h)		;8418   ; mision_cumplida
	or a			;841b
	jp z,bucle_pausa		;841c   ; IF mision_cumplida = 0 GOTO bucle_pausa
	call final_del_juego		;841f   ; GOSUB final_del_juego
bucle_pausa:
	ld hl,0de1ah		;8422   ; tecla_pausa
	ld a,(hl)			;8425
	call 0d17bh		;8426
	or a			;8429
	jp nz,bucle_reiniciar		;842a   ; IF INKEY(tecla_pausa) <> 0 GOTO bucle_reiniciar
	ld a,000h		;842d
	call 0d196h		;842f   ; PAUSE 0
bucle_reiniciar:
	ld hl,0de19h		;8432   ; tecla_reiniciar
	ld a,(hl)			;8435
	call 0d17bh		;8436
	or a			;8439
	jp nz,bucle_musica		;843a   ; IF INKEY(tecla_reiniciar) <> 0 GOTO bucle_musica
	jp al_menu		;843d   ; GOTO al_menu
bucle_musica:
	call mira_musica		;8440   ; GOSUB mira_musica
	ld a,(0cebah)		;8443   ; fin_partida
	or a			;8446
	jp z,bucle_puerta		;8447   ; IF fin_partida = 0 GOTO bucle_puerta
	ld a,000h		;844a
	call 0d196h		;844c   ; PAUSE 0
	jp al_menu		;844f   ; GOTO al_menu
bucle_puerta:
	ld a,(0cebch)		;8452   ; salaDestino
	or a			;8455
	jp z,bucle_cierra		;8456   ; IF salaDestino = 0 GOTO bucle_cierra
	ld a,(0cec0h)		;8459   ; xDestino
	ld (0cebeh),a		;845c   ; solX = xDestino
	ld a,(0ceb0h)		;845f   ; sala
	ld (0cec2h),a		;8462   ; salaAntes = sala
	ld a,(0cebch)		;8465   ; salaDestino
	ld (0ceb0h),a		;8468   ; sala = salaDestino
	call sale_por_puerta		;846b   ; GOSUB sale_por_puerta
bucle_cierra:
	call cambia_sala		;846e   ; GOSUB cambia_sala
	call vuelca_ventana		;8471   ; GOSUB vuelca_ventana
	jp bucle		;8474   ; GOTO bucle

; ----------------------------------------------------------------------
; ===== EL MENU =====
; ----------------------------------------------------------------------
al_menu:
	call 0a991h		;8477   ; GOSUB v_deshace
	ld hl,0cea4h		;847a   ; saliendo
	ld bc,000f5h		;847d
	call 0d184h		;8480   ; FILL desde &saliendo, 245 bytes
	ld hl,0d098h		;8483   ; parY
	ld bc,00068h		;8486
	call 0d184h		;8489   ; FILL desde &parY, 104 bytes
	call 0a98eh		;848c   ; GOSUB v_borra_listas
	ld a,001h		;848f
	call 0d181h		;8491   ; BORDER 1
	ld a,005h		;8494
	ld (0cec4h),a		;8496   ; fase = 5
	call borra_todos_soldados		;8499   ; GOSUB borra_todos_soldados
	ld a,039h		;849c
	ld (0cec6h),a		;849e   ; vidas = 57
	ld hl,0006ch		;84a1
	ld (0cec8h),hl		;84a4   ; dibujoSol = 108
	ld hl,0de3ah		;84a7   ; opcion_mandos
	ld a,(hl)			;84aa
	ld (0cea6h),a		;84ab   ; solY = opcion_mandos
	ld a,011h		;84ae
	ld (0cebeh),a		;84b0   ; solX = 17
	ld hl,0d1b4h		;84b3   ; aPantalla
	ex de,hl			;84b6
	ld a,000h		;84b7
	ld (de),a			;84b9   ; POKE 0xD1B4 (aPantalla), 0
	call borra_pantalla		;84ba   ; GOSUB borra_pantalla
	call dibuja_menu		;84bd   ; GOSUB dibuja_menu
	ld hl,0de3ah		;84c0   ; opcion_mandos
	ld a,(hl)			;84c3
	ld e,a			;84c4
	ld a,02ah		;84c5
	cp e			;84c7
	jp nz,textos_menu		;84c8   ; IF opcion_mandos <> 42 GOTO textos_menu
	ld a,001h		;84cb
	ld (0cecah),a		;84cd   ; sin_leer_mando = 1
textos_menu:
	call apaga_cancion		;84d0   ; GOSUB apaga_cancion
	ld hl,0d1bch		;84d3   ; color
	ex de,hl			;84d6
	ld a,0f1h		;84d7
	ld (de),a			;84d9   ; POKE 0xD1BC (color), 241
	ld a,005h		;84da
	ld e,a			;84dc
	ld a,00bh		;84dd
	ld d,a			;84df
	ld (04102h),de		;84e0   ; LOCATE columna 11, fila 5
	call 0d199h		;84e4   ; PRINT "1-TECLADO"

; ----------------------------------------------------------------------
; DATOS texto_84e7: '1-TECLADO'
;   0x84e7..0x84f1  (10 bytes)
DATA_texto_84e7:
	defb 031h,02dh,054h,045h,043h,04ch,041h,044h,04fh,000h	; 84e7  1-TECLADO.

; ======================================================================
; CODIGO 0x84f1..0x84fe  (13 bytes)
; ======================================================================


	ld a,007h		;84f1
	ld e,a			;84f3
	ld a,00bh		;84f4
	ld d,a			;84f6
	ld (04102h),de		;84f7   ; LOCATE columna 11, fila 7
	call 0d199h		;84fb   ; PRINT "2-JOYSTICK"

; ----------------------------------------------------------------------
; DATOS texto_84fe: '2-JOYSTICK'
;   0x84fe..0x8509  (11 bytes)
DATA_texto_84fe:
	defb 032h,02dh,04ah,04fh,059h,053h,054h,049h,043h,04bh,000h	; 84fe  2-JOYSTICK.

; ======================================================================
; CODIGO 0x8509..0x8516  (13 bytes)
; ======================================================================


	ld a,009h		;8509
	ld e,a			;850b
	ld a,00bh		;850c
	ld d,a			;850e
	ld (04102h),de		;850f   ; LOCATE columna 11, fila 9
	call 0d199h		;8513   ; PRINT "3-JUGAR"

; ----------------------------------------------------------------------
; DATOS texto_8516: '3-JUGAR'
;   0x8516..0x851e  (8 bytes)
DATA_texto_8516:
	defb 033h,02dh,04ah,055h,047h,041h,052h,000h	; 8516  3-JUGAR.

; ======================================================================
; CODIGO 0x851e..0x852b  (13 bytes)
; ======================================================================


	ld a,00bh		;851e
	ld e,a			;8520
	ld a,00bh		;8521
	ld d,a			;8523
	ld (04102h),de		;8524   ; LOCATE columna 11, fila 11
	call 0d199h		;8528   ; PRINT "M-MUSICA"

; ----------------------------------------------------------------------
; DATOS texto_852b: 'M-MUSICA'
;   0x852b..0x8534  (9 bytes)
DATA_texto_852b:
	defb 04dh,02dh,04dh,055h,053h,049h,043h,041h,000h	; 852b  M-MUSICA.

; ======================================================================
; CODIGO 0x8534..0x8549  (21 bytes)
; ======================================================================


	ld hl,0de40h		;8534   ; clave_dada
	ld a,(hl)			;8537
	or a			;8538
	jp nz,textos_menu_2		;8539   ; IF clave_dada <> 0 GOTO textos_menu_2
	ld a,00dh		;853c
	ld e,a			;853e
	ld a,007h		;853f
	ld d,a			;8541
	ld (04102h),de		;8542   ; LOCATE columna 7, fila 13
	call 0d199h		;8546   ; PRINT "A-CODIGO DE ACCESO"

; ----------------------------------------------------------------------
; DATOS texto_8549: 'A-CODIGO DE ACCESO'
;   0x8549..0x855c  (19 bytes)
DATA_texto_8549:
	defb 041h,02dh,043h,04fh,044h,049h,047h,04fh,020h,044h,045h,020h,041h,043h,043h,045h	; 8549  A-CODIGO DE ACCE
	defb 053h,04fh,000h	; 8559

; ======================================================================
; CODIGO 0x855c..0x8570  (20 bytes)
; ======================================================================


textos_menu_2:
	ld hl,0d1bch		;855c   ; color
	ex de,hl			;855f
	ld a,0a1h		;8560
	ld (de),a			;8562   ; POKE 0xD1BC (color), 161
	ld a,011h		;8563
	ld e,a			;8565
	ld a,004h		;8566
	ld d,a			;8568
	ld (04102h),de		;8569   ; LOCATE columna 4, fila 17
	call 0d199h		;856d   ; PRINT "PROGRAMA POR VICTOR RUIZ"

; ----------------------------------------------------------------------
; DATOS texto_8570: 'PROGRAMA POR VICTOR RUIZ'
;   0x8570..0x8589  (25 bytes)
DATA_texto_8570:
	defb 050h,052h,04fh,047h,052h,041h,04dh,041h,020h,050h,04fh,052h,020h,056h,049h,043h	; 8570  PROGRAMA POR VIC
	defb 054h,04fh,052h,020h,052h,055h,049h,05ah,000h	; 8580  TOR RUIZ.

; ======================================================================
; CODIGO 0x8589..0x8596  (13 bytes)
; ======================================================================


	ld a,013h		;8589
	ld e,a			;858b
	ld a,002h		;858c
	ld d,a			;858e
	ld (04102h),de		;858f   ; LOCATE columna 2, fila 19
	call 0d199h		;8593   ; PRINT "COPYRIGHT DINAMIC SOFT. 1987"

; ----------------------------------------------------------------------
; DATOS texto_8596: 'COPYRIGHT DINAMIC SOFT. 1987'
;   0x8596..0x85b3  (29 bytes)
DATA_texto_8596:
	defb 043h,04fh,050h,059h,052h,049h,047h,048h,054h,020h,044h,049h,04eh,041h,04dh,049h	; 8596  COPYRIGHT DINAMI
	defb 043h,020h,053h,04fh,046h,054h,02eh,020h,031h,039h,038h,037h,000h	; 85a6  C SOFT. 1987.

; ======================================================================
; CODIGO 0x85b3..0x8684  (209 bytes)
; ======================================================================


	call lee_ventana		;85b3   ; GOSUB lee_ventana
	ld a,0f1h		;85b6
	ld (0d0c0h),a		;85b8   ; colorFondo = 241
	call colorea_ventana		;85bb   ; GOSUB colorea_ventana
	ld hl,0de3ah		;85be   ; opcion_mandos
	ld a,(hl)			;85c1
	ld (0cea6h),a		;85c2   ; solY = opcion_mandos
bucle_menu:
	call nada		;85c5   ; GOSUB nada
	ld hl,0d1bch		;85c8   ; color
	ex de,hl			;85cb
	ld a,081h		;85cc
	ld (de),a			;85ce   ; POKE 0xD1BC (color), 129
	call pinta_soldado		;85cf   ; GOSUB pinta_soldado
	ld a,001h		;85d2
	call 0d17bh		;85d4
	or a			;85d7
	jp nz,menu_joystick		;85d8   ; IF INKEY(1) <> 0 GOTO menu_joystick
	call define_teclas		;85db   ; GOSUB define_teclas
	ld a,01ah		;85de
	ld (0cea6h),a		;85e0   ; solY = 26
	ld a,000h		;85e3
	ld (0cecah),a		;85e5   ; sin_leer_mando = 0
menu_joystick:
	ld a,002h		;85e8
	call 0d17bh		;85ea
	or a			;85ed
	jp nz,menu_jugar		;85ee   ; IF INKEY(2) <> 0 GOTO menu_jugar
	ld hl,0de13h		;85f1   ; tecla_derecha
	ex de,hl			;85f4
	ld a,04fh		;85f5
	ld (de),a			;85f7   ; POKE 0xDE13 (tecla_derecha), 79
	inc de			;85f8
	ld a,04ch		;85f9
	ld (de),a			;85fb   ; POKE 0xDE14 (tecla_izquierda), 76
	inc de			;85fc
	ld a,04dh		;85fd
	ld (de),a			;85ff   ; POKE 0xDE15 (tecla_arriba), 77
	inc de			;8600
	ld a,040h		;8601
	ld (de),a			;8603   ; POKE 0xDE16 (tecla_fuego1), 64
	inc de			;8604
	ld a,04eh		;8605
	ld (de),a			;8607   ; POKE 0xDE17 (tecla_abajo), 78
	inc de			;8608
	ld a,048h		;8609
	ld (de),a			;860b   ; POKE 0xDE18 (tecla_fuego2), 72
	inc de			;860c
	ld a,009h		;860d
	ld (de),a			;860f   ; POKE 0xDE19 (tecla_reiniciar), 9
	inc de			;8610
	ld a,000h		;8611
	ld (de),a			;8613   ; POKE 0xDE1A (tecla_pausa), 0
	ld a,02ah		;8614
	ld (0cea6h),a		;8616   ; solY = 42
	ld a,001h		;8619
	ld (0cecah),a		;861b   ; sin_leer_mando = 1

; ----------------------------------------------------------------------
; La 3 solo funciona cuando 0xDE40 vale 1, que es lo que deja la clave correcta. Una vez dada vale hasta apagar
; ----------------------------------------------------------------------
menu_jugar:
	ld hl,0de40h		;861e   ; clave_dada
	ld a,(hl)			;8621
	ld e,a			;8622
	ld a,001h		;8623
	cp e			;8625
	jp nz,menu_clave		;8626   ; IF clave_dada <> 1 GOTO menu_clave
	ld a,003h		;8629
	call 0d17bh		;862b
	or a			;862e
	jp nz,menu_clave		;862f   ; IF INKEY(3) <> 0 GOTO menu_clave
	jp empieza_partida		;8632   ; GOTO empieza_partida
menu_clave:
	ld hl,0de40h		;8635   ; clave_dada
	ld a,(hl)			;8638
	or a			;8639
	jp nz,menu_animado		;863a   ; IF clave_dada <> 0 GOTO menu_animado
	ld a,016h		;863d
	call 0d17bh		;863f
	or a			;8642
	jp nz,menu_animado		;8643   ; IF INKEY(22) <> 0 GOTO menu_animado
	call pide_clave		;8646   ; GOSUB pide_clave
menu_animado:
	call mira_musica		;8649   ; GOSUB mira_musica
	ld a,(0cea6h)		;864c   ; solY
	ld (0cecch),a		;864f   ; copiaY = solY
	ld a,037h		;8652
	ld (0cea6h),a		;8654   ; solY = 55
	call saca_pajaro_2		;8657   ; GOSUB saca_pajaro_2
	ld a,(0cecch)		;865a   ; copiaY
	ld (0cea6h),a		;865d   ; solY = copiaY
	ld a,(0ceb6h)		;8660   ; pajaro
	or a			;8663
	jp z,menu_cierra		;8664   ; IF pajaro = 0 GOTO menu_cierra
	call pajaros		;8667   ; GOSUB pajaros
menu_cierra:
	call vuelca_ventana		;866a   ; GOSUB vuelca_ventana
	jp bucle_menu		;866d   ; GOTO bucle_menu

; ----------------------------------------------------------------------
; ===== LA CLAVE =====
; INPUT de un entero de 16 bits (0xD18D) y una sola comparacion, en 0x869E, contra 0x915F. La primera parte muestra 37215, pero vale
; todo lo que en 16 bits de 0x915F: -28321, -93857 y, en hexadecimal, &915F y &-6EA1
; ----------------------------------------------------------------------
pide_clave:
	ld hl,0d1bch		;8670   ; color
	ex de,hl			;8673
	ld a,071h		;8674
	ld (de),a			;8676   ; POKE 0xD1BC (color), 113
	ld a,00eh		;8677
	ld e,a			;8679
	ld a,005h		;867a
	ld d,a			;867c
	ld (04102h),de		;867d   ; LOCATE columna 5, fila 14
	call 0d199h		;8681   ; PRINT "CODIGO DE ACCESO ? "

; ----------------------------------------------------------------------
; DATOS texto_8684: 'CODIGO DE ACCESO ? '
;   0x8684..0x8698  (20 bytes)
DATA_texto_8684:
	defb 043h,04fh,044h,049h,047h,04fh,020h,044h,045h,020h,041h,043h,043h,045h,053h,04fh	; 8684  CODIGO DE ACCESO
	defb 020h,03fh,020h,000h	; 8694

; ======================================================================
; CODIGO 0x8698..0x86c9  (49 bytes)
; ======================================================================


	call 0d18dh		;8698   ; GOSUB v_input_numero   ()
	ld (0ceceh),hl		;869b   ; clave = ?
	ld hl,(0ceceh)		;869e   ; clave
	ex de,hl			;86a1
	ld hl,0915fh		;86a2
	xor a			;86a5
	sbc hl,de		;86a6
	jp z,clave_buena		;86a8   ; IF clave = 0x915F GOTO clave_buena
	jp clave_mala		;86ab   ; GOTO clave_mala
clave_buena:
	ld hl,0de40h		;86ae   ; clave_dada
	ex de,hl			;86b1
	ld a,001h		;86b2
	ld (de),a			;86b4   ; POKE 0xDE40 (clave_dada), 1
	ld hl,0d1b4h		;86b5   ; aPantalla
	ex de,hl			;86b8
	ld a,001h		;86b9
	ld (de),a			;86bb   ; POKE 0xD1B4 (aPantalla), 1
	ld a,00bh		;86bc
	ld e,a			;86be
	ld a,006h		;86bf
	ld d,a			;86c1
	ld (04102h),de		;86c2   ; LOCATE columna 6, fila 11
	call 0d199h		;86c6   ; PRINT "                  "

; ----------------------------------------------------------------------
; DATOS texto_86c9: '                  '
;   0x86c9..0x86dc  (19 bytes)
DATA_texto_86c9:
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 86c9                  
	defb 020h,020h,000h	; 86d9

; ======================================================================
; CODIGO 0x86dc..0x8706  (42 bytes)
; ======================================================================


	ld hl,0d1b4h		;86dc   ; aPantalla
	ex de,hl			;86df
	ld a,000h		;86e0
	ld (de),a			;86e2   ; POKE 0xD1B4 (aPantalla), 0
	ret			;86e3   ; RETURN

; ----------------------------------------------------------------------
; Cinco intentos (0xDE3F). Al quinto fallo, call 0x0000: la BIOS arranca de nuevo
; ----------------------------------------------------------------------
clave_mala:
	ld hl,0d1bch		;86e4   ; color
	ex de,hl			;86e7
	ld a,081h		;86e8
	ld (de),a			;86ea   ; POKE 0xD1BC (color), 129
	ld hl,0de3fh		;86eb   ; intentos
	ld a,(hl)			;86ee
	ld (0ced0h),a		;86ef   ; quedanIntentos = intentos
	ld a,00eh		;86f2
	ld e,a			;86f4
	ld a,001h		;86f5
	ld d,a			;86f7
	ld (04102h),de		;86f8   ; LOCATE columna 1, fila 14
	ld hl,0d1b5h		;86fc   ; anchoBufer
	ex de,hl			;86ff
	ld a,020h		;8700
	ld (de),a			;8702   ; POKE 0xD1B5 (anchoBufer), 32
	call 0d199h		;8703   ; PRINT "CODIGO ERRONEO-ACCESO DENEGADO"

; ----------------------------------------------------------------------
; DATOS texto_8706: 'CODIGO ERRONEO-ACCESO DENEGADO'
;   0x8706..0x8725  (31 bytes)
DATA_texto_8706:
	defb 043h,04fh,044h,049h,047h,04fh,020h,045h,052h,052h,04fh,04eh,045h,04fh,02dh,041h	; 8706  CODIGO ERRONEO-A
	defb 043h,043h,045h,053h,04fh,020h,044h,045h,04eh,045h,047h,041h,044h,04fh,000h	; 8716  CCESO DENEGADO.

; ======================================================================
; CODIGO 0x8725..0x8756  (49 bytes)
; ======================================================================


	ld hl,0d1b5h		;8725   ; anchoBufer
	ex de,hl			;8728
	ld a,01eh		;8729
	ld (de),a			;872b   ; POKE 0xD1B5 (anchoBufer), 30
	ld a,(0ced0h)		;872c   ; quedanIntentos
	ld c,001h		;872f
	sub c			;8731
	ld (0ced0h),a		;8732   ; quedanIntentos = quedanIntentos - 1
	ld hl,0de3fh		;8735   ; intentos
	ex de,hl			;8738
	ld a,(0ced0h)		;8739   ; quedanIntentos
	ld (de),a			;873c   ; POKE 0xDE3F (intentos), quedanIntentos
	ld a,000h		;873d
	call 0d196h		;873f   ; PAUSE 0
	ld a,(0ced0h)		;8742   ; quedanIntentos
	or a			;8745
	jp nz,clave_mala_fin		;8746   ; IF quedanIntentos <> 0 GOTO clave_mala_fin
	ld a,00fh		;8749
	ld e,a			;874b
	ld a,003h		;874c
	ld d,a			;874e
	ld (04102h),de		;874f   ; LOCATE columna 3, fila 15
	call 0d199h		;8753   ; PRINT " LO SIENTO TE HAS PASADO. "

; ----------------------------------------------------------------------
; DATOS texto_8756: ' LO SIENTO TE HAS PASADO. '
;   0x8756..0x8771  (27 bytes)
DATA_texto_8756:
	defb 020h,04ch,04fh,020h,053h,049h,045h,04eh,054h,04fh,020h,054h,045h,020h,048h,041h	; 8756   LO SIENTO TE HA
	defb 053h,020h,050h,041h,053h,041h,044h,04fh,02eh,020h,000h	; 8766  S PASADO. .

; ======================================================================
; CODIGO 0x8771..0x87d4  (99 bytes)
; ======================================================================


	ld a,000h		;8771
	call 0d196h		;8773   ; PAUSE 0
	call 00000h		;8776   ; BIOS CHKRAM - Tests RAM and sets RAM slot for the system  [alias: STARTUP, RESET, BOOT] | GOSUB L_0000   ()
clave_mala_fin:
	ret			;8779   ; RETURN
apaga_cancion:
	ld hl,0dacah		;877a   ; cancion
	ld (0d098h),hl		;877d   ; parY = &cancion
	call 0ba56h		;8780   ; GOSUB v_toca_cancion
	ret			;8783   ; RETURN
cambia_musica:
	ld a,(0ced2h)		;8784   ; musica
	or a			;8787
	jp nz,apaga_musica		;8788   ; IF musica <> 0 GOTO apaga_musica
	call 0ba54h		;878b   ; GOSUB v_solo_efectos
	ld a,001h		;878e
	ld (0ced2h),a		;8790   ; musica = 1
	jp suelta_m		;8793   ; GOTO suelta_m
apaga_musica:
	ld a,000h		;8796
	ld (0ced2h),a		;8798   ; musica = 0
	call apaga_cancion		;879b   ; GOSUB apaga_cancion
suelta_m:
	ld a,022h		;879e
	call 0d17bh		;87a0
	or a			;87a3
	jp nz,suelta_m_fin		;87a4   ; IF INKEY(34) <> 0 GOTO suelta_m_fin
	jp suelta_m		;87a7   ; GOTO suelta_m
suelta_m_fin:
	ret			;87aa   ; RETURN
mira_musica:
	ld a,022h		;87ab
	call 0d17bh		;87ad
	or a			;87b0
	jp nz,mira_musica_fin		;87b1   ; IF INKEY(34) <> 0 GOTO mira_musica_fin
	call cambia_musica		;87b4   ; GOSUB cambia_musica
mira_musica_fin:
	ret			;87b7   ; RETURN
define_teclas:
	call vuelca_ventana		;87b8   ; GOSUB vuelca_ventana
	ld a,040h		;87bb
	call 0d17bh		;87bd
	or a			;87c0
	jp nz,define_empieza		;87c1   ; IF INKEY(64) <> 0 GOTO define_empieza
	jp define_teclas		;87c4   ; GOTO define_teclas
define_empieza:
	ld a,00dh		;87c7
	ld e,a			;87c9
	ld a,009h		;87ca
	ld d,a			;87cc
	ld (04102h),de		;87cd   ; LOCATE columna 9, fila 13
	call 0d199h		;87d1   ; PRINT "              "

; ----------------------------------------------------------------------
; DATOS texto_87d4: '              '
;   0x87d4..0x87e3  (15 bytes)
DATA_texto_87d4:
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,000h	; 87d4                .

; ======================================================================
; CODIGO 0x87e3..0x8918  (309 bytes)
; ======================================================================


	ld hl,00000h		;87e3
	ld (0d0b2h),hl		;87e6   ; i = 0
	ld hl,00007h		;87e9
	inc hl			;87ec
	ld (0d0e6h),hl		;87ed   ; fin_i = 8
define_tecla:
	ld hl,00000h		;87f0
	ld (0d0b0h),hl		;87f3   ; letra = 0
	ld hl,00008h		;87f6
	inc hl			;87f9
	ld (0d0e4h),hl		;87fa   ; finLetra = 9
define_letra:
	ld hl,(0d0b2h)		;87fd   ; i
	ld bc,00009h		;8800
	call 0d16ch		;8803
	ld bc,0d100h		;8806
	add hl,bc			;8809
	ld bc,(0d0b0h)		;880a   ; letra
	add hl,bc			;880e
	ld a,(hl)			;880f
	ld (0d098h),a		;8810   ; parY = PEEK((i) * 9 + 0xD100 + letra)
	ld a,00dh		;8813
	ld e,a			;8815
	ld a,00ch		;8816
	ld hl,0d0b0h		;8818   ; letra
	ld c,(hl)			;881b
	add a,c			;881c
	ld d,a			;881d
	ld (04102h),de		;881e   ; LOCATE columna 12 + letra, fila 13
	ld a,(0d098h)		;8822   ; parY
	rst 18h			;8825   ; PRINT CHR$(parY)
	ld hl,(0d0b0h)		;8826   ; letra
	inc hl			;8829
	ld (0d0b0h),hl		;882a   ; letra = letra + 1
	ld de,(0d0e4h)		;882d   ; finLetra
	xor a			;8831
	sbc hl,de		;8832
	jp c,define_letra		;8834   ; IF letra + 1 < finLetra GOTO define_letra
	ld a,000h		;8837
	call 0d196h		;8839   ; PAUSE 0
	ld hl,0de13h		;883c   ; tecla_derecha
	ld bc,(0d0b2h)		;883f   ; i
	add hl,bc			;8843
	ex de,hl			;8844
	ld hl,0410fh		;8845   ; tecla_pulsada
	ld a,(hl)			;8848
	ld (de),a			;8849   ; POKE &tecla_derecha + i, tecla_pulsada
	ld hl,00022h		;884a
	ld (0ced4h),hl		;884d   ; sonido = 34
	call suena		;8850   ; GOSUB suena
	ld hl,(0d0b2h)		;8853   ; i
	inc hl			;8856
	ld (0d0b2h),hl		;8857   ; i = i + 1
	ld de,(0d0e6h)		;885a   ; fin_i
	xor a			;885e
	sbc hl,de		;885f
	jp c,define_tecla		;8861   ; IF i + 1 < fin_i GOTO define_tecla
	ret			;8864   ; RETURN

; ----------------------------------------------------------------------
; ===== LA PARTIDA =====
; ----------------------------------------------------------------------
empieza_partida:
	ld hl,0ab5ah		;8865   ; op_guarda_color
	ex de,hl			;8868
	ld a,0c9h		;8869
	ld (de),a			;886b   ; POKE 0xAB5A (op_guarda_color), 201
	ld hl,0de3ah		;886c   ; opcion_mandos
	ex de,hl			;886f
	ld a,(0cea6h)		;8870   ; solY
	ld (de),a			;8873   ; POKE 0xDE3A (opcion_mandos), solY
	call borra_pantalla		;8874   ; GOSUB borra_pantalla
	ld hl,00042h		;8877
	ld (0cec8h),hl		;887a   ; dibujoSol = 66
	ld a,032h		;887d
	ld (0cea6h),a		;887f   ; solY = 50
	ld a,00dh		;8882
	ld (0cebeh),a		;8884   ; solX = 13
	ld a,001h		;8887
	ld (0ced6h),a		;8889   ; salto = 1
	ld hl,00000h		;888c
	ld (0ceb0h),hl		;888f   ; sala = 0
	call dibuja_marcador		;8892   ; GOSUB dibuja_marcador
	call colorea_marcador		;8895   ; GOSUB colorea_marcador
	call monta_sala		;8898   ; GOSUB monta_sala
	call pinta_vidas		;889b   ; GOSUB pinta_vidas
	call pinta_puntos		;889e   ; GOSUB pinta_puntos
	call pinta_fase		;88a1   ; GOSUB pinta_fase
	jp bucle		;88a4   ; GOTO bucle
quita_vida:
	ld a,(0cec6h)		;88a7   ; vidas
	ld c,001h		;88aa
	sub c			;88ac
	ld (0cec6h),a		;88ad   ; vidas = vidas - 1
pinta_vidas:
	ld hl,0d1bch		;88b0   ; color
	ex de,hl			;88b3
	ld a,0f1h		;88b4
	ld (de),a			;88b6   ; POKE 0xD1BC (color), 241
	ld a,012h		;88b7
	ld e,a			;88b9
	ld a,002h		;88ba
	ld d,a			;88bc
	ld (04102h),de		;88bd   ; LOCATE columna 2, fila 18
	ld a,(0cec6h)		;88c1   ; vidas
	rst 18h			;88c4   ; PRINT CHR$(vidas)
	ld a,(0cec6h)		;88c5   ; vidas
	ld e,a			;88c8
	ld a,030h		;88c9
	cp e			;88cb
	jp nc,sin_vidas		;88cc   ; IF vidas <= 48 GOTO sin_vidas
	ret			;88cf   ; RETURN
sin_vidas:
	jp mision_fracasada		;88d0   ; GOTO mision_fracasada
lee_fuego2:
	ld hl,0de12h		;88d3   ; teclas
	ld bc,00006h		;88d6
	add hl,bc			;88d9
	ld a,(hl)			;88da
	call 0d17bh		;88db
	or a			;88de
	jp nz,fuego2_suelto		;88df   ; IF INKEY(tecla_fuego2) <> 0 GOTO fuego2_suelto
	ld hl,00000h		;88e2
	ld (0d098h),hl		;88e5   ; parY = 0
	ret			;88e8   ; RETURN
fuego2_suelto:
	ld hl,00001h		;88e9
	ld (0d098h),hl		;88ec   ; parY = 1
	ret			;88ef   ; RETURN
pinta_puntos:
	ld hl,0d1bch		;88f0   ; color
	ex de,hl			;88f3
	ld a,0f1h		;88f4
	ld (de),a			;88f6   ; POKE 0xD1BC (color), 241
	ld hl,0d802h		;88f7   ; op_signo
	ex de,hl			;88fa
	ld a,018h		;88fb
	ld (de),a			;88fd   ; POKE 0xD802 (op_signo), 24
	ld hl,0d1b1h		;88fe   ; modoNumero
	ex de,hl			;8901
	ld a,001h		;8902
	ld (de),a			;8904   ; POKE 0xD1B1 (modoNumero), 1
	ld a,013h		;8905
	ld e,a			;8907
	ld a,00eh		;8908
	ld d,a			;890a
	ld (04102h),de		;890b   ; LOCATE columna 14, fila 19
	ld hl,(0ced8h)		;890f   ; puntos
	call 0d19ch		;8912   ; PRINT puntos
	call 0d199h		;8915   ; PRINT "0"

; ----------------------------------------------------------------------
; DATOS texto_8918: '0'
;   0x8918..0x891a  (2 bytes)
DATA_texto_8918:
	defb 030h,000h	; 8918

; ======================================================================
; CODIGO 0x891a..0x8939  (31 bytes)
; ======================================================================


	ld hl,0d1b1h		;891a   ; modoNumero
	ex de,hl			;891d
	ld a,000h		;891e
	ld (de),a			;8920   ; POKE 0xD1B1 (modoNumero), 0
	ret			;8921   ; RETURN
mision_fracasada:
	ld hl,0d1bch		;8922   ; color
	ex de,hl			;8925
	ld a,081h		;8926
	ld (de),a			;8928   ; POKE 0xD1BC (color), 129
	call acaba_partida		;8929   ; GOSUB acaba_partida
	ld a,008h		;892c
	ld e,a			;892e
	ld a,005h		;892f
	ld d,a			;8931
	ld (04102h),de		;8932   ; LOCATE columna 5, fila 8
	call 0d199h		;8936   ; PRINT "LA MISION HA FRACASADO"

; ----------------------------------------------------------------------
; DATOS texto_8939: 'LA MISION HA FRACASADO'
;   0x8939..0x8950  (23 bytes)
DATA_texto_8939:
	defb 04ch,041h,020h,04dh,049h,053h,049h,04fh,04eh,020h,048h,041h,020h,046h,052h,041h	; 8939  LA MISION HA FRA
	defb 043h,041h,053h,041h,044h,04fh,000h	; 8949

; ======================================================================
; CODIGO 0x8950..0x8977  (39 bytes)
; ======================================================================


	ret			;8950   ; RETURN
acaba_partida:
	ld a,001h		;8951
	ld (0cebah),a		;8953   ; fin_partida = 1
limpia_ventana:
	call borra_ventana		;8956   ; GOSUB borra_ventana
	call nada		;8959   ; GOSUB nada
	call vuelca_ventana		;895c   ; GOSUB vuelca_ventana
	ret			;895f   ; RETURN

; ----------------------------------------------------------------------
; ===== EL FINAL ===== YOU MADE IT, fase 7 completada y CONTINUARA EN NAVY MOVES
; ----------------------------------------------------------------------
final_del_juego:
	ld hl,0d1bch		;8960   ; color
	ex de,hl			;8963
	ld a,0f1h		;8964
	ld (de),a			;8966   ; POKE 0xD1BC (color), 241
	call acaba_partida		;8967   ; GOSUB acaba_partida
	ld a,006h		;896a
	ld e,a			;896c
	ld a,00bh		;896d
	ld d,a			;896f
	ld (04102h),de		;8970   ; LOCATE columna 11, fila 6
	call 0d199h		;8974   ; PRINT "YOU MADE IT"

; ----------------------------------------------------------------------
; DATOS texto_8977: 'YOU MADE IT'
;   0x8977..0x8983  (12 bytes)
DATA_texto_8977:
	defb 059h,04fh,055h,020h,04dh,041h,044h,045h,020h,049h,054h,000h	; 8977  YOU MADE IT.

; ======================================================================
; CODIGO 0x8983..0x89af  (44 bytes)
; ======================================================================


	call fase_completada_texto		;8983   ; GOSUB fase_completada_texto
	ld a,005h		;8986
	call 0d196h		;8988   ; PAUSE 5
	ld hl,0005ch		;898b
	ld (0ced4h),hl		;898e   ; sonido = 92
	call suena		;8991   ; GOSUB suena
	ld hl,0d1bch		;8994   ; color
	ex de,hl			;8997
	ld a,021h		;8998
	ld (de),a			;899a   ; POKE 0xD1BC (color), 33
	ld a,00ah		;899b
	ld e,a			;899d
	ld a,004h		;899e
	ld d,a			;89a0
	ld (04102h),de		;89a1   ; LOCATE columna 4, fila 10
	ld hl,0d1b5h		;89a5   ; anchoBufer
	ex de,hl			;89a8
	ld a,020h		;89a9
	ld (de),a			;89ab   ; POKE 0xD1B5 (anchoBufer), 32
	call 0d199h		;89ac   ; PRINT "CONTINUARA EN NAVY MOVES"

; ----------------------------------------------------------------------
; DATOS texto_89af: 'CONTINUARA EN NAVY MOVES'
;   0x89af..0x89c8  (25 bytes)
DATA_texto_89af:
	defb 043h,04fh,04eh,054h,049h,04eh,055h,041h,052h,041h,020h,045h,04eh,020h,04eh,041h	; 89af  CONTINUARA EN NA
	defb 056h,059h,020h,04dh,04fh,056h,045h,053h,000h	; 89bf  VY MOVES.

; ======================================================================
; CODIGO 0x89c8..0x89ee  (38 bytes)
; ======================================================================


	ld hl,0d1b5h		;89c8   ; anchoBufer
	ex de,hl			;89cb
	ld a,01eh		;89cc
	ld (de),a			;89ce   ; POKE 0xD1B5 (anchoBufer), 30
	ret			;89cf   ; RETURN
fase_completada:
	call limpia_ventana		;89d0   ; GOSUB limpia_ventana
fase_completada_texto:
	ld hl,0d1bch		;89d3   ; color
	ex de,hl			;89d6
	ld a,081h		;89d7
	ld (de),a			;89d9   ; POKE 0xD1BC (color), 129
	ld hl,0d1b1h		;89da   ; modoNumero
	ex de,hl			;89dd
	ld a,000h		;89de
	ld (de),a			;89e0   ; POKE 0xD1B1 (modoNumero), 0
	ld a,008h		;89e1
	ld e,a			;89e3
	ld a,008h		;89e4
	ld d,a			;89e6
	ld (04102h),de		;89e7   ; LOCATE columna 8, fila 8
	call 0d199h		;89eb   ; PRINT "COMPLETADA FASE "

; ----------------------------------------------------------------------
; DATOS texto_89ee: 'COMPLETADA FASE '
;   0x89ee..0x89ff  (17 bytes)
DATA_texto_89ee:
	defb 043h,04fh,04dh,050h,04ch,045h,054h,041h,044h,041h,020h,046h,041h,053h,045h,020h	; 89ee  COMPLETADA FASE 
	defb 000h	; 89fe

; ======================================================================
; CODIGO 0x89ff..0x92e5  (2278 bytes)
; ======================================================================


	ld a,(0cec4h)		;89ff   ; fase
	call 0d19fh		;8a02   ; PRINT fase
	ld a,(0cec4h)		;8a05   ; fase
	ld c,001h		;8a08
	add a,c			;8a0a
	ld (0cec4h),a		;8a0b   ; fase = fase + 1
	ld hl,0d1b1h		;8a0e   ; modoNumero
	ex de,hl			;8a11
	ld a,001h		;8a12
	ld (de),a			;8a14   ; POKE 0xD1B1 (modoNumero), 1
	ld a,000h		;8a15
	call 0d196h		;8a17   ; PAUSE 0
	ret			;8a1a   ; RETURN
pinta_fase:
	ld hl,0d1b1h		;8a1b   ; modoNumero
	ex de,hl			;8a1e
	ld a,001h		;8a1f
	ld (de),a			;8a21   ; POKE 0xD1B1 (modoNumero), 1
	ld hl,0d1bch		;8a22   ; color
	ex de,hl			;8a25
	ld a,0f1h		;8a26
	ld (de),a			;8a28   ; POKE 0xD1BC (color), 241
	ld a,013h		;8a29
	ld e,a			;8a2b
	ld a,019h		;8a2c
	ld d,a			;8a2e
	ld (04102h),de		;8a2f   ; LOCATE columna 25, fila 19
	ld a,(0cec4h)		;8a33   ; fase
	call 0d19fh		;8a36   ; PRINT fase
	ret			;8a39   ; RETURN

; ----------------------------------------------------------------------
; Del cuartel en adelante: con 31 de 256 por vuelta entra un soldado por un lado
; ----------------------------------------------------------------------
mueve_soldados:
	ld a,002h		;8a3a
	ld (0cedah),a		;8a3c   ; quienSale = 2
	call sortea		;8a3f   ; GOSUB sortea
	ld a,(0cedch)		;8a42   ; azar
	ld e,a			;8a45
	ld a,01eh		;8a46
	cp e			;8a48
	jp c,mueve_soldados_ya		;8a49   ; IF azar > 30 GOTO mueve_soldados_ya
	call saca_soldado		;8a4c   ; GOSUB saca_soldado
mueve_soldados_ya:
	jp soldados_todos		;8a4f   ; GOTO soldados_todos
muere_soldado:
	ld a,(0cedeh)		;8a52   ; muriendo
	ld e,a			;8a55
	ld a,005h		;8a56
	cp e			;8a58
	jp c,pierde_vida		;8a59   ; IF muriendo > 5 GOTO pierde_vida
	jp muere_paso		;8a5c   ; GOTO muere_paso
pierde_vida:
	ld a,08eh		;8a5f
	ld (0ced4h),a		;8a61   ; sonido = 142
	call suena		;8a64   ; GOSUB suena
	call quita_vida		;8a67   ; GOSUB quita_vida
	call vuelve_a_la_entrada		;8a6a   ; GOSUB vuelve_a_la_entrada
	jp monta_sala		;8a6d   ; GOTO monta_sala
mueve_bala:
	ld hl,0006ch		;8a70
	ld (0cee0h),hl		;8a73   ; dibujo = 108
	ld a,(0cee2h)		;8a76   ; balaDir
	or a			;8a79
	jp nz,mueve_bala_2		;8a7a   ; IF balaDir <> 0 GOTO mueve_bala_2
	ld hl,0006ah		;8a7d
	ld (0cee0h),hl		;8a80   ; dibujo = 106
mueve_bala_2:
	ld a,(0ceaeh)		;8a83   ; deEnemigos
	or a			;8a86
	jp z,mueve_bala_3		;8a87   ; IF deEnemigos = 0 GOTO mueve_bala_3
	ld hl,0006ch		;8a8a
	ld (0cee0h),hl		;8a8d   ; dibujo = 108
mueve_bala_3:
	call choca_bala		;8a90   ; GOSUB choca_bala
	ld a,(0cee6h)		;8a93   ; balaY
	ld (0cee4h),a		;8a96   ; pintaY = balaY
	ld a,(0ceeah)		;8a99   ; balaX
	ld (0cee8h),a		;8a9c   ; pintaX = balaX
	call pinta_dibujo		;8a9f   ; GOSUB pinta_dibujo
	ld a,(0ceeah)		;8aa2   ; balaX
	ld c,003h		;8aa5
	sub c			;8aa7
	ld (0ceeah),a		;8aa8   ; balaX = balaX - 3
	ld a,(0cee2h)		;8aab   ; balaDir
	or a			;8aae
	jp nz,mueve_bala_fin		;8aaf   ; IF balaDir <> 0 GOTO mueve_bala_fin
	ld a,(0ceeah)		;8ab2   ; balaX
	ld c,006h		;8ab5
	add a,c			;8ab7
	ld (0ceeah),a		;8ab8   ; balaX = balaX + 6
mueve_bala_fin:
	ret			;8abb   ; RETURN

; ----------------------------------------------------------------------
; Busca un hueco entre las cinco balas propias (0x7EC7: X, Y, sentido; Y = 250 es libre)
; ----------------------------------------------------------------------
dispara:
	ld hl,07ec7h		;8abc   ; balas
	ld bc,00001h		;8abf
	add hl,bc			;8ac2
	ld (0d0b2h),hl		;8ac3   ; i = 0x7EC8
	ld hl,07ec7h		;8ac6   ; balas
	ld bc,0000dh		;8ac9
	add hl,bc			;8acc
	inc hl			;8acd
	ld (0d0e6h),hl		;8ace   ; fin_i = 0x7ED5
dispara_busca:
	ld hl,(0d0b2h)		;8ad1   ; i
	ld a,(hl)			;8ad4
	ld e,a			;8ad5
	ld a,0fah		;8ad6
	cp e			;8ad8
	jp nz,dispara_siguiente		;8ad9   ; IF PEEK(i) <> 250 GOTO dispara_siguiente
	ld hl,(0d0b2h)		;8adc   ; i
	ld bc,00001h		;8adf
	xor a			;8ae2
	sbc hl,bc		;8ae3
	ld (0d098h),hl		;8ae5   ; parY = i - 1
	jp bala_nueva		;8ae8   ; GOTO bala_nueva
dispara_siguiente:
	ld hl,(0d0b2h)		;8aeb   ; i
	ld bc,00002h		;8aee
	add hl,bc			;8af1
	ld (0d0b2h),hl		;8af2   ; i = i + 2
	ld hl,(0d0b2h)		;8af5   ; i
	inc hl			;8af8
	ld (0d0b2h),hl		;8af9   ; i = i + 1
	ld de,(0d0e6h)		;8afc   ; fin_i
	xor a			;8b00
	sbc hl,de		;8b01
	jp c,dispara_busca		;8b03   ; IF i + 1 < fin_i GOTO dispara_busca
	ret			;8b06   ; RETURN
bala_nueva:
	ld hl,(0d098h)		;8b07   ; parY
	ex de,hl			;8b0a
	ld a,(0cebeh)		;8b0b   ; solX
	ld c,002h		;8b0e
	sub c			;8b10
	ld (de),a			;8b11   ; POKE parY, solX - 2
	inc de			;8b12
	ld a,(0cea6h)		;8b13   ; solY
	ld c,006h		;8b16
	add a,c			;8b18
	ld (de),a			;8b19   ; POKE parY + 1, solY + 6
	inc de			;8b1a
	ld a,(0ceech)		;8b1b   ; mira_izq
	ld (de),a			;8b1e   ; POKE parY + 1 + 1, mira_izq
	ld a,(0ceech)		;8b1f   ; mira_izq
	or a			;8b22
	jp nz,bala_nueva_fin		;8b23   ; IF mira_izq <> 0 GOTO bala_nueva_fin
	ld hl,(0d098h)		;8b26   ; parY
	ex de,hl			;8b29
	ld a,(0cebeh)		;8b2a   ; solX
	ld c,006h		;8b2d
	add a,c			;8b2f
	ld (de),a			;8b30   ; POKE parY, solX + 6
bala_nueva_fin:
	ret			;8b31   ; RETURN
balas_todas:
	ld a,000h		;8b32
	ld (0d0cah),a		;8b34   ; n = 0
	ld a,004h		;8b37
	ld hl,0ceaeh		;8b39   ; deEnemigos
	ld c,(hl)			;8b3c
	sub c			;8b3d
	ld (0d0feh),a		;8b3e   ; fin_n = 4 - deEnemigos
balas_una:
	ld hl,(0d0cah)		;8b41   ; n
	ld bc,00003h		;8b44
	call 0d16ch		;8b47
	ld bc,(0ceach)		;8b4a   ; pBalas
	add hl,bc			;8b4e
	ld (0ceeeh),hl		;8b4f   ; pBala = (n) * 3 + pBalas
	ld hl,(0ceeeh)		;8b52   ; pBala
	ld bc,00001h		;8b55
	add hl,bc			;8b58
	ld a,(hl)			;8b59
	ld (0cee6h),a		;8b5a   ; balaY = PEEK(pBala + 1)
	ld a,(0cee6h)		;8b5d   ; balaY
	ld e,a			;8b60
	ld a,0fah		;8b61
	cp e			;8b63
	jp nz,balas_mueve		;8b64   ; IF balaY <> 250 GOTO balas_mueve
	jp balas_siguiente		;8b67   ; GOTO balas_siguiente
balas_mueve:
	ld hl,(0ceeeh)		;8b6a   ; pBala
	ld a,(hl)			;8b6d
	ld (0ceeah),a		;8b6e   ; balaX = PEEK(pBala)
	ld hl,(0ceeeh)		;8b71   ; pBala
	ld bc,00002h		;8b74
	add hl,bc			;8b77
	ld a,(hl)			;8b78
	ld (0cee2h),a		;8b79   ; balaDir = PEEK(pBala + 2)
	call mueve_bala		;8b7c   ; GOSUB mueve_bala
	ld hl,(0ceeeh)		;8b7f   ; pBala
	ex de,hl			;8b82
	ld a,(0ceeah)		;8b83   ; balaX
	ld (de),a			;8b86   ; POKE pBala, balaX
	inc de			;8b87
	ld a,(0cee6h)		;8b88   ; balaY
	ld (de),a			;8b8b   ; POKE pBala + 1, balaY
	inc de			;8b8c
	ld a,(0cee2h)		;8b8d   ; balaDir
	ld (de),a			;8b90   ; POKE pBala + 1 + 1, balaDir
balas_siguiente:
	ld hl,0d0cah		;8b91   ; n
	inc (hl)			;8b94   ; n = n + 1
	ld a,(0d0feh)		;8b95   ; fin_n
	cp (hl)			;8b98
	jp nc,balas_una		;8b99   ; IF fin_n >= n GOTO balas_una
	ret			;8b9c   ; RETURN
choca_bala:
	ld a,(0ceeah)		;8b9d   ; balaX
	ld e,a			;8ba0
	ld a,03ch		;8ba1
	cp e			;8ba3
	jp nc,choca_bala_pared		;8ba4   ; IF balaX <= 60 GOTO choca_bala_pared
	ld a,0fah		;8ba7
	ld (0cee6h),a		;8ba9   ; balaY = 250
choca_bala_pared:
	ld hl,00002h		;8bac
	ld (0d0a2h),hl		;8baf   ; ancho = 2
	ld hl,00004h		;8bb2
	ld (0d0a0h),hl		;8bb5   ; alto = 4
	call choca_bala_sala		;8bb8   ; GOSUB choca_bala_sala
	ld a,(0cef0h)		;8bbb   ; choque
	ld e,a			;8bbe
	ld a,006h		;8bbf
	cp e			;8bc1
	jp nz,choca_bala_pajaro		;8bc2   ; IF choque <> 6 GOTO choca_bala_pajaro
	ld a,0fah		;8bc5
	ld (0cee6h),a		;8bc7   ; balaY = 250

; ----------------------------------------------------------------------
; Al pajaro la bala lo empuja ocho lineas hacia arriba y da 550 puntos cada vez
; ----------------------------------------------------------------------
choca_bala_pajaro:
	ld hl,0de1ch		;8bca   ; cajaPajaro
	ld (0d09ah),hl		;8bcd   ; parPuntero = &cajaPajaro
	call choca		;8bd0   ; GOSUB choca
	ld a,(0cef0h)		;8bd3   ; choque
	ld e,a			;8bd6
	ld a,001h		;8bd7
	cp e			;8bd9
	jp nz,choca_bala_quien		;8bda   ; IF choque <> 1 GOTO choca_bala_quien
	ld a,(0ceb6h)		;8bdd   ; pajaro
	or a			;8be0
	jp z,choca_bala_quien		;8be1   ; IF pajaro = 0 GOTO choca_bala_quien
	ld a,(0cef2h)		;8be4   ; pajaroY
	ld c,008h		;8be7
	sub c			;8be9
	ld (0cef2h),a		;8bea   ; pajaroY = pajaroY - 8
	ld hl,(0ced8h)		;8bed   ; puntos
	ld bc,00037h		;8bf0
	add hl,bc			;8bf3
	ld (0ced8h),hl		;8bf4   ; puntos = puntos + 55
	call pinta_puntos		;8bf7   ; GOSUB pinta_puntos
	ld hl,00086h		;8bfa
	ld (0ced4h),hl		;8bfd   ; sonido = 134
	call suena		;8c00   ; GOSUB suena
choca_bala_quien:
	ld a,(0ceaeh)		;8c03   ; deEnemigos
	or a			;8c06
	jp z,choca_bala_propia		;8c07   ; IF deEnemigos = 0 GOTO choca_bala_propia
	jp choca_bala_enemiga		;8c0a   ; GOTO choca_bala_enemiga
choca_bala_propia:
	ld hl,00002h		;8c0d
	ld (0d0a2h),hl		;8c10   ; ancho = 2
	ld hl,00004h		;8c13
	ld (0d0a0h),hl		;8c16   ; alto = 4
	call choca_bala_soldados		;8c19   ; GOSUB choca_bala_soldados
	ret			;8c1c   ; RETURN
choca_bala_enemiga:
	ld hl,00002h		;8c1d
	ld (0d0a2h),hl		;8c20   ; ancho = 2
	ld hl,00001h		;8c23
	ld (0d0a0h),hl		;8c26   ; alto = 1
	call caja_de_bala		;8c29   ; GOSUB caja_de_bala
	call mata_si_toca		;8c2c   ; GOSUB mata_si_toca
	ld a,(0cedeh)		;8c2f   ; muriendo
	or a			;8c32
	jp z,choca_bala_fin		;8c33   ; IF muriendo = 0 GOTO choca_bala_fin
	ld a,0fah		;8c36
	ld (0cee6h),a		;8c38   ; balaY = 250
choca_bala_fin:
	ret			;8c3b   ; RETURN
caja_de_bala:
	ld hl,0d098h		;8c3c   ; parY
	ex de,hl			;8c3f
	ld a,(0cee6h)		;8c40   ; balaY
	ld (de),a			;8c43   ; POKE 0xD098 (parY), balaY
	inc de			;8c44
	ld a,(0ceeah)		;8c45   ; balaX
	ld (de),a			;8c48   ; POKE 0xD099 (parX), balaX
	ret			;8c49   ; RETURN
choca_bala_soldados:
	call caja_de_bala		;8c4a   ; GOSUB caja_de_bala
	ld hl,0cfd0h		;8c4d   ; soldados
	ld (0d09ah),hl		;8c50   ; parPuntero = &soldados
	call choca_con_soldados		;8c53   ; GOSUB choca_con_soldados
	ld a,(0cef0h)		;8c56   ; choque
	ld e,a			;8c59
	ld a,001h		;8c5a
	cp e			;8c5c
	jp nz,choca_bala_soldados_fin		;8c5d   ; IF choque <> 1 GOTO choca_bala_soldados_fin
	ld hl,(0d09eh)		;8c60   ; halladoFicha
	ld bc,00006h		;8c63
	add hl,bc			;8c66
	ld a,(hl)			;8c67
	or a			;8c68
	jp nz,choca_bala_soldados_fin		;8c69   ; IF PEEK(halladoFicha + 6) <> 0 GOTO choca_bala_soldados_fin
	ld hl,(0d09eh)		;8c6c   ; halladoFicha
	ex de,hl			;8c6f
	ld a,002h		;8c70
	ld (de),a			;8c72   ; POKE halladoFicha, 2
	ld hl,(0d09eh)		;8c73   ; halladoFicha
	ld bc,00006h		;8c76
	add hl,bc			;8c79
	ex de,hl			;8c7a
	ld a,001h		;8c7b
	ld (de),a			;8c7d   ; POKE halladoFicha + 6, 1
	ld a,0fah		;8c7e
	ld (0cee6h),a		;8c80   ; balaY = 250
	ld hl,(0ced8h)		;8c83   ; puntos
	ld bc,00019h		;8c86
	add hl,bc			;8c89
	ld (0ced8h),hl		;8c8a   ; puntos = puntos + 25
	call pinta_puntos		;8c8d   ; GOSUB pinta_puntos
	ld hl,0008eh		;8c90
	ld (0ced4h),hl		;8c93   ; sonido = 142
	call suena		;8c96   ; GOSUB suena
choca_bala_soldados_fin:
	ret			;8c99   ; RETURN
choca_con_soldados:
	ld hl,0ae56h		;8c9a   ; paso_fichas
	ex de,hl			;8c9d
	ld a,00dh		;8c9e
	ld (de),a			;8ca0   ; POKE 0xAE56 (paso_fichas), 13
	call choca		;8ca1   ; GOSUB choca
	ld hl,0ae56h		;8ca4   ; paso_fichas
	ex de,hl			;8ca7
	ld a,005h		;8ca8
	ld (de),a			;8caa   ; POKE 0xAE56 (paso_fichas), 5
	ret			;8cab   ; RETURN

; ----------------------------------------------------------------------
; ===== EL SOLDADO =====
; ----------------------------------------------------------------------
lleva_soldado:
	call lee_direccion		;8cac   ; GOSUB lee_direccion
	ld a,(0cedeh)		;8caf   ; muriendo
	or a			;8cb2
	jp z,soldado_escala		;8cb3   ; IF muriendo = 0 GOTO soldado_escala
	call muere_soldado		;8cb6   ; GOSUB muere_soldado
	jp saliendo_mira		;8cb9   ; GOTO saliendo_mira
soldado_escala:
	ld a,(0cef4h)		;8cbc   ; en_escala
	or a			;8cbf
	jp z,soldado_sale		;8cc0   ; IF en_escala = 0 GOTO soldado_sale
	jp en_la_escala		;8cc3   ; GOTO en_la_escala
soldado_sale:
	ld a,(0cea4h)		;8cc6   ; saliendo
	or a			;8cc9
	jp z,soldado_lanza		;8cca   ; IF saliendo = 0 GOTO soldado_lanza
	jp saliendo_paso		;8ccd   ; GOTO saliendo_paso
soldado_lanza:
	ld a,(0cef6h)		;8cd0   ; lanzando
	or a			;8cd3
	jp z,soldado_salta		;8cd4   ; IF lanzando = 0 GOTO soldado_salta
	call lanza_paso		;8cd7   ; GOSUB lanza_paso
	jp pinta_soldado		;8cda   ; GOTO pinta_soldado
soldado_salta:
	ld a,(0ced6h)		;8cdd   ; salto
	or a			;8ce0
	jp z,soldado_cae		;8ce1   ; IF salto = 0 GOTO soldado_cae
	jp salto_paso		;8ce4   ; GOTO salto_paso
soldado_cae:
	ld a,(0ceaah)		;8ce7   ; cayendo
	or a			;8cea
	jp z,soldado_anda		;8ceb   ; IF cayendo = 0 GOTO soldado_anda
	jp se_hunde		;8cee   ; GOTO se_hunde
soldado_anda:
	ld a,(0cef8h)		;8cf1   ; direccion
	or a			;8cf4
	jp z,soldado_arriba		;8cf5   ; IF direccion = 0 GOTO soldado_arriba
	call anda_segun_tecla		;8cf8   ; GOSUB anda_segun_tecla
soldado_arriba:
	ld a,(0cef8h)		;8cfb   ; direccion
	ld e,a			;8cfe
	ld a,003h		;8cff
	cp e			;8d01
	jp nz,soldado_granada		;8d02   ; IF direccion <> 3 GOTO soldado_granada
	ld a,(0cefah)		;8d05   ; aterriza
	ld hl,0cefch		;8d08   ; en_puerta
	ld c,(hl)			;8d0b
	or c			;8d0c
	or a			;8d0d
	jp nz,soldado_granada		;8d0e   ; IF (aterriza OR en_puerta) <> 0 GOTO soldado_granada
	jp mira_escala		;8d11   ; GOTO mira_escala
soldado_granada:
	ld a,(0cef8h)		;8d14   ; direccion
	ld e,a			;8d17
	ld a,004h		;8d18
	cp e			;8d1a
	jp nz,soldado_abajo		;8d1b   ; IF direccion <> 4 GOTO soldado_abajo
	ld a,003h		;8d1e
	ld (0cef6h),a		;8d20   ; lanzando = 3
	ld hl,0003ch		;8d23
	ld (0ced4h),hl		;8d26   ; sonido = 60
	call suena		;8d29   ; GOSUB suena
soldado_abajo:
	ld a,(0cef8h)		;8d2c   ; direccion
	ld e,a			;8d2f
	ld a,005h		;8d30
	cp e			;8d32
	jp nz,soldado_de_pie		;8d33   ; IF direccion <> 5 GOTO soldado_de_pie
	jp baja_o_se_agacha		;8d36   ; GOTO baja_o_se_agacha
soldado_de_pie:
	call levanta		;8d39   ; GOSUB levanta
	call elige_dibujo		;8d3c   ; GOSUB elige_dibujo
	ld a,000h		;8d3f
	ld (0cefah),a		;8d41   ; aterriza = 0
	call pinta_soldado		;8d44   ; GOSUB pinta_soldado
	ret			;8d47   ; RETURN
levanta:
	ld a,(0cefeh)		;8d48   ; agachado
	or a			;8d4b
	jp z,levanta_fin		;8d4c   ; IF agachado = 0 GOTO levanta_fin
	ld a,(0cea6h)		;8d4f   ; solY
	ld c,008h		;8d52
	sub c			;8d54
	ld (0cea6h),a		;8d55   ; solY = solY - 8
	ld a,000h		;8d58
	ld (0cefeh),a		;8d5a   ; agachado = 0
levanta_fin:
	ret			;8d5d   ; RETURN

; ----------------------------------------------------------------------
; El salto: ocho vueltas, cuatro subiendo dos lineas y cuatro bajando dos, y una columna de lado en cada una
; ----------------------------------------------------------------------
salto_paso:
	ld a,(0cea6h)		;8d5e   ; solY
	ld c,002h		;8d61
	sub c			;8d63
	ld (0cea6h),a		;8d64   ; solY = solY - 2
	ld a,(0ced6h)		;8d67   ; salto
	ld e,a			;8d6a
	ld a,004h		;8d6b
	cp e			;8d6d
	jp c,salto_escalon		;8d6e   ; IF salto > 4 GOTO salto_escalon
	ld a,(0cea6h)		;8d71   ; solY
	ld c,004h		;8d74
	add a,c			;8d76
	ld (0cea6h),a		;8d77   ; solY = solY + 4
	ld a,(0ceb0h)		;8d7a   ; sala
	ld e,a			;8d7d
	ld a,007h		;8d7e
	cp e			;8d80
	jp c,salto_escalon		;8d81   ; IF sala > 7 GOTO salto_escalon
	call salto_cae		;8d84   ; GOSUB salto_cae
salto_escalon:
	ld a,(0ced6h)		;8d87   ; salto
	ld e,a			;8d8a
	ld a,008h		;8d8b
	cp e			;8d8d
	jp nz,salto_dibujo		;8d8e   ; IF salto <> 8 GOTO salto_dibujo
	ld a,(0ceech)		;8d91   ; mira_izq
	or a			;8d94
	jp nz,salto_dibujo		;8d95   ; IF mira_izq <> 0 GOTO salto_dibujo
	call choca_soldado		;8d98   ; GOSUB choca_soldado
	ld a,(0cef0h)		;8d9b   ; choque
	ld e,a			;8d9e
	ld a,006h		;8d9f
	cp e			;8da1
	jp nz,salto_dibujo		;8da2   ; IF choque <> 6 GOTO salto_dibujo
	ld a,(0cebeh)		;8da5   ; solX
	ld c,002h		;8da8
	sub c			;8daa
	ld (0cebeh),a		;8dab   ; solX = solX - 2
salto_dibujo:
	ld hl,0004eh		;8dae
	ld (0cec8h),hl		;8db1   ; dibujoSol = 78
	ld a,(0ceech)		;8db4   ; mira_izq
	or a			;8db7
	jp nz,salto_lado		;8db8   ; IF mira_izq <> 0 GOTO salto_lado
	ld hl,0004ch		;8dbb
	ld (0cec8h),hl		;8dbe   ; dibujoSol = 76
salto_lado:
	call anda		;8dc1   ; GOSUB anda
	ld a,(0ced6h)		;8dc4   ; salto
	ld c,001h		;8dc7
	sub c			;8dc9
	ld (0ced6h),a		;8dca   ; salto = salto - 1
	call pinta_soldado		;8dcd   ; GOSUB pinta_soldado
	ld a,(0ced6h)		;8dd0   ; salto
	or a			;8dd3
	jp nz,salto_fin		;8dd4   ; IF salto <> 0 GOTO salto_fin
	ld hl,00000h		;8dd7
	ld (0cf00h),hl		;8dda   ; pasoSol = 0
	ld a,001h		;8ddd
	ld (0cefah),a		;8ddf   ; aterriza = 1
	ld a,(0ceech)		;8de2   ; mira_izq
	or a			;8de5
	jp nz,salto_fin		;8de6   ; IF mira_izq <> 0 GOTO salto_fin
	ld a,(0cebeh)		;8de9   ; solX
	ld c,002h		;8dec
	add a,c			;8dee
	ld (0cebeh),a		;8def   ; solX = solX + 2
salto_fin:
	ret			;8df2   ; RETURN

; ----------------------------------------------------------------------
; En la selva el salto no acaba hasta que hay suelo debajo (bloque de clase 1) o se pasa de la linea 72
; ----------------------------------------------------------------------
salto_cae:
	ld a,(0ced6h)		;8df3   ; salto
	ld c,001h		;8df6
	add a,c			;8df8
	ld (0ced6h),a		;8df9   ; salto = salto + 1
	ld hl,00008h		;8dfc
	ld (0d0a2h),hl		;8dff   ; ancho = 8
	ld hl,0001ch		;8e02
	ld (0d0a0h),hl		;8e05   ; alto = 28
	call choca_soldado_caja		;8e08   ; GOSUB choca_soldado_caja
	ld a,(0cef0h)		;8e0b   ; choque
	ld e,a			;8e0e
	ld a,001h		;8e0f
	cp e			;8e11
	jp nz,salto_cae_2		;8e12   ; IF choque <> 1 GOTO salto_cae_2
	ld a,001h		;8e15
	ld (0ced6h),a		;8e17   ; salto = 1
	ld a,(0cf02h)		;8e1a   ; choqueY
	ld c,01ah		;8e1d
	sub c			;8e1f
	ld (0cea6h),a		;8e20   ; solY = choqueY - 26
salto_cae_2:
	ld hl,00048h		;8e23
	ex de,hl			;8e26
	ld a,(0cea6h)		;8e27   ; solY
	cp e			;8e2a
	jp c,salto_cae_fin		;8e2b   ; IF solY < 72 GOTO salto_cae_fin
	ld a,001h		;8e2e
	ld (0ced6h),a		;8e30   ; salto = 1
salto_cae_fin:
	ret			;8e33   ; RETURN
empieza_salto:
	ld a,(0ceb0h)		;8e34   ; sala
	ld e,a			;8e37
	ld a,013h		;8e38
	cp e			;8e3a
	jp nz,empieza_salto_ya		;8e3b   ; IF sala <> 19 GOTO empieza_salto_ya
	ld a,(0cebeh)		;8e3e   ; solX
	ld e,a			;8e41
	ld a,012h		;8e42
	cp e			;8e44
	jp nc,empieza_salto_ya		;8e45   ; IF solX <= 18 GOTO empieza_salto_ya
	ld a,000h		;8e48
	ld (0ced6h),a		;8e4a   ; salto = 0
	jp pinta_soldado		;8e4d   ; GOTO pinta_soldado
empieza_salto_ya:
	ld hl,00000h		;8e50
	ld (0ced4h),hl		;8e53   ; sonido = 0
	call suena		;8e56   ; GOSUB suena
	jp pinta_soldado		;8e59   ; GOTO pinta_soldado
lanza_paso:
	ld a,(0cef6h)		;8e5c   ; lanzando
	ld c,001h		;8e5f
	sub c			;8e61
	ld (0cef6h),a		;8e62   ; lanzando = lanzando - 1
	ld a,(0cef6h)		;8e65   ; lanzando
	ld e,a			;8e68
	ld a,001h		;8e69
	cp e			;8e6b
	jp c,lanza_suelta		;8e6c   ; IF lanzando > 1 GOTO lanza_suelta
	call lanza_suelta		;8e6f   ; GOSUB lanza_suelta
	ld hl,(0cec8h)		;8e72   ; dibujoSol
	ld bc,00002h		;8e75
	add hl,bc			;8e78
	ld (0cec8h),hl		;8e79   ; dibujoSol = dibujoSol + 2
	ret			;8e7c   ; RETURN
lanza_suelta:
	ld a,(0cef6h)		;8e7d   ; lanzando
	or a			;8e80
	jp nz,lanza_dibujo		;8e81   ; IF lanzando <> 0 GOTO lanza_dibujo
	call lanza_granada		;8e84   ; GOSUB lanza_granada
lanza_dibujo:
	ld hl,00050h		;8e87
	ld (0cec8h),hl		;8e8a   ; dibujoSol = 80
	ld a,(0ceech)		;8e8d   ; mira_izq
	or a			;8e90
	jp nz,lanza_dibujo_fin		;8e91   ; IF mira_izq <> 0 GOTO lanza_dibujo_fin
	ld hl,00056h		;8e94
	ld (0cec8h),hl		;8e97   ; dibujoSol = 86
lanza_dibujo_fin:
	ret			;8e9a   ; RETURN
muere_paso:
	ld a,(0cec8h)		;8e9b   ; dibujoSol
	ld (0cf04h),a		;8e9e   ; copiaDibujo = dibujoSol
	call pinta_soldado		;8ea1   ; GOSUB pinta_soldado
	ld hl,07e95h		;8ea4   ; animMuerte
	ld bc,(0cedeh)		;8ea7   ; muriendo
	add hl,bc			;8eab
	ld l,(hl)			;8eac
	ld h,000h		;8ead
	ld (0cec8h),hl		;8eaf   ; dibujoSol = PEEK(&animMuerte + muriendo)
	call pinta_soldado		;8eb2   ; GOSUB pinta_soldado
	ld a,(0cf04h)		;8eb5   ; copiaDibujo
	ld (0cec8h),a		;8eb8   ; dibujoSol = copiaDibujo
	ld a,(0cedeh)		;8ebb   ; muriendo
	ld c,001h		;8ebe
	add a,c			;8ec0
	ld (0cedeh),a		;8ec1   ; muriendo = muriendo + 1
	ld a,(0cedeh)		;8ec4   ; muriendo
	ld e,a			;8ec7
	ld a,002h		;8ec8
	cp e			;8eca
	jp nz,muere_paso_fin		;8ecb   ; IF muriendo <> 2 GOTO muere_paso_fin
	ld hl,00028h		;8ece
	ld (0ced4h),hl		;8ed1   ; sonido = 40
	call suena		;8ed4   ; GOSUB suena
muere_paso_fin:
	ret			;8ed7   ; RETURN

; ----------------------------------------------------------------------
; La granada: quince pasos, de la tabla 0x7E1F (dX, dY + 2). Rebota en los bloques de clase 6
; ----------------------------------------------------------------------
mueve_granada:
	ld hl,07e1fh		;8ed8   ; curvaGranada
	ld bc,(0cf08h)		;8edb   ; granadaPaso
	add hl,bc			;8edf
	ld a,(hl)			;8ee0
	ld (0cf06h),a		;8ee1   ; granadaDX = PEEK(&curvaGranada + granadaPaso)
	ld hl,07e1fh		;8ee4   ; curvaGranada
	ld bc,00001h		;8ee7
	add hl,bc			;8eea
	ld bc,(0cf08h)		;8eeb   ; granadaPaso
	add hl,bc			;8eef
	ld a,(hl)			;8ef0
	ld hl,0cf0ah		;8ef1   ; granadaY
	ld c,(hl)			;8ef4
	add a,c			;8ef5
	ld c,002h		;8ef6
	sub c			;8ef8
	ld (0cf0ah),a		;8ef9   ; granadaY = PEEK(0x7E20 + granadaPaso) + granadaY - 2
granada_avanza:
	ld a,(0cf0ch)		;8efc   ; granadaX
	ld hl,0cf06h		;8eff   ; granadaDX
	ld c,(hl)			;8f02
	sub c			;8f03
	ld (0cf0ch),a		;8f04   ; granadaX = granadaX - granadaDX
	ld a,(0cf0eh)		;8f07   ; granadaDir
	or a			;8f0a
	jp nz,granada_choca		;8f0b   ; IF granadaDir <> 0 GOTO granada_choca
	ld a,(0cf0ch)		;8f0e   ; granadaX
	ld hl,0cf06h		;8f11   ; granadaDX
	ld c,(hl)			;8f14
	add a,c			;8f15
	ld hl,0cf06h		;8f16   ; granadaDX
	ld c,(hl)			;8f19
	add a,c			;8f1a
	ld (0cf0ch),a		;8f1b   ; granadaX = granadaX + granadaDX + granadaDX
granada_choca:
	ld hl,00002h		;8f1e
	ld (0d0a2h),hl		;8f21   ; ancho = 2
	ld hl,00006h		;8f24
	ld (0d0a0h),hl		;8f27   ; alto = 6
	call choca_granada		;8f2a   ; GOSUB choca_granada
	ld a,(0cef0h)		;8f2d   ; choque
	ld e,a			;8f30
	ld a,006h		;8f31
	cp e			;8f33
	jp nz,granada_estalla		;8f34   ; IF choque <> 6 GOTO granada_estalla
	ld a,001h		;8f37
	ld hl,0cf0eh		;8f39   ; granadaDir
	ld c,(hl)			;8f3c
	sub c			;8f3d
	ld (0cf0eh),a		;8f3e   ; granadaDir = 1 - granadaDir
	jp granada_avanza		;8f41   ; GOTO granada_avanza
granada_estalla:
	ld hl,0000ch		;8f44
	ld (0cee0h),hl		;8f47   ; dibujo = 12
	ld a,(0cf08h)		;8f4a   ; granadaPaso
	ld e,a			;8f4d
	ld a,01ah		;8f4e
	cp e			;8f50
	jp nc,granada_cuenta		;8f51   ; IF granadaPaso <= 26 GOTO granada_cuenta
	ld hl,00016h		;8f54
	ld (0cee0h),hl		;8f57   ; dibujo = 22
	ld hl,00024h		;8f5a
	ld (0d0a2h),hl		;8f5d   ; ancho = 36
	ld hl,00006h		;8f60
	ld (0d0a0h),hl		;8f63   ; alto = 6
	call onda_granada		;8f66   ; GOSUB onda_granada
	ld hl,000a2h		;8f69
	ld (0ced4h),hl		;8f6c   ; sonido = 162
	call suena		;8f6f   ; GOSUB suena
granada_cuenta:
	ld a,(0cf08h)		;8f72   ; granadaPaso
	ld c,002h		;8f75
	add a,c			;8f77
	ld (0cf08h),a		;8f78   ; granadaPaso = granadaPaso + 2
	ld a,(0cf08h)		;8f7b   ; granadaPaso
	ld e,a			;8f7e
	ld a,01eh		;8f7f
	cp e			;8f81
	jp nc,granada_dibujo		;8f82   ; IF granadaPaso <= 30 GOTO granada_dibujo
	ld a,0ffh		;8f85
	ld (0cf08h),a		;8f87   ; granadaPaso = 255
granada_dibujo:
	ld hl,(0cee0h)		;8f8a   ; dibujo
	ex de,hl			;8f8d
	ld hl,00016h		;8f8e
	xor a			;8f91
	sbc hl,de		;8f92
	jp nz,granada_pinta		;8f94   ; IF dibujo <> 22 GOTO granada_pinta
	ld hl,0ab5ah		;8f97   ; op_guarda_color
	ex de,hl			;8f9a
	ld a,0fdh		;8f9b
	ld (de),a			;8f9d   ; POKE 0xAB5A (op_guarda_color), 253
	ld hl,0d1bch		;8f9e   ; color
	ex de,hl			;8fa1
	ld a,081h		;8fa2
	ld (de),a			;8fa4   ; POKE 0xD1BC (color), 129
granada_pinta:
	ld a,(0cf0ah)		;8fa5   ; granadaY
	ld (0cee4h),a		;8fa8   ; pintaY = granadaY
	ld a,(0cf0ch)		;8fab   ; granadaX
	ld (0cee8h),a		;8fae   ; pintaX = granadaX
	call pinta_dibujo		;8fb1   ; GOSUB pinta_dibujo
	ret			;8fb4   ; RETURN
lanza_granada:
	ld hl,07ebbh		;8fb5   ; granadas
	ld (0d0b2h),hl		;8fb8   ; i = &granadas
	ld hl,07ebbh		;8fbb   ; granadas
	ld bc,00008h		;8fbe
	add hl,bc			;8fc1
	inc hl			;8fc2
	ld (0d0e6h),hl		;8fc3   ; fin_i = 0x7EC4
lanza_granada_busca:
	ld hl,(0d0b2h)		;8fc6   ; i
	ld bc,00003h		;8fc9
	add hl,bc			;8fcc
	ld a,(hl)			;8fcd
	ld e,a			;8fce
	ld a,0ffh		;8fcf
	cp e			;8fd1
	jp nz,lanza_granada_siguiente		;8fd2   ; IF PEEK(i + 3) <> 255 GOTO lanza_granada_siguiente
	ld hl,(0d0b2h)		;8fd5   ; i
	ld (0d098h),hl		;8fd8   ; parY = i
	jp granada_nueva		;8fdb   ; GOTO granada_nueva
lanza_granada_siguiente:
	ld hl,(0d0b2h)		;8fde   ; i
	ld bc,00003h		;8fe1
	add hl,bc			;8fe4
	ld (0d0b2h),hl		;8fe5   ; i = i + 3
	ld hl,(0d0b2h)		;8fe8   ; i
	inc hl			;8feb
	ld (0d0b2h),hl		;8fec   ; i = i + 1
	ld de,(0d0e6h)		;8fef   ; fin_i
	xor a			;8ff3
	sbc hl,de		;8ff4
	jp c,lanza_granada_busca		;8ff6   ; IF i + 1 < fin_i GOTO lanza_granada_busca
	ret			;8ff9   ; RETURN
granada_nueva:
	ld hl,(0d098h)		;8ffa   ; parY
	ex de,hl			;8ffd
	ld a,(0cebeh)		;8ffe   ; solX
	ld (de),a			;9001   ; POKE parY, solX
	inc de			;9002
	ld a,(0cea6h)		;9003   ; solY
	ld (de),a			;9006   ; POKE parY + 1, solY
	inc de			;9007
	ld a,(0ceech)		;9008   ; mira_izq
	ld (de),a			;900b   ; POKE parY + 1 + 1, mira_izq
	inc de			;900c
	ld a,000h		;900d
	ld (de),a			;900f   ; POKE parY + 1 + 1 + 1, 0
	ld a,(0ceech)		;9010   ; mira_izq
	or a			;9013
	jp nz,granada_nueva_fin		;9014   ; IF mira_izq <> 0 GOTO granada_nueva_fin
	ld hl,(0d098h)		;9017   ; parY
	ex de,hl			;901a
	ld a,(0cebeh)		;901b   ; solX
	ld c,004h		;901e
	add a,c			;9020
	ld (de),a			;9021   ; POKE parY, solX + 4
granada_nueva_fin:
	ret			;9022   ; RETURN

; ----------------------------------------------------------------------
; La explosion mata a los soldados que pille desde 15 medios caracteres a la izquierda, en 36 de ancho, y borra sus balas
; ----------------------------------------------------------------------
onda_granada:
	ld a,(0cf0ch)		;9023   ; granadaX
	ld (0cf10h),a		;9026   ; centroX = granadaX
	ld a,(0cf0ah)		;9029   ; granadaY
	ld (0cf12h),a		;902c   ; areaY = granadaY
	ld a,(0cf10h)		;902f   ; centroX
	ld c,00fh		;9032
	sub c			;9034
	ld (0cf14h),a		;9035   ; areaX = centroX - 15
	call recorta_area		;9038   ; GOSUB recorta_area
onda_expansiva:
	ld hl,00000h		;903b
	ld (0d0a4h),hl		;903e   ; i_A4 = 0
	ld hl,00002h		;9041
	inc hl			;9044
	ld (0d0d8h),hl		;9045   ; fin_A4 = 3
onda_expansiva_uno:
	ld hl,0d098h		;9048   ; parY
	ex de,hl			;904b
	ld a,(0cf12h)		;904c   ; areaY
	ld (de),a			;904f   ; POKE 0xD098 (parY), areaY
	inc de			;9050
	ld a,(0cf14h)		;9051   ; areaX
	ld (de),a			;9054   ; POKE 0xD099 (parX), areaX
	ld hl,(0d0a4h)		;9055   ; i_A4
	ld bc,0000dh		;9058
	call 0d16ch		;905b
	ld bc,0cfd0h		;905e   ; soldados
	add hl,bc			;9061
	ld (0d09ah),hl		;9062   ; parPuntero = (i_A4) * 13 + &soldados
	call choca_con_soldados		;9065   ; GOSUB choca_con_soldados
	ld a,(0cef0h)		;9068   ; choque
	ld e,a			;906b
	ld a,001h		;906c
	cp e			;906e
	jp nz,onda_expansiva_siguiente		;906f   ; IF choque <> 1 GOTO onda_expansiva_siguiente
	ld hl,(0d09eh)		;9072   ; halladoFicha
	ex de,hl			;9075
	ld a,002h		;9076
	ld (de),a			;9078   ; POKE halladoFicha, 2
	ld hl,(0d09eh)		;9079   ; halladoFicha
	ld bc,00006h		;907c
	add hl,bc			;907f
	ex de,hl			;9080
	ld a,001h		;9081
	ld (de),a			;9083   ; POKE halladoFicha + 6, 1
	ld hl,(0d09eh)		;9084   ; halladoFicha
	ld bc,00008h		;9087
	add hl,bc			;908a
	ex de,hl			;908b
	ld a,0fah		;908c
	ld (de),a			;908e   ; POKE halladoFicha + 8, 250
	ld hl,(0d09eh)		;908f   ; halladoFicha
	ld bc,0000bh		;9092
	add hl,bc			;9095
	ex de,hl			;9096
	ld a,0fah		;9097
	ld (de),a			;9099   ; POKE halladoFicha + 11, 250
	ld hl,(0ced8h)		;909a   ; puntos
	ld bc,00019h		;909d
	add hl,bc			;90a0
	ld (0ced8h),hl		;90a1   ; puntos = puntos + 25
onda_expansiva_siguiente:
	ld hl,(0d0a4h)		;90a4   ; i_A4
	inc hl			;90a7
	ld (0d0a4h),hl		;90a8   ; i_A4 = i_A4 + 1
	ld de,(0d0d8h)		;90ab   ; fin_A4
	xor a			;90af
	sbc hl,de		;90b0
	jp c,onda_expansiva_uno		;90b2   ; IF i_A4 + 1 < fin_A4 GOTO onda_expansiva_uno
	ret			;90b5   ; RETURN
recorta_area:
	ld a,(0cf14h)		;90b6   ; areaX
	ld e,a			;90b9
	ld a,0ffh		;90ba
	cp e			;90bc
	jp c,recorta_area_fin		;90bd   ; IF areaX > 255 GOTO recorta_area_fin
	ld a,(0cf14h)		;90c0   ; areaX
	ld e,a			;90c3
	ld a,080h		;90c4
	cp e			;90c6
	jp nc,recorta_area_fin		;90c7   ; IF areaX <= 128 GOTO recorta_area_fin
	ld a,000h		;90ca
	ld (0cf14h),a		;90cc   ; areaX = 0
	ld hl,00015h		;90cf
	ld (0d0a2h),hl		;90d2   ; ancho = 21
recorta_area_fin:
	ret			;90d5   ; RETURN
granadas_todas:
	ld a,000h		;90d6
	ld (0d0c4h),a		;90d8   ; i_C4 = 0
	ld a,002h		;90db
	ld (0d0f8h),a		;90dd   ; fin_C4 = 2
granadas_una:
	ld hl,(0d0c4h)		;90e0   ; i_C4
	ld bc,00004h		;90e3
	call 0d16ch		;90e6
	ld bc,07ebbh		;90e9   ; granadas
	add hl,bc			;90ec
	ld (0cf16h),hl		;90ed   ; pGranada = (i_C4) * 4 + &granadas
	ld hl,00000h		;90f0
	ld (0cf08h),hl		;90f3   ; granadaPaso = 0
	ld hl,(0cf16h)		;90f6   ; pGranada
	ld a,(hl)			;90f9
	ld (0cf0ch),a		;90fa   ; granadaX = PEEK(pGranada)
	ld hl,(0cf16h)		;90fd   ; pGranada
	ld bc,00001h		;9100
	add hl,bc			;9103
	ld a,(hl)			;9104
	ld (0cf0ah),a		;9105   ; granadaY = PEEK(pGranada + 1)
	ld hl,(0cf16h)		;9108   ; pGranada
	ld bc,00002h		;910b
	add hl,bc			;910e
	ld a,(hl)			;910f
	ld (0cf0eh),a		;9110   ; granadaDir = PEEK(pGranada + 2)
	ld hl,(0cf16h)		;9113   ; pGranada
	ld bc,00003h		;9116
	add hl,bc			;9119
	ld a,(hl)			;911a
	ld (0cf08h),a		;911b   ; granadaPaso = PEEK(pGranada + 3)
	ld a,(0cf08h)		;911e   ; granadaPaso
	ld e,a			;9121
	ld a,0ffh		;9122
	cp e			;9124
	jp nz,granadas_mueve		;9125   ; IF granadaPaso <> 255 GOTO granadas_mueve
	jp granadas_siguiente		;9128   ; GOTO granadas_siguiente
granadas_mueve:
	call mueve_granada		;912b   ; GOSUB mueve_granada
	ld hl,(0cf16h)		;912e   ; pGranada
	ex de,hl			;9131
	ld a,(0cf0ch)		;9132   ; granadaX
	ld (de),a			;9135   ; POKE pGranada, granadaX
	inc de			;9136
	ld a,(0cf0ah)		;9137   ; granadaY
	ld (de),a			;913a   ; POKE pGranada + 1, granadaY
	inc de			;913b
	ld a,(0cf0eh)		;913c   ; granadaDir
	ld (de),a			;913f   ; POKE pGranada + 1 + 1, granadaDir
	inc de			;9140
	ld a,(0cf08h)		;9141   ; granadaPaso
	ld (de),a			;9144   ; POKE pGranada + 1 + 1 + 1, granadaPaso
granadas_siguiente:
	ld hl,0d0c4h		;9145   ; i_C4
	inc (hl)			;9148   ; i_C4 = i_C4 + 1
	ld a,(0d0f8h)		;9149   ; fin_C4
	cp (hl)			;914c
	jp nc,granadas_una		;914d   ; IF fin_C4 >= i_C4 GOTO granadas_una
	ret			;9150   ; RETURN
lee_direccion:
	ld a,005h		;9151
	ld (0cf18h),a		;9153   ; finTeclas = 5
lee_direccion_n:
	ld a,000h		;9156
	ld (0cef8h),a		;9158   ; direccion = 0
	ld hl,00000h		;915b
	ld (0d0b2h),hl		;915e   ; i = 0
	ld a,001h		;9161
	ld (0d0b2h),a		;9163   ; i = 1
	ld a,(0cf18h)		;9166   ; finTeclas
	ld (0d0e6h),a		;9169   ; fin_i = finTeclas
lee_direccion_una:
	ld hl,0de12h		;916c   ; teclas
	ld bc,(0d0b2h)		;916f   ; i
	add hl,bc			;9173
	ld a,(hl)			;9174
	ld (0d098h),a		;9175   ; parY = PEEK(&teclas + i)
	ld a,(0d098h)		;9178   ; parY
	call 0d17bh		;917b
	or a			;917e
	jp nz,lee_direccion_siguiente		;917f   ; IF INKEY(parY) <> 0 GOTO lee_direccion_siguiente
	ld a,(0d0b2h)		;9182   ; i
	ld (0cef8h),a		;9185   ; direccion = i
lee_direccion_siguiente:
	ld hl,0d0b2h		;9188   ; i
	inc (hl)			;918b   ; i = i + 1
	ld a,(0d0e6h)		;918c   ; fin_i
	cp (hl)			;918f
	jp nc,lee_direccion_una		;9190   ; IF fin_i >= i GOTO lee_direccion_una
	ret			;9193   ; RETURN
lee_disparo:
	ld a,(0cef4h)		;9194   ; en_escala
	ld hl,0ceaah		;9197   ; cayendo
	ld c,(hl)			;919a
	or c			;919b
	ld hl,0cedeh		;919c   ; muriendo
	ld c,(hl)			;919f
	or c			;91a0
	or a			;91a1
	jp z,lee_disparo_tecla		;91a2   ; IF ((en_escala OR cayendo) OR muriendo) = 0 GOTO lee_disparo_tecla
	ret			;91a5   ; RETURN
lee_disparo_tecla:
	call lee_fuego2		;91a6   ; GOSUB lee_fuego2
	ld a,(0d098h)		;91a9   ; parY
	or a			;91ac
	jp nz,lee_disparo_suelta		;91ad   ; IF parY <> 0 GOTO lee_disparo_suelta
	ld a,(0cf1ah)		;91b0   ; fuego2_antes
	or a			;91b3
	jp nz,lee_disparo_suelta		;91b4   ; IF fuego2_antes <> 0 GOTO lee_disparo_suelta
	ld a,000h		;91b7
	ld (0cf1ch),a		;91b9   ; sin_leer = 0
	ld hl,00022h		;91bc
	ld (0ced4h),hl		;91bf   ; sonido = 34
	call suena		;91c2   ; GOSUB suena
	call dispara		;91c5   ; GOSUB dispara
lee_disparo_suelta:
	ld a,000h		;91c8
	ld (0cf1ah),a		;91ca   ; fuego2_antes = 0
	call lee_fuego2		;91cd   ; GOSUB lee_fuego2
	ld a,(0d098h)		;91d0   ; parY
	or a			;91d3
	jp nz,lee_disparo_fin		;91d4   ; IF parY <> 0 GOTO lee_disparo_fin
	ld a,001h		;91d7
	ld (0cf1ah),a		;91d9   ; fuego2_antes = 1
lee_disparo_fin:
	ret			;91dc   ; RETURN
elige_dibujo:
	ld hl,07eb3h		;91dd   ; andar
	ld (0cf1eh),hl		;91e0   ; pAndar = &andar
	call paso_soldado		;91e3   ; GOSUB paso_soldado
	ld a,(0ceech)		;91e6   ; mira_izq
	or a			;91e9
	jp nz,elige_dibujo_fin		;91ea   ; IF mira_izq <> 0 GOTO elige_dibujo_fin
	ld a,(0cec8h)		;91ed   ; dibujoSol
	ld c,006h		;91f0
	add a,c			;91f2
	ld (0cec8h),a		;91f3   ; dibujoSol = dibujoSol + 6
elige_dibujo_fin:
	ret			;91f6   ; RETURN
paso_soldado:
	ld hl,(0cf1eh)		;91f7   ; pAndar
	ld bc,(0cf00h)		;91fa   ; pasoSol
	add hl,bc			;91fe
	ld l,(hl)			;91ff
	ld h,000h		;9200
	ld (0cec8h),hl		;9202   ; dibujoSol = PEEK(pAndar + pasoSol)
	ld a,(0cf00h)		;9205   ; pasoSol
	ld e,a			;9208
	ld a,002h		;9209
	cp e			;920b
	jp nc,paso_soldado_fin		;920c   ; IF pasoSol <= 2 GOTO paso_soldado_fin
	ld a,000h		;920f
	ld (0cf00h),a		;9211   ; pasoSol = 0
	jp paso_soldado		;9214   ; GOTO paso_soldado
paso_soldado_fin:
	ret			;9217   ; RETURN
paso_enemigo:
	ld hl,(0cf1eh)		;9218   ; pAndar
	ld bc,(0cf20h)		;921b   ; pasoEne
	add hl,bc			;921f
	ld l,(hl)			;9220
	ld h,000h		;9221
	ld (0cee0h),hl		;9223   ; dibujo = PEEK(pAndar + pasoEne)
	ld a,(0cf20h)		;9226   ; pasoEne
	ld e,a			;9229
	ld a,002h		;922a
	cp e			;922c
	jp nc,paso_enemigo_fin		;922d   ; IF pasoEne <= 2 GOTO paso_enemigo_fin
	ld a,000h		;9230
	ld (0cf20h),a		;9232   ; pasoEne = 0
	jp paso_enemigo		;9235   ; GOTO paso_enemigo
paso_enemigo_fin:
	ret			;9238   ; RETURN

; ----------------------------------------------------------------------
; ===== LOS CHOQUES =====
; La lista 0x7EDE la llena el dibujo de la sala: clase, Y, X, alto y ancho de cada bloque. Clases: 1 suelo, 2 y 3 cajas, 4 la caja fuerte,
; 5 escala, 6 pared
; ----------------------------------------------------------------------
choca_soldado:
	ld hl,00006h		;9239
	ld (0d0a2h),hl		;923c   ; ancho = 6
	ld hl,00020h		;923f
	ld (0d0a0h),hl		;9242   ; alto = 32
	ld a,(0ced6h)		;9245   ; salto
	or a			;9248
	jp z,choca_soldado_caja		;9249   ; IF salto = 0 GOTO choca_soldado_caja
	ld hl,00008h		;924c
	ld (0d0a2h),hl		;924f   ; ancho = 8
	ld hl,00018h		;9252
	ld (0d0a0h),hl		;9255   ; alto = 24
choca_soldado_caja:
	call recorta_x		;9258   ; GOSUB recorta_x
	ld hl,0d098h		;925b   ; parY
	ex de,hl			;925e
	ld a,(0cea6h)		;925f   ; solY
	ld (de),a			;9262   ; POKE 0xD098 (parY), solY
	inc de			;9263
	ld a,(0cea8h)		;9264   ; solXvista
	ld (de),a			;9267   ; POKE 0xD099 (parX), solXvista
choca_sala:
	ld hl,07edeh		;9268   ; choques
	ld (0d09ah),hl		;926b   ; parPuntero = &choques
	ld hl,0ae56h		;926e   ; paso_fichas
	ex de,hl			;9271
	ld a,005h		;9272
	ld (de),a			;9274   ; POKE 0xAE56 (paso_fichas), 5
choca:
	call 0ae38h		;9275   ; GOSUB busca_choque
	ld a,000h		;9278
	ld (0cef0h),a		;927a   ; choque = 0
	ld hl,(0d09ch)		;927d   ; halladoN
	ex de,hl			;9280
	ld hl,0ffffh		;9281
	xor a			;9284
	sbc hl,de		;9285
	jp nz,choca_ficha		;9287   ; IF halladoN <> 0xFFFF GOTO choca_ficha
	ret			;928a   ; RETURN
choca_ficha:
	ld hl,(0d09eh)		;928b   ; halladoFicha
	ld a,(hl)			;928e
	ld (0cef0h),a		;928f   ; choque = PEEK(halladoFicha)
	ld hl,(0d09eh)		;9292   ; halladoFicha
	ld bc,00001h		;9295
	add hl,bc			;9298
	ld a,(hl)			;9299
	ld (0cf02h),a		;929a   ; choqueY = PEEK(halladoFicha + 1)
	ld hl,(0d09eh)		;929d   ; halladoFicha
	ld bc,00002h		;92a0
	add hl,bc			;92a3
	ld a,(hl)			;92a4
	ld (0cf22h),a		;92a5   ; choqueX = PEEK(halladoFicha + 2)
	ld hl,(0d09eh)		;92a8   ; halladoFicha
	ld bc,00003h		;92ab
	add hl,bc			;92ae
	ld a,(hl)			;92af
	ld (0cf24h),a		;92b0   ; choqueAlto = PEEK(halladoFicha + 3)
	ld hl,(0d09eh)		;92b3   ; halladoFicha
	ld bc,00004h		;92b6
	add hl,bc			;92b9
	ld a,(hl)			;92ba
	ld (0cf26h),a		;92bb   ; choqueAncho = PEEK(halladoFicha + 4)
	ret			;92be   ; RETURN
choca_granada:
	ld hl,0d098h		;92bf   ; parY
	ex de,hl			;92c2
	ld a,(0cf0ah)		;92c3   ; granadaY
	ld (de),a			;92c6   ; POKE 0xD098 (parY), granadaY
	inc de			;92c7
	ld a,(0cf0ch)		;92c8   ; granadaX
	ld (de),a			;92cb   ; POKE 0xD099 (parX), granadaX
	jp choca_sala		;92cc   ; GOTO choca_sala
choca_bala_sala:
	call caja_de_bala		;92cf   ; GOSUB caja_de_bala
	jp choca_sala		;92d2   ; GOTO choca_sala
choca_tiro_ene:
	ld hl,0d098h		;92d5   ; parY
	ex de,hl			;92d8
	ld a,(0cf28h)		;92d9   ; tiroEneY
	ld (de),a			;92dc   ; POKE 0xD098 (parY), tiroEneY
	inc de			;92dd
	ld a,(0cf2ah)		;92de   ; tiroEneX
	ld (de),a			;92e1   ; POKE 0xD099 (parX), tiroEneX
	jp choca_sala		;92e2   ; GOTO choca_sala

; ----------------------------------------------------------------------
; DATOS resto_92e5: Un RETURN suelto
;   0x92e5..0x92e6  (1 bytes)
DATA_resto_92e5:
	defb 0c9h	; 92e5

; ======================================================================
; CODIGO 0x92e6..0x9342  (92 bytes)
; ======================================================================


recorta_x:
	ld a,(0cebeh)		;92e6   ; solX
	ld (0cea8h),a		;92e9   ; solXvista = solX
	ld a,(0cebeh)		;92ec   ; solX
	ld e,a			;92ef
	ld a,0ffh		;92f0
	cp e			;92f2
	jp c,recorta_x_fin		;92f3   ; IF solX > 255 GOTO recorta_x_fin
	ld a,(0cebeh)		;92f6   ; solX
	ld e,a			;92f9
	ld a,080h		;92fa
	cp e			;92fc
	jp nc,recorta_x_fin		;92fd   ; IF solX <= 128 GOTO recorta_x_fin
	ld a,000h		;9300
	ld (0cea8h),a		;9302   ; solXvista = 0
recorta_x_fin:
	ret			;9305   ; RETURN
mide_soldado:
	ld hl,(0cec8h)		;9306   ; dibujoSol
	ld bc,06d14h		;9309   ; dibujos
	add hl,bc			;930c
	ld a,(hl)			;930d
	inc hl			;930e
	ld h,(hl)			;930f
	ld l,a			;9310
	ld bc,04da4h		;9311   ; baseDibujos
	add hl,bc			;9314
	ld (0d09ah),hl		;9315   ; parPuntero = DEEK(dibujoSol + &dibujos) + &baseDibujos
	ld hl,(0d09ah)		;9318   ; parPuntero
	ld a,(hl)			;931b
	ld (0d0a0h),a		;931c   ; alto = PEEK(parPuntero)
	ld hl,(0d09ah)		;931f   ; parPuntero
	ld bc,00001h		;9322
	add hl,bc			;9325
	ld a,(hl)			;9326
	ld (0d0a2h),a		;9327   ; ancho = PEEK(parPuntero + 1)
	ld a,(0cea8h)		;932a   ; solXvista
	ld e,a			;932d
	ld a,(0cebeh)		;932e   ; solX
	cp e			;9331
	jp z,mide_soldado_fin		;9332   ; IF solX = solXvista GOTO mide_soldado_fin
	ld a,(0cebeh)		;9335   ; solX
	ld c,006h		;9338
	add a,c			;933a
	ld c,0ffh		;933b
	sub c			;933d
	ld (0d0a2h),a		;933e   ; ancho = solX + 6 - 255
mide_soldado_fin:
	ret			;9341   ; RETURN

; ----------------------------------------------------------------------
; DATOS resto_9342: Un RETURN suelto
;   0x9342..0x9343  (1 bytes)
DATA_resto_9342:
	defb 0c9h	; 9342

; ======================================================================
; CODIGO 0x9343..0x9427  (228 bytes)
; ======================================================================


pinta_soldado:
	ld hl,0d098h		;9343   ; parY
	ex de,hl			;9346
	ld a,(0cea6h)		;9347   ; solY
	ld (de),a			;934a   ; POKE 0xD098 (parY), solY
	inc de			;934b
	ld a,(0cebeh)		;934c   ; solX
	ld (de),a			;934f   ; POKE 0xD099 (parX), solX
	ld hl,(0cec8h)		;9350   ; dibujoSol
	ld bc,06d14h		;9353   ; dibujos
	add hl,bc			;9356
	ld a,(hl)			;9357
	inc hl			;9358
	ld h,(hl)			;9359
	ld l,a			;935a
	ld bc,04da4h		;935b   ; baseDibujos
	add hl,bc			;935e
	ld (0d09ah),hl		;935f   ; parPuntero = DEEK(dibujoSol + &dibujos) + &baseDibujos
	ld hl,(0d09ah)		;9362   ; parPuntero
	ld a,(hl)			;9365
	ld hl,0cea6h		;9366   ; solY
	ld c,(hl)			;9369
	add a,c			;936a
	ld e,a			;936b
	ld a,068h		;936c
	cp e			;936e
	jp c,pinta_soldado_ya		;936f   ; IF PEEK(parPuntero) + solY > 104 GOTO pinta_soldado_ya
	ld hl,00000h		;9372
	ex de,hl			;9375
	ld a,(0cea6h)		;9376   ; solY
	cp e			;9379
	jp c,pinta_soldado_ya		;937a   ; IF solY < 0 GOTO pinta_soldado_ya
	ld hl,0ab5ah		;937d   ; op_guarda_color
	ex de,hl			;9380
	ld a,0fdh		;9381
	ld (de),a			;9383   ; POKE 0xAB5A (op_guarda_color), 253
	ld hl,0d1bch		;9384   ; color
	ex de,hl			;9387
	ld a,070h		;9388
	ld (de),a			;938a   ; POKE 0xD1BC (color), 112
	ld hl,(0ceb0h)		;938b   ; sala
	ex de,hl			;938e
	ld hl,00007h		;938f
	xor a			;9392
	sbc hl,de		;9393
	jp nc,pinta_soldado_ya		;9395   ; IF sala <= 7 GOTO pinta_soldado_ya
	ld hl,0d1bch		;9398   ; color
	ex de,hl			;939b
	ld a,0e1h		;939c
	ld (de),a			;939e   ; POKE 0xD1BC (color), 225
pinta_soldado_ya:
	call 0a988h		;939f   ; GOSUB v_pinta_dibujo
	ld hl,0ab5ah		;93a2   ; op_guarda_color
	ex de,hl			;93a5
	ld a,0c9h		;93a6
	ld (de),a			;93a8   ; POKE 0xAB5A (op_guarda_color), 201
	ld a,(0ceb0h)		;93a9   ; sala
	ld e,a			;93ac
	ld a,013h		;93ad
	cp e			;93af
	jp nz,pinta_soldado_fin		;93b0   ; IF sala <> 19 GOTO pinta_soldado_fin
	call tapa_entrada		;93b3   ; GOSUB tapa_entrada
pinta_soldado_fin:
	ret			;93b6   ; RETURN
anda:
	ld a,(0cebeh)		;93b7   ; solX
	ld c,001h		;93ba
	sub c			;93bc
	ld (0cebeh),a		;93bd   ; solX = solX - 1
	ld a,(0ceech)		;93c0   ; mira_izq
	or a			;93c3
	jp nz,anda_choca		;93c4   ; IF mira_izq <> 0 GOTO anda_choca
	ld a,(0cebeh)		;93c7   ; solX
	ld c,002h		;93ca
	add a,c			;93cc
	ld (0cebeh),a		;93cd   ; solX = solX + 2
anda_choca:
	call choca_soldado		;93d0   ; GOSUB choca_soldado
	ld a,(0cef0h)		;93d3   ; choque
	ld e,a			;93d6
	ld a,006h		;93d7
	cp e			;93d9
	jp nz,anda_caja_fuerte		;93da   ; IF choque <> 6 GOTO anda_caja_fuerte
	jp anda_atras		;93dd   ; GOTO anda_atras
anda_caja_fuerte:
	ld a,(0cef0h)		;93e0   ; choque
	ld e,a			;93e3
	ld a,004h		;93e4
	cp e			;93e6
	jp nz,anda_fin		;93e7   ; IF choque <> 4 GOTO anda_fin
	ld a,001h		;93ea
	ld (0ceb8h),a		;93ec   ; mision_cumplida = 1
anda_fin:
	ret			;93ef   ; RETURN
anda_atras:
	ld a,(0cebeh)		;93f0   ; solX
	ld c,001h		;93f3
	add a,c			;93f5
	ld (0cebeh),a		;93f6   ; solX = solX + 1
	ld a,(0ceech)		;93f9   ; mira_izq
	or a			;93fc
	jp nz,anda_atras_fin		;93fd   ; IF mira_izq <> 0 GOTO anda_atras_fin
	ld a,(0cebeh)		;9400   ; solX
	ld c,002h		;9403
	sub c			;9405
	ld (0cebeh),a		;9406   ; solX = solX - 2
anda_atras_fin:
	ret			;9409   ; RETURN

; ----------------------------------------------------------------------
; ===== LAS EMBOSCADAS Y LOS PUESTOS =====
; En la selva se abren unos ojos en uno de los tres escondites de la sala (0x7E41), al azar, y tiran una granada. En el cuartel
; cada sala tiene como mucho un puesto (0x7EF2: X, Y, clase): una ventana desde la que tiran, un vigia, la bandera, un telefono o una puerta
; ----------------------------------------------------------------------
puestos_todos:
	ld hl,(0ceb0h)		;940a   ; sala
	ex de,hl			;940d
	ld hl,00007h		;940e
	xor a			;9411
	sbc hl,de		;9412
	jp nc,emboscada_sigue		;9414   ; IF sala <= 7 GOTO emboscada_sigue
	jp puesto_de_sala		;9417   ; GOTO puesto_de_sala
emboscada_sigue:
	ld a,(0cf2ch)		;941a   ; emboscada
	or a			;941d
	jp z,emboscada_empieza		;941e   ; IF emboscada = 0 GOTO emboscada_empieza
	jp emboscada_paso		;9421   ; GOTO emboscada_paso
emboscada_empieza:
	jp emboscada_sortea		;9424   ; GOTO emboscada_sortea

; ----------------------------------------------------------------------
; DATOS resto_9427: Un RETURN suelto
;   0x9427..0x9428  (1 bytes)
DATA_resto_9427:
	defb 0c9h	; 9427

; ======================================================================
; CODIGO 0x9428..0x9a75  (1613 bytes)
; ======================================================================


emboscada_paso:
	ld a,(0cf2ch)		;9428   ; emboscada
	ld c,001h		;942b
	sub c			;942d
	ld (0cf2ch),a		;942e   ; emboscada = emboscada - 1
	ld hl,07e71h		;9431   ; animEmboscada
	ld bc,(0cf2ch)		;9434   ; emboscada
	add hl,bc			;9438
	ld l,(hl)			;9439
	ld h,000h		;943a
	ld (0cee0h),hl		;943c   ; dibujo = PEEK(&animEmboscada + emboscada)
	call emboscada_sitio		;943f   ; GOSUB emboscada_sitio
	jp pinta_dibujo		;9442   ; GOTO pinta_dibujo
emboscada_sitio:
	ld a,(0cf2eh)		;9445   ; embX
	ld (0cee8h),a		;9448   ; pintaX = embX
	ld a,(0cf30h)		;944b   ; embY
	ld (0cee4h),a		;944e   ; pintaY = embY
	ret			;9451   ; RETURN
emboscada_sortea:
	call 0d17eh		;9452
	ld bc,02aaah		;9455
	call 0d172h		;9458
	ld (0d098h),hl		;945b   ; parY = (RND) / 10922
	ld hl,(0d098h)		;945e   ; parY
	ld bc,00002h		;9461
	call 0d16ch		;9464
	ld (0d098h),hl		;9467   ; parY = (parY) * 2
	ld hl,(0ceb0h)		;946a   ; sala
	ld bc,00006h		;946d
	call 0d16ch		;9470
	ld bc,07e41h		;9473   ; puestosSelva
	add hl,bc			;9476
	ld bc,(0d098h)		;9477   ; parY
	add hl,bc			;947b
	ld (0d098h),hl		;947c   ; parY = (sala) * 6 + &puestosSelva + parY
	ld hl,(0d098h)		;947f   ; parY
	ld a,(hl)			;9482
	ld (0cf2eh),a		;9483   ; embX = PEEK(parY)
	ld hl,(0d098h)		;9486   ; parY
	ld bc,00001h		;9489
	add hl,bc			;948c
	ld a,(hl)			;948d
	ld (0cf30h),a		;948e   ; embY = PEEK(parY + 1)
	ld a,007h		;9491
	ld (0cf2ch),a		;9493   ; emboscada = 7
	call emboscada_sitio		;9496   ; GOSUB emboscada_sitio
	jp tira_granada_ene		;9499   ; GOTO tira_granada_ene
puesto_de_sala:
	ld hl,(0ceb0h)		;949c   ; sala
	ld bc,00003h		;949f
	call 0d16ch		;94a2
	ld bc,07ef2h		;94a5   ; puestos
	add hl,bc			;94a8
	ld (0d098h),hl		;94a9   ; parY = (sala) * 3 + &puestos
	ld hl,(0d098h)		;94ac   ; parY
	ld a,(hl)			;94af
	ld (0cee8h),a		;94b0   ; pintaX = PEEK(parY)
	ld hl,(0d098h)		;94b3   ; parY
	ld bc,00001h		;94b6
	add hl,bc			;94b9
	ld a,(hl)			;94ba
	ld (0cee4h),a		;94bb   ; pintaY = PEEK(parY + 1)
	ld hl,(0d098h)		;94be   ; parY
	ld bc,00002h		;94c1
	add hl,bc			;94c4
	ld (0cf32h),hl		;94c5   ; pPuesto = parY + 2
	ld hl,00000h		;94c8
	ld (0cf34h),hl		;94cb   ; puesto = 0
	ld hl,(0cf32h)		;94ce   ; pPuesto
	ld a,(hl)			;94d1
	ld (0cf34h),a		;94d2   ; puesto = PEEK(pPuesto)
	ld a,(0cf34h)		;94d5   ; puesto
	or a			;94d8
	jp nz,puesto_fijo		;94d9   ; IF puesto <> 0 GOTO puesto_fijo
	ret			;94dc   ; RETURN
puesto_fijo:
	ld a,(0cf34h)		;94dd   ; puesto
	ld e,a			;94e0
	ld a,001h		;94e1
	cp e			;94e3
	jp nz,puesto_ventana		;94e4   ; IF puesto <> 1 GOTO puesto_ventana
	jp tira_a_veces		;94e7   ; GOTO tira_a_veces
puesto_ventana:
	ld a,(0cf34h)		;94ea   ; puesto
	ld e,a			;94ed
	ld a,006h		;94ee
	cp e			;94f0
	jp c,puesto_animado		;94f1   ; IF puesto > 6 GOTO puesto_animado
	call tira_a_veces		;94f4   ; GOSUB tira_a_veces
puesto_animado:
	ld hl,07e76h		;94f7   ; animPuesto
	ld bc,(0cf34h)		;94fa   ; puesto
	add hl,bc			;94fe
	ld (0d098h),hl		;94ff   ; parY = &animPuesto + puesto
	ld hl,(0d098h)		;9502   ; parY
	ld l,(hl)			;9505
	ld h,000h		;9506
	ld (0cee0h),hl		;9508   ; dibujo = PEEK(parY)
	ld a,(0cee0h)		;950b   ; dibujo
	ld e,a			;950e
	ld a,004h		;950f
	cp e			;9511
	jp c,puesto_paso		;9512   ; IF dibujo > 4 GOTO puesto_paso
	ld a,(0cea4h)		;9515   ; saliendo
	or a			;9518
	jp nz,puesto_paso		;9519   ; IF saliendo <> 0 GOTO puesto_paso
	jp puerta		;951c   ; GOTO puerta
puesto_paso:
	call puesto_ritmo		;951f   ; GOSUB puesto_ritmo
	ld a,(0cee0h)		;9522   ; dibujo
	ld e,a			;9525
	ld a,0ffh		;9526
	cp e			;9528
	jp nz,puesto_pinta		;9529   ; IF dibujo <> 255 GOTO puesto_pinta
	ld hl,(0d098h)		;952c   ; parY
	ld bc,00001h		;952f
	add hl,bc			;9532
	ld a,(hl)			;9533
	ld (0cf34h),a		;9534   ; puesto = PEEK(parY + 1)
	jp puesto_animado		;9537   ; GOTO puesto_animado
puesto_pinta:
	ld hl,(0cf32h)		;953a   ; pPuesto
	ex de,hl			;953d
	ld a,(0cf34h)		;953e   ; puesto
	ld (de),a			;9541   ; POKE pPuesto, puesto
	ld hl,0d1bch		;9542   ; color
	ex de,hl			;9545
	ld a,081h		;9546
	ld (de),a			;9548   ; POKE 0xD1BC (color), 129
	ld hl,0ab5ah		;9549   ; op_guarda_color
	ex de,hl			;954c
	ld a,0fdh		;954d
	ld (de),a			;954f   ; POKE 0xAB5A (op_guarda_color), 253
	call pinta_dibujo		;9550   ; GOSUB pinta_dibujo
	ld hl,0ab5ah		;9553   ; op_guarda_color
	ex de,hl			;9556
	ld a,0c9h		;9557
	ld (de),a			;9559   ; POKE 0xAB5A (op_guarda_color), 201
	ret			;955a   ; RETURN
puesto_ritmo:
	ld a,(0cf36h)		;955b   ; ritmoPuesto
	ld c,001h		;955e
	sub c			;9560
	ld (0cf36h),a		;9561   ; ritmoPuesto = ritmoPuesto - 1
	ld a,(0cf36h)		;9564   ; ritmoPuesto
	or a			;9567
	jp nz,puesto_ritmo_fin		;9568   ; IF ritmoPuesto <> 0 GOTO puesto_ritmo_fin
	ld a,(0cf34h)		;956b   ; puesto
	ld c,001h		;956e
	add a,c			;9570
	ld (0cf34h),a		;9571   ; puesto = puesto + 1
	ld a,003h		;9574
	ld (0cf36h),a		;9576   ; ritmoPuesto = 3
puesto_ritmo_fin:
	ret			;9579   ; RETURN

; ----------------------------------------------------------------------
; ===== LOS SOLDADOS ENEMIGOS ===== Tres por sala (0xCFD0, trece bytes: vivo, Y, X, alto, ancho, sentido, muerte y dos balas de tres)
; ----------------------------------------------------------------------
soldados_todos:
	ld hl,00000h		;957a
	ld (0d0c4h),hl		;957d   ; i_C4 = 0
	ld a,000h		;9580
	ld (0d0c4h),a		;9582   ; i_C4 = 0
	ld a,002h		;9585
	ld (0d0f8h),a		;9587   ; fin_C4 = 2
soldados_uno:
	ld hl,(0d0c4h)		;958a   ; i_C4
	ld bc,0000dh		;958d
	call 0d16ch		;9590
	ld bc,0cfd0h		;9593   ; soldados
	add hl,bc			;9596
	ld (0cf38h),hl		;9597   ; pSoldado = (i_C4) * 13 + &soldados
	ld hl,(0cf38h)		;959a   ; pSoldado
	ld a,(hl)			;959d
	ld (0cf3ah),a		;959e   ; eneVivo = PEEK(pSoldado)
	ld hl,(0cf38h)		;95a1   ; pSoldado
	ld bc,00001h		;95a4
	add hl,bc			;95a7
	ld a,(hl)			;95a8
	ld (0cf3ch),a		;95a9   ; eneY = PEEK(pSoldado + 1)
	ld hl,(0cf38h)		;95ac   ; pSoldado
	ld bc,00002h		;95af
	add hl,bc			;95b2
	ld a,(hl)			;95b3
	ld (0cf3eh),a		;95b4   ; eneX = PEEK(pSoldado + 2)
	ld hl,(0cf38h)		;95b7   ; pSoldado
	ld bc,00005h		;95ba
	add hl,bc			;95bd
	ld a,(hl)			;95be
	ld (0cf40h),a		;95bf   ; eneDir = PEEK(pSoldado + 5)
	ld hl,(0cf38h)		;95c2   ; pSoldado
	ld bc,00006h		;95c5
	add hl,bc			;95c8
	ld a,(hl)			;95c9
	ld (0cf42h),a		;95ca   ; eneMuere = PEEK(pSoldado + 6)
	ld hl,(0cf38h)		;95cd   ; pSoldado
	ld bc,00007h		;95d0
	add hl,bc			;95d3
	ld (0cf44h),hl		;95d4   ; pBalasEne = pSoldado + 7
	ld a,(0cf3eh)		;95d7   ; eneX
	ld e,a			;95da
	ld a,041h		;95db
	cp e			;95dd
	jp nz,soldados_uno_2		;95de   ; IF eneX <> 65 GOTO soldados_uno_2
	ld a,000h		;95e1
	ld (0cf3ah),a		;95e3   ; eneVivo = 0
soldados_uno_2:
	ld a,(0cf3eh)		;95e6   ; eneX
	ld e,a			;95e9
	ld a,0f0h		;95ea
	cp e			;95ec
	jp nz,soldados_uno_3		;95ed   ; IF eneX <> 240 GOTO soldados_uno_3
	ld a,000h		;95f0
	ld (0cf3ah),a		;95f2   ; eneVivo = 0
soldados_uno_3:
	ld a,(0cf3ah)		;95f5   ; eneVivo
	or a			;95f8
	jp nz,soldados_mueve		;95f9   ; IF eneVivo <> 0 GOTO soldados_mueve
	jp soldados_balas		;95fc   ; GOTO soldados_balas
soldados_mueve:
	call mueve_enemigo		;95ff   ; GOSUB mueve_enemigo
	ld hl,(0cf44h)		;9602   ; pBalasEne
	ld (0ceach),hl		;9605   ; pBalas = pBalasEne
	call sortea		;9608   ; GOSUB sortea
	ld a,(0cedch)		;960b   ; azar
	ld e,a			;960e
	ld a,014h		;960f
	cp e			;9611
	jp c,soldados_balas		;9612   ; IF azar > 20 GOTO soldados_balas
	ld a,(0cf42h)		;9615   ; eneMuere
	or a			;9618
	jp nz,soldados_balas		;9619   ; IF eneMuere <> 0 GOTO soldados_balas
	call soldado_dispara		;961c   ; GOSUB soldado_dispara
soldados_balas:
	ld hl,(0cf44h)		;961f   ; pBalasEne
	ld (0ceach),hl		;9622   ; pBalas = pBalasEne
	ld a,003h		;9625
	ld (0ceaeh),a		;9627   ; deEnemigos = 3
	call balas_todas		;962a   ; GOSUB balas_todas
	ld hl,(0cf38h)		;962d   ; pSoldado
	ex de,hl			;9630
	ld a,(0cf3ah)		;9631   ; eneVivo
	ld (de),a			;9634   ; POKE pSoldado, eneVivo
	inc de			;9635
	ld a,(0cf3ch)		;9636   ; eneY
	ld (de),a			;9639   ; POKE pSoldado + 1, eneY
	inc de			;963a
	ld a,(0cf3eh)		;963b   ; eneX
	ld (de),a			;963e   ; POKE pSoldado + 1 + 1, eneX
	ld hl,(0cf38h)		;963f   ; pSoldado
	ld bc,00005h		;9642
	add hl,bc			;9645
	ex de,hl			;9646
	ld a,(0cf40h)		;9647   ; eneDir
	ld (de),a			;964a   ; POKE pSoldado + 5, eneDir
	inc de			;964b
	ld a,(0cf42h)		;964c   ; eneMuere
	ld (de),a			;964f   ; POKE pSoldado + 5 + 1, eneMuere
	ld hl,0d0c4h		;9650   ; i_C4
	inc (hl)			;9653   ; i_C4 = i_C4 + 1
	ld a,(0d0f8h)		;9654   ; fin_C4
	cp (hl)			;9657
	jp nc,soldados_uno		;9658   ; IF fin_C4 >= i_C4 GOTO soldados_uno
	ld a,(0cf20h)		;965b   ; pasoEne
	ld c,001h		;965e
	add a,c			;9660
	ld (0cf20h),a		;9661   ; pasoEne = pasoEne + 1
	ret			;9664   ; RETURN

; ----------------------------------------------------------------------
; El humo del soldado abatido tendria que salir en gris: hay un POKE con 225 (0xE1), el mismo color que 0x9398 da al jugador, pero a
; la direccion que hay en 0xCF46, una variable que nadie escribe. Vale 0, asi que el POKE cae en la ROM y el humo sale en cian
; ----------------------------------------------------------------------
soldado_muere:
	ld hl,07e95h		;9665   ; animMuerte
	ld bc,(0cf42h)		;9668   ; eneMuere
	add hl,bc			;966c
	ld l,(hl)			;966d
	ld h,000h		;966e
	ld (0cee0h),hl		;9670   ; dibujo = PEEK(&animMuerte + eneMuere)
	ld hl,0ab5ah		;9673   ; op_guarda_color
	ex de,hl			;9676
	ld a,0fdh		;9677
	ld (de),a			;9679   ; POKE 0xAB5A (op_guarda_color), 253
	ld hl,(0cf46h)		;967a   ; punteroSinPoner
	ex de,hl			;967d
	ld a,0e1h		;967e
	ld (de),a			;9680   ; POKE punteroSinPoner, 225
	call pinta_dibujo		;9681   ; GOSUB pinta_dibujo
	ld a,(0cf42h)		;9684   ; eneMuere
	ld c,001h		;9687
	add a,c			;9689
	ld (0cf42h),a		;968a   ; eneMuere = eneMuere + 1
	ld a,(0cf42h)		;968d   ; eneMuere
	ld e,a			;9690
	ld a,005h		;9691
	cp e			;9693
	jp nc,soldado_muere_fin		;9694   ; IF eneMuere <= 5 GOTO soldado_muere_fin
	ld a,000h		;9697
	ld (0cf3ah),a		;9699   ; eneVivo = 0
soldado_muere_fin:
	ret			;969c   ; RETURN
soldado_dispara:
	ld hl,(0ceach)		;969d   ; pBalas
	ld bc,00001h		;96a0
	add hl,bc			;96a3
	ld (0d0b2h),hl		;96a4   ; i = pBalas + 1
	ld hl,(0ceach)		;96a7   ; pBalas
	ld bc,00003h		;96aa
	add hl,bc			;96ad
	inc hl			;96ae
	ld (0d0e6h),hl		;96af   ; fin_i = pBalas + 3 + 1
soldado_dispara_busca:
	ld hl,(0d0b2h)		;96b2   ; i
	ld a,(hl)			;96b5
	ld e,a			;96b6
	ld a,0fah		;96b7
	cp e			;96b9
	jp nz,soldado_dispara_sig		;96ba   ; IF PEEK(i) <> 250 GOTO soldado_dispara_sig
	ld hl,(0d0b2h)		;96bd   ; i
	ld bc,00001h		;96c0
	xor a			;96c3
	sbc hl,bc		;96c4
	ld (0d098h),hl		;96c6   ; parY = i - 1
	jp bala_enemiga		;96c9   ; GOTO bala_enemiga
soldado_dispara_sig:
	ld hl,(0d0b2h)		;96cc   ; i
	ld bc,00002h		;96cf
	add hl,bc			;96d2
	ld (0d0b2h),hl		;96d3   ; i = i + 2
	ld hl,(0d0b2h)		;96d6   ; i
	inc hl			;96d9
	ld (0d0b2h),hl		;96da   ; i = i + 1
	ld de,(0d0e6h)		;96dd   ; fin_i
	xor a			;96e1
	sbc hl,de		;96e2
	jp c,soldado_dispara_busca		;96e4   ; IF i + 1 < fin_i GOTO soldado_dispara_busca
	ret			;96e7   ; RETURN
bala_enemiga:
	ld hl,(0d098h)		;96e8   ; parY
	ex de,hl			;96eb
	ld a,(0cf3eh)		;96ec   ; eneX
	ld c,002h		;96ef
	sub c			;96f1
	ld (de),a			;96f2   ; POKE parY, eneX - 2
	inc de			;96f3
	ld a,(0cf3ch)		;96f4   ; eneY
	ld c,005h		;96f7
	add a,c			;96f9
	ld (de),a			;96fa   ; POKE parY + 1, eneY + 5
	inc de			;96fb
	ld a,(0cf40h)		;96fc   ; eneDir
	ld (de),a			;96ff   ; POKE parY + 1 + 1, eneDir
	ld a,(0cf40h)		;9700   ; eneDir
	or a			;9703
	jp nz,bala_enemiga_fin		;9704   ; IF eneDir <> 0 GOTO bala_enemiga_fin
	ld hl,(0d098h)		;9707   ; parY
	ex de,hl			;970a
	ld a,(0cf3eh)		;970b   ; eneX
	ld c,006h		;970e
	add a,c			;9710
	ld (de),a			;9711   ; POKE parY, eneX + 6
bala_enemiga_fin:
	ret			;9712   ; RETURN
mueve_enemigo:
	ld hl,07eb7h		;9713   ; andarEne
	ld (0cf1eh),hl		;9716   ; pAndar = &andarEne
	call paso_enemigo		;9719   ; GOSUB paso_enemigo
	ld a,(0cf40h)		;971c   ; eneDir
	or a			;971f
	jp nz,mueve_enemigo_pinta		;9720   ; IF eneDir <> 0 GOTO mueve_enemigo_pinta
	ld a,(0cee0h)		;9723   ; dibujo
	ld c,006h		;9726
	add a,c			;9728
	ld (0cee0h),a		;9729   ; dibujo = dibujo + 6
mueve_enemigo_pinta:
	ld a,(0cf3ch)		;972c   ; eneY
	ld (0cee4h),a		;972f   ; pintaY = eneY
	ld a,(0cf3eh)		;9732   ; eneX
	ld (0cee8h),a		;9735   ; pintaX = eneX
	ld hl,0ab5ah		;9738   ; op_guarda_color
	ex de,hl			;973b
	ld a,0fdh		;973c
	ld (de),a			;973e   ; POKE 0xAB5A (op_guarda_color), 253
	ld hl,0d1bch		;973f   ; color
	ex de,hl			;9742
	ld a,071h		;9743
	ld (de),a			;9745   ; POKE 0xD1BC (color), 113
	call pinta_dibujo		;9746   ; GOSUB pinta_dibujo
	ld a,(0cf42h)		;9749   ; eneMuere
	or a			;974c
	jp z,enemigo_busca		;974d   ; IF eneMuere = 0 GOTO enemigo_busca
	jp soldado_muere		;9750   ; GOTO soldado_muere
enemigo_busca:
	ld a,(0cef4h)		;9753   ; en_escala
	or a			;9756
	jp nz,enemigo_anda		;9757   ; IF en_escala <> 0 GOTO enemigo_anda
	ld a,(0cebeh)		;975a   ; solX
	ld (0cf48h),a		;975d   ; temp = solX
	ld a,(0cf3eh)		;9760   ; eneX
	ld (0cebeh),a		;9763   ; solX = eneX
	call recorta_x		;9766   ; GOSUB recorta_x
	ld a,(0cf48h)		;9769   ; temp
	ld (0cebeh),a		;976c   ; solX = temp
	ld a,(0cea8h)		;976f   ; solXvista
	ld (0cf48h),a		;9772   ; temp = solXvista
	call recorta_x		;9775   ; GOSUB recorta_x
	ld a,000h		;9778
	ld (0cf40h),a		;977a   ; eneDir = 0
	ld a,(0cf48h)		;977d   ; temp
	ld e,a			;9780
	ld a,(0cea8h)		;9781   ; solXvista
	cp e			;9784
	jp nc,enemigo_anda		;9785   ; IF solXvista >= temp GOTO enemigo_anda
	ld a,001h		;9788
	ld (0cf40h),a		;978a   ; eneDir = 1
enemigo_anda:
	ld a,(0cf3eh)		;978d   ; eneX
	ld c,001h		;9790
	sub c			;9792
	ld (0cf3eh),a		;9793   ; eneX = eneX - 1
	ld a,(0cf40h)		;9796   ; eneDir
	or a			;9799
	jp nz,enemigo_choca		;979a   ; IF eneDir <> 0 GOTO enemigo_choca
	ld a,(0cf3eh)		;979d   ; eneX
	ld c,002h		;97a0
	add a,c			;97a2
	ld (0cf3eh),a		;97a3   ; eneX = eneX + 2
enemigo_choca:
	ld hl,00020h		;97a6
	ld (0d0a0h),hl		;97a9   ; alto = 32
	ld hl,00006h		;97ac
	ld (0d0a2h),hl		;97af   ; ancho = 6
	ld hl,0d098h		;97b2   ; parY
	ex de,hl			;97b5
	ld a,(0cf3ch)		;97b6   ; eneY
	ld (de),a			;97b9   ; POKE 0xD098 (parY), eneY
	inc de			;97ba
	ld a,(0cf3eh)		;97bb   ; eneX
	ld (de),a			;97be   ; POKE 0xD099 (parX), eneX
	ld hl,07edeh		;97bf   ; choques
	ld (0d09ah),hl		;97c2   ; parPuntero = &choques
	call choca		;97c5   ; GOSUB choca
	ld a,(0cef0h)		;97c8   ; choque
	ld e,a			;97cb
	ld a,006h		;97cc
	cp e			;97ce
	jp nz,enemigo_toca		;97cf   ; IF choque <> 6 GOTO enemigo_toca
	ld a,001h		;97d2
	ld hl,0cf40h		;97d4   ; eneDir
	ld c,(hl)			;97d7
	sub c			;97d8
	ld (0cf40h),a		;97d9   ; eneDir = 1 - eneDir
	jp enemigo_anda		;97dc   ; GOTO enemigo_anda
enemigo_toca:
	ld hl,0de26h		;97df   ; cajaSoldado
	ld (0d09ah),hl		;97e2   ; parPuntero = &cajaSoldado
	call choca		;97e5   ; GOSUB choca
	ld a,(0cef0h)		;97e8   ; choque
	ld e,a			;97eb
	ld a,001h		;97ec
	cp e			;97ee
	jp nz,enemigo_toca_fin		;97ef   ; IF choque <> 1 GOTO enemigo_toca_fin
	ld a,(0cedeh)		;97f2   ; muriendo
	or a			;97f5
	jp nz,enemigo_toca_fin		;97f6   ; IF muriendo <> 0 GOTO enemigo_toca_fin
	ld a,001h		;97f9
	ld (0cedeh),a		;97fb   ; muriendo = 1
enemigo_toca_fin:
	ret			;97fe   ; RETURN
saca_soldado:
	ld hl,0cfd0h		;97ff   ; soldados
	ld (0d0b2h),hl		;9802   ; i = &soldados
	ld hl,0cfd0h		;9805   ; soldados
	ld bc,0001ah		;9808
	add hl,bc			;980b
	inc hl			;980c
	ld (0d0e6h),hl		;980d   ; fin_i = 0xCFEB
saca_soldado_busca:
	ld hl,(0d0b2h)		;9810   ; i
	ld a,(hl)			;9813
	or a			;9814
	jp nz,saca_soldado_sig		;9815   ; IF PEEK(i) <> 0 GOTO saca_soldado_sig
	ld hl,(0d0b2h)		;9818   ; i
	ld (0cf4ah),hl		;981b   ; pHueco = i
	jp saca_soldado_sitio		;981e   ; GOTO saca_soldado_sitio
saca_soldado_sig:
	ld hl,(0d0b2h)		;9821   ; i
	ld bc,0000ch		;9824
	add hl,bc			;9827
	ld (0d0b2h),hl		;9828   ; i = i + 12
	ld hl,(0d0b2h)		;982b   ; i
	inc hl			;982e
	ld (0d0b2h),hl		;982f   ; i = i + 1
	ld de,(0d0e6h)		;9832   ; fin_i
	xor a			;9836
	sbc hl,de		;9837
	jp c,saca_soldado_busca		;9839   ; IF i + 1 < fin_i GOTO saca_soldado_busca
	ret			;983c   ; RETURN
saca_soldado_sitio:
	ld a,048h		;983d
	ld (0cf4ch),a		;983f   ; nuevoEneY = 72
	ld a,(0ceb0h)		;9842   ; sala
	ld e,a			;9845
	ld a,013h		;9846
	cp e			;9848
	jp nc,saca_soldado_ve		;9849   ; IF sala <= 19 GOTO saca_soldado_ve
	ld a,040h		;984c
	ld (0cf4ch),a		;984e   ; nuevoEneY = 64
saca_soldado_ve:
	call por_donde_sale		;9851   ; GOSUB por_donde_sale
	ld hl,00000h		;9854
	ld (0d0beh),hl		;9857   ; i_BE = 0
	ld hl,00002h		;985a
	inc hl			;985d
	ld (0d0f2h),hl		;985e   ; fin_BE = 3
saca_soldado_libre:
	ld hl,(0d0beh)		;9861   ; i_BE
	ld bc,0000dh		;9864
	call 0d16ch		;9867
	ld bc,0cfd0h		;986a   ; soldados
	add hl,bc			;986d
	ld bc,00002h		;986e
	add hl,bc			;9871
	ld a,(hl)			;9872
	ld e,a			;9873
	ld a,(0cf4eh)		;9874   ; nuevoEneX
	cp e			;9877
	jp nz,saca_soldado_libre_2		;9878   ; IF nuevoEneX <> PEEK((i_BE) * 13 + &soldados + 2) GOTO saca_soldado_libre_2
	ret			;987b   ; RETURN
saca_soldado_libre_2:
	ld hl,(0d0beh)		;987c   ; i_BE
	inc hl			;987f
	ld (0d0beh),hl		;9880   ; i_BE = i_BE + 1
	ld de,(0d0f2h)		;9883   ; fin_BE
	xor a			;9887
	sbc hl,de		;9888
	jp c,saca_soldado_libre		;988a   ; IF i_BE + 1 < fin_BE GOTO saca_soldado_libre
	ld a,(0cf4eh)		;988d   ; nuevoEneX
	or a			;9890
	jp nz,saca_soldado_guarda		;9891   ; IF nuevoEneX <> 0 GOTO saca_soldado_guarda
	ret			;9894   ; RETURN
saca_soldado_guarda:
	ld hl,(0cf4ah)		;9895   ; pHueco
	ex de,hl			;9898
	ld a,001h		;9899
	ld (de),a			;989b   ; POKE pHueco, 1
	inc de			;989c
	ld a,(0cf4ch)		;989d   ; nuevoEneY
	ld (de),a			;98a0   ; POKE pHueco + 1, nuevoEneY
	inc de			;98a1
	ld a,(0cf4eh)		;98a2   ; nuevoEneX
	ld (de),a			;98a5   ; POKE pHueco + 1 + 1, nuevoEneX
	inc de			;98a6
	ld a,020h		;98a7
	ld (de),a			;98a9   ; POKE pHueco + 1 + 1 + 1, 32
	inc de			;98aa
	ld a,006h		;98ab
	ld (de),a			;98ad   ; POKE pHueco + 1 + 1 + 1 + 1, 6
	inc de			;98ae
	ld a,(0cf50h)		;98af   ; nuevoEneDir
	ld (de),a			;98b2   ; POKE pHueco + 1 + 1 + 1 + 1 + 1, nuevoEneDir
	inc de			;98b3
	ld a,000h		;98b4
	ld (de),a			;98b6   ; POKE pHueco + 1 + 1 + 1 + 1 + 1 + 1, 0
	ret			;98b7   ; RETURN
borra_soldados:
	ld hl,0d53dh		;98b8   ; op_relleno
	ex de,hl			;98bb
	ld a,0fah		;98bc
	ld (de),a			;98be   ; POKE 0xD53D (op_relleno), 250
	ld hl,0cfd0h		;98bf   ; soldados
	ld bc,00027h		;98c2
	call 0d184h		;98c5   ; FILL desde &soldados, 39 bytes
	ld hl,0cfd0h		;98c8   ; soldados
	ld bc,00027h		;98cb
	add hl,bc			;98ce
	ex de,hl			;98cf
	ld a,0ffh		;98d0
	ld (de),a			;98d2   ; POKE 0xCFF7, 255
	ld hl,0d53dh		;98d3   ; op_relleno
	ex de,hl			;98d6
	ld a,000h		;98d7
	ld (de),a			;98d9   ; POKE 0xD53D (op_relleno), 0
	ld hl,0cfd0h		;98da   ; soldados
	ex de,hl			;98dd
	ld a,000h		;98de
	ld (de),a			;98e0   ; POKE 0xCFD0 (soldados), 0
	ld hl,0cfd0h		;98e1   ; soldados
	ld bc,0000dh		;98e4
	add hl,bc			;98e7
	ex de,hl			;98e8
	ld a,000h		;98e9
	ld (de),a			;98eb   ; POKE 0xCFDD, 0
	ld hl,0cfd0h		;98ec   ; soldados
	ld bc,0001ah		;98ef
	add hl,bc			;98f2
	ex de,hl			;98f3
	ld a,000h		;98f4
	ld (de),a			;98f6   ; POKE 0xCFEA, 0
	ret			;98f7   ; RETURN
borra_todos_soldados:
	call borra_soldados		;98f8   ; GOSUB borra_soldados
	ld hl,0d53dh		;98fb   ; op_relleno
	ex de,hl			;98fe
	ld a,0fah		;98ff
	ld (de),a			;9901   ; POKE 0xD53D (op_relleno), 250
	ld hl,0cff8h		;9902   ; soldadosFase
	ld bc,0004fh		;9905
	call 0d184h		;9908   ; FILL desde &soldadosFase, 79 bytes
	ld hl,0cff8h		;990b   ; soldadosFase
	ex de,hl			;990e
	ld a,000h		;990f
	ld (de),a			;9911   ; POKE 0xCFF8 (soldadosFase), 0
	ld hl,0cff8h		;9912   ; soldadosFase
	ld bc,0000dh		;9915
	add hl,bc			;9918
	ex de,hl			;9919
	ld a,000h		;991a
	ld (de),a			;991c   ; POKE 0xD005, 0
	ld hl,0cff8h		;991d   ; soldadosFase
	ld bc,0001ah		;9920
	add hl,bc			;9923
	ex de,hl			;9924
	ld a,000h		;9925
	ld (de),a			;9927   ; POKE 0xD012, 0
	ld hl,0d020h		;9928
	ex de,hl			;992b
	ld a,000h		;992c
	ld (de),a			;992e   ; POKE 0xD020, 0
	ld hl,0d020h		;992f
	ld bc,0000dh		;9932
	add hl,bc			;9935
	ex de,hl			;9936
	ld a,000h		;9937
	ld (de),a			;9939   ; POKE 0xD02D, 0
	ld hl,0d020h		;993a
	ld bc,0001ah		;993d
	add hl,bc			;9940
	ex de,hl			;9941
	ld a,000h		;9942
	ld (de),a			;9944   ; POKE 0xD03A, 0
	ld hl,0d53dh		;9945   ; op_relleno
	ex de,hl			;9948
	ld a,000h		;9949
	ld (de),a			;994b   ; POKE 0xD53D (op_relleno), 0
	ret			;994c   ; RETURN
lado_de_entrada:
	ld a,(0cebeh)		;994d   ; solX
	ld e,a			;9950
	ld a,00ah		;9951
	cp e			;9953
	jp nc,lado_de_entrada_2		;9954   ; IF solX <= 10 GOTO lado_de_entrada_2
	ld a,(0cebeh)		;9957   ; solX
	ld e,a			;995a
	ld a,080h		;995b
	cp e			;995d
	jp c,lado_de_entrada_2		;995e   ; IF solX > 128 GOTO lado_de_entrada_2
	ld a,0f5h		;9961
	ld (0cf4eh),a		;9963   ; nuevoEneX = 245
	call sortea		;9966   ; GOSUB sortea
	ld a,(0cedch)		;9969   ; azar
	ld e,a			;996c
	ld a,07dh		;996d
	cp e			;996f
	jp c,lado_de_entrada_2		;9970   ; IF azar > 125 GOTO lado_de_entrada_2
	jp lado_de_entrada_4		;9973   ; GOTO lado_de_entrada_4
lado_de_entrada_2:
	ld a,(0cebeh)		;9976   ; solX
	ld e,a			;9979
	ld a,080h		;997a
	cp e			;997c
	jp nc,lado_de_entrada_3		;997d   ; IF solX <= 128 GOTO lado_de_entrada_3
	ld a,(0cebeh)		;9980   ; solX
	ld e,a			;9983
	ld a,0ffh		;9984
	cp e			;9986
	jp c,lado_de_entrada_3		;9987   ; IF solX > 255 GOTO lado_de_entrada_3
	ld a,03eh		;998a
	ld (0cf4eh),a		;998c   ; nuevoEneX = 62
lado_de_entrada_3:
	ld a,(0cebeh)		;998f   ; solX
	ld e,a			;9992
	ld a,02ch		;9993
	cp e			;9995
	jp c,lado_de_entrada_4		;9996   ; IF solX > 44 GOTO lado_de_entrada_4
	ld a,03eh		;9999
	ld (0cf4eh),a		;999b   ; nuevoEneX = 62
lado_de_entrada_4:
	call mira_si_cabe		;999e   ; GOSUB mira_si_cabe
	ret			;99a1   ; RETURN
sale_de_puerta:
	call sortea		;99a2   ; GOSUB sortea
	ld a,(0cedch)		;99a5   ; azar
	ld e,a			;99a8
	ld a,014h		;99a9
	cp e			;99ab
	jp nc,sale_de_puerta_2		;99ac   ; IF azar <= 20 GOTO sale_de_puerta_2
	ld a,000h		;99af
	ld (0cf4eh),a		;99b1   ; nuevoEneX = 0
	ret			;99b4   ; RETURN
sale_de_puerta_2:
	ld a,(0cee8h)		;99b5   ; pintaX
	ld c,001h		;99b8
	sub c			;99ba
	ld (0cf4eh),a		;99bb   ; nuevoEneX = pintaX - 1
	ld a,001h		;99be
	ld (0cf50h),a		;99c0   ; nuevoEneDir = 1
	call recorta_x		;99c3   ; GOSUB recorta_x
	ld a,(0cea8h)		;99c6   ; solXvista
	ld e,a			;99c9
	ld a,(0cee8h)		;99ca   ; pintaX
	cp e			;99cd
	jp nc,sale_de_puerta_fin		;99ce   ; IF pintaX >= solXvista GOTO sale_de_puerta_fin
	ld a,000h		;99d1
	ld (0cf50h),a		;99d3   ; nuevoEneDir = 0
	ld a,(0cee8h)		;99d6   ; pintaX
	ld c,001h		;99d9
	add a,c			;99db
	ld (0cf4eh),a		;99dc   ; nuevoEneX = pintaX + 1
sale_de_puerta_fin:
	ret			;99df   ; RETURN
por_donde_sale:
	ld a,(0cedah)		;99e0   ; quienSale
	ld e,a			;99e3
	ld a,002h		;99e4
	cp e			;99e6
	jp nz,por_donde_sale_2		;99e7   ; IF quienSale <> 2 GOTO por_donde_sale_2
	jp lado_de_entrada		;99ea   ; GOTO lado_de_entrada
por_donde_sale_2:
	ld a,(0cedah)		;99ed   ; quienSale
	ld e,a			;99f0
	ld a,003h		;99f1
	cp e			;99f3
	jp nz,por_donde_sale_fin		;99f4   ; IF quienSale <> 3 GOTO por_donde_sale_fin
	jp sale_de_puerta		;99f7   ; GOTO sale_de_puerta
por_donde_sale_fin:
	ret			;99fa   ; RETURN
mira_si_cabe:
	ld a,(0cf4eh)		;99fb   ; nuevoEneX
	ld c,008h		;99fe
	sub c			;9a00
	ld (0cf14h),a		;9a01   ; areaX = nuevoEneX - 8
	call recorta_area		;9a04   ; GOSUB recorta_area
	ld hl,0d098h		;9a07   ; parY
	ex de,hl			;9a0a
	ld a,(0cf4ch)		;9a0b   ; nuevoEneY
	ld (de),a			;9a0e   ; POKE 0xD098 (parY), nuevoEneY
	inc de			;9a0f
	ld a,(0cf14h)		;9a10   ; areaX
	ld (de),a			;9a13   ; POKE 0xD099 (parX), areaX
	ld hl,00020h		;9a14
	ld (0d0a0h),hl		;9a17   ; alto = 32
	ld hl,00006h		;9a1a
	ld (0d0a2h),hl		;9a1d   ; ancho = 6
	ld hl,07edeh		;9a20   ; choques
	ld (0d09ah),hl		;9a23   ; parPuntero = &choques
	call choca		;9a26   ; GOSUB choca
	ld a,(0cef0h)		;9a29   ; choque
	ld e,a			;9a2c
	ld a,006h		;9a2d
	cp e			;9a2f
	jp nz,mira_si_cabe_fin		;9a30   ; IF choque <> 6 GOTO mira_si_cabe_fin
	ld a,000h		;9a33
	ld (0cf4eh),a		;9a35   ; nuevoEneX = 0
mira_si_cabe_fin:
	ret			;9a38   ; RETURN

; ----------------------------------------------------------------------
; ===== LAS PUERTAS =====
; Las puertas se abren solas y a veces sale un soldado. Con la puerta abierta del todo (dibujo 4) y la tecla de arriba, el jugador entra:
; 0x7E9B dice a que sala da cada una y en que columna se aparece
; ----------------------------------------------------------------------
puerta:
	call sortea		;9a39   ; GOSUB sortea
	call puerta_soldado		;9a3c   ; GOSUB puerta_soldado
	ld a,(0cee0h)		;9a3f   ; dibujo
	or a			;9a42
	jp nz,puerta_abierta		;9a43   ; IF dibujo <> 0 GOTO puerta_abierta
	ld a,(0cedch)		;9a46   ; azar
	ld e,a			;9a49
	ld a,00fh		;9a4a
	cp e			;9a4c
	jp nc,puerta_abierta		;9a4d   ; IF azar <= 15 GOTO puerta_abierta
	jp puesto_pinta		;9a50   ; GOTO puesto_pinta
puerta_abierta:
	ld a,(0cee0h)		;9a53   ; dibujo
	ld e,a			;9a56
	ld a,004h		;9a57
	cp e			;9a59
	jp nz,puerta_paso		;9a5a   ; IF dibujo <> 4 GOTO puerta_paso
	ld a,003h		;9a5d
	ld (0cedah),a		;9a5f   ; quienSale = 3
	call puerta_enemigo		;9a62   ; GOSUB puerta_enemigo
	ld a,(0cedch)		;9a65   ; azar
	ld e,a			;9a68
	ld a,01eh		;9a69
	cp e			;9a6b
	jp nc,puerta_paso		;9a6c   ; IF azar <= 30 GOTO puerta_paso
	jp puesto_pinta		;9a6f   ; GOTO puesto_pinta
puerta_paso:
	jp puesto_paso		;9a72   ; GOTO puesto_paso

; ----------------------------------------------------------------------
; DATOS resto_9a75: Un RETURN suelto
;   0x9a75..0x9a76  (1 bytes)
DATA_resto_9a75:
	defb 0c9h	; 9a75

; ======================================================================
; CODIGO 0x9a76..0x9b34  (190 bytes)
; ======================================================================


puerta_soldado:
	ld a,000h		;9a76
	ld (0cefch),a		;9a78   ; en_puerta = 0
	ld hl,00028h		;9a7b
	ld (0d0a0h),hl		;9a7e   ; alto = 40
	ld hl,00006h		;9a81
	ld (0d0a2h),hl		;9a84   ; ancho = 6
	ld hl,0d098h		;9a87   ; parY
	ex de,hl			;9a8a
	ld a,(0cee4h)		;9a8b   ; pintaY
	ld (de),a			;9a8e   ; POKE 0xD098 (parY), pintaY
	inc de			;9a8f
	ld a,(0cee8h)		;9a90   ; pintaX
	ld (de),a			;9a93   ; POKE 0xD099 (parX), pintaX
	ld hl,0de26h		;9a94   ; cajaSoldado
	ld (0d09ah),hl		;9a97   ; parPuntero = &cajaSoldado
	call choca		;9a9a   ; GOSUB choca
	ld a,(0cef0h)		;9a9d   ; choque
	ld e,a			;9aa0
	ld a,001h		;9aa1
	cp e			;9aa3
	jp nz,puerta_soldado_fin		;9aa4   ; IF choque <> 1 GOTO puerta_soldado_fin
	ld a,0ffh		;9aa7
	ld (0cedch),a		;9aa9   ; azar = 255
	ld a,(0cee0h)		;9aac   ; dibujo
	ld (0cefch),a		;9aaf   ; en_puerta = dibujo
	call lee_direccion		;9ab2   ; GOSUB lee_direccion
	ld a,(0cef8h)		;9ab5   ; direccion
	ld e,a			;9ab8
	ld a,003h		;9ab9
	cp e			;9abb
	jp nz,puerta_soldado_fin		;9abc   ; IF direccion <> 3 GOTO puerta_soldado_fin
	ld a,(0cee0h)		;9abf   ; dibujo
	ld e,a			;9ac2
	ld a,004h		;9ac3
	cp e			;9ac5
	jp nz,puerta_soldado_fin		;9ac6   ; IF dibujo <> 4 GOTO puerta_soldado_fin
	ld a,(0cedeh)		;9ac9   ; muriendo
	or a			;9acc
	jp nz,puerta_soldado_fin		;9acd   ; IF muriendo <> 0 GOTO puerta_soldado_fin
	jp entra_por_puerta		;9ad0   ; GOTO entra_por_puerta
puerta_soldado_fin:
	ret			;9ad3   ; RETURN
puerta_enemigo:
	ld a,(0cedch)		;9ad4   ; azar
	ld e,a			;9ad7
	ld a,0ffh		;9ad8
	cp e			;9ada
	jp z,puerta_enemigo_fin		;9adb   ; IF azar = 255 GOTO puerta_enemigo_fin
	call saca_soldado		;9ade   ; GOSUB saca_soldado
puerta_enemigo_fin:
	ret			;9ae1   ; RETURN
entra_por_puerta:
	ld hl,00000h		;9ae2
	ld (0d0b2h),hl		;9ae5   ; i = 0
	ld hl,00007h		;9ae8
	inc hl			;9aeb
	ld (0d0e6h),hl		;9aec   ; fin_i = 8
entra_busca:
	ld hl,(0d0b2h)		;9aef   ; i
	ld bc,00003h		;9af2
	call 0d16ch		;9af5
	ld bc,07e9bh		;9af8   ; puertas
	add hl,bc			;9afb
	ld (0cf52h),hl		;9afc   ; pPuerta = (i) * 3 + &puertas
	ld a,(0ceb0h)		;9aff   ; sala
	ld e,a			;9b02
	ld hl,(0cf52h)		;9b03   ; pPuerta
	ld a,(hl)			;9b06
	cp e			;9b07
	jp nz,entra_siguiente		;9b08   ; IF PEEK(pPuerta) <> sala GOTO entra_siguiente
	ld hl,(0cf52h)		;9b0b   ; pPuerta
	ld bc,00001h		;9b0e
	add hl,bc			;9b11
	ld a,(hl)			;9b12
	ld (0cebch),a		;9b13   ; salaDestino = PEEK(pPuerta + 1)
	ld hl,(0cf52h)		;9b16   ; pPuerta
	ld bc,00002h		;9b19
	add hl,bc			;9b1c
	ld a,(hl)			;9b1d
	ld (0cec0h),a		;9b1e   ; xDestino = PEEK(pPuerta + 2)
	ret			;9b21   ; RETURN
entra_siguiente:
	ld hl,(0d0b2h)		;9b22   ; i
	inc hl			;9b25
	ld (0d0b2h),hl		;9b26   ; i = i + 1
	ld de,(0d0e6h)		;9b29   ; fin_i
	xor a			;9b2d
	sbc hl,de		;9b2e
	jp c,entra_busca		;9b30   ; IF i + 1 < fin_i GOTO entra_busca
	ret			;9b33   ; RETURN

; ----------------------------------------------------------------------
; DATOS resto_9b34: Un RETURN suelto
;   0x9b34..0x9b35  (1 bytes)
DATA_resto_9b34:
	defb 0c9h	; 9b34

; ======================================================================
; CODIGO 0x9b35..0xa040  (1291 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; La granada enemiga: empieza mas o menos adentro de la tabla de alturas 0x7F5D segun lo lejos que este el soldado
; ----------------------------------------------------------------------
mueve_granada_ene:
	ld a,(0ceb2h)		;9b35   ; granadaEne
	ld e,a			;9b38
	ld a,078h		;9b39
	cp e			;9b3b
	jp nc,granada_ene_vuela		;9b3c   ; IF granadaEne <= 120 GOTO granada_ene_vuela
	jp estalla_paso		;9b3f   ; GOTO estalla_paso
granada_ene_vuela:
	ld hl,07f5dh		;9b42   ; curvaTiroEne
	ld bc,(0ceb2h)		;9b45   ; granadaEne
	add hl,bc			;9b49
	ld a,(hl)			;9b4a
	ld hl,0cf28h		;9b4b   ; tiroEneY
	ld c,(hl)			;9b4e
	add a,c			;9b4f
	ld (0cf28h),a		;9b50   ; tiroEneY = PEEK(&curvaTiroEne + granadaEne) + tiroEneY
	ld a,(0cf2ah)		;9b53   ; tiroEneX
	ld c,001h		;9b56
	sub c			;9b58
	ld (0cf2ah),a		;9b59   ; tiroEneX = tiroEneX - 1
	ld a,(0cf54h)		;9b5c   ; tiroEneDir
	or a			;9b5f
	jp nz,granada_ene_borde		;9b60   ; IF tiroEneDir <> 0 GOTO granada_ene_borde
	ld a,(0cf2ah)		;9b63   ; tiroEneX
	ld c,002h		;9b66
	add a,c			;9b68
	ld (0cf2ah),a		;9b69   ; tiroEneX = tiroEneX + 2
granada_ene_borde:
	ld a,(0cf2ah)		;9b6c   ; tiroEneX
	ld e,a			;9b6f
	ld a,03ch		;9b70
	cp e			;9b72
	jp nc,granada_ene_suelo		;9b73   ; IF tiroEneX <= 60 GOTO granada_ene_suelo
	ld a,000h		;9b76
	ld (0ceb2h),a		;9b78   ; granadaEne = 0
	ret			;9b7b   ; RETURN
granada_ene_suelo:
	ld hl,0000ch		;9b7c
	ld (0cee0h),hl		;9b7f   ; dibujo = 12
	ld a,(0cf56h)		;9b82   ; tiroSuelo
	ld e,a			;9b85
	ld a,(0cf28h)		;9b86   ; tiroEneY
	cp e			;9b89
	jp c,granada_ene_paso		;9b8a   ; IF tiroEneY < tiroSuelo GOTO granada_ene_paso
	ld a,(0cf28h)		;9b8d   ; tiroEneY
	ld e,a			;9b90
	ld a,080h		;9b91
	cp e			;9b93
	jp c,granada_ene_paso		;9b94   ; IF tiroEneY > 128 GOTO granada_ene_paso
	ld a,(0cf56h)		;9b97   ; tiroSuelo
	ld (0cf28h),a		;9b9a   ; tiroEneY = tiroSuelo
	jp cae_granada_ene		;9b9d   ; GOTO cae_granada_ene
granada_ene_paso:
	ld a,(0ceb2h)		;9ba0   ; granadaEne
	ld c,001h		;9ba3
	add a,c			;9ba5
	ld (0ceb2h),a		;9ba6   ; granadaEne = granadaEne + 1
	ld hl,(0cee0h)		;9ba9   ; dibujo
	ex de,hl			;9bac
	ld hl,00016h		;9bad
	xor a			;9bb0
	sbc hl,de		;9bb1
	jp nz,granada_ene_pinta		;9bb3   ; IF dibujo <> 22 GOTO granada_ene_pinta
	ld hl,0ab5ah		;9bb6   ; op_guarda_color
	ex de,hl			;9bb9
	ld a,0fdh		;9bba
	ld (de),a			;9bbc   ; POKE 0xAB5A (op_guarda_color), 253
	ld hl,0d1bch		;9bbd   ; color
	ex de,hl			;9bc0
	ld a,081h		;9bc1
	ld (de),a			;9bc3   ; POKE 0xD1BC (color), 129
granada_ene_pinta:
	ld a,(0cf28h)		;9bc4   ; tiroEneY
	ld (0cee4h),a		;9bc7   ; pintaY = tiroEneY
	ld a,(0cf2ah)		;9bca   ; tiroEneX
	ld (0cee8h),a		;9bcd   ; pintaX = tiroEneX
	call pinta_dibujo		;9bd0   ; GOSUB pinta_dibujo
tira_granada_ene:
	ld a,(0ceb2h)		;9bd3   ; granadaEne
	ld hl,0ced6h		;9bd6   ; salto
	ld c,(hl)			;9bd9
	or c			;9bda
	or a			;9bdb
	jp z,tira_granada_ene_2		;9bdc   ; IF (granadaEne OR salto) = 0 GOTO tira_granada_ene_2
	ret			;9bdf   ; RETURN
tira_granada_ene_2:
	ld a,(0cee8h)		;9be0   ; pintaX
	ld c,002h		;9be3
	add a,c			;9be5
	ld (0cf2ah),a		;9be6   ; tiroEneX = pintaX + 2
	ld a,(0cee4h)		;9be9   ; pintaY
	ld c,004h		;9bec
	add a,c			;9bee
	ld (0cf28h),a		;9bef   ; tiroEneY = pintaY + 4
	ld a,001h		;9bf2
	ld (0cf54h),a		;9bf4   ; tiroEneDir = 1
	call recorta_x		;9bf7   ; GOSUB recorta_x
	ld a,(0cea8h)		;9bfa   ; solXvista
	ld e,a			;9bfd
	ld a,(0cf2ah)		;9bfe   ; tiroEneX
	cp e			;9c01
	jp nc,tira_granada_mide		;9c02   ; IF tiroEneX >= solXvista GOTO tira_granada_mide
	ld a,000h		;9c05
	ld (0cf54h),a		;9c07   ; tiroEneDir = 0
tira_granada_mide:
	ld a,(0cf2ah)		;9c0a   ; tiroEneX
	ld hl,0cea8h		;9c0d   ; solXvista
	ld c,(hl)			;9c10
	sub c			;9c11
	ld (0cf58h),a		;9c12   ; distancia = tiroEneX - solXvista
	ld a,(0cf58h)		;9c15   ; distancia
	ld e,a			;9c18
	ld a,080h		;9c19
	cp e			;9c1b
	jp nc,tira_granada_azar		;9c1c   ; IF distancia <= 128 GOTO tira_granada_azar
	ld a,0ffh		;9c1f
	ld hl,0cf58h		;9c21   ; distancia
	ld c,(hl)			;9c24
	sub c			;9c25
	ld c,001h		;9c26
	add a,c			;9c28
	ld (0cf58h),a		;9c29   ; distancia = 255 - distancia + 1
tira_granada_azar:
	call sortea		;9c2c   ; GOSUB sortea
	ld a,(0cedch)		;9c2f   ; azar
	ld c,041h		;9c32
	call 0d175h		;9c34
	ld (0cedch),a		;9c37   ; azar = (azar) / 65
	ld a,(0cf58h)		;9c3a   ; distancia
	ld c,003h		;9c3d
	call 0d175h		;9c3f
	ld (0cf58h),a		;9c42   ; distancia = (distancia) / 3
	call mide_soldado		;9c45   ; GOSUB mide_soldado
	ld a,014h		;9c48
	ld hl,0cf58h		;9c4a   ; distancia
	ld c,(hl)			;9c4d
	sub c			;9c4e
	ld hl,0cedch		;9c4f   ; azar
	ld c,(hl)			;9c52
	sub c			;9c53
	ld (0ceb2h),a		;9c54   ; granadaEne = 20 - distancia - azar
	ld a,(0cea6h)		;9c57   ; solY
	ld hl,0d0a0h		;9c5a   ; alto
	ld c,(hl)			;9c5d
	add a,c			;9c5e
	ld c,006h		;9c5f
	sub c			;9c61
	ld (0cf56h),a		;9c62   ; tiroSuelo = solY + alto - 6
	ld hl,0003ch		;9c65
	ld (0ced4h),hl		;9c68   ; sonido = 60
	call suena		;9c6b   ; GOSUB suena
tira_a_veces:
	call sortea		;9c6e   ; GOSUB sortea
	ld a,(0cedch)		;9c71   ; azar
	ld e,a			;9c74
	ld a,01eh		;9c75
	cp e			;9c77
	jp c,tira_a_veces_fin		;9c78   ; IF azar > 30 GOTO tira_a_veces_fin
	jp tira_granada_ene		;9c7b   ; GOTO tira_granada_ene
tira_a_veces_fin:
	ret			;9c7e   ; RETURN
estalla_granada_ene:
	ld a,079h		;9c7f
	ld (0ceb2h),a		;9c81   ; granadaEne = 121
	ld a,(0cf28h)		;9c84   ; tiroEneY
	ld c,012h		;9c87
	sub c			;9c89
	ld (0cf28h),a		;9c8a   ; tiroEneY = tiroEneY - 18
	ld a,(0cf2ah)		;9c8d   ; tiroEneX
	ld c,002h		;9c90
	sub c			;9c92
	ld (0cf2ah),a		;9c93   ; tiroEneX = tiroEneX - 2
	ld a,001h		;9c96
	ld (0cf5ah),a		;9c98   ; parpadeo = 1
	ld hl,000a2h		;9c9b
	ld (0ced4h),hl		;9c9e   ; sonido = 162
	call suena		;9ca1   ; GOSUB suena
estalla_paso:
	ld hl,00016h		;9ca4
	ld (0cee0h),hl		;9ca7   ; dibujo = 22
	ld a,000h		;9caa
	ld hl,0cf5ah		;9cac   ; parpadeo
	ld c,(hl)			;9caf
	sub c			;9cb0
	ld (0cf5ah),a		;9cb1   ; parpadeo = 0 - parpadeo
	ld a,(0cf5ah)		;9cb4   ; parpadeo
	ld e,a			;9cb7
	ld a,001h		;9cb8
	cp e			;9cba
	jp nz,estalla_paso_2		;9cbb   ; IF parpadeo <> 1 GOTO estalla_paso_2
	ld hl,0003ah		;9cbe
	ld (0cee0h),hl		;9cc1   ; dibujo = 58
estalla_paso_2:
	ld a,(0ceb2h)		;9cc4   ; granadaEne
	ld e,a			;9cc7
	ld a,080h		;9cc8
	cp e			;9cca
	jp nz,estalla_alcanza		;9ccb   ; IF granadaEne <> 128 GOTO estalla_alcanza
	ld a,000h		;9cce
	ld (0ceb2h),a		;9cd0   ; granadaEne = 0
	ret			;9cd3   ; RETURN
estalla_alcanza:
	ld hl,00018h		;9cd4
	ld (0d0a0h),hl		;9cd7   ; alto = 24
	ld hl,00006h		;9cda
	ld (0d0a2h),hl		;9cdd   ; ancho = 6
	ld hl,0d098h		;9ce0   ; parY
	ex de,hl			;9ce3
	ld a,(0cf28h)		;9ce4   ; tiroEneY
	ld (de),a			;9ce7   ; POKE 0xD098 (parY), tiroEneY
	inc de			;9ce8
	ld a,(0cf2ah)		;9ce9   ; tiroEneX
	ld (de),a			;9cec   ; POKE 0xD099 (parX), tiroEneX
	call mata_si_toca		;9ced   ; GOSUB mata_si_toca
	ld a,(0cf2ah)		;9cf0   ; tiroEneX
	ld (0cf14h),a		;9cf3   ; areaX = tiroEneX
	ld a,(0cf28h)		;9cf6   ; tiroEneY
	ld (0cf12h),a		;9cf9   ; areaY = tiroEneY
	call onda_expansiva		;9cfc   ; GOSUB onda_expansiva
	jp granada_ene_paso		;9cff   ; GOTO granada_ene_paso
cae_granada_ene:
	ld a,(0ceb0h)		;9d02   ; sala
	ld e,a			;9d05
	ld a,007h		;9d06
	cp e			;9d08
	jp nc,cae_en_sala_7		;9d09   ; IF sala <= 7 GOTO cae_en_sala_7
	jp estalla_granada_ene		;9d0c   ; GOTO estalla_granada_ene
cae_en_sala_7:
	ld a,(0ceb0h)		;9d0f   ; sala
	ld e,a			;9d12
	ld a,007h		;9d13
	cp e			;9d15
	jp nz,cae_en_la_selva		;9d16   ; IF sala <> 7 GOTO cae_en_la_selva
	ld a,(0cf2ah)		;9d19   ; tiroEneX
	ld e,a			;9d1c
	ld a,019h		;9d1d
	cp e			;9d1f
	jp nc,cae_en_la_selva		;9d20   ; IF tiroEneX <= 25 GOTO cae_en_la_selva
	jp estalla_granada_ene		;9d23   ; GOTO estalla_granada_ene
cae_en_la_selva:
	ld hl,00004h		;9d26
	ld (0d0a2h),hl		;9d29   ; ancho = 4
	ld hl,00018h		;9d2c
	ld (0d0a0h),hl		;9d2f   ; alto = 24
	call choca_tiro_ene		;9d32   ; GOSUB choca_tiro_ene
	ld a,(0cef0h)		;9d35   ; choque
	ld e,a			;9d38
	ld a,001h		;9d39
	cp e			;9d3b
	jp nz,cae_al_agua		;9d3c   ; IF choque <> 1 GOTO cae_al_agua
	ld a,(0cf02h)		;9d3f   ; choqueY
	ld (0cf28h),a		;9d42   ; tiroEneY = choqueY
	jp estalla_granada_ene		;9d45   ; GOTO estalla_granada_ene

; ----------------------------------------------------------------------
; En la selva, si no da en suelo firme se hunde y salta una columna de agua
; ----------------------------------------------------------------------
cae_al_agua:
	ld a,00ah		;9d48
	ld (0ceb4h),a		;9d4a   ; explosionGrande = 10
	ld a,000h		;9d4d
	ld (0ceb2h),a		;9d4f   ; granadaEne = 0
	ld a,(0cf28h)		;9d52   ; tiroEneY
	ld c,004h		;9d55
	add a,c			;9d57
	ld (0cf5ch),a		;9d58   ; estallaY = tiroEneY + 4
	ld a,(0cf2ah)		;9d5b   ; tiroEneX
	ld (0cf5eh),a		;9d5e   ; estallaX = tiroEneX
columna_de_agua:
	ld a,(0ceb4h)		;9d61   ; explosionGrande
	ld c,001h		;9d64
	sub c			;9d66
	ld (0ceb4h),a		;9d67   ; explosionGrande = explosionGrande - 1
	ld a,(0ceb4h)		;9d6a   ; explosionGrande
	ld e,a			;9d6d
	ld a,003h		;9d6e
	cp e			;9d70
	jp c,columna_de_agua_2		;9d71   ; IF explosionGrande > 3 GOTO columna_de_agua_2
	ld a,(0cf5ch)		;9d74   ; estallaY
	ld (0cee4h),a		;9d77   ; pintaY = estallaY
	ld a,(0cf5eh)		;9d7a   ; estallaX
	ld (0cee8h),a		;9d7d   ; pintaX = estallaX
	ld hl,00032h		;9d80
	ld (0cee0h),hl		;9d83   ; dibujo = 50
columna_de_agua_2:
	ld a,(0ceb4h)		;9d86   ; explosionGrande
	ld e,a			;9d89
	ld a,002h		;9d8a
	cp e			;9d8c
	jp c,columna_de_agua_3		;9d8d   ; IF explosionGrande > 2 GOTO columna_de_agua_3
	ld a,(0cf5ch)		;9d90   ; estallaY
	ld c,018h		;9d93
	sub c			;9d95
	ld (0cee4h),a		;9d96   ; pintaY = estallaY - 24
	ld a,(0cf5eh)		;9d99   ; estallaX
	ld (0cee8h),a		;9d9c   ; pintaX = estallaX
	ld hl,00030h		;9d9f
	ld (0cee0h),hl		;9da2   ; dibujo = 48
	ld hl,00028h		;9da5
	ld (0d0a0h),hl		;9da8   ; alto = 40
	ld hl,00006h		;9dab
	ld (0d0a2h),hl		;9dae   ; ancho = 6
	ld hl,0d098h		;9db1   ; parY
	ex de,hl			;9db4
	ld a,(0cee4h)		;9db5   ; pintaY
	ld (de),a			;9db8   ; POKE 0xD098 (parY), pintaY
	inc de			;9db9
	ld a,(0cee8h)		;9dba   ; pintaX
	ld (de),a			;9dbd   ; POKE 0xD099 (parX), pintaX
	call mata_si_toca		;9dbe   ; GOSUB mata_si_toca
	ld hl,000a2h		;9dc1
	ld (0ced4h),hl		;9dc4   ; sonido = 162
	call suena		;9dc7   ; GOSUB suena
columna_de_agua_3:
	ld a,(0ceb4h)		;9dca   ; explosionGrande
	ld e,a			;9dcd
	ld a,008h		;9dce
	cp e			;9dd0
	jp nc,columna_de_agua_pinta		;9dd1   ; IF explosionGrande <= 8 GOTO columna_de_agua_pinta
	ld a,(0cf5ch)		;9dd4   ; estallaY
	ld (0cee4h),a		;9dd7   ; pintaY = estallaY
	ld a,(0cf5eh)		;9dda   ; estallaX
	ld (0cee8h),a		;9ddd   ; pintaX = estallaX
	ld hl,00034h		;9de0
	ld (0cee0h),hl		;9de3   ; dibujo = 52
columna_de_agua_pinta:
	jp pinta_dibujo		;9de6   ; GOTO pinta_dibujo
mata_si_toca:
	ld hl,0de26h		;9de9   ; cajaSoldado
	ld (0d09ah),hl		;9dec   ; parPuntero = &cajaSoldado
	call choca		;9def   ; GOSUB choca
	ld a,(0cef0h)		;9df2   ; choque
	ld e,a			;9df5
	ld a,001h		;9df6
	cp e			;9df8
	jp nz,mata_si_toca_fin		;9df9   ; IF choque <> 1 GOTO mata_si_toca_fin
	ld a,(0cedeh)		;9dfc   ; muriendo
	ld hl,0ceaah		;9dff   ; cayendo
	ld c,(hl)			;9e02
	or c			;9e03
	or a			;9e04
	jp nz,mata_si_toca_fin		;9e05   ; IF (muriendo OR cayendo) <> 0 GOTO mata_si_toca_fin
	ld a,001h		;9e08
	ld (0cedeh),a		;9e0a   ; muriendo = 1
mata_si_toca_fin:
	ret			;9e0d   ; RETURN

; ----------------------------------------------------------------------
; ===== LOS PAJAROS =====
; Salen en las salas 0-6 con 25 de 256 por vuelta si el soldado esta en la columna 44 o antes; con 15 de 256 vienen dos
; ----------------------------------------------------------------------
pajaros:
	ld a,(0cf60h)		;9e0e   ; pajaroX
	ld c,001h		;9e11
	sub c			;9e13
	ld (0cf60h),a		;9e14   ; pajaroX = pajaroX - 1
	ld a,(0cf60h)		;9e17   ; pajaroX
	ld e,a			;9e1a
	ld a,0e6h		;9e1b
	cp e			;9e1d
	jp nz,pajaros_vuelan		;9e1e   ; IF pajaroX <> 230 GOTO pajaros_vuelan
	ld a,000h		;9e21
	ld (0ceb6h),a		;9e23   ; pajaro = 0
	ret			;9e26   ; RETURN
pajaros_vuelan:
	ld hl,07f89h		;9e27   ; animPajaro
	ld bc,(0ceb6h)		;9e2a   ; pajaro
	add hl,bc			;9e2e
	ld l,(hl)			;9e2f
	ld h,000h		;9e30
	ld (0cee0h),hl		;9e32   ; dibujo = PEEK(&animPajaro + pajaro)
	ld a,(0ceb6h)		;9e35   ; pajaro
	ld c,001h		;9e38
	add a,c			;9e3a
	ld (0ceb6h),a		;9e3b   ; pajaro = pajaro + 1
	ld a,(0ceb6h)		;9e3e   ; pajaro
	ld e,a			;9e41
	ld a,00ah		;9e42
	cp e			;9e44
	jp nz,pajaros_chocan		;9e45   ; IF pajaro <> 10 GOTO pajaros_chocan
	ld a,001h		;9e48
	ld (0ceb6h),a		;9e4a   ; pajaro = 1
pajaros_chocan:
	ld hl,00016h		;9e4d
	ld (0d0a0h),hl		;9e50   ; alto = 22
	ld hl,00008h		;9e53
	ld (0d0a2h),hl		;9e56   ; ancho = 8
	ld hl,0d098h		;9e59   ; parY
	ex de,hl			;9e5c
	ld a,(0cef2h)		;9e5d   ; pajaroY
	ld (de),a			;9e60   ; POKE 0xD098 (parY), pajaroY
	inc de			;9e61
	ld a,(0cf60h)		;9e62   ; pajaroX
	ld (de),a			;9e65   ; POKE 0xD099 (parX), pajaroX
	call mata_si_toca		;9e66   ; GOSUB mata_si_toca
	ld hl,0de1dh		;9e69
	ex de,hl			;9e6c
	ld a,(0cef2h)		;9e6d   ; pajaroY
	ld (de),a			;9e70   ; POKE 0xDE1D, pajaroY
	inc de			;9e71
	ld a,(0cf60h)		;9e72   ; pajaroX
	ld (de),a			;9e75   ; POKE 0xDE1E, pajaroX
	ld a,(0cef2h)		;9e76   ; pajaroY
	ld (0cee4h),a		;9e79   ; pintaY = pajaroY
	ld a,(0cf60h)		;9e7c   ; pajaroX
	ld (0cee8h),a		;9e7f   ; pintaX = pajaroX
	ld hl,0ab5ah		;9e82   ; op_guarda_color
	ex de,hl			;9e85
	ld a,0fdh		;9e86
	ld (de),a			;9e88   ; POKE 0xAB5A (op_guarda_color), 253
	ld hl,0d1bch		;9e89   ; color
	ex de,hl			;9e8c
	ld a,0a1h		;9e8d
	ld (de),a			;9e8f   ; POKE 0xD1BC (color), 161
	call pinta_dibujo		;9e90   ; GOSUB pinta_dibujo
	ld a,(0cf62h)		;9e93   ; dos_pajaros
	or a			;9e96
	jp nz,pajaros_segundo		;9e97   ; IF dos_pajaros <> 0 GOTO pajaros_segundo
	ret			;9e9a   ; RETURN
pajaros_segundo:
	ld a,(0cef2h)		;9e9b   ; pajaroY
	ld c,018h		;9e9e
	sub c			;9ea0
	ld (0cee4h),a		;9ea1   ; pintaY = pajaroY - 24
	ld a,(0cf60h)		;9ea4   ; pajaroX
	ld c,010h		;9ea7
	add a,c			;9ea9
	ld (0cee8h),a		;9eaa   ; pintaX = pajaroX + 16
	ld hl,0ab5ah		;9ead   ; op_guarda_color
	ex de,hl			;9eb0
	ld a,0fdh		;9eb1
	ld (de),a			;9eb3   ; POKE 0xAB5A (op_guarda_color), 253
	ld hl,0d1bch		;9eb4   ; color
	ex de,hl			;9eb7
	ld a,0a1h		;9eb8
	ld (de),a			;9eba   ; POKE 0xD1BC (color), 161
	jp pinta_dibujo		;9ebb   ; GOTO pinta_dibujo
saca_pajaro:
	ld a,(0cea8h)		;9ebe   ; solXvista
	ld e,a			;9ec1
	ld a,02ch		;9ec2
	cp e			;9ec4
	jp nc,saca_pajaro_2		;9ec5   ; IF solXvista <= 44 GOTO saca_pajaro_2
	ret			;9ec8   ; RETURN
saca_pajaro_2:
	ld a,(0ceb6h)		;9ec9   ; pajaro
	or a			;9ecc
	jp z,saca_pajaro_3		;9ecd   ; IF pajaro = 0 GOTO saca_pajaro_3
	ret			;9ed0   ; RETURN
saca_pajaro_3:
	ld a,(0ced6h)		;9ed1   ; salto
	or a			;9ed4
	jp z,saca_pajaro_sortea		;9ed5   ; IF salto = 0 GOTO saca_pajaro_sortea
	ret			;9ed8   ; RETURN
saca_pajaro_sortea:
	call sortea		;9ed9   ; GOSUB sortea
	ld a,(0cedch)		;9edc   ; azar
	ld e,a			;9edf
	ld a,0e6h		;9ee0
	cp e			;9ee2
	jp c,pajaro_nuevo		;9ee3   ; IF azar > 230 GOTO pajaro_nuevo
	ret			;9ee6   ; RETURN
pajaro_nuevo:
	ld a,03dh		;9ee7
	ld (0cf60h),a		;9ee9   ; pajaroX = 61
	ld a,(0cea6h)		;9eec   ; solY
	ld c,00eh		;9eef
	sub c			;9ef1
	ld (0cef2h),a		;9ef2   ; pajaroY = solY - 14
	ld a,001h		;9ef5
	ld (0ceb6h),a		;9ef7   ; pajaro = 1
	ld a,000h		;9efa
	ld (0cf62h),a		;9efc   ; dos_pajaros = 0
	ld a,(0cedch)		;9eff   ; azar
	ld e,a			;9f02
	ld a,0f0h		;9f03
	cp e			;9f05
	jp nc,pajaro_nuevo_fin		;9f06   ; IF azar <= 240 GOTO pajaro_nuevo_fin
	ld a,001h		;9f09
	ld (0cf62h),a		;9f0b   ; dos_pajaros = 1
pajaro_nuevo_fin:
	ret			;9f0e   ; RETURN
pinta_dibujo:
	ld hl,0d098h		;9f0f   ; parY
	ex de,hl			;9f12
	ld a,(0cee4h)		;9f13   ; pintaY
	ld (de),a			;9f16   ; POKE 0xD098 (parY), pintaY
	inc de			;9f17
	ld a,(0cee8h)		;9f18   ; pintaX
	ld (de),a			;9f1b   ; POKE 0xD099 (parX), pintaX
	call busca_dibujo		;9f1c   ; GOSUB busca_dibujo
	call 0a988h		;9f1f   ; GOSUB v_pinta_dibujo
	ld hl,0ab5ah		;9f22   ; op_guarda_color
	ex de,hl			;9f25
	ld a,0c9h		;9f26
	ld (de),a			;9f28   ; POKE 0xAB5A (op_guarda_color), 201
	ret			;9f29   ; RETURN
busca_dibujo:
	ld hl,(0cee0h)		;9f2a   ; dibujo
	ld bc,06d14h		;9f2d   ; dibujos
	add hl,bc			;9f30
	ld a,(hl)			;9f31
	inc hl			;9f32
	ld h,(hl)			;9f33
	ld l,a			;9f34
	ld bc,04da4h		;9f35   ; baseDibujos
	add hl,bc			;9f38
	ld (0d09ah),hl		;9f39   ; parPuntero = DEEK(dibujo + &dibujos) + &baseDibujos
	ret			;9f3c   ; RETURN

; ----------------------------------------------------------------------
; ===== LAS ESCALAS =====
; ----------------------------------------------------------------------
mira_escala:
	ld a,(0cef0h)		;9f3d   ; choque
	ld e,a			;9f40
	ld a,005h		;9f41
	cp e			;9f43
	jp nz,no_hay_escala		;9f44   ; IF choque <> 5 GOTO no_hay_escala
	ld a,(0cf02h)		;9f47   ; choqueY
	ld c,008h		;9f4a
	add a,c			;9f4c
	ld e,a			;9f4d
	ld a,(0cea6h)		;9f4e   ; solY
	cp e			;9f51
	jp c,no_hay_escala		;9f52   ; IF solY < choqueY + 8 GOTO no_hay_escala
	jp agarra_escala		;9f55   ; GOTO agarra_escala
no_hay_escala:
	ld a,008h		;9f58
	ld (0ced6h),a		;9f5a   ; salto = 8
	jp empieza_salto		;9f5d   ; GOTO empieza_salto
agarra_escala:
	ld a,(0cf22h)		;9f60   ; choqueX
	ld c,001h		;9f63
	sub c			;9f65
	ld (0cebeh),a		;9f66   ; solX = choqueX - 1
	ld a,048h		;9f69
	ld (0cec8h),a		;9f6b   ; dibujoSol = 72
	ld a,001h		;9f6e
	ld (0cef4h),a		;9f70   ; en_escala = 1
	call levanta		;9f73   ; GOSUB levanta
en_la_escala:
	ld a,(0cef8h)		;9f76   ; direccion
	ld e,a			;9f79
	ld a,003h		;9f7a
	cp e			;9f7c
	jp nz,escala_abajo		;9f7d   ; IF direccion <> 3 GOTO escala_abajo
	call tope_de_arriba		;9f80   ; GOSUB tope_de_arriba
	ld a,(0cf64h)		;9f83   ; puede_subir
	or a			;9f86
	jp nz,escala_abajo		;9f87   ; IF puede_subir <> 0 GOTO escala_abajo
	ld a,(0cea6h)		;9f8a   ; solY
	ld c,004h		;9f8d
	sub c			;9f8f
	ld (0cea6h),a		;9f90   ; solY = solY - 4
	call escala_dibujo		;9f93   ; GOSUB escala_dibujo
escala_abajo:
	ld a,(0cef8h)		;9f96   ; direccion
	ld e,a			;9f99
	ld a,005h		;9f9a
	cp e			;9f9c
	jp nz,escala_lados		;9f9d   ; IF direccion <> 5 GOTO escala_lados
	call tope_de_abajo		;9fa0   ; GOSUB tope_de_abajo
	ld a,(0cf64h)		;9fa3   ; puede_subir
	or a			;9fa6
	jp nz,escala_lados		;9fa7   ; IF puede_subir <> 0 GOTO escala_lados
	ld a,(0cea6h)		;9faa   ; solY
	ld c,004h		;9fad
	add a,c			;9faf
	ld (0cea6h),a		;9fb0   ; solY = solY + 4
	call escala_dibujo		;9fb3   ; GOSUB escala_dibujo
escala_lados:
	ld a,002h		;9fb6
	ld (0cf18h),a		;9fb8   ; finTeclas = 2
	call lee_direccion_n		;9fbb   ; GOSUB lee_direccion_n
	ld a,(0cef8h)		;9fbe   ; direccion
	ld e,a			;9fc1
	ld a,002h		;9fc2
	cp e			;9fc4
	jp c,escala_pinta		;9fc5   ; IF direccion > 2 GOTO escala_pinta
	ld a,(0cef8h)		;9fc8   ; direccion
	or a			;9fcb
	jp z,escala_pinta		;9fcc   ; IF direccion = 0 GOTO escala_pinta
	ld a,(0cea6h)		;9fcf   ; solY
	ld e,a			;9fd2
	ld a,040h		;9fd3
	cp e			;9fd5
	jp nz,escala_pinta		;9fd6   ; IF solY <> 64 GOTO escala_pinta
	ld a,(0ceb0h)		;9fd9   ; sala
	ld e,a			;9fdc
	ld a,01ch		;9fdd
	cp e			;9fdf
	jp z,escala_pinta		;9fe0   ; IF sala = 28 GOTO escala_pinta
	call anda_segun_tecla		;9fe3   ; GOSUB anda_segun_tecla
escala_pinta:
	jp pinta_soldado		;9fe6   ; GOTO pinta_soldado
escala_dibujo:
	ld a,(0cec8h)		;9fe9   ; dibujoSol
	ld e,a			;9fec
	ld a,048h		;9fed
	cp e			;9fef
	jp nz,escala_dibujo_2		;9ff0   ; IF dibujoSol <> 72 GOTO escala_dibujo_2
	ld a,04ah		;9ff3
	ld (0cec8h),a		;9ff5   ; dibujoSol = 74
	ret			;9ff8   ; RETURN
escala_dibujo_2:
	ld a,048h		;9ff9
	ld (0cec8h),a		;9ffb   ; dibujoSol = 72
	ret			;9ffe   ; RETURN
anda_segun_tecla:
	call mira_hacia		;9fff   ; GOSUB mira_hacia
	ld a,(0cef8h)		;a002   ; direccion
	ld e,a			;a005
	ld a,002h		;a006
	cp e			;a008
	jp c,anda_segun_tecla_fin		;a009   ; IF direccion > 2 GOTO anda_segun_tecla_fin
	jp da_un_paso		;a00c   ; GOTO da_un_paso
anda_segun_tecla_fin:
	ret			;a00f   ; RETURN
mira_hacia:
	ld a,(0cef8h)		;a010   ; direccion
	ld e,a			;a013
	ld a,001h		;a014
	cp e			;a016
	jp nz,mira_a_la_izquierda		;a017   ; IF direccion <> 1 GOTO mira_a_la_izquierda
	ld a,000h		;a01a
	ld (0ceech),a		;a01c   ; mira_izq = 0
mira_a_la_izquierda:
	ld a,(0cef8h)		;a01f   ; direccion
	ld e,a			;a022
	ld a,002h		;a023
	cp e			;a025
	jp nz,mira_hacia_fin		;a026   ; IF direccion <> 2 GOTO mira_hacia_fin
	ld a,001h		;a029
	ld (0ceech),a		;a02b   ; mira_izq = 1
mira_hacia_fin:
	ret			;a02e   ; RETURN
da_un_paso:
	ld a,(0cf00h)		;a02f   ; pasoSol
	ld c,001h		;a032
	add a,c			;a034
	ld (0cf00h),a		;a035   ; pasoSol = pasoSol + 1
	ld a,000h		;a038
	ld (0cef4h),a		;a03a   ; en_escala = 0
	jp anda		;a03d   ; GOTO anda

; ----------------------------------------------------------------------
; DATOS resto_a040: Un RETURN suelto
;   0xa040..0xa041  (1 bytes)
DATA_resto_a040:
	defb 0c9h	; a040

; ======================================================================
; CODIGO 0xa041..0xa878  (2103 bytes)
; ======================================================================


tope_de_arriba:
	ld a,000h		;a041
	ld (0cf64h),a		;a043   ; puede_subir = 0
	ld a,(0cea6h)		;a046   ; solY
	ld e,a			;a049
	ld a,(0cf02h)		;a04a   ; choqueY
	cp e			;a04d
	jp c,tope_de_arriba_fin		;a04e   ; IF choqueY < solY GOTO tope_de_arriba_fin
	ld a,001h		;a051
	ld (0cf64h),a		;a053   ; puede_subir = 1
	ld a,(0cea6h)		;a056   ; solY
	ld e,a			;a059
	ld a,03ch		;a05a
	cp e			;a05c
	jp c,tope_de_arriba_fin		;a05d   ; IF solY > 60 GOTO tope_de_arriba_fin
	ld a,000h		;a060
	ld (0cf64h),a		;a062   ; puede_subir = 0
tope_de_arriba_fin:
	ret			;a065   ; RETURN
tope_de_abajo:
	ld a,000h		;a066
	ld (0cf64h),a		;a068   ; puede_subir = 0
	ld a,(0cea6h)		;a06b   ; solY
	ld c,024h		;a06e
	add a,c			;a070
	ld e,a			;a071
	ld a,(0cf02h)		;a072   ; choqueY
	ld hl,0cf24h		;a075   ; choqueAlto
	ld c,(hl)			;a078
	add a,c			;a079
	cp e			;a07a
	jp nc,tope_de_abajo_fin		;a07b   ; IF choqueY + choqueAlto >= solY + 36 GOTO tope_de_abajo_fin
	ld a,001h		;a07e
	ld (0cf64h),a		;a080   ; puede_subir = 1
	ld a,(0cea6h)		;a083   ; solY
	ld e,a			;a086
	ld a,040h		;a087
	cp e			;a089
	jp nc,tope_de_abajo_fin		;a08a   ; IF solY <= 64 GOTO tope_de_abajo_fin
	ld a,000h		;a08d
	ld (0cf64h),a		;a08f   ; puede_subir = 0
tope_de_abajo_fin:
	ret			;a092   ; RETURN
baja_o_se_agacha:
	ld a,(0cef0h)		;a093   ; choque
	ld e,a			;a096
	ld a,005h		;a097
	cp e			;a099
	jp nz,se_agacha		;a09a   ; IF choque <> 5 GOTO se_agacha
	ld a,(0cf02h)		;a09d   ; choqueY
	ld e,a			;a0a0
	ld a,03ch		;a0a1
	cp e			;a0a3
	jp nc,se_agacha		;a0a4   ; IF choqueY <= 60 GOTO se_agacha
	jp agarra_escala		;a0a7   ; GOTO agarra_escala
se_agacha:
	ld a,(0cefeh)		;a0aa   ; agachado
	or a			;a0ad
	jp nz,agachado_pinta		;a0ae   ; IF agachado <> 0 GOTO agachado_pinta
	ld a,(0cea6h)		;a0b1   ; solY
	ld c,008h		;a0b4
	add a,c			;a0b6
	ld (0cea6h),a		;a0b7   ; solY = solY + 8
	ld a,001h		;a0ba
	ld (0cefeh),a		;a0bc   ; agachado = 1
agachado_pinta:
	ld hl,0002ch		;a0bf
	ld (0cec8h),hl		;a0c2   ; dibujoSol = 44
	ld a,(0ceech)		;a0c5   ; mira_izq
	or a			;a0c8
	jp nz,agachado_lados		;a0c9   ; IF mira_izq <> 0 GOTO agachado_lados
	ld hl,0002eh		;a0cc
	ld (0cec8h),hl		;a0cf   ; dibujoSol = 46
agachado_lados:
	call pinta_soldado		;a0d2   ; GOSUB pinta_soldado
	ld a,002h		;a0d5
	ld (0cf18h),a		;a0d7   ; finTeclas = 2
	call lee_direccion_n		;a0da   ; GOSUB lee_direccion_n
	call mira_hacia		;a0dd   ; GOSUB mira_hacia
	ret			;a0e0   ; RETURN

; ----------------------------------------------------------------------
; En las salas 0-7, si no hay ningun bloque debajo, el soldado se hunde. En la 7, solo hasta la columna 31
; ----------------------------------------------------------------------
mira_el_suelo:
	call choca_soldado		;a0e1   ; GOSUB choca_soldado
	ld a,(0ced6h)		;a0e4   ; salto
	or a			;a0e7
	jp nz,mira_el_suelo_7		;a0e8   ; IF salto <> 0 GOTO mira_el_suelo_7
	ld a,(0cef0h)		;a0eb   ; choque
	or a			;a0ee
	jp nz,mira_el_suelo_7		;a0ef   ; IF choque <> 0 GOTO mira_el_suelo_7
	ld a,(0ceb0h)		;a0f2   ; sala
	ld e,a			;a0f5
	ld a,007h		;a0f6
	cp e			;a0f8
	jp c,mira_el_suelo_7		;a0f9   ; IF sala > 7 GOTO mira_el_suelo_7
	ld hl,00001h		;a0fc
	ld (0ceaah),hl		;a0ff   ; cayendo = 1
	ld a,(0cebeh)		;a102   ; solX
	ld (0cf66h),a		;a105   ; hoyoX = solX
	ld a,(0cea6h)		;a108   ; solY
	ld c,01ah		;a10b
	add a,c			;a10d
	ld (0cf68h),a		;a10e   ; hoyoY = solY + 26
mira_el_suelo_7:
	ld a,(0ceb0h)		;a111   ; sala
	ld e,a			;a114
	ld a,007h		;a115
	cp e			;a117
	jp nz,mira_el_suelo_fin		;a118   ; IF sala <> 7 GOTO mira_el_suelo_fin
	ld a,(0cebeh)		;a11b   ; solX
	ld e,a			;a11e
	ld a,01fh		;a11f
	cp e			;a121
	jp nc,mira_el_suelo_fin		;a122   ; IF solX <= 31 GOTO mira_el_suelo_fin
	ld a,000h		;a125
	ld (0ceaah),a		;a127   ; cayendo = 0
mira_el_suelo_fin:
	ret			;a12a   ; RETURN
se_hunde:
	ld a,(0ceaah)		;a12b   ; cayendo
	ld c,001h		;a12e
	add a,c			;a130
	ld (0ceaah),a		;a131   ; cayendo = cayendo + 1
	ld a,(0ceaah)		;a134   ; cayendo
	ld e,a			;a137
	ld a,008h		;a138
	cp e			;a13a
	jp nc,se_hunde_dibujo		;a13b   ; IF cayendo <= 8 GOTO se_hunde_dibujo
	ld hl,00000h		;a13e
	ld (0ceaah),hl		;a141   ; cayendo = 0
	ld a,006h		;a144
	ld (0cedeh),a		;a146   ; muriendo = 6
	ret			;a149   ; RETURN
se_hunde_dibujo:
	ld hl,0003eh		;a14a
	ld (0cec8h),hl		;a14d   ; dibujoSol = 62
	ld a,(0ceech)		;a150   ; mira_izq
	or a			;a153
	jp nz,se_hunde_pinta		;a154   ; IF mira_izq <> 0 GOTO se_hunde_pinta
	ld hl,00044h		;a157
	ld (0cec8h),hl		;a15a   ; dibujoSol = 68
se_hunde_pinta:
	ld a,(0ceaah)		;a15d   ; cayendo
	ld c,004h		;a160
	call 0d16fh		;a162
	ld hl,0cea6h		;a165   ; solY
	ld c,(hl)			;a168
	add a,c			;a169
	ld c,004h		;a16a
	add a,c			;a16c
	ld (0cf6ah),a		;a16d   ; hundeY = (cayendo) * 4 + solY + 4
	ld a,008h		;a170
	ld hl,0ceaah		;a172   ; cayendo
	ld c,(hl)			;a175
	sub c			;a176
	ld c,004h		;a177
	call 0d16fh		;a179
	ld (0cf6ch),a		;a17c   ; hundeAlto = (8 - cayendo) * 4
	ld hl,0a994h		;a17f   ; recorte
	ex de,hl			;a182
	ld a,(0cf6ch)		;a183   ; hundeAlto
	ld (de),a			;a186   ; POKE 0xA994 (recorte), hundeAlto
	inc de			;a187
	ld a,006h		;a188
	ld (de),a			;a18a   ; POKE 0xA995, 6
	ld hl,0d098h		;a18b   ; parY
	ex de,hl			;a18e
	ld a,(0cf6ah)		;a18f   ; hundeY
	ld (de),a			;a192   ; POKE 0xD098 (parY), hundeY
	inc de			;a193
	ld a,(0cebeh)		;a194   ; solX
	ld (de),a			;a197   ; POKE 0xD099 (parX), solX
	ld hl,(0cec8h)		;a198   ; dibujoSol
	ld bc,06d14h		;a19b   ; dibujos
	add hl,bc			;a19e
	ld a,(hl)			;a19f
	inc hl			;a1a0
	ld h,(hl)			;a1a1
	ld l,a			;a1a2
	ld bc,04da4h		;a1a3   ; baseDibujos
	add hl,bc			;a1a6
	ld bc,00002h		;a1a7
	add hl,bc			;a1aa
	ld (0d09ah),hl		;a1ab   ; parPuntero = DEEK(dibujoSol + &dibujos) + &baseDibujos + 2
	call 0a98bh		;a1ae   ; GOSUB v_pinta_recortado
	ld hl,00032h		;a1b1
	ld (0cee0h),hl		;a1b4   ; dibujo = 50
	ld a,(0ceaah)		;a1b7   ; cayendo
	ld e,a			;a1ba
	ld a,007h		;a1bb
	cp e			;a1bd
	jp nc,se_hunde_agua		;a1be   ; IF cayendo <= 7 GOTO se_hunde_agua
	ld a,034h		;a1c1
	ld (0cee0h),a		;a1c3   ; dibujo = 52
se_hunde_agua:
	ld a,(0cf68h)		;a1c6   ; hoyoY
	ld (0cee4h),a		;a1c9   ; pintaY = hoyoY
	ld a,(0cf66h)		;a1cc   ; hoyoX
	ld (0cee8h),a		;a1cf   ; pintaX = hoyoX
	call pinta_dibujo		;a1d2   ; GOSUB pinta_dibujo
	ret			;a1d5   ; RETURN

; ----------------------------------------------------------------------
; ===== DE UNA SALA A OTRA =====
; Por la derecha, sala + 1; por la izquierda, sala - 1. De la 20 en adelante, tambien por arriba (sala - 4) y por abajo (sala + 4).
; De la 19 se pasa a la 28 subiendo por la columna 42, que es la entrada del cuartel
; ----------------------------------------------------------------------
cambia_sala:
	ld a,(0ceb0h)		;a1d6   ; sala
	ld e,a			;a1d9
	ld a,013h		;a1da
	cp e			;a1dc
	jp nz,cambia_sala_19		;a1dd   ; IF sala <> 19 GOTO cambia_sala_19
	ld a,(0cebeh)		;a1e0   ; solX
	ld e,a			;a1e3
	ld a,02ah		;a1e4
	cp e			;a1e6
	jp nz,cambia_sala_19		;a1e7   ; IF solX <> 42 GOTO cambia_sala_19
	ld a,0fdh		;a1ea
	ld (0cebeh),a		;a1ec   ; solX = 253
	ld a,040h		;a1ef
	ld (0cea6h),a		;a1f1   ; solY = 64
	ld a,01ch		;a1f4
	ld (0ceb0h),a		;a1f6   ; sala = 28
	jp entra_en_sala		;a1f9   ; GOTO entra_en_sala
cambia_sala_19:
	ld a,(0ceb0h)		;a1fc   ; sala
	ld (0cec2h),a		;a1ff   ; salaAntes = sala
	ld a,(0ceb0h)		;a202   ; sala
	ld e,a			;a205
	ld a,013h		;a206
	cp e			;a208
	jp nz,cambia_sala_derecha		;a209   ; IF sala <> 19 GOTO cambia_sala_derecha
	ld a,(0cebeh)		;a20c   ; solX
	ld e,a			;a20f
	ld a,02ah		;a210
	cp e			;a212
	jp nz,cambia_sala_derecha		;a213   ; IF solX <> 42 GOTO cambia_sala_derecha
	ld a,0fdh		;a216
	ld (0cebeh),a		;a218   ; solX = 253
	ld a,040h		;a21b
	ld (0cea6h),a		;a21d   ; solY = 64
	ld a,01ch		;a220
	ld (0ceb0h),a		;a222   ; sala = 28
	jp entra_en_sala		;a225   ; GOTO entra_en_sala
cambia_sala_derecha:
	ld a,(0cebeh)		;a228   ; solX
	ld e,a			;a22b
	ld a,039h		;a22c
	cp e			;a22e
	jp nc,cambia_sala_izquierda		;a22f   ; IF solX <= 57 GOTO cambia_sala_izquierda
	ld a,(0cebeh)		;a232   ; solX
	ld e,a			;a235
	ld a,080h		;a236
	cp e			;a238
	jp c,cambia_sala_izquierda		;a239   ; IF solX > 128 GOTO cambia_sala_izquierda
	ld a,(0ceb0h)		;a23c   ; sala
	ld c,001h		;a23f
	add a,c			;a241
	ld (0ceb0h),a		;a242   ; sala = sala + 1
	ld a,0fdh		;a245
	ld (0cebeh),a		;a247   ; solX = 253
	call entra_en_sala		;a24a   ; GOSUB entra_en_sala
cambia_sala_izquierda:
	ld a,(0cebeh)		;a24d   ; solX
	ld e,a			;a250
	ld a,0fch		;a251
	cp e			;a253
	jp c,cambia_sala_alto		;a254   ; IF solX > 252 GOTO cambia_sala_alto
	ld a,(0cebeh)		;a257   ; solX
	ld e,a			;a25a
	ld a,080h		;a25b
	cp e			;a25d
	jp nc,cambia_sala_alto		;a25e   ; IF solX <= 128 GOTO cambia_sala_alto
	ld a,(0ceb0h)		;a261   ; sala
	ld c,001h		;a264
	sub c			;a266
	ld (0ceb0h),a		;a267   ; sala = sala - 1
	ld a,038h		;a26a
	ld (0cebeh),a		;a26c   ; solX = 56
	call vuelve_a_la_19		;a26f   ; GOSUB vuelve_a_la_19
	call entra_en_sala		;a272   ; GOSUB entra_en_sala
cambia_sala_alto:
	ld a,(0ceb0h)		;a275   ; sala
	ld e,a			;a278
	ld a,013h		;a279
	cp e			;a27b
	jp c,cambia_sala_arriba		;a27c   ; IF sala > 19 GOTO cambia_sala_arriba
	ret			;a27f   ; RETURN
cambia_sala_arriba:
	ld a,(0cea6h)		;a280   ; solY
	ld e,a			;a283
	ld a,0f0h		;a284
	cp e			;a286
	jp c,cambia_sala_abajo		;a287   ; IF solY > 240 GOTO cambia_sala_abajo
	ld a,(0cea6h)		;a28a   ; solY
	ld e,a			;a28d
	ld a,080h		;a28e
	cp e			;a290
	jp nc,cambia_sala_abajo		;a291   ; IF solY <= 128 GOTO cambia_sala_abajo
	ld a,(0ceb0h)		;a294   ; sala
	ld c,004h		;a297
	sub c			;a299
	ld (0ceb0h),a		;a29a   ; sala = sala - 4
	ld a,060h		;a29d
	ld (0cea6h),a		;a29f   ; solY = 96
	call entra_en_sala		;a2a2   ; GOSUB entra_en_sala
cambia_sala_abajo:
	ld a,(0cea6h)		;a2a5   ; solY
	ld e,a			;a2a8
	ld a,064h		;a2a9
	cp e			;a2ab
	jp nc,cambia_sala_fin		;a2ac   ; IF solY <= 100 GOTO cambia_sala_fin
	ld a,(0cea6h)		;a2af   ; solY
	ld e,a			;a2b2
	ld a,080h		;a2b3
	cp e			;a2b5
	jp c,cambia_sala_fin		;a2b6   ; IF solY > 128 GOTO cambia_sala_fin
	ld a,(0ceb0h)		;a2b9   ; sala
	ld c,004h		;a2bc
	add a,c			;a2be
	ld (0ceb0h),a		;a2bf   ; sala = sala + 4
	ld a,0f4h		;a2c2
	ld (0cea6h),a		;a2c4   ; solY = 244
	call entra_en_sala		;a2c7   ; GOSUB entra_en_sala
cambia_sala_fin:
	ret			;a2ca   ; RETURN
vuelve_a_la_19:
	ld a,(0ceb0h)		;a2cb   ; sala
	ld e,a			;a2ce
	ld a,01bh		;a2cf
	cp e			;a2d1
	jp nz,vuelve_a_la_19_fin		;a2d2   ; IF sala <> 27 GOTO vuelve_a_la_19_fin
	ld a,013h		;a2d5
	ld (0ceb0h),a		;a2d7   ; sala = 19
	ld a,029h		;a2da
	ld (0cebeh),a		;a2dc   ; solX = 41
	ld a,048h		;a2df
	ld (0cea6h),a		;a2e1   ; solY = 72
	ld a,000h		;a2e4
	ld (0ced6h),a		;a2e6   ; salto = 0
vuelve_a_la_19_fin:
	ret			;a2e9   ; RETURN

; ----------------------------------------------------------------------
; Al entrar en la sala 8 con la fase en 5, y en la 28 con la fase en 6, fase completada
; ----------------------------------------------------------------------
entra_en_sala:
	ld a,(0ceb0h)		;a2ea   ; sala
	ld e,a			;a2ed
	ld a,008h		;a2ee
	cp e			;a2f0
	jp nz,entra_en_sala_28		;a2f1   ; IF sala <> 8 GOTO entra_en_sala_28
	ld a,(0cec4h)		;a2f4   ; fase
	ld e,a			;a2f7
	ld a,005h		;a2f8
	cp e			;a2fa
	jp nz,entra_en_sala_28		;a2fb   ; IF fase <> 5 GOTO entra_en_sala_28
	call fase_completada		;a2fe   ; GOSUB fase_completada
	ld hl,00000h		;a301
	ld (0ced6h),hl		;a304   ; salto = 0
	ld a,048h		;a307
	ld (0cea6h),a		;a309   ; solY = 72
entra_en_sala_28:
	ld a,(0ceb0h)		;a30c   ; sala
	ld e,a			;a30f
	ld a,01ch		;a310
	cp e			;a312
	jp nz,entra_en_sala_nueva		;a313   ; IF sala <> 28 GOTO entra_en_sala_nueva
	ld a,(0cec4h)		;a316   ; fase
	ld e,a			;a319
	ld a,006h		;a31a
	cp e			;a31c
	jp nz,entra_en_sala_nueva		;a31d   ; IF fase <> 6 GOTO entra_en_sala_nueva
	call fase_completada		;a320   ; GOSUB fase_completada
entra_en_sala_nueva:
	ld a,(0cec2h)		;a323   ; salaAntes
	ld e,a			;a326
	ld a,(0ceb0h)		;a327   ; sala
	cp e			;a32a
	jp z,entra_en_sala_fin		;a32b   ; IF sala = salaAntes GOTO entra_en_sala_fin
	call monta_sala		;a32e   ; GOSUB monta_sala
	ld a,(0cec2h)		;a331   ; salaAntes
	ld (0cf6eh),a		;a334   ; salaUltima = salaAntes
entra_en_sala_fin:
	jp pinta_fase		;a337   ; GOTO pinta_fase
sale_por_puerta:
	ld hl,(0ceb0h)		;a33a   ; sala
	ld bc,00003h		;a33d
	call 0d16ch		;a340
	ld bc,07ef4h		;a343
	add hl,bc			;a346
	ld (0cf32h),hl		;a347   ; pPuesto = (sala) * 3 + 0x7EF4
	ld hl,(0cf32h)		;a34a   ; pPuesto
	ex de,hl			;a34d
	ld a,00eh		;a34e
	ld (de),a			;a350   ; POKE pPuesto, 14
	ld a,004h		;a351
	ld (0cea4h),a		;a353   ; saliendo = 4
	ld a,000h		;a356
	ld (0ceech),a		;a358   ; mira_izq = 0
	ld a,(0cebeh)		;a35b   ; solX
	ld e,a			;a35e
	ld a,01dh		;a35f
	cp e			;a361
	jp nc,sale_por_puerta_2		;a362   ; IF solX <= 29 GOTO sale_por_puerta_2
	ld a,001h		;a365
	ld (0ceech),a		;a367   ; mira_izq = 1
sale_por_puerta_2:
	jp entra_en_sala		;a36a   ; GOTO entra_en_sala
saliendo_paso:
	call elige_dibujo		;a36d   ; GOSUB elige_dibujo
	call pinta_soldado		;a370   ; GOSUB pinta_soldado
	ld a,(0cea4h)		;a373   ; saliendo
	ld e,a			;a376
	ld a,001h		;a377
	cp e			;a379
	jp nz,saliendo_puerta		;a37a   ; IF saliendo <> 1 GOTO saliendo_puerta
	call anda		;a37d   ; GOSUB anda
saliendo_puerta:
	call puesto_de_sala		;a380   ; GOSUB puesto_de_sala
	ld a,(0cea4h)		;a383   ; saliendo
	ld c,001h		;a386
	sub c			;a388
	ld (0cea4h),a		;a389   ; saliendo = saliendo - 1
	ret			;a38c   ; RETURN
saliendo_mira:
	ld a,(0cea4h)		;a38d   ; saliendo
	or a			;a390
	jp z,saliendo_mira_fin		;a391   ; IF saliendo = 0 GOTO saliendo_mira_fin
	jp saliendo_paso		;a394   ; GOTO saliendo_paso
saliendo_mira_fin:
	ret			;a397   ; RETURN

; ----------------------------------------------------------------------
; ===== EL DIBUJO DE LA SALA =====
; Cada sala es una lista de ordenes: pieza, columna, linea y clase de choque. Con 252 o 254 en el cuarto byte siguen dos mas: las
; veces que se repite (hacia la derecha o hacia abajo) y la clase. Cada orden con clase mete un bloque en la lista de choques.
; ----------------------------------------------------------------------
monta_sala:
	call 0a991h		;a398   ; GOSUB v_deshace
	ld hl,0d1b4h		;a39b   ; aPantalla
	ex de,hl			;a39e
	ld a,001h		;a39f
	ld (de),a			;a3a1   ; POKE 0xD1B4 (aPantalla), 1
	ld a,000h		;a3a2
	ld (0cedeh),a		;a3a4   ; muriendo = 0
	ld hl,00000h		;a3a7
	ld (0cf70h),hl		;a3aa   ; pieza = 0
	ld a,000h		;a3ad
	ld (0cf2ch),a		;a3af   ; emboscada = 0
	ld a,000h		;a3b2
	ld (0ceb6h),a		;a3b4   ; pajaro = 0
	ld a,000h		;a3b7
	ld (0ceb4h),a		;a3b9   ; explosionGrande = 0
	ld a,000h		;a3bc
	ld (0ceb2h),a		;a3be   ; granadaEne = 0
	ld a,000h		;a3c1
	ld (0cebch),a		;a3c3   ; salaDestino = 0
	ld a,000h		;a3c6
	ld (0cf20h),a		;a3c8   ; pasoEne = 0
	ld a,001h		;a3cb
	ld (0cf36h),a		;a3cd   ; ritmoPuesto = 1
	ld a,000h		;a3d0
	ld (0cf72h),a		;a3d2   ; piezasComunes = 0
	call borra_ventana		;a3d5   ; GOSUB borra_ventana
	ld hl,(0ceb0h)		;a3d8   ; sala
	ld bc,00002h		;a3db
	call 0d16ch		;a3de
	ld bc,07dd7h		;a3e1   ; salas
	add hl,bc			;a3e4
	ld a,(hl)			;a3e5
	inc hl			;a3e6
	ld h,(hl)			;a3e7
	ld l,a			;a3e8
	ld bc,06fb3h		;a3e9   ; baseSalas
	add hl,bc			;a3ec
	ld (0cf74h),hl		;a3ed   ; pOrden = DEEK((sala) * 2 + &salas) + &baseSalas
	ld hl,0d2feh		;a3f0   ; op_copia_color
	ex de,hl			;a3f3
	ld a,0c9h		;a3f4
	ld (de),a			;a3f6   ; POKE 0xD2FE (op_copia_color), 201
	call borra_listas		;a3f7   ; GOSUB borra_listas
dibuja_ordenes:
	ld hl,(0cf74h)		;a3fa   ; pOrden
	ld a,(hl)			;a3fd
	ld c,001h		;a3fe
	sub c			;a400
	ld (0cf76h),a		;a401   ; ordenesQuedan = PEEK(pOrden) - 1
	ld hl,(0cf74h)		;a404   ; pOrden
	ld bc,00001h		;a407
	add hl,bc			;a40a
	ld (0cf74h),hl		;a40b   ; pOrden = pOrden + 1
	ld hl,07edeh		;a40e   ; choques
	ld (0cf78h),hl		;a411   ; pChoques = &choques
	ld hl,07edeh		;a414   ; choques
	ex de,hl			;a417
	ld a,0ffh		;a418
	ld (de),a			;a41a   ; POKE 0x7EDE (choques), 255
	ld a,(0cea6h)		;a41b   ; solY
	ld (0cecch),a		;a41e   ; copiaY = solY
	ld a,(0cebeh)		;a421   ; solX
	ld (0cf7ah),a		;a424   ; entraX = solX
	ld a,(0ced6h)		;a427   ; salto
	ld (0cf7ch),a		;a42a   ; entraSalto = salto
	ld a,(0ceech)		;a42d   ; mira_izq
	ld (0cf7eh),a		;a430   ; entraMira = mira_izq
	ld a,(0cef4h)		;a433   ; en_escala
	ld (0cf80h),a		;a436   ; entraEscala = en_escala
	ld a,(0cec8h)		;a439   ; dibujoSol
	ld (0cf82h),a		;a43c   ; entraDibujo = dibujoSol
	call dibuja_orden		;a43f   ; GOSUB dibuja_orden
	ld hl,0d1b4h		;a442   ; aPantalla
	ex de,hl			;a445
	ld a,000h		;a446
	ld (de),a			;a448   ; POKE 0xD1B4 (aPantalla), 0

; ----------------------------------------------------------------------
; Los soldados de la sala que se deja se guardan en 0xCFF8: si se vuelve a ella, siguen donde estaban
; ----------------------------------------------------------------------
	ld a,(0cf6eh)		;a449   ; salaUltima
	ld e,a			;a44c
	ld a,(0ceb0h)		;a44d   ; sala
	cp e			;a450
	jp nz,dibuja_ordenes_nueva		;a451   ; IF sala <> salaUltima GOTO dibuja_ordenes_nueva
	ld hl,0cff8h		;a454   ; soldadosFase
	ex de,hl			;a457
	ld hl,0cfd0h		;a458   ; soldados
	ld bc,00027h		;a45b
	ldir		;a45e   ; ed b0
	ld hl,0cfd0h		;a460   ; soldados
	ex de,hl			;a463
	ld hl,0d020h		;a464
	ld bc,00027h		;a467
	ldir		;a46a   ; ed b0
	ld hl,0d020h		;a46c
	ex de,hl			;a46f
	ld hl,0cff8h		;a470   ; soldadosFase
	ld bc,00027h		;a473
	ldir		;a476   ; ed b0
	ret			;a478   ; RETURN
dibuja_ordenes_nueva:
	call borra_soldados		;a479   ; GOSUB borra_soldados
	ret			;a47c   ; RETURN
dibuja_orden:
	ld hl,(0cf74h)		;a47d   ; pOrden
	ld a,(hl)			;a480
	ld (0cf70h),a		;a481   ; pieza = PEEK(pOrden)
	ld hl,(0cf74h)		;a484   ; pOrden
	ld bc,00001h		;a487
	add hl,bc			;a48a
	ld a,(hl)			;a48b
	ld (0cf84h),a		;a48c   ; piezaX = PEEK(pOrden + 1)
	ld hl,(0cf74h)		;a48f   ; pOrden
	ld bc,00002h		;a492
	add hl,bc			;a495
	ld a,(hl)			;a496
	ld (0cf86h),a		;a497   ; piezaY = PEEK(pOrden + 2)
	ld hl,(0cf74h)		;a49a   ; pOrden
	ld bc,00003h		;a49d
	add hl,bc			;a4a0
	ld a,(hl)			;a4a1
	ld (0cf88h),a		;a4a2   ; repite = PEEK(pOrden + 3)
	ld a,(0cf88h)		;a4a5   ; repite
	ld (0cf8ah),a		;a4a8   ; clasePieza = repite
	ld a,(0cf84h)		;a4ab   ; piezaX
	ld (0cf8ch),a		;a4ae   ; pieza0X = piezaX
	ld a,(0cf86h)		;a4b1   ; piezaY
	ld (0cf8eh),a		;a4b4   ; pieza0Y = piezaY
	ld a,(0cf88h)		;a4b7   ; repite
	ld e,a			;a4ba
	ld a,0fbh		;a4bb
	cp e			;a4bd
	jp nc,dibuja_orden_una		;a4be   ; IF repite <= 251 GOTO dibuja_orden_una
	ld hl,(0cf74h)		;a4c1   ; pOrden
	ld bc,00004h		;a4c4
	add hl,bc			;a4c7
	ld a,(hl)			;a4c8
	ld (0cf90h),a		;a4c9   ; veces = PEEK(pOrden + 4)
	ld hl,(0cf74h)		;a4cc   ; pOrden
	ld bc,00005h		;a4cf
	add hl,bc			;a4d2
	ld a,(hl)			;a4d3
	ld (0cf8ah),a		;a4d4   ; clasePieza = PEEK(pOrden + 5)
	jp dibuja_repite		;a4d7   ; GOTO dibuja_repite
dibuja_orden_una:
	call dibuja_pieza		;a4da   ; GOSUB dibuja_pieza
	ld a,(0cf84h)		;a4dd   ; piezaX
	ld hl,0d0a2h		;a4e0   ; ancho
	ld c,(hl)			;a4e3
	add a,c			;a4e4
	ld (0cf84h),a		;a4e5   ; piezaX = piezaX + ancho
	ld a,(0cf86h)		;a4e8   ; piezaY
	ld hl,0d0a0h		;a4eb   ; alto
	ld c,(hl)			;a4ee
	add a,c			;a4ef
	ld (0cf86h),a		;a4f0   ; piezaY = piezaY + alto
apunta_choque:
	ld a,(0cf84h)		;a4f3   ; piezaX
	ld hl,0cf8ch		;a4f6   ; pieza0X
	ld c,(hl)			;a4f9
	sub c			;a4fa
	ld (0cf92h),a		;a4fb   ; bloqueAncho = piezaX - pieza0X
	ld a,(0cf86h)		;a4fe   ; piezaY
	ld hl,0cf8eh		;a501   ; pieza0Y
	ld c,(hl)			;a504
	sub c			;a505
	ld (0cf94h),a		;a506   ; bloqueAlto = piezaY - pieza0Y
	ld a,(0cf94h)		;a509   ; bloqueAlto
	or a			;a50c
	jp nz,apunta_choque_2		;a50d   ; IF bloqueAlto <> 0 GOTO apunta_choque_2
	ld a,(0d0a0h)		;a510   ; alto
	ld (0cf94h),a		;a513   ; bloqueAlto = alto
apunta_choque_2:
	ld a,(0cf92h)		;a516   ; bloqueAncho
	or a			;a519
	jp nz,apunta_choque_3		;a51a   ; IF bloqueAncho <> 0 GOTO apunta_choque_3
	ld a,(0d0a2h)		;a51d   ; ancho
	ld (0cf92h),a		;a520   ; bloqueAncho = ancho
apunta_choque_3:
	ld a,(0cf8ah)		;a523   ; clasePieza
	or a			;a526
	jp z,dibuja_siguiente		;a527   ; IF clasePieza = 0 GOTO dibuja_siguiente
	ld hl,(0cf78h)		;a52a   ; pChoques
	ex de,hl			;a52d
	ld a,(0cf8ah)		;a52e   ; clasePieza
	ld (de),a			;a531   ; POKE pChoques, clasePieza
	inc de			;a532
	ld a,(0cf8eh)		;a533   ; pieza0Y
	ld (de),a			;a536   ; POKE pChoques + 1, pieza0Y
	inc de			;a537
	ld a,(0cf8ch)		;a538   ; pieza0X
	ld c,002h		;a53b
	call 0d16fh		;a53d
	ld (de),a			;a540   ; POKE pChoques + 1 + 1, (pieza0X) * 2
	inc de			;a541
	ld a,(0cf94h)		;a542   ; bloqueAlto
	ld (de),a			;a545   ; POKE pChoques + 1 + 1 + 1, bloqueAlto
	inc de			;a546
	ld a,(0cf92h)		;a547   ; bloqueAncho
	ld c,002h		;a54a
	call 0d16fh		;a54c
	ld (de),a			;a54f   ; POKE pChoques + 1 + 1 + 1 + 1, (bloqueAncho) * 2
	inc de			;a550
	ld a,0ffh		;a551
	ld (de),a			;a553   ; POKE pChoques + 1 + 1 + 1 + 1 + 1, 255
	ld hl,(0cf78h)		;a554   ; pChoques
	ld bc,00005h		;a557
	add hl,bc			;a55a
	ld (0cf78h),hl		;a55b   ; pChoques = pChoques + 5
dibuja_siguiente:
	ld hl,(0cf74h)		;a55e   ; pOrden
	ld bc,00004h		;a561
	add hl,bc			;a564
	ld (0cf74h),hl		;a565   ; pOrden = pOrden + 4
	ld a,(0cf76h)		;a568   ; ordenesQuedan
	ld c,004h		;a56b
	sub c			;a56d
	ld (0cf76h),a		;a56e   ; ordenesQuedan = ordenesQuedan - 4
	ld a,(0cf76h)		;a571   ; ordenesQuedan
	or a			;a574
	jp nz,dibuja_otra		;a575   ; IF ordenesQuedan <> 0 GOTO dibuja_otra
	ret			;a578   ; RETURN
dibuja_otra:
	jp dibuja_orden		;a579   ; GOTO dibuja_orden
dibuja_repite:
	ld a,001h		;a57c
	ld (0d0a6h),a		;a57e   ; i_rep = 1
	ld a,(0cf90h)		;a581   ; veces
	ld (0d0dah),a		;a584   ; fin_rep = veces
dibuja_repite_una:
	call dibuja_pieza		;a587   ; GOSUB dibuja_pieza
	ld a,(0cf88h)		;a58a   ; repite
	ld e,a			;a58d
	ld a,0fch		;a58e
	cp e			;a590
	jp nz,dibuja_repite_abajo		;a591   ; IF repite <> 252 GOTO dibuja_repite_abajo
	ld a,(0cf84h)		;a594   ; piezaX
	ld hl,0d0a2h		;a597   ; ancho
	ld c,(hl)			;a59a
	add a,c			;a59b
	ld (0cf84h),a		;a59c   ; piezaX = piezaX + ancho
dibuja_repite_abajo:
	ld a,(0cf88h)		;a59f   ; repite
	ld e,a			;a5a2
	ld a,0feh		;a5a3
	cp e			;a5a5
	jp nz,dibuja_repite_cuenta		;a5a6   ; IF repite <> 254 GOTO dibuja_repite_cuenta
	ld a,(0cf86h)		;a5a9   ; piezaY
	ld hl,0d0a0h		;a5ac   ; alto
	ld c,(hl)			;a5af
	add a,c			;a5b0
	ld (0cf86h),a		;a5b1   ; piezaY = piezaY + alto
dibuja_repite_cuenta:
	ld hl,0d0a6h		;a5b4   ; i_rep
	inc (hl)			;a5b7   ; i_rep = i_rep + 1
	ld a,(0d0dah)		;a5b8   ; fin_rep
	cp (hl)			;a5bb
	jp nc,dibuja_repite_una		;a5bc   ; IF fin_rep >= i_rep GOTO dibuja_repite_una
	ld hl,(0cf74h)		;a5bf   ; pOrden
	ld bc,00002h		;a5c2
	add hl,bc			;a5c5
	ld (0cf74h),hl		;a5c6   ; pOrden = pOrden + 2
	ld a,(0cf76h)		;a5c9   ; ordenesQuedan
	ld c,002h		;a5cc
	sub c			;a5ce
	ld (0cf76h),a		;a5cf   ; ordenesQuedan = ordenesQuedan - 2
	jp apunta_choque		;a5d2   ; GOTO apunta_choque
dibuja_pieza:
	ld a,(0cf72h)		;a5d5   ; piezasComunes
	or a			;a5d8
	jp nz,pieza_del_marco		;a5d9   ; IF piezasComunes <> 0 GOTO pieza_del_marco
	jp pieza_de_sala		;a5dc   ; GOTO pieza_de_sala
pieza_del_marco:
	ld hl,(0cf70h)		;a5df   ; pieza
	ld bc,00002h		;a5e2
	call 0d16ch		;a5e5
	ld bc,0b77ah		;a5e8   ; piezasMarco
	add hl,bc			;a5eb
	ld a,(hl)			;a5ec
	inc hl			;a5ed
	ld h,(hl)			;a5ee
	ld l,a			;a5ef
	ld bc,0b25ch		;a5f0   ; baseMarco
	add hl,bc			;a5f3
	ld (0cee0h),hl		;a5f4   ; dibujo = DEEK((pieza) * 2 + &piezasMarco) + &baseMarco
	jp pinta_pieza		;a5f7   ; GOTO pinta_pieza
pieza_de_sala:
	ld hl,(0cf70h)		;a5fa   ; pieza
	ld bc,00002h		;a5fd
	call 0d16ch		;a600
	ld bc,04d44h		;a603   ; piezas
	add hl,bc			;a606
	ld a,(hl)			;a607
	inc hl			;a608
	ld h,(hl)			;a609
	ld l,a			;a60a
	ld bc,04150h		;a60b
	add hl,bc			;a60e
	ld (0cee0h),hl		;a60f   ; dibujo = DEEK((pieza) * 2 + &piezas) + 0x4150
	ld hl,(0cf70h)		;a612   ; pieza
	ld bc,00002h		;a615
	call 0d16ch		;a618
	ld bc,06f53h		;a61b   ; coloresPiezas
	add hl,bc			;a61e
	ld a,(hl)			;a61f
	inc hl			;a620
	ld h,(hl)			;a621
	ld l,a			;a622
	ld bc,06d84h		;a623   ; baseColores
	add hl,bc			;a626
	ld (0cf96h),hl		;a627   ; coloresPieza = DEEK((pieza) * 2 + &coloresPiezas) + &baseColores
pinta_pieza:
	ld hl,0d098h		;a62a   ; parY
	ex de,hl			;a62d
	ld a,(0cf86h)		;a62e   ; piezaY
	ld (de),a			;a631   ; POKE 0xD098 (parY), piezaY
	inc de			;a632
	ld a,(0cf84h)		;a633   ; piezaX
	ld (de),a			;a636   ; POKE 0xD099 (parX), piezaX
	ld hl,(0cee0h)		;a637   ; dibujo
	ld a,(hl)			;a63a
	ld (0d0a0h),a		;a63b   ; alto = PEEK(dibujo)
	ld hl,(0cee0h)		;a63e   ; dibujo
	ld bc,00001h		;a641
	add hl,bc			;a644
	ld a,(hl)			;a645
	ld (0d0a2h),a		;a646   ; ancho = PEEK(dibujo + 1)
	ld hl,(0cee0h)		;a649   ; dibujo
	ld bc,00002h		;a64c
	add hl,bc			;a64f
	ld (0d09ah),hl		;a650   ; parPuntero = dibujo + 2
	call 0d24ch		;a653   ; GOSUB pinta_pieza_lib   (a=PEEK(dibujo + 1), hl=dibujo + 2, bc=2)
	ld a,(0cf72h)		;a656   ; piezasComunes
	or a			;a659
	jp nz,pinta_pieza_fin		;a65a   ; IF piezasComunes <> 0 GOTO pinta_pieza_fin
	ld hl,0d098h		;a65d   ; parY
	ex de,hl			;a660
	ld a,(0cf86h)		;a661   ; piezaY
	ld c,008h		;a664
	call 0d175h		;a666
	ld (de),a			;a669   ; POKE 0xD098 (parY), (piezaY) / 8
	ld hl,(0cf96h)		;a66a   ; coloresPieza
	ld (0d09ah),hl		;a66d   ; parPuntero = coloresPieza
	call 0bc20h		;a670   ; GOSUB v_pone_colores
pinta_pieza_fin:
	ret			;a673   ; RETURN
dibuja_marcador:
	ld hl,0b7cfh		;a674   ; ordenesMarcador
	ld (0cf74h),hl		;a677   ; pOrden = &ordenesMarcador
	ld hl,0b7cfh		;a67a   ; ordenesMarcador
	ld bc,00065h		;a67d
	add hl,bc			;a680
	ex de,hl			;a681
	ld a,078h		;a682
	ld (de),a			;a684   ; POKE 0xB834 (lineaDelRotulo), 120
	call dibuja_marco		;a685   ; GOSUB dibuja_marco
	ld hl,0b7cfh		;a688   ; ordenesMarcador
	ld bc,00065h		;a68b
	add hl,bc			;a68e
	ex de,hl			;a68f
	ld a,000h		;a690
	ld (de),a			;a692   ; POKE 0xB834 (lineaDelRotulo), 0
	ld hl,0002eh		;a693
	ld (0cee0h),hl		;a696   ; dibujo = 46
	call busca_dibujo		;a699   ; GOSUB busca_dibujo
	ld hl,(0d09ah)		;a69c   ; parPuntero
	ld (0cee0h),hl		;a69f   ; dibujo = parPuntero
	ld hl,00006h		;a6a2
	ld (0cf84h),hl		;a6a5   ; piezaX = 6
	ld hl,00088h		;a6a8
	ld (0cf86h),hl		;a6ab   ; piezaY = 136
	ld hl,0d098h		;a6ae   ; parY
	ex de,hl			;a6b1
	ld a,(0cf86h)		;a6b2   ; piezaY
	ld (de),a			;a6b5   ; POKE 0xD098 (parY), piezaY
	inc de			;a6b6
	ld a,(0cf84h)		;a6b7   ; piezaX
	ld (de),a			;a6ba   ; POKE 0xD099 (parX), piezaX
	call 0ba0ch		;a6bb   ; GOSUB v_compone_pieza
	ld hl,0d1bch		;a6be   ; color
	ex de,hl			;a6c1
	ld a,021h		;a6c2
	ld (de),a			;a6c4   ; POKE 0xD1BC (color), 33
	call 0d24ch		;a6c5   ; GOSUB pinta_pieza_lib   (a=33)
	ret			;a6c8   ; RETURN
colorea_marcador:
	ld hl,00000h		;a6c9
	ld (0d0b2h),hl		;a6cc   ; i = 0
	ld hl,0003fh		;a6cf
	inc hl			;a6d2
	ld (0d0e6h),hl		;a6d3   ; fin_i = 64
colorea_marcador_1:
	ld hl,000a1h		;a6d6
	ld (0d098h),hl		;a6d9   ; parY = 161
	ld hl,03068h		;a6dc
	ld bc,(0d0b2h)		;a6df   ; i
	add hl,bc			;a6e3
	ld (0d09ah),hl		;a6e4   ; parPuntero = 12392 + i
	call 0d334h		;a6e7   ; GOSUB vpoke   (hl=12392 + i, bc=i)
	ld hl,(0d0b2h)		;a6ea   ; i
	inc hl			;a6ed
	ld (0d0b2h),hl		;a6ee   ; i = i + 1
	ld de,(0d0e6h)		;a6f1   ; fin_i
	xor a			;a6f5
	sbc hl,de		;a6f6
	jp c,colorea_marcador_1		;a6f8   ; IF i + 1 < fin_i GOTO colorea_marcador_1
	ld hl,00000h		;a6fb
	ld (0d0b2h),hl		;a6fe   ; i = 0
	ld hl,00027h		;a701
	inc hl			;a704
	ld (0d0e6h),hl		;a705   ; fin_i = 40
colorea_marcador_2:
	ld hl,000a1h		;a708
	ld (0d098h),hl		;a70b   ; parY = 161
	ld hl,030c8h		;a70e
	ld bc,(0d0b2h)		;a711   ; i
	add hl,bc			;a715
	ld (0d09ah),hl		;a716   ; parPuntero = 12488 + i
	call 0d334h		;a719   ; GOSUB vpoke   (hl=12488 + i, bc=i)
	ld hl,(0d0b2h)		;a71c   ; i
	inc hl			;a71f
	ld (0d0b2h),hl		;a720   ; i = i + 1
	ld de,(0d0e6h)		;a723   ; fin_i
	xor a			;a727
	sbc hl,de		;a728
	jp c,colorea_marcador_2		;a72a   ; IF i + 1 < fin_i GOTO colorea_marcador_2
	ret			;a72d   ; RETURN
dibuja_menu:
	ld hl,0b7a2h		;a72e   ; ordenesMenu
	ld (0cf74h),hl		;a731   ; pOrden = &ordenesMenu
	call dibuja_marco		;a734   ; GOSUB dibuja_marco
	ret			;a737   ; RETURN
dibuja_marco:
	ld a,001h		;a738
	ld (0cf72h),a		;a73a   ; piezasComunes = 1
	call color_del_marco		;a73d   ; GOSUB color_del_marco
	call 0d501h		;a740   ; GOSUB apaga_pantalla   ()
	call dibuja_ordenes		;a743   ; GOSUB dibuja_ordenes
	call 0d4f0h		;a746   ; GOSUB enciende_pantalla   ()
	ret			;a749   ; RETURN
borra_pantalla:
	ld hl,0d1bch		;a74a   ; color
	ex de,hl			;a74d
	ld a,001h		;a74e
	ld (de),a			;a750   ; POKE 0xD1BC (color), 1
	call 0d187h		;a751   ; GOSUB v_cls   (a=1)
	ret			;a754   ; RETURN

; ----------------------------------------------------------------------
; En la sala 19 la pieza 21 se vuelve a poner encima del soldado: asi pasa por detras. Tiene un fallo: el POKE 0xD2FE, 24 hace que la
; biblioteca pinte ademas una fila de color de mas (0xD30E), y como la pieza llega al fondo de la ventana, esos tres bytes caen fuera
; del bufer, en 0xCA1C + 21, donde el motor guarda los colores que tapa el soldado. Al reponerlos quedan manchas del color 0xB1
; ----------------------------------------------------------------------
tapa_entrada:
	ld a,048h		;a755
	ld (0cf86h),a		;a757   ; piezaY = 72
	ld a,015h		;a75a
	ld (0cf84h),a		;a75c   ; piezaX = 21
	ld hl,0d1b4h		;a75f   ; aPantalla
	ex de,hl			;a762
	ld a,001h		;a763
	ld (de),a			;a765   ; POKE 0xD1B4 (aPantalla), 1
	ld hl,0d2feh		;a766   ; op_copia_color
	ex de,hl			;a769
	ld a,018h		;a76a
	ld (de),a			;a76c   ; POKE 0xD2FE (op_copia_color), 24
	ld hl,0d1bch		;a76d   ; color
	ex de,hl			;a770
	ld a,0b1h		;a771
	ld (de),a			;a773   ; POKE 0xD1BC (color), 177
	ld hl,00015h		;a774
	ld (0cf70h),hl		;a777   ; pieza = 21
	call pieza_de_sala		;a77a   ; GOSUB pieza_de_sala
	ld hl,0d2feh		;a77d   ; op_copia_color
	ex de,hl			;a780
	ld a,0c9h		;a781
	ld (de),a			;a783   ; POKE 0xD2FE (op_copia_color), 201
	ld hl,0d1b4h		;a784   ; aPantalla
	ex de,hl			;a787
	ld a,000h		;a788
	ld (de),a			;a78a   ; POKE 0xD1B4 (aPantalla), 0
	ret			;a78b   ; RETURN

; ----------------------------------------------------------------------
; Al perder una vida, el soldado vuelve al sitio y la postura con los que entro en la sala
; ----------------------------------------------------------------------
vuelve_a_la_entrada:
	ld a,(0cecch)		;a78c   ; copiaY
	ld (0cea6h),a		;a78f   ; solY = copiaY
	ld a,(0cf7ah)		;a792   ; entraX
	ld (0cebeh),a		;a795   ; solX = entraX
	ld a,(0cf7ch)		;a798   ; entraSalto
	ld (0ced6h),a		;a79b   ; salto = entraSalto
	ld a,(0cf7eh)		;a79e   ; entraMira
	ld (0ceech),a		;a7a1   ; mira_izq = entraMira
	ld a,(0cf80h)		;a7a4   ; entraEscala
	ld (0cef4h),a		;a7a7   ; en_escala = entraEscala
	ld a,(0cf82h)		;a7aa   ; entraDibujo
	ld (0cec8h),a		;a7ad   ; dibujoSol = entraDibujo
	ld a,000h		;a7b0
	ld (0ceaah),a		;a7b2   ; cayendo = 0
	ld a,000h		;a7b5
	ld (0cefeh),a		;a7b7   ; agachado = 0
	ret			;a7ba   ; RETURN
sortea:
	call 0d17eh		;a7bb
	ld (0cedch),a		;a7be   ; azar = RND
	ret			;a7c1   ; RETURN
borra_listas:
	ld hl,0d53dh		;a7c2   ; op_relleno
	ex de,hl			;a7c5
	ld a,0fah		;a7c6
	ld (de),a			;a7c8   ; POKE 0xD53D (op_relleno), 250
	ld hl,07ec7h		;a7c9   ; balas
	ld bc,00018h		;a7cc
	call 0d184h		;a7cf   ; FILL desde &balas, 24 bytes
	ld hl,0d53dh		;a7d2   ; op_relleno
	ex de,hl			;a7d5
	ld a,0ffh		;a7d6
	ld (de),a			;a7d8   ; POKE 0xD53D (op_relleno), 255
	ld hl,07ebbh		;a7d9   ; granadas
	ld bc,0000ch		;a7dc
	call 0d184h		;a7df   ; FILL desde &granadas, 12 bytes
	ld hl,0d53dh		;a7e2   ; op_relleno
	ex de,hl			;a7e5
	ld a,000h		;a7e6
	ld (de),a			;a7e8   ; POKE 0xD53D (op_relleno), 0
	ret			;a7e9   ; RETURN
suena:
	ld hl,0dd36h		;a7ea   ; efectos
	ld bc,(0ced4h)		;a7ed   ; sonido
	add hl,bc			;a7f1
	ld (0d09ah),hl		;a7f2   ; parPuntero = &efectos + sonido
	ld hl,0ba5dh		;a7f5   ; prioridad
	ex de,hl			;a7f8
	ld hl,(0d09ah)		;a7f9   ; parPuntero
	ld a,(hl)			;a7fc
	ld (de),a			;a7fd   ; POKE 0xBA5D (prioridad), PEEK(parPuntero)
	ld hl,(0d09ah)		;a7fe   ; parPuntero
	ld bc,00001h		;a801
	add hl,bc			;a804
	ld (0d09ah),hl		;a805   ; parPuntero = parPuntero + 1
	ld hl,00002h		;a808
	ld (0d098h),hl		;a80b   ; parY = 2
	call 0ba5ah		;a80e   ; GOSUB v_toca_efecto
	ret			;a811   ; RETURN
nada:
	ret			;a812   ; RETURN
vuelca_ventana:
	ld hl,00102h		;a813
	ld (0d098h),hl		;a816   ; parY = 258
	ld hl,0000dh		;a819
	ld (0d0a0h),hl		;a81c   ; alto = 13
	ld hl,0001eh		;a81f
	ld (0d0a2h),hl		;a822   ; ancho = 30
	call 0ad13h		;a825   ; GOSUB v_vuelca_ventana
	call 0a991h		;a828   ; GOSUB v_deshace
	ret			;a82b   ; RETURN
borra_ventana:
	ld a,070h		;a82c
	ld (0d0c0h),a		;a82e   ; colorFondo = 112
	ld a,(0ceb0h)		;a831   ; sala
	ld e,a			;a834
	ld a,007h		;a835
	cp e			;a837
	jp nc,borra_ventana_ya		;a838   ; IF sala <= 7 GOTO borra_ventana_ya
	ld a,081h		;a83b
	ld (0d0c0h),a		;a83d   ; colorFondo = 129
	ld a,(0ceb0h)		;a840   ; sala
	ld e,a			;a843
	ld a,013h		;a844
	cp e			;a846
	jp nc,borra_ventana_ya		;a847   ; IF sala <= 19 GOTO borra_ventana_ya
	ld a,0f1h		;a84a
	ld (0d0c0h),a		;a84c   ; colorFondo = 241
borra_ventana_ya:
	ld hl,0d53dh		;a84f   ; op_relleno
	ex de,hl			;a852
	ld a,000h		;a853
	ld (de),a			;a855   ; POKE 0xD53D (op_relleno), 0
	ld hl,0bc66h		;a856   ; buferPatrones
	ld bc,00c30h		;a859
	call 0d184h		;a85c   ; FILL desde &buferPatrones, 3120 bytes
colorea_ventana:
	ld hl,0d53dh		;a85f   ; op_relleno
	ex de,hl			;a862
	ld a,(0d0c0h)		;a863   ; colorFondo
	ld (de),a			;a866   ; POKE 0xD53D (op_relleno), colorFondo
	ld hl,0c896h		;a867   ; buferColores
	ld bc,00186h		;a86a
	call 0d184h		;a86d   ; FILL desde &buferColores, 390 bytes
	ld hl,0d53dh		;a870   ; op_relleno
	ex de,hl			;a873
	ld a,000h		;a874
	ld (de),a			;a876   ; POKE 0xD53D (op_relleno), 0
	ret			;a877   ; RETURN

; ----------------------------------------------------------------------
; DATOS resto_a878: Codigo sin camino de llegada: escribe 1 en los dos
;   extremos de 13 renglones de 32 columnas en 0xBC66, el bufer de patrones
;   0xa878..0xa8bd  (69 bytes)
DATA_resto_a878:
	defb 021h,000h,000h,022h,0b2h,0d0h,021h,00ch,000h,023h,022h,0e6h,0d0h,02ah,0b2h,0d0h	; a878  !.."..!..#"..*..
	defb 001h,020h,000h,0cdh,06ch,0d1h,001h,066h,0bch,009h,0ebh,03eh,001h,012h,02ah,0b2h	; a888  . ..l..f...>..*.
	defb 0d0h,001h,020h,000h,0cdh,06ch,0d1h,001h,066h,0bch,009h,001h,01fh,000h,009h,0ebh	; a898  .. ..l..f.......
	defb 03eh,001h,012h,02ah,0b2h,0d0h,023h,022h,0b2h,0d0h,0edh,05bh,0e6h,0d0h,0afh,0edh	; a8a8  >..*..#"...[....
	defb 052h,0dah,085h,0a8h,0c9h	; a8b8

; ======================================================================
; CODIGO 0xa8bd..0xa8db  (30 bytes)
; ======================================================================


lee_ventana:
	ld hl,00102h		;a8bd
	ld (0d098h),hl		;a8c0   ; parY = 258
	ld hl,0000dh		;a8c3
	ld (0d0a0h),hl		;a8c6   ; alto = 13
	ld hl,0001eh		;a8c9
	ld (0d0a2h),hl		;a8cc   ; ancho = 30
	call 0ad11h		;a8cf   ; GOSUB v_lee_ventana
	ret			;a8d2   ; RETURN
color_del_marco:
	ld hl,0d1bch		;a8d3   ; color
	ex de,hl			;a8d6
	ld a,041h		;a8d7
	ld (de),a			;a8d9   ; POKE 0xD1BC (color), 65
	ret			;a8da   ; RETURN

; ----------------------------------------------------------------------
; DATOS resto_a8db: Codigo sin camino de llegada: llena con 0x41 los 768 bytes
;   de 0x5800. Es el sitio y el tamano de los atributos de la pantalla del
;   Spectrum
;   0xa8db..0xa8f3  (24 bytes)
DATA_resto_a8db:
	defb 021h,03dh,0d5h,0ebh,03eh,041h,012h,021h,000h,058h,001h,000h,003h,0cdh,084h,0d1h	; a8db  !=..>A.!.X......
	defb 021h,03dh,0d5h,0ebh,03eh,000h,012h,0c9h	; a8eb  !=..>...

; ----------------------------------------------------------------------
; DATOS salida_basic: jp 0xD178: el final del programa compilado
;   0xa8f3..0xa8f6  (3 bytes)
DATA_salida_basic:
	defb 0c3h,078h,0d1h	; a8f3

; ----------------------------------------------------------------------
; DATOS resto_a8f6: 146 bytes detras del programa: son los de grppe, que
;   estaban ahi cuando se grabo este fichero. Iguales a los de 0x59BE de los
;   datos
;   0xa8f6..0xa988  (146 bytes)
DATA_resto_a8f6:
	defb 000h,0f8h,070h,03fh,003h,00ch,0c0h,0f8h,060h,01fh,007h,00ch,0c0h,0f0h,060h,01fh	; a8f6  ..p?....`.....`.
	defb 003h,001h,0c0h,0f8h,030h,01fh,000h,0c1h,0c0h,0feh,01ch,01fh,000h,0c1h,000h,08eh	; a906  ....0...........
	defb 01ch,03fh,030h,031h,000h,086h,00ch,07fh,000h,0b3h,000h,08eh,008h,07fh,020h,0b3h	; a916  .?01.......... .
	defb 000h,08ah,008h,07fh,004h,0a3h,000h,0d0h,018h,07fh,0c4h,007h,000h,030h,030h,07fh	; a926  .............00.
	defb 031h,00ch,080h,008h,060h,03fh,00dh,004h,080h,0c0h,050h,03fh,00dh,020h,080h,0e0h	; a936  1...`?....P?. ..
	defb 00ah,00fh,00dh,001h,0f0h,0e0h,05ch,003h,003h,003h,00ch,0f0h,078h,001h,003h,003h	; a946  ......\.....x...
	defb 000h,0f8h,070h,073h,003h,08ch,000h,0f8h,000h,0ffh,003h,0b0h,000h,0f0h,000h,0ffh	; a956  ..ps............
	defb 00fh,08fh,000h,0c0h,000h,03fh,035h,005h,080h,080h,010h,01fh,020h,000h,020h,08ah	; a966  .....?5..... . .
	defb 07ch,00fh,001h,085h,000h,0dch,038h,01fh,010h,006h,000h,010h,000h,0ffh,047h,0ffh	; a976  |.....8.......G.
	defb 000h,080h	; a986
