; ==========================================================================
; ARMY MOVES - MSX (Dinamic) - el programa de la primera parte (fichero prppe, cara A)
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
; ===== EL PROGRAMA DE LA PRIMERA PARTE =====
; Escrito en BASIC y pasado por un compilador: cada sentencia deja siempre la misma forma. Los comentarios con una
; sentencia (`estado = 0`, `IF ... GOTO ...`) son la traduccion de vuelta, hecha por tools/basic.py; los nombres de las
; variables (0xCEA4-0xCF74) y de las rutinas son de este desensamblado. Los dibujos y los choques los hace el motor (0xA988).
; ----------------------------------------------------------------------
inicio:
	jp prepara		;82dc   ; BLOAD"cas:",R entra por aqui

; ----------------------------------------------------------------------
; DATOS entrada_basic: Seis bytes que deja el compilador: call 0x9088 / jp
;   0xD178, para llamar al programa y volver al BASIC. No los ejecuta nadie
;   0x82df..0x82e5  (6 bytes)
DATA_entrada_basic:
	defb 0cdh,088h,090h,0c3h,078h,0d1h	; 82df

; ======================================================================
; CODIGO 0x82e5..0x859b  (694 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Prepara lo que el motor y los datos traen a medias: el bufer de 30 columnas, la letra, las curvas de vuelo y los limites
; de las cuatro fases (los cinco bytes del final de cada mapa: fondo, X maxima, X minima, X e Y de salida).
; ----------------------------------------------------------------------
prepara:
	call 0d358h		;82e5   ; GOSUB arranca   ()
	ld hl,0d1b5h		;82e8   ; anchoBufer
	ex de,hl			;82eb
	ld a,01eh		;82ec
	ld (de),a			;82ee   ; POKE 0xD1B5 (anchoBufer), 30
	ld hl,0d1b6h		;82ef   ; bufPatrones
	ex de,hl			;82f2
	ld hl,0bc66h		;82f3   ; buferPatrones
	call 0d193h		;82f6   ; DOKE &bufPatrones, &buferPatrones
	ld hl,0d1b8h		;82f9   ; bufColores
	ex de,hl			;82fc
	ld hl,0c896h		;82fd   ; buferColores
	call 0d193h		;8300   ; DOKE &bufColores, &buferColores
	ld hl,0d1cch		;8303   ; fuente
	ex de,hl			;8306
	ld hl,0b734h		;8307   ; letras
	call 0d193h		;830a   ; DOKE &fuente, &letras
	ld hl,0d2feh		;830d   ; op_copia_color
	ex de,hl			;8310
	ld a,0c9h		;8311
	ld (de),a			;8313   ; POKE 0xD2FE (op_copia_color), 201
	ld hl,0de3ah		;8314   ; opcion_mandos
	ex de,hl			;8317
	ld a,040h		;8318
	ld (de),a			;831a   ; POKE 0xDE3A (opcion_mandos), 64
	ld hl,0de3fh		;831b   ; intentos
	ex de,hl			;831e
	ld a,005h		;831f
	ld (de),a			;8321   ; POKE 0xDE3F (intentos), 5
	ld hl,0761eh		;8322   ; curvaPicado
	ex de,hl			;8325
	ld a,002h		;8326
	ld (de),a			;8328   ; POKE 0x761E (curvaPicado), 2
	inc de			;8329
	ld a,0feh		;832a
	ld (de),a			;832c   ; POKE 0x761F, 254
	inc de			;832d
	ld a,006h		;832e
	ld (de),a			;8330   ; POKE 0x7620 (curvaSalto), 6
	inc de			;8331
	ld a,005h		;8332
	ld (de),a			;8334   ; POKE 0x7621, 5
	inc de			;8335
	ld a,004h		;8336
	ld (de),a			;8338   ; POKE 0x7622, 4
	inc de			;8339
	ld a,004h		;833a
	ld (de),a			;833c   ; POKE 0x7623, 4
	inc de			;833d
	ld a,002h		;833e
	ld (de),a			;8340   ; POKE 0x7624, 2
	inc de			;8341
	ld a,002h		;8342
	ld (de),a			;8344   ; POKE 0x7625, 2
	inc de			;8345
	ld a,001h		;8346
	ld (de),a			;8348   ; POKE 0x7626, 1
	inc de			;8349
	ld a,000h		;834a
	ld (de),a			;834c   ; POKE 0x7627, 0
	inc de			;834d
	ld a,0ffh		;834e
	ld (de),a			;8350   ; POKE 0x7628, 255
	inc de			;8351
	ld a,0feh		;8352
	ld (de),a			;8354   ; POKE 0x7629, 254
	inc de			;8355
	ld a,0feh		;8356
	ld (de),a			;8358   ; POKE 0x762A, 254
	inc de			;8359
	ld a,0fch		;835a
	ld (de),a			;835c   ; POKE 0x762B, 252
	inc de			;835d
	ld a,0fch		;835e
	ld (de),a			;8360   ; POKE 0x762C, 252
	inc de			;8361
	ld a,0fbh		;8362
	ld (de),a			;8364   ; POKE 0x762D, 251
	inc de			;8365
	ld a,0fah		;8366
	ld (de),a			;8368   ; POKE 0x762E, 250
	ld hl,0779fh		;8369
	ex de,hl			;836c
	ld a,000h		;836d
	ld (de),a			;836f   ; POKE 0x779F, 0
	inc de			;8370
	ld a,028h		;8371
	ld (de),a			;8373   ; POKE 0x77A0, 40
	inc de			;8374
	ld a,00ah		;8375
	ld (de),a			;8377   ; POKE 0x77A1, 10
	inc de			;8378
	ld a,014h		;8379
	ld (de),a			;837b   ; POKE 0x77A2, 20
	inc de			;837c
	ld a,030h		;837d
	ld (de),a			;837f   ; POKE 0x77A3, 48
	ld hl,07911h		;8380
	ex de,hl			;8383
	ld a,019h		;8384
	ld (de),a			;8386   ; POKE 0x7911, 25
	inc de			;8387
	ld a,030h		;8388
	ld (de),a			;838a   ; POKE 0x7912, 48
	inc de			;838b
	ld a,014h		;838c
	ld (de),a			;838e   ; POKE 0x7913, 20
	inc de			;838f
	ld a,02ah		;8390
	ld (de),a			;8392   ; POKE 0x7914, 42
	inc de			;8393
	ld a,044h		;8394
	ld (de),a			;8396   ; POKE 0x7915, 68
	ld hl,07a83h		;8397
	ex de,hl			;839a
	ld a,034h		;839b
	ld (de),a			;839d   ; POKE 0x7A83, 52
	inc de			;839e
	ld a,030h		;839f
	ld (de),a			;83a1   ; POKE 0x7A84, 48
	inc de			;83a2
	ld a,014h		;83a3
	ld (de),a			;83a5   ; POKE 0x7A85, 20
	inc de			;83a6
	ld a,023h		;83a7
	ld (de),a			;83a9   ; POKE 0x7A86, 35
	inc de			;83aa
	ld a,036h		;83ab
	ld (de),a			;83ad   ; POKE 0x7A87, 54
	ld hl,07bf5h		;83ae
	ex de,hl			;83b1
	ld a,043h		;83b2
	ld (de),a			;83b4   ; POKE 0x7BF5, 67
	inc de			;83b5
	ld a,030h		;83b6
	ld (de),a			;83b8   ; POKE 0x7BF6, 48
	inc de			;83b9
	ld a,014h		;83ba
	ld (de),a			;83bc   ; POKE 0x7BF7, 20
	inc de			;83bd
	ld a,023h		;83be
	ld (de),a			;83c0   ; POKE 0x7BF8, 35
	inc de			;83c1
	ld a,036h		;83c2
	ld (de),a			;83c4   ; POKE 0x7BF9, 54
	ld hl,075ech		;83c5   ; objetos
	ld bc,00020h		;83c8
	add hl,bc			;83cb
	ex de,hl			;83cc
	ld a,0ffh		;83cd
	ld (de),a			;83cf   ; POKE 0x760C, 255
	ld hl,0d53dh		;83d0   ; op_relleno
	ex de,hl			;83d3
	ld a,000h		;83d4
	ld (de),a			;83d6   ; POKE 0xD53D (op_relleno), 0
	ld hl,075c4h		;83d7   ; fuegos
	ld bc,0001eh		;83da
	call 0d184h		;83dd   ; FILL desde &fuegos, 30 bytes
	ld hl,075bfh		;83e0
	ex de,hl			;83e3
	ld a,030h		;83e4
	ld (de),a			;83e6   ; POKE 0x75BF, 48
	inc de			;83e7
	ld a,032h		;83e8
	ld (de),a			;83ea   ; POKE 0x75C0, 50
	inc de			;83eb
	ld a,034h		;83ec
	ld (de),a			;83ee   ; POKE 0x75C1, 52
	inc de			;83ef
	ld a,032h		;83f0
	ld (de),a			;83f2   ; POKE 0x75C2, 50
	inc de			;83f3
	ld a,030h		;83f4
	ld (de),a			;83f6   ; POKE 0x75C3, 48
	ld hl,0757eh		;83f7   ; lanzadores
	ex de,hl			;83fa
	ld a,000h		;83fb
	ld (de),a			;83fd   ; POKE 0x757E (lanzadores), 0
	inc de			;83fe
	ld a,000h		;83ff
	ld (de),a			;8401   ; POKE 0x757F, 0
	inc de			;8402
	ld a,000h		;8403
	ld (de),a			;8405   ; POKE 0x7580, 0
	inc de			;8406
	ld a,000h		;8407
	ld (de),a			;8409   ; POKE 0x7581, 0
	inc de			;840a
	ld a,000h		;840b
	ld (de),a			;840d   ; POKE 0x7582, 0
	inc de			;840e
	ld a,03ah		;840f
	ld (de),a			;8411   ; POKE 0x7583, 58
	inc de			;8412
	ld a,003h		;8413
	ld (de),a			;8415   ; POKE 0x7584, 3
	inc de			;8416
	ld a,0f8h		;8417
	ld (de),a			;8419   ; POKE 0x7585, 248
	inc de			;841a
	ld a,004h		;841b
	ld (de),a			;841d   ; POKE 0x7586, 4
	inc de			;841e
	ld a,000h		;841f
	ld (de),a			;8421   ; POKE 0x7587, 0
	inc de			;8422
	ld a,05ch		;8423
	ld (de),a			;8425   ; POKE 0x7588, 92
	inc de			;8426
	ld a,003h		;8427
	ld (de),a			;8429   ; POKE 0x7589, 3
	inc de			;842a
	ld a,0fch		;842b
	ld (de),a			;842d   ; POKE 0x758A, 252
	inc de			;842e
	ld a,005h		;842f
	ld (de),a			;8431   ; POKE 0x758B, 5
	inc de			;8432
	ld a,000h		;8433
	ld (de),a			;8435   ; POKE 0x758C, 0
	inc de			;8436
	ld a,066h		;8437
	ld (de),a			;8439   ; POKE 0x758D, 102
	inc de			;843a
	ld a,0fdh		;843b
	ld (de),a			;843d   ; POKE 0x758E, 253
	inc de			;843e
	ld a,002h		;843f
	ld (de),a			;8441   ; POKE 0x758F, 2
	inc de			;8442
	ld a,000h		;8443
	ld (de),a			;8445   ; POKE 0x7590, 0
	inc de			;8446
	ld a,000h		;8447
	ld (de),a			;8449   ; POKE 0x7591, 0
	jp al_menu		;844a   ; GOTO al_menu

; ----------------------------------------------------------------------
; ===== EL BUCLE DE LA PARTIDA =====
; Una vuelta: objetos, vehiculo, enemigos, disparos, explosiones, teclas, marcador y volcado del bufer a la pantalla.
; No espera al barrido: la vuelta dura lo que tarda en calcularse.
; ----------------------------------------------------------------------
bucle:
	ld a,(0cea4h)		;844d   ; estado
	ld e,a			;8450
	ld a,002h		;8451
	cp e			;8453
	jp nz,bucle_mueve		;8454   ; IF estado <> 2 GOTO bucle_mueve
	call fase_completada		;8457   ; GOSUB fase_completada
	ld a,(0cea6h)		;845a   ; fin_partida
	or a			;845d
	jp nz,bucle_mueve		;845e   ; IF fin_partida <> 0 GOTO bucle_mueve
	call monta_fase		;8461   ; GOSUB monta_fase
bucle_mueve:
	call objetos_todos		;8464   ; GOSUB objetos_todos
	call lleva_vehiculo		;8467   ; GOSUB lleva_vehiculo
	call saca_enemigo		;846a   ; GOSUB saca_enemigo
	call enemigos_todos		;846d   ; GOSUB enemigos_todos
	call lee_disparos		;8470   ; GOSUB lee_disparos
	call tiros_todos		;8473   ; GOSUB tiros_todos
	call fuegos_todos		;8476   ; GOSUB fuegos_todos
	ld a,(0cea8h)		;8479   ; objeto_activo
	or a			;847c
	jp z,mira_reiniciar		;847d   ; IF objeto_activo = 0 GOTO mira_reiniciar
	call pinta_objeto		;8480   ; GOSUB pinta_objeto
mira_reiniciar:
	ld hl,0de19h		;8483   ; tecla_reiniciar
	ld a,(hl)			;8486
	call 0d17bh		;8487
	or a			;848a
	jp nz,mira_pausa		;848b   ; IF INKEY(tecla_reiniciar) <> 0 GOTO mira_pausa
	jp al_menu		;848e   ; GOTO al_menu
mira_pausa:
	ld hl,0de1ah		;8491   ; tecla_pausa
	ld a,(hl)			;8494
	call 0d17bh		;8495
	or a			;8498
	jp nz,mira_musica		;8499   ; IF INKEY(tecla_pausa) <> 0 GOTO mira_musica
	ld a,000h		;849c
	call 0d196h		;849e   ; PAUSE 0
mira_musica:
	ld a,022h		;84a1
	call 0d17bh		;84a3
	or a			;84a6
	jp nz,mira_destello		;84a7   ; IF INKEY(34) <> 0 GOTO mira_destello
	call cambia_musica		;84aa   ; GOSUB cambia_musica
mira_destello:
	ld a,(0ceaah)		;84ad   ; destello
	or a			;84b0
	jp z,mira_fin		;84b1   ; IF destello = 0 GOTO mira_fin
	call destella		;84b4   ; GOSUB destella
mira_fin:
	ld a,(0cea6h)		;84b7   ; fin_partida
	or a			;84ba
	jp z,mira_suelo		;84bb   ; IF fin_partida = 0 GOTO mira_suelo
	jp al_menu		;84be   ; GOTO al_menu
mira_suelo:
	ld a,(0ceach)		;84c1   ; Y entre 75 y 128: el vehiculo ha tocado el suelo o el mar
	ld e,a			;84c4
	ld a,04ah		;84c5
	cp e			;84c7
	jp nc,mira_soldado		;84c8   ; IF vehY <= 74 GOTO mira_soldado
	ld a,(0ceach)		;84cb   ; vehY
	ld e,a			;84ce
	ld a,080h		;84cf
	cp e			;84d1
	jp c,mira_soldado		;84d2   ; IF vehY > 128 GOTO mira_soldado
	ld a,(0ceaeh)		;84d5   ; explota
	or a			;84d8
	jp nz,mira_soldado		;84d9   ; IF explota <> 0 GOTO mira_soldado
	ld a,001h		;84dc
	ld (0ceaeh),a		;84de   ; explota = 1
mira_soldado:
	ld a,(0cea4h)		;84e1   ; estado
	ld e,a			;84e4
	ld a,001h		;84e5
	cp e			;84e7
	jp nz,cierra_vuelta		;84e8   ; IF estado <> 1 GOTO cierra_vuelta
	call sale_soldado		;84eb   ; GOSUB sale_soldado
cierra_vuelta:
	call pinta_gasolina		;84ee   ; GOSUB pinta_gasolina
	call vuelca_ventana		;84f1   ; GOSUB vuelca_ventana
	ld a,(0cea4h)		;84f4   ; estado
	ld hl,0ceb0h		;84f7   ; en_tierra
	ld c,(hl)			;84fa
	or c			;84fb
	or a			;84fc
	jp nz,otra_vuelta		;84fd   ; IF (estado OR en_tierra) <> 0 GOTO otra_vuelta
	call avanza_mapa		;8500   ; GOSUB avanza_mapa
	call anima_fondo		;8503   ; GOSUB anima_fondo
otra_vuelta:
	jp bucle		;8506   ; GOTO bucle

; ----------------------------------------------------------------------
; Hace correr el suelo: en la fase del jeep, una franja hacia la izquierda; en las del helicoptero, tres hacia la derecha, mas deprisa
; cuanto mas abajo. El codigo esta entre los datos, en 0x7C68 y 0x7C7A
; ----------------------------------------------------------------------
anima_fondo:
	ld a,(0ceb2h)		;8509   ; fase
	or a			;850c
	jp nz,anima_fondo_heli		;850d   ; IF fase <> 0 GOTO anima_fondo_heli
	call 07c68h		;8510   ; GOSUB corre_puente   (a=fase)
	ret			;8513   ; RETURN
anima_fondo_heli:
	call 07c7ah		;8514   ; GOSUB corre_suelo   ()
	ret			;8517   ; RETURN

; ----------------------------------------------------------------------
; ===== EL MENU =====
; ----------------------------------------------------------------------
al_menu:
	ld a,001h		;8518
	call 0d181h		;851a   ; BORDER 1
	ld hl,0cea4h		;851d   ; estado
	ld bc,000fah		;8520
	call 0d184h		;8523   ; FILL desde &estado, 250 bytes
	ld hl,0d098h		;8526   ; parY
	ld bc,00068h		;8529
	call 0d184h		;852c   ; FILL desde &parY, 104 bytes
	call 0a98eh		;852f   ; GOSUB v_borra_listas
	ld hl,0915fh		;8532
	ld (0ceb4h),hl		;8535   ; clave = 0x915F
	ld hl,0de26h		;8538   ; cajaVehiculo
	ex de,hl			;853b
	ld a,000h		;853c
	ld (de),a			;853e   ; POKE 0xDE26 (cajaVehiculo), 0
	ld a,001h		;853f
	ld (0ceb6h),a		;8541   ; menu = 1
	ld a,035h		;8544
	ld (0ceb8h),a		;8546   ; vidas = 53
	ld hl,00026h		;8549
	ld (0cebah),hl		;854c   ; dibujoVeh = 38
	ld hl,0de3ah		;854f   ; opcion_mandos
	ld a,(hl)			;8552
	ld (0ceach),a		;8553   ; vehY = opcion_mandos
	ld a,004h		;8556
	ld (0cebch),a		;8558   ; vehX = 4
	ld hl,004b0h		;855b
	ld (0cebeh),hl		;855e   ; sin_leer_1200 = 1200
	call borra_pantalla		;8561   ; GOSUB borra_pantalla
	call dibuja_menu		;8564   ; GOSUB dibuja_menu
	ld hl,0dacah		;8567   ; cancion
	ld (0d098h),hl		;856a   ; parY = &cancion
	call 0ba56h		;856d   ; GOSUB v_toca_cancion
	ld hl,0de3ah		;8570   ; opcion_mandos
	ld a,(hl)			;8573
	ld e,a			;8574
	ld a,050h		;8575
	cp e			;8577
	jp nz,textos_menu		;8578   ; IF opcion_mandos <> 80 GOTO textos_menu
	ld a,001h		;857b
	ld (0cec0h),a		;857d   ; sin_leer_mando = 1
textos_menu:
	ld hl,0d1b4h		;8580   ; aPantalla
	ex de,hl			;8583
	ld a,000h		;8584
	ld (de),a			;8586   ; POKE 0xD1B4 (aPantalla), 0
	ld hl,0d1bch		;8587   ; color
	ex de,hl			;858a
	ld a,0f1h		;858b
	ld (de),a			;858d   ; POKE 0xD1BC (color), 241
	ld a,00ah		;858e
	ld e,a			;8590
	ld a,004h		;8591
	ld d,a			;8593
	ld (04102h),de		;8594   ; LOCATE columna 4, fila 10
	call 0d199h		;8598   ; PRINT "1-TECLADO"

; ----------------------------------------------------------------------
; DATOS texto_859b: '1-TECLADO'
;   0x859b..0x85a5  (10 bytes)
DATA_texto_859b:
	defb 031h,02dh,054h,045h,043h,04ch,041h,044h,04fh,000h	; 859b  1-TECLADO.

; ======================================================================
; CODIGO 0x85a5..0x85b2  (13 bytes)
; ======================================================================


	ld a,00ch		;85a5
	ld e,a			;85a7
	ld a,004h		;85a8
	ld d,a			;85aa
	ld (04102h),de		;85ab   ; LOCATE columna 4, fila 12
	call 0d199h		;85af   ; PRINT "2-JOYSTICK"

; ----------------------------------------------------------------------
; DATOS texto_85b2: '2-JOYSTICK'
;   0x85b2..0x85bd  (11 bytes)
DATA_texto_85b2:
	defb 032h,02dh,04ah,04fh,059h,053h,054h,049h,043h,04bh,000h	; 85b2  2-JOYSTICK.

; ======================================================================
; CODIGO 0x85bd..0x85ca  (13 bytes)
; ======================================================================


	ld a,00ah		;85bd
	ld e,a			;85bf
	ld a,014h		;85c0
	ld d,a			;85c2
	ld (04102h),de		;85c3   ; LOCATE columna 20, fila 10
	call 0d199h		;85c7   ; PRINT "3-JUGAR"

; ----------------------------------------------------------------------
; DATOS texto_85ca: '3-JUGAR'
;   0x85ca..0x85d2  (8 bytes)
DATA_texto_85ca:
	defb 033h,02dh,04ah,055h,047h,041h,052h,000h	; 85ca  3-JUGAR.

; ======================================================================
; CODIGO 0x85d2..0x85df  (13 bytes)
; ======================================================================


	ld a,00ch		;85d2
	ld e,a			;85d4
	ld a,014h		;85d5
	ld d,a			;85d7
	ld (04102h),de		;85d8   ; LOCATE columna 20, fila 12
	call 0d199h		;85dc   ; PRINT "M-MUSICA"

; ----------------------------------------------------------------------
; DATOS texto_85df: 'M-MUSICA'
;   0x85df..0x85e8  (9 bytes)
DATA_texto_85df:
	defb 04dh,02dh,04dh,055h,053h,049h,043h,041h,000h	; 85df  M-MUSICA.

; ======================================================================
; CODIGO 0x85e8..0x8602  (26 bytes)
; ======================================================================


	call lee_ventana		;85e8   ; GOSUB lee_ventana
	ld hl,0d1bch		;85eb   ; color
	ex de,hl			;85ee
	ld a,0a1h		;85ef
	ld (de),a			;85f1   ; POKE 0xD1BC (color), 161
	call borra_enemigos		;85f2   ; GOSUB borra_enemigos
	ld a,011h		;85f5
	ld e,a			;85f7
	ld a,004h		;85f8
	ld d,a			;85fa
	ld (04102h),de		;85fb   ; LOCATE columna 4, fila 17
	call 0d199h		;85ff   ; PRINT "PROGRAMA POR VICTOR RUIZ"

; ----------------------------------------------------------------------
; DATOS texto_8602: 'PROGRAMA POR VICTOR RUIZ'
;   0x8602..0x861b  (25 bytes)
DATA_texto_8602:
	defb 050h,052h,04fh,047h,052h,041h,04dh,041h,020h,050h,04fh,052h,020h,056h,049h,043h	; 8602  PROGRAMA POR VIC
	defb 054h,04fh,052h,020h,052h,055h,049h,05ah,000h	; 8612  TOR RUIZ.

; ======================================================================
; CODIGO 0x861b..0x8628  (13 bytes)
; ======================================================================


	ld a,013h		;861b
	ld e,a			;861d
	ld a,002h		;861e
	ld d,a			;8620
	ld (04102h),de		;8621   ; LOCATE columna 2, fila 19
	call 0d199h		;8625   ; PRINT "COPYRIGHT DINAMIC SOFT. 1987"

; ----------------------------------------------------------------------
; DATOS texto_8628: 'COPYRIGHT DINAMIC SOFT. 1987'
;   0x8628..0x8645  (29 bytes)
DATA_texto_8628:
	defb 043h,04fh,050h,059h,052h,049h,047h,048h,054h,020h,044h,049h,04eh,041h,04dh,049h	; 8628  COPYRIGHT DINAMI
	defb 043h,020h,053h,04fh,046h,054h,02eh,020h,031h,039h,038h,037h,000h	; 8638  C SOFT. 1987.

; ======================================================================
; CODIGO 0x8645..0x86fb  (182 bytes)
; ======================================================================


	ld hl,0ab5ah		;8645   ; op_guarda_color
	ex de,hl			;8648
	ld a,0fdh		;8649
	ld (de),a			;864b   ; POKE 0xAB5A (op_guarda_color), 253
	call banda_titulo		;864c   ; GOSUB banda_titulo
	call lee_ventana		;864f   ; GOSUB lee_ventana
bucle_menu:
	call pinta_vehiculo		;8652   ; GOSUB pinta_vehiculo
	ld a,001h		;8655
	call 0d17bh		;8657
	or a			;865a
	jp nz,menu_joystick		;865b   ; IF INKEY(1) <> 0 GOTO menu_joystick
	call define_teclas		;865e   ; GOSUB define_teclas
	ld a,040h		;8661
	ld (0ceach),a		;8663   ; vehY = 64
menu_joystick:
	ld a,002h		;8666
	call 0d17bh		;8668
	or a			;866b
	jp nz,menu_jugar		;866c   ; IF INKEY(2) <> 0 GOTO menu_jugar
	ld hl,0de13h		;866f   ; tecla_derecha
	ex de,hl			;8672
	ld a,04fh		;8673
	ld (de),a			;8675   ; POKE 0xDE13 (tecla_derecha), 79
	inc de			;8676
	ld a,04ch		;8677
	ld (de),a			;8679   ; POKE 0xDE14 (tecla_izquierda), 76
	inc de			;867a
	ld a,04dh		;867b
	ld (de),a			;867d   ; POKE 0xDE15 (tecla_arriba), 77
	inc de			;867e
	ld a,040h		;867f
	ld (de),a			;8681   ; POKE 0xDE16 (tecla_fuego1), 64
	inc de			;8682
	ld a,04eh		;8683
	ld (de),a			;8685   ; POKE 0xDE17 (tecla_abajo), 78
	inc de			;8686
	ld a,048h		;8687
	ld (de),a			;8689   ; POKE 0xDE18 (tecla_fuego2), 72
	inc de			;868a
	ld a,009h		;868b
	ld (de),a			;868d   ; POKE 0xDE19 (tecla_reiniciar), 9
	inc de			;868e
	ld a,000h		;868f
	ld (de),a			;8691   ; POKE 0xDE1A (tecla_pausa), 0
	ld a,050h		;8692
	ld (0ceach),a		;8694   ; vehY = 80
	ld a,001h		;8697
	ld (0cec0h),a		;8699   ; sin_leer_mando = 1
menu_jugar:
	ld a,003h		;869c
	call 0d17bh		;869e
	or a			;86a1
	jp nz,menu_musica		;86a2   ; IF INKEY(3) <> 0 GOTO menu_musica
	ld hl,0de3ah		;86a5   ; opcion_mandos
	ex de,hl			;86a8
	ld a,(0ceach)		;86a9   ; vehY
	ld (de),a			;86ac   ; POKE 0xDE3A (opcion_mandos), vehY
	jp empieza_partida		;86ad   ; GOTO empieza_partida
menu_musica:
	ld a,022h		;86b0
	call 0d17bh		;86b2
	or a			;86b5
	jp nz,menu_enemigos		;86b6   ; IF INKEY(34) <> 0 GOTO menu_enemigos
	call cambia_musica		;86b9   ; GOSUB cambia_musica

; ----------------------------------------------------------------------
; Mientras se espera en el menu, los enemigos de la primera fase pasan por la ventana: se fingen un vehiculo (35, 30) y la fase 3
; ----------------------------------------------------------------------
menu_enemigos:
	ld a,(0ceach)		;86bc   ; vehY
	ld (0cec2h),a		;86bf   ; copiaY = vehY
	ld a,023h		;86c2
	ld (0ceach),a		;86c4   ; vehY = 35
	ld a,01eh		;86c7
	ld (0cebch),a		;86c9   ; vehX = 30
	ld a,003h		;86cc
	ld (0ceb2h),a		;86ce   ; fase = 3
	call saca_enemigo		;86d1   ; GOSUB saca_enemigo
	call enemigos_todos		;86d4   ; GOSUB enemigos_todos
	call tiros_todos		;86d7   ; GOSUB tiros_todos
	call fuegos_todos		;86da   ; GOSUB fuegos_todos
	ld a,(0cec2h)		;86dd   ; copiaY
	ld (0ceach),a		;86e0   ; vehY = copiaY
	ld a,004h		;86e3
	ld (0cebch),a		;86e5   ; vehX = 4
	call vuelca_ventana		;86e8   ; GOSUB vuelca_ventana
	jp bucle_menu		;86eb   ; GOTO bucle_menu
borra_renglon:
	ld a,00eh		;86ee
	ld e,a			;86f0
	ld a,00ah		;86f1
	ld d,a			;86f3
	ld (04102h),de		;86f4   ; LOCATE columna 10, fila 14
	call 0d199h		;86f8   ; PRINT "              "

; ----------------------------------------------------------------------
; DATOS texto_86fb: '              '
;   0x86fb..0x870a  (15 bytes)
DATA_texto_86fb:
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,000h	; 86fb                .

; ======================================================================
; CODIGO 0x870a..0x8773  (105 bytes)
; ======================================================================


	ret			;870a   ; RETURN
cambia_musica:
	ld a,(0cec4h)		;870b   ; musica
	or a			;870e
	jp nz,apaga_musica		;870f   ; IF musica <> 0 GOTO apaga_musica
	call 0ba54h		;8712   ; GOSUB v_solo_efectos
	ld a,001h		;8715
	ld (0cec4h),a		;8717   ; musica = 1
	jp suelta_m		;871a   ; GOTO suelta_m
apaga_musica:
	ld hl,0dacah		;871d   ; cancion
	ld (0d098h),hl		;8720   ; parY = &cancion
	call 0ba56h		;8723   ; GOSUB v_toca_cancion
	ld a,000h		;8726
	ld (0cec4h),a		;8728   ; musica = 0
suelta_m:
	ld a,022h		;872b
	call 0d17bh		;872d
	or a			;8730
	jp nz,suelta_m_fin		;8731   ; IF INKEY(34) <> 0 GOTO suelta_m_fin
	jp suelta_m		;8734   ; GOTO suelta_m
suelta_m_fin:
	ret			;8737   ; RETURN

; ----------------------------------------------------------------------
; La tecla 1 no solo elige el teclado: pide las ocho teclas una por una (los ocho rotulos de nueve letras de 0xD100)
; ----------------------------------------------------------------------
define_teclas:
	ld a,000h		;8738
	ld (0cec0h),a		;873a   ; sin_leer_mando = 0
	call vuelca_ventana		;873d   ; GOSUB vuelca_ventana
	ld hl,00000h		;8740
	ld (0d0b2h),hl		;8743   ; i = 0
	ld a,040h		;8746
	call 0d17bh		;8748
	or a			;874b
	jp nz,define_empieza		;874c   ; IF INKEY(64) <> 0 GOTO define_empieza
	jp define_teclas		;874f   ; GOTO define_teclas
define_empieza:
	ld hl,0d1bch		;8752   ; color
	ex de,hl			;8755
	ld a,0a1h		;8756
	ld (de),a			;8758   ; POKE 0xD1BC (color), 161
	call borra_renglon		;8759   ; GOSUB borra_renglon
	ld a,000h		;875c
	ld (0d0b2h),a		;875e   ; i = 0
	ld a,007h		;8761
	ld (0d0e6h),a		;8763   ; fin_i = 7
define_tecla:
	ld a,00eh		;8766
	ld e,a			;8768
	ld a,00ch		;8769
	ld d,a			;876b
	ld (04102h),de		;876c   ; LOCATE columna 12, fila 14
	call 0d199h		;8770   ; PRINT " "

; ----------------------------------------------------------------------
; DATOS texto_8773: ' '
;   0x8773..0x8775  (2 bytes)
DATA_texto_8773:
	defb 020h,000h	; 8773

; ======================================================================
; CODIGO 0x8775..0x89d1  (604 bytes)
; ======================================================================


	ld a,000h		;8775
	ld (0d0b0h),a		;8777   ; letra = 0
	ld a,008h		;877a
	ld (0d0e4h),a		;877c   ; finLetra = 8
define_letra:
	ld hl,(0d0b2h)		;877f   ; i
	ld bc,00009h		;8782
	call 0d16ch		;8785
	ld bc,0d100h		;8788
	add hl,bc			;878b
	ld bc,(0d0b0h)		;878c   ; letra
	add hl,bc			;8790
	ld a,(hl)			;8791
	ld (0d098h),a		;8792   ; parY = PEEK((i) * 9 + 0xD100 + letra)
	ld a,(0d098h)		;8795   ; parY
	rst 18h			;8798   ; PRINT CHR$(parY)
	ld hl,0d0b0h		;8799   ; letra
	inc (hl)			;879c   ; letra = letra + 1
	ld a,(0d0e4h)		;879d   ; finLetra
	cp (hl)			;87a0
	jp nc,define_letra		;87a1   ; IF finLetra >= letra GOTO define_letra
	ld a,000h		;87a4
	call 0d196h		;87a6   ; PAUSE 0
	ld hl,0de13h		;87a9   ; tecla_derecha
	ld bc,(0d0b2h)		;87ac   ; i
	add hl,bc			;87b0
	ex de,hl			;87b1
	ld hl,0410fh		;87b2   ; tecla_pulsada
	ld a,(hl)			;87b5
	ld (de),a			;87b6   ; POKE &tecla_derecha + i, tecla_pulsada
	ld hl,000ach		;87b7
	ld (0cec6h),hl		;87ba   ; sonido = 172
	call suena		;87bd   ; GOSUB suena
	ld hl,0d0b2h		;87c0   ; i
	inc (hl)			;87c3   ; i = i + 1
	ld a,(0d0e6h)		;87c4   ; fin_i
	cp (hl)			;87c7
	jp nc,define_tecla		;87c8   ; IF fin_i >= i GOTO define_tecla
	ret			;87cb   ; RETURN

; ----------------------------------------------------------------------
; ===== LA PARTIDA =====
; ----------------------------------------------------------------------
empieza_partida:
	ld hl,0ab5ah		;87cc   ; op_guarda_color
	ex de,hl			;87cf
	ld a,0c9h		;87d0
	ld (de),a			;87d2   ; POKE 0xAB5A (op_guarda_color), 201
	ld hl,009c4h		;87d3
	ld (0cec8h),hl		;87d6   ; vidaExtra = 2500
	ld hl,0de26h		;87d9   ; cajaVehiculo
	ex de,hl			;87dc
	ld a,001h		;87dd
	ld (de),a			;87df   ; POKE 0xDE26 (cajaVehiculo), 1
	ld a,000h		;87e0
	ld (0ceb6h),a		;87e2   ; menu = 0
	call borra_pantalla		;87e5   ; GOSUB borra_pantalla
	ld hl,0000ch		;87e8
	ld (0cebah),hl		;87eb   ; dibujoVeh = 12
	ld a,030h		;87ee
	ld (0ceach),a		;87f0   ; vehY = 48
	ld a,00ah		;87f3
	ld (0cebch),a		;87f5   ; vehX = 10
	call dibuja_marcador		;87f8   ; GOSUB dibuja_marcador
	call pinta_vidas		;87fb   ; GOSUB pinta_vidas
	call pinta_puntos		;87fe   ; GOSUB pinta_puntos
	ld a,000h		;8801
	ld (0ceb2h),a		;8803   ; fase = 0
	call monta_fase		;8806   ; GOSUB monta_fase
	jp bucle		;8809   ; GOTO bucle

; ----------------------------------------------------------------------
; Pone a cero la fase, coge los cinco bytes del final de su mapa, dibuja el fondo y coloca los cuatro primeros objetos
; ----------------------------------------------------------------------
monta_fase:
	call 0a991h		;880c   ; GOSUB v_deshace
	ld hl,01da6h		;880f
	ld (0cecah),hl		;8812   ; gasolina = 7590
	ld a,000h		;8815
	ld (0cecch),a		;8817   ; sin_gasolina = 0
	ld a,000h		;881a
	ld (0ceceh),a		;881c   ; descentre = 0
	ld a,000h		;881f
	ld (0ced0h),a		;8821   ; salto = 0
	ld a,000h		;8824
	ld (0ced2h),a		;8826   ; pasoMapa = 0
	ld a,000h		;8829
	ld (0ced4h),a		;882b   ; en_hueco = 0
	ld a,000h		;882e
	ld (0cea8h),a		;8830   ; objeto_activo = 0
	ld a,000h		;8833
	ld (0ced6h),a		;8835   ; sitioMapa = 0
	ld a,000h		;8838
	ld (0cea4h),a		;883a   ; estado = 0
	ld hl,00172h		;883d
	ld bc,(0ceb2h)		;8840   ; fase
	call 0d16ch		;8844
	ld bc,07632h		;8847   ; mapas
	add hl,bc			;884a
	ld (0ced8h),hl		;884b   ; pMapa = (370) * fase + &mapas
	ld hl,00000h		;884e
	ld (0cedah),hl		;8851   ; fondoFase = 0
	ld hl,(0ced8h)		;8854   ; pMapa
	ld bc,0016dh		;8857
	add hl,bc			;885a
	ld l,(hl)			;885b
	ld h,000h		;885c
	ld (0cedah),hl		;885e   ; fondoFase = PEEK(pMapa + 365)
	ld hl,(0ced8h)		;8861   ; pMapa
	ld bc,0016eh		;8864
	add hl,bc			;8867
	ld a,(hl)			;8868
	ld (0cedch),a		;8869   ; xMaxima = PEEK(pMapa + 366)
	ld hl,(0ced8h)		;886c   ; pMapa
	ld bc,0016fh		;886f
	add hl,bc			;8872
	ld a,(hl)			;8873
	ld (0cedeh),a		;8874   ; xMinima = PEEK(pMapa + 367)
	ld hl,(0ced8h)		;8877   ; pMapa
	ld bc,00170h		;887a
	add hl,bc			;887d
	ld a,(hl)			;887e
	ld (0cebch),a		;887f   ; vehX = PEEK(pMapa + 368)
	ld hl,(0ced8h)		;8882   ; pMapa
	ld bc,00171h		;8885
	add hl,bc			;8888
	ld a,(hl)			;8889
	ld (0ceach),a		;888a   ; vehY = PEEK(pMapa + 369)
	call dibuja_fondo		;888d   ; GOSUB dibuja_fondo
	ld hl,075ech		;8890   ; objetos
	ld bc,00020h		;8893
	call 0d184h		;8896   ; FILL desde &objetos, 32 bytes
	ld hl,075ech		;8899   ; objetos
	ld bc,00020h		;889c
	add hl,bc			;889f
	ex de,hl			;88a0
	ld a,0ffh		;88a1
	ld (de),a			;88a3   ; POKE 0x760C, 255
	ld hl,00000h		;88a4
	ld (0d0b2h),hl		;88a7   ; i = 0
	ld hl,00003h		;88aa
	inc hl			;88ad
	ld (0d0e6h),hl		;88ae   ; fin_i = 4
primeros_objetos:
	call lee_mapa		;88b1   ; GOSUB lee_mapa
	ld a,000h		;88b4
	ld (0cee0h),a		;88b6   ; claseObjeto = 0
	call clase_hueco		;88b9   ; GOSUB clase_hueco
	ld hl,(0d0b2h)		;88bc   ; i
	inc hl			;88bf
	ld (0d0b2h),hl		;88c0   ; i = i + 1
	ld de,(0d0e6h)		;88c3   ; fin_i
	xor a			;88c7
	sbc hl,de		;88c8
	jp c,primeros_objetos		;88ca   ; IF i + 1 < fin_i GOTO primeros_objetos
	ld a,00ch		;88cd
	ld (0cebah),a		;88cf   ; dibujoVeh = 12
	ld a,000h		;88d2
	ld (0ceb0h),a		;88d4   ; en_tierra = 0
	ld a,(0ceb2h)		;88d7   ; fase
	or a			;88da
	jp z,monta_fase_fin		;88db   ; IF fase = 0 GOTO monta_fase_fin
	ld a,000h		;88de
	ld (0cee2h),a		;88e0   ; giroHeli = 0
	ld a,000h		;88e3
	ld (0cee4h),a		;88e5   ; helice = 0
	ld a,001h		;88e8
	ld (0ceb0h),a		;88ea   ; en_tierra = 1
monta_fase_fin:
	call borra_enemigos		;88ed   ; GOSUB borra_enemigos
	call pinta_vehiculo_marcador		;88f0   ; GOSUB pinta_vehiculo_marcador
	call nada		;88f3   ; GOSUB nada
	call objetos_todos		;88f6   ; GOSUB objetos_todos
	ret			;88f9   ; RETURN

; ----------------------------------------------------------------------
; El vehiculo de la fase, en azul, en el centro del marcador
; ----------------------------------------------------------------------
pinta_vehiculo_marcador:
	ld hl,0d1b4h		;88fa   ; aPantalla
	ex de,hl			;88fd
	ld a,000h		;88fe
	ld (de),a			;8900   ; POKE 0xD1B4 (aPantalla), 0
	ld hl,0d1bch		;8901   ; color
	ex de,hl			;8904
	ld a,021h		;8905
	ld (de),a			;8907   ; POKE 0xD1BC (color), 33
	ld hl,0000ch		;8908
	ld (0cee6h),hl		;890b   ; dibujo = 12
	ld a,(0ceb2h)		;890e   ; fase
	or a			;8911
	jp z,pinta_vehiculo_marcador_2		;8912   ; IF fase = 0 GOTO pinta_vehiculo_marcador_2
	ld hl,00006h		;8915
	ld (0cee6h),hl		;8918   ; dibujo = 6
pinta_vehiculo_marcador_2:
	ld hl,0d2feh		;891b   ; op_copia_color
	ex de,hl			;891e
	ld a,021h		;891f
	ld (de),a			;8921   ; POKE 0xD2FE (op_copia_color), 33
	ld hl,00018h		;8922
	ld (0d0a0h),hl		;8925   ; alto = 24
	ld hl,0000ah		;8928
	ld (0d0a2h),hl		;892b   ; ancho = 10
	ld hl,0d098h		;892e   ; parY
	ex de,hl			;8931
	ld a,088h		;8932
	ld (de),a			;8934   ; POKE 0xD098 (parY), 136
	inc de			;8935
	ld a,005h		;8936
	ld (de),a			;8938   ; POKE 0xD099 (parX), 5
	ld hl,(0cee6h)		;8939   ; dibujo
	ld bc,06a28h		;893c   ; dibujos
	add hl,bc			;893f
	ld a,(hl)			;8940
	inc hl			;8941
	ld h,(hl)			;8942
	ld l,a			;8943
	ld bc,04150h		;8944
	add hl,bc			;8947
	ld (0d09ah),hl		;8948   ; parPuntero = DEEK(dibujo + &dibujos) + 0x4150
	call 0ba0ch		;894b   ; GOSUB v_compone_pieza
	call 0d24ch		;894e   ; GOSUB pinta_pieza_lib   ()
	ld hl,0d2feh		;8951   ; op_copia_color
	ex de,hl			;8954
	ld a,0c9h		;8955
	ld (de),a			;8957   ; POKE 0xD2FE (op_copia_color), 201
	ret			;8958   ; RETURN
borra_enemigos:
	ld hl,0d53dh		;8959   ; op_relleno
	ex de,hl			;895c
	ld a,000h		;895d
	ld (de),a			;895f   ; POKE 0xD53D (op_relleno), 0
	ld hl,07592h		;8960   ; enemigos
	ld bc,00014h		;8963
	call 0d184h		;8966   ; FILL desde &enemigos, 20 bytes
	ld hl,07592h		;8969   ; enemigos
	ld bc,00014h		;896c
	add hl,bc			;896f
	ex de,hl			;8970
	ld a,0ffh		;8971
	ld (de),a			;8973   ; POKE 0x75A6, 255
	ld hl,07bfah		;8974   ; tiros
	ld bc,00030h		;8977
	call 0d184h		;897a   ; FILL desde &tiros, 48 bytes
	ld hl,075c4h		;897d   ; fuegos
	ld bc,0001eh		;8980
	call 0d184h		;8983   ; FILL desde &fuegos, 30 bytes
	ret			;8986   ; RETURN
quita_vida:
	ld a,(0ceb8h)		;8987   ; vidas
	ld c,001h		;898a
	sub c			;898c
	ld (0ceb8h),a		;898d   ; vidas = vidas - 1
	call borra_enemigos		;8990   ; GOSUB borra_enemigos
pinta_vidas:
	ld hl,0d1bch		;8993   ; color
	ex de,hl			;8996
	ld a,0f1h		;8997
	ld (de),a			;8999   ; POKE 0xD1BC (color), 241
pinta_vidas_color:
	ld a,012h		;899a
	ld e,a			;899c
	ld a,002h		;899d
	ld d,a			;899f
	ld (04102h),de		;89a0   ; LOCATE columna 2, fila 18
	ld a,(0ceb8h)		;89a4   ; vidas
	rst 18h			;89a7   ; PRINT CHR$(vidas)
	ld a,(0ceb8h)		;89a8   ; vidas
	ld e,a			;89ab
	ld a,030h		;89ac
	cp e			;89ae
	jp nc,sin_vidas		;89af   ; IF vidas <= 48 GOTO sin_vidas
	ret			;89b2   ; RETURN
sin_vidas:
	call mision_fracasada		;89b3   ; GOSUB mision_fracasada
	ld hl,0d1bch		;89b6   ; color
	ex de,hl			;89b9
	ld a,0f1h		;89ba
	ld (de),a			;89bc   ; POKE 0xD1BC (color), 241
	ld hl,0d1b5h		;89bd   ; anchoBufer
	ex de,hl			;89c0
	ld a,020h		;89c1
	ld (de),a			;89c3   ; POKE 0xD1B5 (anchoBufer), 32
	ld a,009h		;89c4
	ld e,a			;89c6
	ld a,003h		;89c7
	ld d,a			;89c9
	ld (04102h),de		;89ca   ; LOCATE columna 3, fila 9
	call 0d199h		;89ce   ; PRINT "HAS PERDIDO TUS EFECTIVOS."

; ----------------------------------------------------------------------
; DATOS texto_89d1: 'HAS PERDIDO TUS EFECTIVOS.'
;   0x89d1..0x89ec  (27 bytes)
DATA_texto_89d1:
	defb 048h,041h,053h,020h,050h,045h,052h,044h,049h,044h,04fh,020h,054h,055h,053h,020h	; 89d1  HAS PERDIDO TUS 
	defb 045h,046h,045h,043h,054h,049h,056h,04fh,053h,02eh,000h	; 89e1  EFECTIVOS..

; ======================================================================
; CODIGO 0x89ec..0x8aab  (191 bytes)
; ======================================================================


	ld hl,0d1b5h		;89ec   ; anchoBufer
	ex de,hl			;89ef
	ld a,01eh		;89f0
	ld (de),a			;89f2   ; POKE 0xD1B5 (anchoBufer), 30
	ld a,000h		;89f3
	call 0d196h		;89f5   ; PAUSE 0
	ret			;89f8   ; RETURN

; ----------------------------------------------------------------------
; Algunos objetos llevan color propio: el poste (78) y el edificio (82) en rojo, la torre (56) en amarillo, y las nubes en cian (64) y en blanco (66). Los
; demas se pintan sin tocar el color del fondo (el ret de 0xAB5A)
; ----------------------------------------------------------------------
color_del_objeto:
	ld a,(0cee6h)		;89f9   ; dibujo
	ld e,a			;89fc
	ld a,04eh		;89fd
	cp e			;89ff
	jp nz,color_del_objeto_56		;8a00   ; IF dibujo <> 78 GOTO color_del_objeto_56
	ld hl,0d1bch		;8a03   ; color
	ex de,hl			;8a06
	ld a,081h		;8a07
	ld (de),a			;8a09   ; POKE 0xD1BC (color), 129
	jp activa_color		;8a0a   ; GOTO activa_color
color_del_objeto_56:
	ld a,(0cee6h)		;8a0d   ; dibujo
	ld e,a			;8a10
	ld a,038h		;8a11
	cp e			;8a13
	jp nz,color_del_objeto_82		;8a14   ; IF dibujo <> 56 GOTO color_del_objeto_82
	ld hl,0d1bch		;8a17   ; color
	ex de,hl			;8a1a
	ld a,0b1h		;8a1b
	ld (de),a			;8a1d   ; POKE 0xD1BC (color), 177
	jp activa_color		;8a1e   ; GOTO activa_color
color_del_objeto_82:
	ld a,(0cee6h)		;8a21   ; dibujo
	ld e,a			;8a24
	ld a,052h		;8a25
	cp e			;8a27
	jp nz,color_del_objeto_64		;8a28   ; IF dibujo <> 82 GOTO color_del_objeto_64
	ld hl,0d1bch		;8a2b   ; color
	ex de,hl			;8a2e
	ld a,081h		;8a2f
	ld (de),a			;8a31   ; POKE 0xD1BC (color), 129
	jp activa_color		;8a32   ; GOTO activa_color
color_del_objeto_64:
	ld a,(0cee6h)		;8a35   ; dibujo
	ld e,a			;8a38
	ld a,040h		;8a39
	cp e			;8a3b
	jp nz,color_del_objeto_66		;8a3c   ; IF dibujo <> 64 GOTO color_del_objeto_66
	ld hl,0d1bch		;8a3f   ; color
	ex de,hl			;8a42
	ld a,071h		;8a43
	ld (de),a			;8a45   ; POKE 0xD1BC (color), 113
	jp activa_color		;8a46   ; GOTO activa_color
color_del_objeto_66:
	ld a,(0cee6h)		;8a49   ; dibujo
	ld e,a			;8a4c
	ld a,042h		;8a4d
	cp e			;8a4f
	jp nz,color_del_objeto_ninguno		;8a50   ; IF dibujo <> 66 GOTO color_del_objeto_ninguno
	ld hl,0d1bch		;8a53   ; color
	ex de,hl			;8a56
	ld a,0f1h		;8a57
	ld (de),a			;8a59   ; POKE 0xD1BC (color), 241
	jp activa_color		;8a5a   ; GOTO activa_color
color_del_objeto_ninguno:
	ret			;8a5d   ; RETURN
activa_color:
	ld hl,0ab5ah		;8a5e   ; op_guarda_color
	ex de,hl			;8a61
	ld a,0fdh		;8a62
	ld (de),a			;8a64   ; POKE 0xAB5A (op_guarda_color), 253
	ret			;8a65   ; RETURN
lee_fuego2:
	ld hl,0de12h		;8a66   ; teclas
	ld bc,00006h		;8a69
	add hl,bc			;8a6c
	ld a,(hl)			;8a6d
	call 0d17bh		;8a6e
	or a			;8a71
	jp nz,fuego2_suelto		;8a72   ; IF INKEY(tecla_fuego2) <> 0 GOTO fuego2_suelto
	ld hl,00000h		;8a75
	ld (0d098h),hl		;8a78   ; parY = 0
	ret			;8a7b   ; RETURN
fuego2_suelto:
	ld hl,00001h		;8a7c
	ld (0d098h),hl		;8a7f   ; parY = 1
	ret			;8a82   ; RETURN
pinta_puntos:
	ld hl,0d1bch		;8a83   ; color
	ex de,hl			;8a86
	ld a,0f1h		;8a87
	ld (de),a			;8a89   ; POKE 0xD1BC (color), 241

; ----------------------------------------------------------------------
; Los puntos se guardan divididos por diez: el 0 final se pinta aparte. Cada 25.000 puntos, una vida mas, hasta seis
; ----------------------------------------------------------------------
pinta_puntos_color:
	ld hl,0d802h		;8a8a   ; op_signo
	ex de,hl			;8a8d
	ld a,018h		;8a8e
	ld (de),a			;8a90   ; POKE 0xD802 (op_signo), 24
	ld hl,0d1b1h		;8a91   ; modoNumero
	ex de,hl			;8a94
	ld a,001h		;8a95
	ld (de),a			;8a97   ; POKE 0xD1B1 (modoNumero), 1
	ld a,013h		;8a98
	ld e,a			;8a9a
	ld a,00eh		;8a9b
	ld d,a			;8a9d
	ld (04102h),de		;8a9e   ; LOCATE columna 14, fila 19
	ld hl,(0cee8h)		;8aa2   ; puntos
	call 0d19ch		;8aa5   ; PRINT puntos
	call 0d199h		;8aa8   ; PRINT "0"

; ----------------------------------------------------------------------
; DATOS texto_8aab: '0'
;   0x8aab..0x8aad  (2 bytes)
DATA_texto_8aab:
	defb 030h,000h	; 8aab

; ======================================================================
; CODIGO 0x8aad..0x8b0c  (95 bytes)
; ======================================================================


	ld hl,(0cec8h)		;8aad   ; vidaExtra
	ex de,hl			;8ab0
	ld hl,(0cee8h)		;8ab1   ; puntos
	xor a			;8ab4
	sbc hl,de		;8ab5
	jp c,pinta_puntos_fin		;8ab7   ; IF puntos < vidaExtra GOTO pinta_puntos_fin
	ld hl,(0cec8h)		;8aba   ; vidaExtra
	ld bc,009c4h		;8abd
	add hl,bc			;8ac0
	ld (0cec8h),hl		;8ac1   ; vidaExtra = vidaExtra + 2500
	ld a,(0ceb8h)		;8ac4   ; vidas
	ld e,a			;8ac7
	ld a,035h		;8ac8
	cp e			;8aca
	jp c,pinta_puntos_fin		;8acb   ; IF vidas > 53 GOTO pinta_puntos_fin
	ld a,001h		;8ace
	ld (0ceaah),a		;8ad0   ; destello = 1
	ld a,004h		;8ad3
	ld (0ceeah),a		;8ad5   ; coloresHUD = 4
	ld a,001h		;8ad8
	ld (0ceech),a		;8ada   ; prioridadSonido = 1
	ld hl,0dd36h		;8add   ; efectos
	ld bc,00064h		;8ae0
	add hl,bc			;8ae3
	ld (0d09ah),hl		;8ae4   ; parPuntero = 0xDD9A
	call suena_ya		;8ae7   ; GOSUB suena_ya
	ld a,(0ceb8h)		;8aea   ; vidas
	ld c,001h		;8aed
	add a,c			;8aef
	ld (0ceb8h),a		;8af0   ; vidas = vidas + 1
	call pinta_vidas		;8af3   ; GOSUB pinta_vidas
pinta_puntos_fin:
	ret			;8af6   ; RETURN
mision_fracasada:
	ld a,001h		;8af7
	ld (0cea6h),a		;8af9   ; fin_partida = 1
	call limpia_ventana		;8afc   ; GOSUB limpia_ventana
	ld a,007h		;8aff
	ld e,a			;8b01
	ld a,005h		;8b02
	ld d,a			;8b04
	ld (04102h),de		;8b05   ; LOCATE columna 5, fila 7
	call 0d199h		;8b09   ; PRINT "LA MISION HA FRACASADO"

; ----------------------------------------------------------------------
; DATOS texto_8b0c: 'LA MISION HA FRACASADO'
;   0x8b0c..0x8b23  (23 bytes)
DATA_texto_8b0c:
	defb 04ch,041h,020h,04dh,049h,053h,049h,04fh,04eh,020h,048h,041h,020h,046h,052h,041h	; 8b0c  LA MISION HA FRA
	defb 043h,041h,053h,041h,044h,04fh,000h	; 8b1c

; ======================================================================
; CODIGO 0x8b23..0x8b34  (17 bytes)
; ======================================================================


	ret			;8b23   ; RETURN
sin_gasolina_texto:
	call limpia_ventana		;8b24   ; GOSUB limpia_ventana
	ld a,008h		;8b27
	ld e,a			;8b29
	ld a,004h		;8b2a
	ld d,a			;8b2c
	ld (04102h),de		;8b2d   ; LOCATE columna 4, fila 8
	call 0d199h		;8b31   ; PRINT "HELICOPTERO SIN GASOLINA."

; ----------------------------------------------------------------------
; DATOS texto_8b34: 'HELICOPTERO SIN GASOLINA.'
;   0x8b34..0x8b4e  (26 bytes)
DATA_texto_8b34:
	defb 048h,045h,04ch,049h,043h,04fh,050h,054h,045h,052h,04fh,020h,053h,049h,04eh,020h	; 8b34  HELICOPTERO SIN 
	defb 047h,041h,053h,04fh,04ch,049h,04eh,041h,02eh,000h	; 8b44  GASOLINA..

; ======================================================================
; CODIGO 0x8b4e..0x8b71  (35 bytes)
; ======================================================================


	jp espera_tecla		;8b4e   ; GOTO espera_tecla
fase_completada:
	ld hl,0d1b1h		;8b51   ; modoNumero
	ex de,hl			;8b54
	ld a,000h		;8b55
	ld (de),a			;8b57   ; POKE 0xD1B1 (modoNumero), 0
	call limpia_ventana		;8b58   ; GOSUB limpia_ventana
	ld a,(0ceb2h)		;8b5b   ; fase
	ld c,001h		;8b5e
	add a,c			;8b60
	ld (0ceb2h),a		;8b61   ; fase = fase + 1
	ld a,008h		;8b64
	ld e,a			;8b66
	ld a,008h		;8b67
	ld d,a			;8b69
	ld (04102h),de		;8b6a   ; LOCATE columna 8, fila 8
	call 0d199h		;8b6e   ; PRINT "COMPLETADA FASE "

; ----------------------------------------------------------------------
; DATOS texto_8b71: 'COMPLETADA FASE '
;   0x8b71..0x8b82  (17 bytes)
DATA_texto_8b71:
	defb 043h,04fh,04dh,050h,04ch,045h,054h,041h,044h,041h,020h,046h,041h,053h,045h,020h	; 8b71  COMPLETADA FASE 
	defb 000h	; 8b81

; ======================================================================
; CODIGO 0x8b82..0x8bb4  (50 bytes)
; ======================================================================


	ld a,(0ceb2h)		;8b82   ; fase
	call 0d19fh		;8b85   ; PRINT fase
	call prima_aterrizaje		;8b88   ; GOSUB prima_aterrizaje
	call mira_clave		;8b8b   ; GOSUB mira_clave
	jp espera_tecla		;8b8e   ; GOTO espera_tecla

; ----------------------------------------------------------------------
; ===== LA CLAVE DE LA SEGUNDA PARTE =====
; Al completar la cuarta fase se imprime el numero de 0xCEB4, que 0x8532 deja siempre en 0x915F. En 0x8A8A el programa ha quitado
; el signo a la rutina de imprimir (0xD802), asi que sale 37215
; ----------------------------------------------------------------------
mira_clave:
	ld a,(0ceb2h)		;8b91   ; fase
	ld e,a			;8b94
	ld a,004h		;8b95
	cp e			;8b97
	jp nz,mira_clave_fin		;8b98   ; IF fase <> 4 GOTO mira_clave_fin
	ld a,019h		;8b9b
	call 0d196h		;8b9d   ; PAUSE 25
	ld hl,0d1bch		;8ba0   ; color
	ex de,hl			;8ba3
	ld a,0f1h		;8ba4
	ld (de),a			;8ba6   ; POKE 0xD1BC (color), 241
	ld a,00ah		;8ba7
	ld e,a			;8ba9
	ld a,005h		;8baa
	ld d,a			;8bac
	ld (04102h),de		;8bad   ; LOCATE columna 5, fila 10
	call 0d199h		;8bb1   ; PRINT "CODIGO DE ACCESO: "

; ----------------------------------------------------------------------
; DATOS texto_8bb4: 'CODIGO DE ACCESO: '
;   0x8bb4..0x8bc7  (19 bytes)
DATA_texto_8bb4:
	defb 043h,04fh,044h,049h,047h,04fh,020h,044h,045h,020h,041h,043h,043h,045h,053h,04fh	; 8bb4  CODIGO DE ACCESO
	defb 03ah,020h,000h	; 8bc4

; ======================================================================
; CODIGO 0x8bc7..0x8c0a  (67 bytes)
; ======================================================================


	ld hl,(0ceb4h)		;8bc7   ; clave
	call 0d19ch		;8bca   ; PRINT clave
	ld a,001h		;8bcd
	ld (0cea6h),a		;8bcf   ; fin_partida = 1
mira_clave_fin:
	ret			;8bd2   ; RETURN
prima_aterrizaje:
	ld a,(0ceceh)		;8bd3   ; descentre
	or a			;8bd6
	jp z,prima_vida		;8bd7   ; IF descentre = 0 GOTO prima_vida
	ld a,(0ceceh)		;8bda   ; descentre
	ld c,001h		;8bdd
	sub c			;8bdf
	ld (0ceceh),a		;8be0   ; descentre = descentre - 1
	ld hl,0d1b1h		;8be3   ; modoNumero
	ex de,hl			;8be6
	ld a,001h		;8be7
	ld (de),a			;8be9   ; POKE 0xD1B1 (modoNumero), 1
	ld hl,(0ceceh)		;8bea   ; descentre
	ld bc,00064h		;8bed
	call 0d16ch		;8bf0
	ld (0ceeeh),hl		;8bf3   ; prima = (descentre) * 100
	ld hl,0d1bch		;8bf6   ; color
	ex de,hl			;8bf9
	ld a,0f1h		;8bfa
	ld (de),a			;8bfc   ; POKE 0xD1BC (color), 241
	ld a,00dh		;8bfd
	ld e,a			;8bff
	ld a,005h		;8c00
	ld d,a			;8c02
	ld (04102h),de		;8c03   ; LOCATE columna 5, fila 13
	call 0d199h		;8c07   ; PRINT "BONUS ATERRIZAJE "

; ----------------------------------------------------------------------
; DATOS texto_8c0a: 'BONUS ATERRIZAJE '
;   0x8c0a..0x8c1c  (18 bytes)
DATA_texto_8c0a:
	defb 042h,04fh,04eh,055h,053h,020h,041h,054h,045h,052h,052h,049h,05ah,041h,04ah,045h	; 8c0a  BONUS ATERRIZAJE
	defb 020h,000h	; 8c1a

; ======================================================================
; CODIGO 0x8c1c..0x8c5f  (67 bytes)
; ======================================================================


	ld hl,(0ceeeh)		;8c1c   ; prima
	call 0d19ch		;8c1f   ; PRINT prima
	ld hl,(0cee8h)		;8c22   ; puntos
	ld bc,00064h		;8c25
	add hl,bc			;8c28
	ld (0cee8h),hl		;8c29   ; puntos = puntos + 100
	ld hl,000a8h		;8c2c
	ld (0cec6h),hl		;8c2f   ; sonido = 168
	call suena		;8c32   ; GOSUB suena
	call pinta_puntos		;8c35   ; GOSUB pinta_puntos
	ld a,(0ceceh)		;8c38   ; descentre
	ld c,001h		;8c3b
	add a,c			;8c3d
	call 0d196h		;8c3e   ; PAUSE descentre + 1
prima_vida:
	ld a,(0ceaah)		;8c41   ; destello
	or a			;8c44
	jp z,prima_fin		;8c45   ; IF destello = 0 GOTO prima_fin
	call destella		;8c48   ; GOSUB destella
prima_fin:
	ld a,(0ceceh)		;8c4b   ; descentre
	or a			;8c4e
	jp nz,prima_sigue		;8c4f   ; IF descentre <> 0 GOTO prima_sigue
	ld a,00dh		;8c52
	ld e,a			;8c54
	ld a,005h		;8c55
	ld d,a			;8c57
	ld (04102h),de		;8c58   ; LOCATE columna 5, fila 13
	call 0d199h		;8c5c   ; PRINT "                       "

; ----------------------------------------------------------------------
; DATOS texto_8c5f: '                       '
;   0x8c5f..0x8c77  (24 bytes)
DATA_texto_8c5f:
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 8c5f                  
	defb 020h,020h,020h,020h,020h,020h,020h,000h	; 8c6f         .

; ======================================================================
; CODIGO 0x8c77..0x90e6  (1135 bytes)
; ======================================================================


	ret			;8c77   ; RETURN
prima_sigue:
	jp prima_aterrizaje		;8c78   ; GOTO prima_aterrizaje
limpia_ventana:
	call borra_ventana		;8c7b   ; GOSUB borra_ventana
	call nada		;8c7e   ; GOSUB nada
	call vuelca_ventana		;8c81   ; GOSUB vuelca_ventana
	ld hl,0d1bch		;8c84   ; color
	ex de,hl			;8c87
	ld a,0a1h		;8c88
	ld (de),a			;8c8a   ; POKE 0xD1BC (color), 161
	ret			;8c8b   ; RETURN

; ----------------------------------------------------------------------
; Al ganar una vida el marco, los puntos y las vidas cambian de color doce veces
; ----------------------------------------------------------------------
destella:
	call colorea_marcador		;8c8c   ; GOSUB colorea_marcador
	ld a,(0ceeah)		;8c8f   ; coloresHUD
	ld e,a			;8c92
	ld a,004h		;8c93
	cp e			;8c95
	jp nz,destella_rojo		;8c96   ; IF coloresHUD <> 4 GOTO destella_rojo
	ld a,006h		;8c99
	ld (0ceeah),a		;8c9b   ; coloresHUD = 6
	jp destella_otro		;8c9e   ; GOTO destella_otro
destella_rojo:
	ld a,004h		;8ca1
	ld (0ceeah),a		;8ca3   ; coloresHUD = 4
	ld hl,0d1bch		;8ca6   ; color
	ex de,hl			;8ca9
	ld a,0a1h		;8caa
	ld (de),a			;8cac   ; POKE 0xD1BC (color), 161
	call pinta_puntos_color		;8cad   ; GOSUB pinta_puntos_color
	call pinta_vidas_color		;8cb0   ; GOSUB pinta_vidas_color
	jp destella_cuenta		;8cb3   ; GOTO destella_cuenta
destella_otro:
	ld hl,00000h		;8cb6
	ld (0cee6h),hl		;8cb9   ; dibujo = 0
	ld a,(0ceeah)		;8cbc   ; coloresHUD
	ld (0cee6h),a		;8cbf   ; dibujo = coloresHUD
	ld hl,0d1bch		;8cc2   ; color
	ex de,hl			;8cc5
	ld a,081h		;8cc6
	ld (de),a			;8cc8   ; POKE 0xD1BC (color), 129
	call pinta_puntos_color		;8cc9   ; GOSUB pinta_puntos_color
	call pinta_vidas_color		;8ccc   ; GOSUB pinta_vidas_color
destella_cuenta:
	ld a,(0ceaah)		;8ccf   ; destello
	ld c,001h		;8cd2
	add a,c			;8cd4
	ld (0ceaah),a		;8cd5   ; destello = destello + 1
	ld a,(0ceaah)		;8cd8   ; destello
	ld e,a			;8cdb
	ld a,00ch		;8cdc
	cp e			;8cde
	jp nc,destella_fin		;8cdf   ; IF destello <= 12 GOTO destella_fin
	call pinta_puntos		;8ce2   ; GOSUB pinta_puntos
	call pinta_vidas		;8ce5   ; GOSUB pinta_vidas
	ld a,000h		;8ce8
	ld (0ceaah),a		;8cea   ; destello = 0
destella_fin:
	ret			;8ced   ; RETURN

; ----------------------------------------------------------------------
; El rotulo del menu entra desde arriba: Y de 200 (que es -56) a 264 (que es 8), de cuatro en cuatro
; ----------------------------------------------------------------------
banda_titulo:
	ld hl,00000h		;8cee
	ld (0d0b2h),hl		;8cf1   ; i = 0
	ld hl,00040h		;8cf4
	inc hl			;8cf7
	ld (0d0e6h),hl		;8cf8   ; fin_i = 65
banda_titulo_paso:
	ld hl,0d098h		;8cfb   ; parY
	ex de,hl			;8cfe
	ld a,0c8h		;8cff
	ld hl,0d0b2h		;8d01   ; i
	ld c,(hl)			;8d04
	add a,c			;8d05
	ld (de),a			;8d06   ; POKE 0xD098 (parY), 200 + i
	inc de			;8d07
	ld a,006h		;8d08
	ld (de),a			;8d0a   ; POKE 0xD099 (parX), 6
	ld hl,06c78h		;8d0b   ; bandaTitulo
	ld (0d09ah),hl		;8d0e   ; parPuntero = &bandaTitulo
	ld hl,0d1bch		;8d11   ; color
	ex de,hl			;8d14
	ld a,071h		;8d15
	ld (de),a			;8d17   ; POKE 0xD1BC (color), 113
	call 0a988h		;8d18   ; GOSUB v_pinta_dibujo
	call vuelca_ventana		;8d1b   ; GOSUB vuelca_ventana
	ld hl,(0d0b2h)		;8d1e   ; i
	ld bc,00003h		;8d21
	add hl,bc			;8d24
	ld (0d0b2h),hl		;8d25   ; i = i + 3
	ld hl,(0d0b2h)		;8d28   ; i
	inc hl			;8d2b
	ld (0d0b2h),hl		;8d2c   ; i = i + 1
	ld de,(0d0e6h)		;8d2f   ; fin_i
	xor a			;8d33
	sbc hl,de		;8d34
	jp c,banda_titulo_paso		;8d36   ; IF i + 1 < fin_i GOTO banda_titulo_paso
	ret			;8d39   ; RETURN
pinta_gasolina:
	ld hl,0d1bch		;8d3a   ; color
	ex de,hl			;8d3d
	ld a,0f1h		;8d3e
	ld (de),a			;8d40   ; POKE 0xD1BC (color), 241
	ld hl,0d1b1h		;8d41   ; modoNumero
	ex de,hl			;8d44
	ld a,001h		;8d45
	ld (de),a			;8d47   ; POKE 0xD1B1 (modoNumero), 1
	ld a,013h		;8d48
	ld e,a			;8d4a
	ld a,019h		;8d4b
	ld d,a			;8d4d
	ld (04102h),de		;8d4e   ; LOCATE columna 25, fila 19
	ld hl,(0cecah)		;8d52   ; gasolina
	call 0d19ch		;8d55   ; PRINT gasolina
	ret			;8d58   ; RETURN
explota_vehiculo:
	ld a,(0ceaeh)		;8d59   ; explota
	ld e,a			;8d5c
	ld a,001h		;8d5d
	cp e			;8d5f
	jp nz,explota_vehiculo_sigue		;8d60   ; IF explota <> 1 GOTO explota_vehiculo_sigue
	ld a,(0cebch)		;8d63   ; vehX
	ld (0cef0h),a		;8d66   ; fuegoX = vehX
	ld a,(0ceach)		;8d69   ; vehY
	ld (0cef2h),a		;8d6c   ; fuegoY = vehY
	call fuego_nuevo		;8d6f   ; GOSUB fuego_nuevo
explota_vehiculo_sigue:
	ld a,(0ceaeh)		;8d72   ; explota
	ld c,001h		;8d75
	add a,c			;8d77
	ld (0ceaeh),a		;8d78   ; explota = explota + 1
	ld a,(0ceaeh)		;8d7b   ; explota
	ld e,a			;8d7e
	ld a,003h		;8d7f
	cp e			;8d81
	jp c,explota_vehiculo_mira		;8d82   ; IF explota > 3 GOTO explota_vehiculo_mira
	call pinta_vehiculo		;8d85   ; GOSUB pinta_vehiculo
explota_vehiculo_mira:
	ld a,(0ceaeh)		;8d88   ; explota
	ld e,a			;8d8b
	ld a,006h		;8d8c
	cp e			;8d8e
	jp c,explota_vehiculo_fin		;8d8f   ; IF explota > 6 GOTO explota_vehiculo_fin
	ret			;8d92   ; RETURN
explota_vehiculo_fin:
	ld a,(0cecch)		;8d93   ; sin_gasolina
	or a			;8d96
	jp z,repite_fase		;8d97   ; IF sin_gasolina = 0 GOTO repite_fase
	call sin_gasolina_texto		;8d9a   ; GOSUB sin_gasolina_texto
repite_fase:
	call quita_vida		;8d9d   ; GOSUB quita_vida
	ld a,000h		;8da0
	ld (0ceaeh),a		;8da2   ; explota = 0
	jp monta_fase		;8da5   ; GOTO monta_fase

; ----------------------------------------------------------------------
; Un disparo, segun su trayectoria: 0 sube en diagonal, 1 baja hacia atras, 2 cae, 3 va recto hacia delante, 4 hacia atras,
; 5 sube mas empinado
; ----------------------------------------------------------------------
mueve_tiro:
	call choca_tiro		;8da8   ; GOSUB choca_tiro
	ld a,(0cef4h)		;8dab   ; trayectoria
	or a			;8dae
	jp nz,tiro_abajo_atras		;8daf   ; IF trayectoria <> 0 GOTO tiro_abajo_atras
	ld a,(0cef6h)		;8db2   ; tiroX
	ld c,003h		;8db5
	add a,c			;8db7
	ld (0cef6h),a		;8db8   ; tiroX = tiroX + 3
	ld a,(0cef8h)		;8dbb   ; tiroY
	ld c,004h		;8dbe
	sub c			;8dc0
	ld (0cef8h),a		;8dc1   ; tiroY = tiroY - 4
	ld a,02ah		;8dc4
	ld (0cefah),a		;8dc6   ; dibujoTiro = 42
tiro_abajo_atras:
	ld a,(0cef4h)		;8dc9   ; trayectoria
	ld e,a			;8dcc
	ld a,001h		;8dcd
	cp e			;8dcf
	jp nz,tiro_cae		;8dd0   ; IF trayectoria <> 1 GOTO tiro_cae
	ld a,(0cef6h)		;8dd3   ; tiroX
	ld c,003h		;8dd6
	sub c			;8dd8
	ld (0cef6h),a		;8dd9   ; tiroX = tiroX - 3
	ld a,(0cef8h)		;8ddc   ; tiroY
	ld c,004h		;8ddf
	add a,c			;8de1
	ld (0cef8h),a		;8de2   ; tiroY = tiroY + 4
	ld a,024h		;8de5
	ld (0cefah),a		;8de7   ; dibujoTiro = 36
tiro_cae:
	ld a,(0cef4h)		;8dea   ; trayectoria
	ld e,a			;8ded
	ld a,002h		;8dee
	cp e			;8df0
	jp nz,tiro_recto		;8df1   ; IF trayectoria <> 2 GOTO tiro_recto
	ld a,(0cef6h)		;8df4   ; tiroX
	ld c,001h		;8df7
	add a,c			;8df9
	ld (0cef6h),a		;8dfa   ; tiroX = tiroX + 1
	ld a,(0cef8h)		;8dfd   ; tiroY
	ld c,004h		;8e00
	add a,c			;8e02
	ld (0cef8h),a		;8e03   ; tiroY = tiroY + 4
	ld a,02ch		;8e06
	ld (0cefah),a		;8e08   ; dibujoTiro = 44
	ld a,(0ceb2h)		;8e0b   ; fase
	or a			;8e0e
	jp nz,tiro_recto		;8e0f   ; IF fase <> 0 GOTO tiro_recto
	ld a,02eh		;8e12
	ld (0cefah),a		;8e14   ; dibujoTiro = 46
	ld a,(0cef6h)		;8e17   ; tiroX
	ld c,001h		;8e1a
	add a,c			;8e1c
	ld (0cef6h),a		;8e1d   ; tiroX = tiroX + 1
tiro_recto:
	ld a,(0cef4h)		;8e20   ; trayectoria
	ld e,a			;8e23
	ld a,003h		;8e24
	cp e			;8e26
	jp nz,tiro_atras		;8e27   ; IF trayectoria <> 3 GOTO tiro_atras
	ld a,(0cef6h)		;8e2a   ; tiroX
	ld c,003h		;8e2d
	add a,c			;8e2f
	ld (0cef6h),a		;8e30   ; tiroX = tiroX + 3
	ld a,02eh		;8e33
	ld (0cefah),a		;8e35   ; dibujoTiro = 46
tiro_atras:
	ld a,(0cef4h)		;8e38   ; trayectoria
	ld e,a			;8e3b
	ld a,004h		;8e3c
	cp e			;8e3e
	jp nz,tiro_empinado		;8e3f   ; IF trayectoria <> 4 GOTO tiro_empinado
	ld a,(0cef6h)		;8e42   ; tiroX
	ld c,003h		;8e45
	sub c			;8e47
	ld (0cef6h),a		;8e48   ; tiroX = tiroX - 3
	ld a,02ch		;8e4b
	ld (0cefah),a		;8e4d   ; dibujoTiro = 44
tiro_empinado:
	ld a,(0cef4h)		;8e50   ; trayectoria
	ld e,a			;8e53
	ld a,005h		;8e54
	cp e			;8e56
	jp nz,tiro_enemigo		;8e57   ; IF trayectoria <> 5 GOTO tiro_enemigo
	ld a,(0cef6h)		;8e5a   ; tiroX
	ld c,002h		;8e5d
	add a,c			;8e5f
	ld (0cef6h),a		;8e60   ; tiroX = tiroX + 2
	ld a,(0cef8h)		;8e63   ; tiroY
	ld c,006h		;8e66
	sub c			;8e68
	ld (0cef8h),a		;8e69   ; tiroY = tiroY - 6
tiro_enemigo:
	ld a,(0d0cah)		;8e6c   ; n
	ld e,a			;8e6f
	ld a,003h		;8e70
	cp e			;8e72
	jp nc,tiro_pinta		;8e73   ; IF n <= 3 GOTO tiro_pinta
	ld a,026h		;8e76
	ld (0cefah),a		;8e78   ; dibujoTiro = 38
tiro_pinta:
	ld hl,00000h		;8e7b
	ld (0cee6h),hl		;8e7e   ; dibujo = 0
	ld a,(0cefah)		;8e81   ; dibujoTiro
	ld (0cee6h),a		;8e84   ; dibujo = dibujoTiro
	ld a,(0cef8h)		;8e87   ; tiroY
	ld (0cefch),a		;8e8a   ; pintaY = tiroY
	ld a,(0cef6h)		;8e8d   ; tiroX
	ld (0cefeh),a		;8e90   ; pintaX = tiroX
	jp pinta_dibujo		;8e93   ; GOTO pinta_dibujo

; ----------------------------------------------------------------------
; Busca un hueco entre los cuatro disparos propios (0x7BFA, seis bytes cada uno)
; ----------------------------------------------------------------------
dispara:
	ld hl,07bfah		;8e96   ; tiros
	ld (0d0b2h),hl		;8e99   ; i = &tiros
	ld hl,07bfah		;8e9c   ; tiros
	ld bc,00012h		;8e9f
	add hl,bc			;8ea2
	inc hl			;8ea3
	ld (0d0e6h),hl		;8ea4   ; fin_i = 0x7C0D
dispara_busca:
	ld hl,(0d0b2h)		;8ea7   ; i
	ld a,(hl)			;8eaa
	or a			;8eab
	jp nz,dispara_siguiente		;8eac   ; IF PEEK(i) <> 0 GOTO dispara_siguiente
	ld hl,(0d0b2h)		;8eaf   ; i
	ld (0d098h),hl		;8eb2   ; parY = i
	call tiro_nuevo		;8eb5   ; GOSUB tiro_nuevo
	ld hl,00000h		;8eb8
	ld (0cec6h),hl		;8ebb   ; sonido = 0
	call suena		;8ebe   ; GOSUB suena
	ret			;8ec1   ; RETURN
dispara_siguiente:
	ld hl,(0d0b2h)		;8ec2   ; i
	ld bc,00005h		;8ec5
	add hl,bc			;8ec8
	ld (0d0b2h),hl		;8ec9   ; i = i + 5
	ld hl,(0d0b2h)		;8ecc   ; i
	inc hl			;8ecf
	ld (0d0b2h),hl		;8ed0   ; i = i + 1
	ld de,(0d0e6h)		;8ed3   ; fin_i
	xor a			;8ed7
	sbc hl,de		;8ed8
	jp c,dispara_busca		;8eda   ; IF i + 1 < fin_i GOTO dispara_busca
	ret			;8edd   ; RETURN
tiro_nuevo:
	ld a,000h		;8ede
	ld (0cf00h),a		;8ee0   ; misil = 0
	ld a,(0ceb2h)		;8ee3   ; fase
	or a			;8ee6
	jp z,tiro_nuevo_jeep		;8ee7   ; IF fase = 0 GOTO tiro_nuevo_jeep
	jp tiro_nuevo_heli		;8eea   ; GOTO tiro_nuevo_heli
tiro_nuevo_jeep:
	ld a,000h		;8eed
	ld (0cef4h),a		;8eef   ; trayectoria = 0
	ld a,(0cf02h)		;8ef2   ; con_fuego1
	or a			;8ef5
	jp z,tiro_nuevo_jeep_fin		;8ef6   ; IF con_fuego1 = 0 GOTO tiro_nuevo_jeep_fin
	ld a,001h		;8ef9
	ld (0cf00h),a		;8efb   ; misil = 1
tiro_nuevo_jeep_fin:
	jp tiro_nuevo_guarda		;8efe   ; GOTO tiro_nuevo_guarda
tiro_nuevo_heli:
	ld a,002h		;8f01
	ld (0cef4h),a		;8f03   ; trayectoria = 2
	ld a,(0cf02h)		;8f06   ; con_fuego1
	or a			;8f09
	jp nz,tiro_nuevo_guarda		;8f0a   ; IF con_fuego1 <> 0 GOTO tiro_nuevo_guarda
	ld a,004h		;8f0d
	ld (0cef4h),a		;8f0f   ; trayectoria = 4
	ld a,(0cee2h)		;8f12   ; giroHeli
	ld e,a			;8f15
	ld a,006h		;8f16
	cp e			;8f18
	jp nz,tiro_nuevo_guarda		;8f19   ; IF giroHeli <> 6 GOTO tiro_nuevo_guarda
	ld a,001h		;8f1c
	ld (0cef4h),a		;8f1e   ; trayectoria = 1
tiro_nuevo_guarda:
	ld a,(0ceb2h)		;8f21   ; fase
	or a			;8f24
	jp nz,tiro_nuevo_guarda_heli		;8f25   ; IF fase <> 0 GOTO tiro_nuevo_guarda_heli
	ld hl,(0d098h)		;8f28   ; parY
	ex de,hl			;8f2b
	ld a,001h		;8f2c
	ld (de),a			;8f2e   ; POKE parY, 1
	inc de			;8f2f
	ld a,(0cebch)		;8f30   ; vehX
	ld c,003h		;8f33
	sub c			;8f35
	ld (de),a			;8f36   ; POKE parY + 1, vehX - 3
	inc de			;8f37
	ld a,(0ceach)		;8f38   ; vehY
	ld c,004h		;8f3b
	add a,c			;8f3d
	ld (de),a			;8f3e   ; POKE parY + 1 + 1, vehY + 4
	inc de			;8f3f
	ld a,(0cf00h)		;8f40   ; misil
	ld (de),a			;8f43   ; POKE parY + 1 + 1 + 1, misil
	inc de			;8f44
	ld a,(0cef4h)		;8f45   ; trayectoria
	ld (de),a			;8f48   ; POKE parY + 1 + 1 + 1 + 1, trayectoria
	inc de			;8f49
	ld a,(0cf04h)		;8f4a   ; sin_poner
	ld (de),a			;8f4d   ; POKE parY + 1 + 1 + 1 + 1 + 1, sin_poner
	ret			;8f4e   ; RETURN
tiro_nuevo_guarda_heli:
	ld hl,(0d098h)		;8f4f   ; parY
	ex de,hl			;8f52
	ld a,001h		;8f53
	ld (de),a			;8f55   ; POKE parY, 1
	inc de			;8f56
	ld a,(0cebch)		;8f57   ; vehX
	ld c,003h		;8f5a
	add a,c			;8f5c
	ld (de),a			;8f5d   ; POKE parY + 1, vehX + 3
	inc de			;8f5e
	ld a,(0ceach)		;8f5f   ; vehY
	ld c,014h		;8f62
	add a,c			;8f64
	ld (de),a			;8f65   ; POKE parY + 1 + 1, vehY + 20
	inc de			;8f66
	ld a,000h		;8f67
	ld (de),a			;8f69   ; POKE parY + 1 + 1 + 1, 0
	inc de			;8f6a
	ld a,(0cef4h)		;8f6b   ; trayectoria
	ld (de),a			;8f6e   ; POKE parY + 1 + 1 + 1 + 1, trayectoria
	ret			;8f6f   ; RETURN

; ----------------------------------------------------------------------
; Los ocho disparos: los cuatro primeros son del jugador y los cuatro ultimos, de los enemigos
; ----------------------------------------------------------------------
tiros_todos:
	ld a,000h		;8f70
	ld (0d0cah),a		;8f72   ; n = 0
	ld a,007h		;8f75
	ld (0d0feh),a		;8f77   ; fin_n = 7
tiros_uno:
	ld hl,(0d0cah)		;8f7a   ; n
	ld bc,00006h		;8f7d
	call 0d16ch		;8f80
	ld bc,07bfah		;8f83   ; tiros
	add hl,bc			;8f86
	ld (0cf06h),hl		;8f87   ; pTiro = (n) * 6 + &tiros
	ld hl,(0cf06h)		;8f8a   ; pTiro
	ld a,(hl)			;8f8d
	ld (0cf08h),a		;8f8e   ; tiroPaso = PEEK(pTiro)
	ld a,(0cf08h)		;8f91   ; tiroPaso
	or a			;8f94
	jp nz,tiros_paso		;8f95   ; IF tiroPaso <> 0 GOTO tiros_paso
	jp tiros_siguiente		;8f98   ; GOTO tiros_siguiente
tiros_paso:
	ld a,(0cf08h)		;8f9b   ; tiroPaso
	ld c,001h		;8f9e
	add a,c			;8fa0
	ld (0cf08h),a		;8fa1   ; tiroPaso = tiroPaso + 1
	ld hl,(0cf06h)		;8fa4   ; pTiro
	ld bc,00001h		;8fa7
	add hl,bc			;8faa
	ld a,(hl)			;8fab
	ld (0cef6h),a		;8fac   ; tiroX = PEEK(pTiro + 1)
	ld hl,(0cf06h)		;8faf   ; pTiro
	ld bc,00002h		;8fb2
	add hl,bc			;8fb5
	ld a,(hl)			;8fb6
	ld (0cef8h),a		;8fb7   ; tiroY = PEEK(pTiro + 2)
	ld hl,(0cf06h)		;8fba   ; pTiro
	ld bc,00003h		;8fbd
	add hl,bc			;8fc0
	ld a,(hl)			;8fc1
	ld (0cf00h),a		;8fc2   ; misil = PEEK(pTiro + 3)
	ld hl,(0cf06h)		;8fc5   ; pTiro
	ld bc,00004h		;8fc8
	add hl,bc			;8fcb
	ld a,(hl)			;8fcc
	ld (0cef4h),a		;8fcd   ; trayectoria = PEEK(pTiro + 4)
	ld hl,(0cf06h)		;8fd0   ; pTiro
	ld bc,00005h		;8fd3
	add hl,bc			;8fd6
	ld a,(hl)			;8fd7
	ld (0cefah),a		;8fd8   ; dibujoTiro = PEEK(pTiro + 5)

; ----------------------------------------------------------------------
; El misil del jeep sale en diagonal, cae en el paso 4 y va recto desde el 9
; ----------------------------------------------------------------------
	ld a,(0cf00h)		;8fdb   ; misil
	or a			;8fde
	jp z,misil_gira		;8fdf   ; IF misil = 0 GOTO misil_gira
	ld a,(0cf08h)		;8fe2   ; tiroPaso
	ld e,a			;8fe5
	ld a,004h		;8fe6
	cp e			;8fe8
	jp nz,misil_gira		;8fe9   ; IF tiroPaso <> 4 GOTO misil_gira
	ld a,002h		;8fec
	ld (0cef4h),a		;8fee   ; trayectoria = 2
misil_gira:
	ld a,(0cf00h)		;8ff1   ; misil
	or a			;8ff4
	jp z,tiros_mueve		;8ff5   ; IF misil = 0 GOTO tiros_mueve
	ld a,(0cf08h)		;8ff8   ; tiroPaso
	ld e,a			;8ffb
	ld a,009h		;8ffc
	cp e			;8ffe
	jp nz,tiros_mueve		;8fff   ; IF tiroPaso <> 9 GOTO tiros_mueve
	ld a,003h		;9002
	ld (0cef4h),a		;9004   ; trayectoria = 3
tiros_mueve:
	call mueve_tiro		;9007   ; GOSUB mueve_tiro
	ld hl,(0cf06h)		;900a   ; pTiro
	ex de,hl			;900d
	ld a,(0cf08h)		;900e   ; tiroPaso
	ld (de),a			;9011   ; POKE pTiro, tiroPaso
	inc de			;9012
	ld a,(0cef6h)		;9013   ; tiroX
	ld (de),a			;9016   ; POKE pTiro + 1, tiroX
	inc de			;9017
	ld a,(0cef8h)		;9018   ; tiroY
	ld (de),a			;901b   ; POKE pTiro + 1 + 1, tiroY
	inc de			;901c
	ld a,(0cf00h)		;901d   ; misil
	ld (de),a			;9020   ; POKE pTiro + 1 + 1 + 1, misil
	inc de			;9021
	ld a,(0cef4h)		;9022   ; trayectoria
	ld (de),a			;9025   ; POKE pTiro + 1 + 1 + 1 + 1, trayectoria
tiros_siguiente:
	ld hl,0d0cah		;9026   ; n
	inc (hl)			;9029   ; n = n + 1
	ld a,(0d0feh)		;902a   ; fin_n
	cp (hl)			;902d
	jp nc,tiros_uno		;902e   ; IF fin_n >= n GOTO tiros_uno
	ret			;9031   ; RETURN
choca_tiro:
	ld a,(0cef6h)		;9032   ; tiroX
	ld e,a			;9035
	ld a,03ch		;9036
	cp e			;9038
	jp nc,choca_tiro_enemigo		;9039   ; IF tiroX <= 60 GOTO choca_tiro_enemigo
	ld a,000h		;903c
	ld (0cf08h),a		;903e   ; tiroPaso = 0
choca_tiro_enemigo:
	call choca_tiro_con_enemigos		;9041   ; GOSUB choca_tiro_con_enemigos
	ld a,(0cf0ah)		;9044   ; choque
	or a			;9047
	jp z,choca_tiro_suelo		;9048   ; IF choque = 0 GOTO choca_tiro_suelo
	call perdona_recien_salido		;904b   ; GOSUB perdona_recien_salido
	ld a,(0cf0ah)		;904e   ; choque
	ld e,a			;9051
	ld a,0c8h		;9052
	cp e			;9054
	jp c,choca_tiro_suelo		;9055   ; IF choque > 200 GOTO choca_tiro_suelo
	ld hl,(0d09eh)		;9058   ; halladoFicha
	ex de,hl			;905b
	ld a,0c8h		;905c
	ld (de),a			;905e   ; POKE halladoFicha, 200
	ld a,000h		;905f
	ld (0cf08h),a		;9061   ; tiroPaso = 0
	ld a,(0cf0ch)		;9064   ; choqueX
	ld (0cef0h),a		;9067   ; fuegoX = choqueX
	ld a,(0cf0eh)		;906a   ; choqueY
	ld (0cef2h),a		;906d   ; fuegoY = choqueY
	call fuego_lanzador		;9070   ; GOSUB fuego_lanzador
	call fuego_nuevo		;9073   ; GOSUB fuego_nuevo
	ld a,000h		;9076
	ld (0cf10h),a		;9078   ; fuegoDX = 0
choca_tiro_suelo:
	ld a,(0cef8h)		;907b   ; tiroY
	ld e,a			;907e
	ld a,05ah		;907f
	cp e			;9081
	jp nc,choca_tiro_vehiculo		;9082   ; IF tiroY <= 90 GOTO choca_tiro_vehiculo
	ld a,(0cf08h)		;9085   ; tiroPaso
	or a			;9088
	jp z,choca_tiro_vehiculo		;9089   ; IF tiroPaso = 0 GOTO choca_tiro_vehiculo
	ld a,(0cef6h)		;908c   ; tiroX
	ld c,003h		;908f
	sub c			;9091
	ld (0cef0h),a		;9092   ; fuegoX = tiroX - 3
	ld a,(0cef8h)		;9095   ; tiroY
	ld c,008h		;9098
	sub c			;909a
	ld (0cef2h),a		;909b   ; fuegoY = tiroY - 8
	call fuego_nuevo		;909e   ; GOSUB fuego_nuevo
	ld a,000h		;90a1
	ld (0cf08h),a		;90a3   ; tiroPaso = 0
choca_tiro_vehiculo:
	ld a,(0ceaeh)		;90a6   ; explota
	or a			;90a9
	jp nz,choca_tiro_fin		;90aa   ; IF explota <> 0 GOTO choca_tiro_fin
	ld a,(0d0cah)		;90ad   ; n
	ld e,a			;90b0
	ld a,003h		;90b1
	cp e			;90b3
	jp nc,choca_tiro_fin		;90b4   ; IF n <= 3 GOTO choca_tiro_fin
	call choca_tiro_con_vehiculo		;90b7   ; GOSUB choca_tiro_con_vehiculo
	ld a,(0cf0ah)		;90ba   ; choque
	or a			;90bd
	jp z,choca_tiro_fin		;90be   ; IF choque = 0 GOTO choca_tiro_fin
	ld a,001h		;90c1
	ld (0ceaeh),a		;90c3   ; explota = 1
	ld a,000h		;90c6
	ld (0cf08h),a		;90c8   ; tiroPaso = 0
choca_tiro_fin:
	ret			;90cb   ; RETURN

; ----------------------------------------------------------------------
; Los disparos enemigos no destruyen a los enemigos que acaban de salir (estado 195)
; ----------------------------------------------------------------------
perdona_recien_salido:
	ld a,(0cf0ah)		;90cc   ; choque
	ld e,a			;90cf
	ld a,0c3h		;90d0
	cp e			;90d2
	jp nz,perdona_recien_salido_fin		;90d3   ; IF choque <> 195 GOTO perdona_recien_salido_fin
	ld a,(0d0cah)		;90d6   ; n
	ld e,a			;90d9
	ld a,003h		;90da
	cp e			;90dc
	jp nc,perdona_recien_salido_fin		;90dd   ; IF n <= 3 GOTO perdona_recien_salido_fin
	ld a,0ffh		;90e0
	ld (0cf0ah),a		;90e2   ; choque = 255
perdona_recien_salido_fin:
	ret			;90e5   ; RETURN

; ----------------------------------------------------------------------
; DATOS resto_90e6: Un RETURN suelto
;   0x90e6..0x90e7  (1 bytes)
DATA_resto_90e6:
	defb 0c9h	; 90e6

; ======================================================================
; CODIGO 0x90e7..0x9432  (843 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Las explosiones: seis fichas de cuatro bytes en 0x75C4 y cinco dibujos (0x75BF: 48, 50, 52, 50, 48)
; ----------------------------------------------------------------------
fuegos_todos:
	ld hl,00000h		;90e7
	ld (0d0cah),hl		;90ea   ; n = 0
	ld hl,00000h		;90ed
	ld (0d0cah),hl		;90f0   ; n = 0
	ld hl,00005h		;90f3
	inc hl			;90f6
	ld (0d0feh),hl		;90f7   ; fin_n = 6
fuegos_uno:
	ld hl,(0d0cah)		;90fa   ; n
	ld bc,00004h		;90fd
	call 0d16ch		;9100
	ld bc,075c4h		;9103   ; fuegos
	add hl,bc			;9106
	ld (0cf12h),hl		;9107   ; pFuego = (n) * 4 + &fuegos
	ld hl,00000h		;910a
	ld (0cf14h),hl		;910d   ; fuegoPaso = 0
	ld hl,(0cf12h)		;9110   ; pFuego
	ld a,(hl)			;9113
	ld (0cf14h),a		;9114   ; fuegoPaso = PEEK(pFuego)
	ld a,(0cf14h)		;9117   ; fuegoPaso
	or a			;911a
	jp nz,fuegos_pinta		;911b   ; IF fuegoPaso <> 0 GOTO fuegos_pinta
	jp fuegos_siguiente		;911e   ; GOTO fuegos_siguiente
fuegos_pinta:
	ld hl,(0cf12h)		;9121   ; pFuego
	ld bc,00001h		;9124
	add hl,bc			;9127
	ld a,(hl)			;9128
	ld (0cef0h),a		;9129   ; fuegoX = PEEK(pFuego + 1)
	ld hl,(0cf12h)		;912c   ; pFuego
	ld bc,00002h		;912f
	add hl,bc			;9132
	ld a,(hl)			;9133
	ld (0cef2h),a		;9134   ; fuegoY = PEEK(pFuego + 2)
	ld hl,(0cf12h)		;9137   ; pFuego
	ld bc,00003h		;913a
	add hl,bc			;913d
	ld a,(hl)			;913e
	ld (0cf10h),a		;913f   ; fuegoDX = PEEK(pFuego + 3)
	ld hl,00000h		;9142
	ld (0cee6h),hl		;9145   ; dibujo = 0
	ld hl,075beh		;9148   ; animFuego
	ld bc,(0cf14h)		;914b   ; fuegoPaso
	add hl,bc			;914f
	ld l,(hl)			;9150
	ld h,000h		;9151
	ld (0cee6h),hl		;9153   ; dibujo = PEEK(&animFuego + fuegoPaso)
	ld a,(0cef2h)		;9156   ; fuegoY
	ld (0cefch),a		;9159   ; pintaY = fuegoY
	ld a,(0cef0h)		;915c   ; fuegoX
	ld (0cefeh),a		;915f   ; pintaX = fuegoX
	ld hl,0ab5ah		;9162   ; op_guarda_color
	ex de,hl			;9165
	ld a,0fdh		;9166
	ld (de),a			;9168   ; POKE 0xAB5A (op_guarda_color), 253
	ld hl,0d1bch		;9169   ; color
	ex de,hl			;916c
	ld a,081h		;916d
	ld (de),a			;916f   ; POKE 0xD1BC (color), 129
	call fuego_sin_color		;9170   ; GOSUB fuego_sin_color
	call pinta_dibujo		;9173   ; GOSUB pinta_dibujo
	ld hl,0ab5ah		;9176   ; op_guarda_color
	ex de,hl			;9179
	ld a,0c9h		;917a
	ld (de),a			;917c   ; POKE 0xAB5A (op_guarda_color), 201
	ld a,(0cf14h)		;917d   ; fuegoPaso
	ld e,a			;9180
	ld a,002h		;9181
	cp e			;9183
	jp nz,fuegos_paso		;9184   ; IF fuegoPaso <> 2 GOTO fuegos_paso
	ld hl,0008ah		;9187
	ld (0cec6h),hl		;918a   ; sonido = 138
	call suena		;918d   ; GOSUB suena
fuegos_paso:
	ld a,(0cef0h)		;9190   ; fuegoX
	ld hl,0cf10h		;9193   ; fuegoDX
	ld c,(hl)			;9196
	add a,c			;9197
	ld (0cef0h),a		;9198   ; fuegoX = fuegoX + fuegoDX
	ld a,(0cf14h)		;919b   ; fuegoPaso
	ld c,001h		;919e
	add a,c			;91a0
	ld (0cf14h),a		;91a1   ; fuegoPaso = fuegoPaso + 1
	ld a,(0cf14h)		;91a4   ; fuegoPaso
	ld e,a			;91a7
	ld a,005h		;91a8
	cp e			;91aa
	jp nc,fuegos_guarda		;91ab   ; IF fuegoPaso <= 5 GOTO fuegos_guarda
	ld a,000h		;91ae
	ld (0cf14h),a		;91b0   ; fuegoPaso = 0
fuegos_guarda:
	ld hl,(0cf12h)		;91b3   ; pFuego
	ex de,hl			;91b6
	ld a,(0cf14h)		;91b7   ; fuegoPaso
	ld (de),a			;91ba   ; POKE pFuego, fuegoPaso
	inc de			;91bb
	ld a,(0cef0h)		;91bc   ; fuegoX
	ld (de),a			;91bf   ; POKE pFuego + 1, fuegoX
fuegos_siguiente:
	ld hl,(0d0cah)		;91c0   ; n
	inc hl			;91c3
	ld (0d0cah),hl		;91c4   ; n = n + 1
	ld de,(0d0feh)		;91c7   ; fin_n
	xor a			;91cb
	sbc hl,de		;91cc
	jp c,fuegos_uno		;91ce   ; IF n + 1 < fin_n GOTO fuegos_uno
	ld a,000h		;91d1
	ld (0cf10h),a		;91d3   ; fuegoDX = 0
	ret			;91d6   ; RETURN
fuego_sin_color:
	ld a,(0cef2h)		;91d7   ; fuegoY
	ld e,a			;91da
	ld a,03ch		;91db
	cp e			;91dd
	jp nc,fuego_sin_color_fin		;91de   ; IF fuegoY <= 60 GOTO fuego_sin_color_fin
	ld a,(0cef2h)		;91e1   ; fuegoY
	ld e,a			;91e4
	ld a,080h		;91e5
	cp e			;91e7
	jp c,fuego_sin_color_fin		;91e8   ; IF fuegoY > 128 GOTO fuego_sin_color_fin
	ld hl,0ab5ah		;91eb   ; op_guarda_color
	ex de,hl			;91ee
	ld a,0c9h		;91ef
	ld (de),a			;91f1   ; POKE 0xAB5A (op_guarda_color), 201
fuego_sin_color_fin:
	ret			;91f2   ; RETURN
fuego_nuevo:
	ld hl,075c4h		;91f3   ; fuegos
	ld (0d0b2h),hl		;91f6   ; i = &fuegos
	ld hl,075c4h		;91f9   ; fuegos
	ld bc,00014h		;91fc
	add hl,bc			;91ff
	inc hl			;9200
	ld (0d0e6h),hl		;9201   ; fin_i = 0x75D9
fuego_nuevo_busca:
	ld hl,(0d0b2h)		;9204   ; i
	ld a,(hl)			;9207
	or a			;9208
	jp nz,fuego_nuevo_siguiente		;9209   ; IF PEEK(i) <> 0 GOTO fuego_nuevo_siguiente
	ld hl,(0d0b2h)		;920c   ; i
	ld (0d098h),hl		;920f   ; parY = i
	call fuego_guarda		;9212   ; GOSUB fuego_guarda
	ld a,08ah		;9215
	ld (0cec6h),a		;9217   ; sonido = 138
	jp suena		;921a   ; GOTO suena
fuego_nuevo_siguiente:
	ld hl,(0d0b2h)		;921d   ; i
	ld bc,00003h		;9220
	add hl,bc			;9223
	ld (0d0b2h),hl		;9224   ; i = i + 3
	ld hl,(0d0b2h)		;9227   ; i
	inc hl			;922a
	ld (0d0b2h),hl		;922b   ; i = i + 1
	ld de,(0d0e6h)		;922e   ; fin_i
	xor a			;9232
	sbc hl,de		;9233
	jp c,fuego_nuevo_busca		;9235   ; IF i + 1 < fin_i GOTO fuego_nuevo_busca
	ret			;9238   ; RETURN
fuego_guarda:
	ld hl,(0d098h)		;9239   ; parY
	ex de,hl			;923c
	ld a,001h		;923d
	ld (de),a			;923f   ; POKE parY, 1
	inc de			;9240
	ld a,(0cef0h)		;9241   ; fuegoX
	ld (de),a			;9244   ; POKE parY + 1, fuegoX
	inc de			;9245
	ld a,(0cef2h)		;9246   ; fuegoY
	ld (de),a			;9249   ; POKE parY + 1 + 1, fuegoY
	inc de			;924a
	ld a,(0cf10h)		;924b   ; fuegoDX
	ld (de),a			;924e   ; POKE parY + 1 + 1 + 1, fuegoDX
	ret			;924f   ; RETURN
fuego_arrastra:
	ld a,(0cf16h)		;9250   ; enemigo
	ld e,a			;9253
	ld a,006h		;9254
	cp e			;9256
	jp nz,fuego_arrastra_fin		;9257   ; IF enemigo <> 6 GOTO fuego_arrastra_fin
	ld a,002h		;925a
	ld (0cf10h),a		;925c   ; fuegoDX = 2
fuego_arrastra_fin:
	ret			;925f   ; RETURN

; ----------------------------------------------------------------------
; Si el alcanzado es un lanzador (enemigo 6), el fuego sale en su base, desplazado segun la tabla 0x757E, y se mueve con el suelo
; ----------------------------------------------------------------------
fuego_lanzador:
	ld hl,(0d09eh)		;9260   ; halladoFicha
	ld bc,00007h		;9263
	add hl,bc			;9266
	ld a,(hl)			;9267
	ld e,a			;9268
	ld a,006h		;9269
	cp e			;926b
	jp nz,fuego_lanzador_fin		;926c   ; IF PEEK(halladoFicha + 7) <> 6 GOTO fuego_lanzador_fin
	ld a,(0cf0ch)		;926f   ; choqueX
	ld hl,0cf18h		;9272   ; canonX
	ld c,(hl)			;9275
	add a,c			;9276
	ld (0cef0h),a		;9277   ; fuegoX = choqueX + canonX
	ld a,(0cf0eh)		;927a   ; choqueY
	ld hl,0cf1ah		;927d   ; canonY
	ld c,(hl)			;9280
	add a,c			;9281
	ld (0cef2h),a		;9282   ; fuegoY = choqueY + canonY
	ld a,002h		;9285
	ld (0cf10h),a		;9287   ; fuegoDX = 2
fuego_lanzador_fin:
	ret			;928a   ; RETURN
dispara_enemigo:
	ld hl,07bfah		;928b   ; tiros
	ld bc,00018h		;928e
	add hl,bc			;9291
	ld (0d0b2h),hl		;9292   ; i = &tirosEnemigos
	ld hl,07bfah		;9295   ; tiros
	ld bc,0002ah		;9298
	add hl,bc			;929b
	inc hl			;929c
	ld (0d0e6h),hl		;929d   ; fin_i = 0x7C25
dispara_enemigo_busca:
	ld hl,(0d0b2h)		;92a0   ; i
	ld a,(hl)			;92a3
	or a			;92a4
	jp nz,dispara_enemigo_siguiente		;92a5   ; IF PEEK(i) <> 0 GOTO dispara_enemigo_siguiente
	ld hl,(0d0b2h)		;92a8   ; i
	ld (0d098h),hl		;92ab   ; parY = i
	jp dispara_enemigo_guarda		;92ae   ; GOTO dispara_enemigo_guarda
dispara_enemigo_siguiente:
	ld hl,(0d0b2h)		;92b1   ; i
	ld bc,00005h		;92b4
	add hl,bc			;92b7
	ld (0d0b2h),hl		;92b8   ; i = i + 5
	ld hl,(0d0b2h)		;92bb   ; i
	inc hl			;92be
	ld (0d0b2h),hl		;92bf   ; i = i + 1
	ld de,(0d0e6h)		;92c2   ; fin_i
	xor a			;92c6
	sbc hl,de		;92c7
	jp c,dispara_enemigo_busca		;92c9   ; IF i + 1 < fin_i GOTO dispara_enemigo_busca
	ret			;92cc   ; RETURN
dispara_enemigo_guarda:
	ld hl,(0d098h)		;92cd   ; parY
	ex de,hl			;92d0
	ld a,001h		;92d1
	ld (de),a			;92d3   ; POKE parY, 1
	inc de			;92d4
	ld a,(0cef6h)		;92d5   ; tiroX
	ld (de),a			;92d8   ; POKE parY + 1, tiroX
	inc de			;92d9
	ld a,(0cef8h)		;92da   ; tiroY
	ld (de),a			;92dd   ; POKE parY + 1 + 1, tiroY
	inc de			;92de
	ld a,000h		;92df
	ld (de),a			;92e1   ; POKE parY + 1 + 1 + 1, 0
	inc de			;92e2
	ld a,(0cef4h)		;92e3   ; trayectoria
	ld (de),a			;92e6   ; POKE parY + 1 + 1 + 1 + 1, trayectoria
	ret			;92e7   ; RETURN

; ----------------------------------------------------------------------
; ===== EL VEHICULO =====
; ----------------------------------------------------------------------
lleva_vehiculo:
	call lee_direccion		;92e8   ; GOSUB lee_direccion
	ld a,(0ceaeh)		;92eb   ; explota
	or a			;92ee
	jp z,vehiculo_cae		;92ef   ; IF explota = 0 GOTO vehiculo_cae
	jp explota_vehiculo		;92f2   ; GOTO explota_vehiculo

; ----------------------------------------------------------------------
; Si el helicoptero se ha pasado la plataforma, se queda sin gasolina y cae cuatro lineas por vuelta
; ----------------------------------------------------------------------
vehiculo_cae:
	ld a,(0cecch)		;92f5   ; sin_gasolina
	or a			;92f8
	jp z,vehiculo_quieto		;92f9   ; IF sin_gasolina = 0 GOTO vehiculo_quieto
	ld a,(0ceach)		;92fc   ; vehY
	ld c,004h		;92ff
	add a,c			;9301
	ld (0ceach),a		;9302   ; vehY = vehY + 4
	jp vehiculo_pinta		;9305   ; GOTO vehiculo_pinta
vehiculo_quieto:
	ld a,(0cea4h)		;9308   ; estado
	ld e,a			;930b
	ld a,003h		;930c
	cp e			;930e
	jp nz,vehiculo_salta		;930f   ; IF estado <> 3 GOTO vehiculo_salta
	call vehiculo_pinta		;9312   ; GOSUB vehiculo_pinta
	jp corre_soldado		;9315   ; GOTO corre_soldado
vehiculo_salta:
	ld a,(0ced0h)		;9318   ; salto
	or a			;931b
	jp z,vehiculo_posado		;931c   ; IF salto = 0 GOTO vehiculo_posado
	call salto_paso		;931f   ; GOSUB salto_paso
vehiculo_posado:
	ld a,(0cea4h)		;9322   ; estado
	ld e,a			;9325
	ld a,003h		;9326
	cp e			;9328
	jp nc,vehiculo_en_hueco		;9329   ; IF estado <= 3 GOTO vehiculo_en_hueco
	call espera_posado		;932c   ; GOSUB espera_posado
	jp vehiculo_pinta		;932f   ; GOTO vehiculo_pinta
vehiculo_en_hueco:
	ld a,(0ced4h)		;9332   ; en_hueco
	ld e,a			;9335
	ld a,004h		;9336
	cp e			;9338
	jp nc,jeep_salto		;9339   ; IF en_hueco <= 4 GOTO jeep_salto
	jp cae_al_hueco		;933c   ; GOTO cae_al_hueco
jeep_salto:
	ld a,(0cf1ch)		;933f   ; direccion
	ld e,a			;9342
	ld a,003h		;9343
	cp e			;9345
	jp nz,heli_sube		;9346   ; IF direccion <> 3 GOTO heli_sube
	ld a,(0ceb2h)		;9349   ; fase
	or a			;934c
	jp nz,heli_sube		;934d   ; IF fase <> 0 GOTO heli_sube
	ld a,(0ced0h)		;9350   ; salto
	or a			;9353
	jp nz,heli_sube		;9354   ; IF salto <> 0 GOTO heli_sube
	ld a,(0ced6h)		;9357   ; sitioMapa
	ld e,a			;935a
	ld a,03fh		;935b
	cp e			;935d
	jp c,heli_sube		;935e   ; IF sitioMapa > 63 GOTO heli_sube
	ld a,00fh		;9361
	ld (0ced0h),a		;9363   ; salto = 15
	ld hl,00064h		;9366
	ld (0cec6h),hl		;9369   ; sonido = 100
	call suena		;936c   ; GOSUB suena
heli_sube:
	ld a,(0cf1ch)		;936f   ; direccion
	ld e,a			;9372
	ld a,003h		;9373
	cp e			;9375
	jp nz,heli_baja		;9376   ; IF direccion <> 3 GOTO heli_baja
	ld a,(0ceb2h)		;9379   ; fase
	or a			;937c
	jp z,heli_baja		;937d   ; IF fase = 0 GOTO heli_baja
	ld a,(0ceach)		;9380   ; vehY
	ld e,a			;9383
	ld a,002h		;9384
	cp e			;9386
	jp nc,heli_baja		;9387   ; IF vehY <= 2 GOTO heli_baja
	ld a,(0ceach)		;938a   ; vehY
	ld c,004h		;938d
	sub c			;938f
	ld (0ceach),a		;9390   ; vehY = vehY - 4
	ld a,000h		;9393
	ld (0ceb0h),a		;9395   ; en_tierra = 0
heli_baja:
	ld a,(0cf1ch)		;9398   ; direccion
	ld e,a			;939b
	ld a,005h		;939c
	cp e			;939e
	jp nz,vehiculo_lados		;939f   ; IF direccion <> 5 GOTO vehiculo_lados
	ld a,(0ceb2h)		;93a2   ; fase
	or a			;93a5
	jp z,vehiculo_lados		;93a6   ; IF fase = 0 GOTO vehiculo_lados
	ld a,(0ceb0h)		;93a9   ; en_tierra
	or a			;93ac
	jp nz,vehiculo_lados		;93ad   ; IF en_tierra <> 0 GOTO vehiculo_lados
	ld a,(0ceach)		;93b0   ; vehY
	ld c,004h		;93b3
	add a,c			;93b5
	ld (0ceach),a		;93b6   ; vehY = vehY + 4
vehiculo_lados:
	call mueve_lados		;93b9   ; GOSUB mueve_lados
vehiculo_pinta:
	call elige_dibujo		;93bc   ; GOSUB elige_dibujo
	jp pinta_vehiculo		;93bf   ; GOTO pinta_vehiculo
mueve_lados:
	ld a,(0ceb0h)		;93c2   ; en_tierra
	or a			;93c5
	jp z,mueve_derecha		;93c6   ; IF en_tierra = 0 GOTO mueve_derecha
	ret			;93c9   ; RETURN
mueve_derecha:
	ld a,002h		;93ca
	ld (0cf1eh),a		;93cc   ; finTeclas = 2
	call lee_direccion_n		;93cf   ; GOSUB lee_direccion_n
	ld a,(0cf1ch)		;93d2   ; direccion
	ld e,a			;93d5
	ld a,001h		;93d6
	cp e			;93d8
	jp nz,mueve_izquierda		;93d9   ; IF direccion <> 1 GOTO mueve_izquierda
	ld a,(0cebch)		;93dc   ; vehX
	ld e,a			;93df
	ld a,(0cedch)		;93e0   ; xMaxima
	cp e			;93e3
	jp c,mueve_izquierda		;93e4   ; IF xMaxima < vehX GOTO mueve_izquierda
	ld a,(0cebch)		;93e7   ; vehX
	ld c,001h		;93ea
	add a,c			;93ec
	ld (0cebch),a		;93ed   ; vehX = vehX + 1
mueve_izquierda:
	ld a,000h		;93f0
	ld (0cee2h),a		;93f2   ; giroHeli = 0
	ld a,(0cf1ch)		;93f5   ; direccion
	ld e,a			;93f8
	ld a,002h		;93f9
	cp e			;93fb
	jp nz,mueve_lados_fin		;93fc   ; IF direccion <> 2 GOTO mueve_lados_fin
	ld a,006h		;93ff
	ld (0cee2h),a		;9401   ; giroHeli = 6
	ld a,(0cebch)		;9404   ; vehX
	ld e,a			;9407
	ld a,(0cedeh)		;9408   ; xMinima
	cp e			;940b
	jp nc,mueve_lados_fin		;940c   ; IF xMinima >= vehX GOTO mueve_lados_fin
	ld a,(0cebch)		;940f   ; vehX
	ld c,001h		;9412
	sub c			;9414
	ld (0cebch),a		;9415   ; vehX = vehX - 1
mueve_lados_fin:
	ret			;9418   ; RETURN

; ----------------------------------------------------------------------
; Con el helicoptero posado, estado cuenta de 4 a 30 y entonces la fase esta completada (estado 2)
; ----------------------------------------------------------------------
espera_posado:
	ld a,(0cea4h)		;9419   ; estado
	ld c,001h		;941c
	add a,c			;941e
	ld (0cea4h),a		;941f   ; estado = estado + 1
	ld a,(0cea4h)		;9422   ; estado
	ld e,a			;9425
	ld a,01eh		;9426
	cp e			;9428
	jp nz,espera_posado_fin		;9429   ; IF estado <> 30 GOTO espera_posado_fin
	ld a,002h		;942c
	ld (0cea4h),a		;942e   ; estado = 2
espera_posado_fin:
	ret			;9431   ; RETURN

; ----------------------------------------------------------------------
; DATOS resto_9432: Un trozo de programa sin camino de llegada: IF vehY <= 0
;   GOTO 0x9445 / vehY = vehY - 1. Empieza detras de un RETURN y nada salta
;   aqui
;   0x9432..0x9445  (19 bytes)
DATA_resto_9432:
	defb 03ah,0ach,0ceh,05fh,03eh,000h,0bbh,0d2h,045h,094h,03ah,0ach,0ceh,00eh,001h,091h	; 9432  :.._>...E.:.....
	defb 032h,0ach,0ceh	; 9442

; ======================================================================
; CODIGO 0x9445..0xa525  (4320 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; El salto del jeep: quince pasos, con los desplazamientos de 0x7620 leidos del final al principio
; ----------------------------------------------------------------------
salto_paso:
	ld a,(0ced0h)		;9445   ; salto
	ld c,001h		;9448
	sub c			;944a
	ld (0ced0h),a		;944b   ; salto = salto - 1
	ld hl,07620h		;944e   ; curvaSalto
	ld bc,(0ced0h)		;9451   ; salto
	add hl,bc			;9455
	ld a,(hl)			;9456
	ld hl,0ceach		;9457   ; vehY
	ld c,(hl)			;945a
	add a,c			;945b
	ld (0ceach),a		;945c   ; vehY = PEEK(&curvaSalto + salto) + vehY
	ret			;945f   ; RETURN
cae_al_hueco:
	ld a,(0cebch)		;9460   ; vehX
	ld e,a			;9463
	ld a,(0cf0ch)		;9464   ; choqueX
	cp e			;9467
	jp nc,cae_al_hueco_derecha		;9468   ; IF choqueX >= vehX GOTO cae_al_hueco_derecha
	ld a,(0cebch)		;946b   ; vehX
	ld c,002h		;946e
	sub c			;9470
	ld (0cebch),a		;9471   ; vehX = vehX - 2
cae_al_hueco_derecha:
	ld a,(0cebch)		;9474   ; vehX
	ld e,a			;9477
	ld a,(0cf0ch)		;9478   ; choqueX
	cp e			;947b
	jp c,cae_al_hueco_baja		;947c   ; IF choqueX < vehX GOTO cae_al_hueco_baja
	ld a,(0cebch)		;947f   ; vehX
	ld c,001h		;9482
	add a,c			;9484
	ld (0cebch),a		;9485   ; vehX = vehX + 1
cae_al_hueco_baja:
	ld a,(0ceach)		;9488   ; vehY
	ld c,004h		;948b
	add a,c			;948d
	ld (0ceach),a		;948e   ; vehY = vehY + 4
	jp pinta_vehiculo		;9491   ; GOTO pinta_vehiculo

; ----------------------------------------------------------------------
; Mira las teclas por orden y se queda con la ULTIMA pulsada: 1 derecha, 2 izquierda, 3 arriba, 4 fuego 1, 5 abajo
; ----------------------------------------------------------------------
lee_direccion:
	ld a,005h		;9494
	ld (0cf1eh),a		;9496   ; finTeclas = 5
lee_direccion_n:
	ld a,000h		;9499
	ld (0cf1ch),a		;949b   ; direccion = 0
	ld hl,00000h		;949e
	ld (0d0b2h),hl		;94a1   ; i = 0
	ld a,001h		;94a4
	ld (0d0b2h),a		;94a6   ; i = 1
	ld a,(0cf1eh)		;94a9   ; finTeclas
	ld (0d0e6h),a		;94ac   ; fin_i = finTeclas
lee_direccion_una:
	ld hl,0de12h		;94af   ; teclas
	ld bc,(0d0b2h)		;94b2   ; i
	add hl,bc			;94b6
	ld a,(hl)			;94b7
	ld (0d098h),a		;94b8   ; parY = PEEK(&teclas + i)
	ld a,(0d098h)		;94bb   ; parY
	call 0d17bh		;94be
	or a			;94c1
	jp nz,lee_direccion_siguiente		;94c2   ; IF INKEY(parY) <> 0 GOTO lee_direccion_siguiente
	ld a,(0d0b2h)		;94c5   ; i
	ld (0cf1ch),a		;94c8   ; direccion = i
lee_direccion_siguiente:
	ld hl,0d0b2h		;94cb   ; i
	inc (hl)			;94ce   ; i = i + 1
	ld a,(0d0e6h)		;94cf   ; fin_i
	cp (hl)			;94d2
	jp nc,lee_direccion_una		;94d3   ; IF fin_i >= i GOTO lee_direccion_una
	ret			;94d6   ; RETURN
lee_disparos:
	ld a,(0ceaeh)		;94d7   ; explota
	ld hl,0ceb0h		;94da   ; en_tierra
	ld c,(hl)			;94dd
	or c			;94de
	or a			;94df
	jp nz,lee_disparos_fin		;94e0   ; IF (explota OR en_tierra) <> 0 GOTO lee_disparos_fin
	jp lee_disparo2		;94e3   ; GOTO lee_disparo2
lee_disparos_fin:
	ret			;94e6   ; RETURN
lee_disparo2:
	call lee_fuego2		;94e7   ; GOSUB lee_fuego2
	ld a,(0d098h)		;94ea   ; parY
	or a			;94ed
	jp nz,lee_disparo2_suelta		;94ee   ; IF parY <> 0 GOTO lee_disparo2_suelta
	ld a,(0cf20h)		;94f1   ; fuego2_antes
	or a			;94f4
	jp nz,lee_disparo2_suelta		;94f5   ; IF fuego2_antes <> 0 GOTO lee_disparo2_suelta
	ld a,000h		;94f8
	ld (0cf02h),a		;94fa   ; con_fuego1 = 0
	call dispara		;94fd   ; GOSUB dispara
lee_disparo2_suelta:
	ld a,000h		;9500
	ld (0cf20h),a		;9502   ; fuego2_antes = 0
	call lee_fuego2		;9505   ; GOSUB lee_fuego2
	ld a,(0d098h)		;9508   ; parY
	or a			;950b
	jp nz,lee_disparo1		;950c   ; IF parY <> 0 GOTO lee_disparo1
	ld a,001h		;950f
	ld (0cf20h),a		;9511   ; fuego2_antes = 1
lee_disparo1:
	ld a,(0ceaeh)		;9514   ; explota
	or a			;9517
	jp z,lee_disparo1_tecla		;9518   ; IF explota = 0 GOTO lee_disparo1_tecla
	ret			;951b   ; RETURN
lee_disparo1_tecla:
	ld hl,0de12h		;951c   ; teclas
	ld bc,00004h		;951f
	add hl,bc			;9522
	ld a,(hl)			;9523
	call 0d17bh		;9524
	or a			;9527
	jp nz,lee_disparo1_suelta		;9528   ; IF INKEY(tecla_fuego1) <> 0 GOTO lee_disparo1_suelta
	ld a,(0cf22h)		;952b   ; fuego1_antes
	or a			;952e
	jp nz,lee_disparo1_suelta		;952f   ; IF fuego1_antes <> 0 GOTO lee_disparo1_suelta
	ld a,001h		;9532
	ld (0cf02h),a		;9534   ; con_fuego1 = 1
	call dispara		;9537   ; GOSUB dispara
lee_disparo1_suelta:
	ld a,000h		;953a
	ld (0cf22h),a		;953c   ; fuego1_antes = 0
	ld hl,0de12h		;953f   ; teclas
	ld bc,00004h		;9542
	add hl,bc			;9545
	ld a,(hl)			;9546
	call 0d17bh		;9547
	or a			;954a
	jp nz,lee_disparo1_fin		;954b   ; IF INKEY(tecla_fuego1) <> 0 GOTO lee_disparo1_fin
	ld a,001h		;954e
	ld (0cf22h),a		;9550   ; fuego1_antes = 1
lee_disparo1_fin:
	ret			;9553   ; RETURN
elige_dibujo:
	ld a,(0ceb2h)		;9554   ; fase
	or a			;9557
	jp z,elige_dibujo_jeep		;9558   ; IF fase = 0 GOTO elige_dibujo_jeep
	jp elige_dibujo_heli		;955b   ; GOTO elige_dibujo_heli
elige_dibujo_jeep:
	ld a,(0cebah)		;955e   ; dibujoVeh
	ld e,a			;9561
	ld a,00ch		;9562
	cp e			;9564
	jp nz,elige_dibujo_jeep_2		;9565   ; IF dibujoVeh <> 12 GOTO elige_dibujo_jeep_2
	ld a,00eh		;9568
	ld (0cebah),a		;956a   ; dibujoVeh = 14
	ret			;956d   ; RETURN
elige_dibujo_jeep_2:
	ld a,00ch		;956e
	ld (0cebah),a		;9570   ; dibujoVeh = 12
	ret			;9573   ; RETURN
elige_dibujo_heli:
	ld a,(0cee4h)		;9574   ; helice
	ld c,002h		;9577
	add a,c			;9579
	ld (0cee4h),a		;957a   ; helice = helice + 2
	ld a,(0cee4h)		;957d   ; helice
	ld e,a			;9580
	ld a,004h		;9581
	cp e			;9583
	jp nc,elige_dibujo_heli_fin		;9584   ; IF helice <= 4 GOTO elige_dibujo_heli_fin
	ld a,000h		;9587
	ld (0cee4h),a		;9589   ; helice = 0
elige_dibujo_heli_fin:
	ld a,(0cee2h)		;958c   ; giroHeli
	ld hl,0cee4h		;958f   ; helice
	ld c,(hl)			;9592
	add a,c			;9593
	ld (0cebah),a		;9594   ; dibujoVeh = giroHeli + helice
	ret			;9597   ; RETURN

; ----------------------------------------------------------------------
; Ademas de pintarlo deja en 0xDE27 el rectangulo con el que choca: 18 lineas x 8 columnas de medio caracter, mas pequeno que el dibujo
; ----------------------------------------------------------------------
pinta_vehiculo:
	ld hl,0d098h		;9598   ; parY
	ex de,hl			;959b
	ld a,(0ceach)		;959c   ; vehY
	ld (de),a			;959f   ; POKE 0xD098 (parY), vehY
	inc de			;95a0
	ld a,(0cebch)		;95a1   ; vehX
	ld (de),a			;95a4   ; POKE 0xD099 (parX), vehX
	ld hl,(0cebah)		;95a5   ; dibujoVeh
	ld bc,06a28h		;95a8   ; dibujos
	add hl,bc			;95ab
	ld a,(hl)			;95ac
	inc hl			;95ad
	ld h,(hl)			;95ae
	ld l,a			;95af
	ld bc,04150h		;95b0
	add hl,bc			;95b3
	ld (0d09ah),hl		;95b4   ; parPuntero = DEEK(dibujoVeh + &dibujos) + 0x4150
	ld a,(0ceb2h)		;95b7   ; fase
	or a			;95ba
	jp nz,pinta_vehiculo_heli		;95bb   ; IF fase <> 0 GOTO pinta_vehiculo_heli
	ld hl,0de27h		;95be
	ex de,hl			;95c1
	ld a,(0ceach)		;95c2   ; vehY
	ld c,002h		;95c5
	add a,c			;95c7
	ld (de),a			;95c8   ; POKE 0xDE27, vehY + 2
	inc de			;95c9
	ld a,(0cebch)		;95ca   ; vehX
	ld c,001h		;95cd
	add a,c			;95cf
	ld (de),a			;95d0   ; POKE 0xDE28, vehX + 1
	inc de			;95d1
	ld a,012h		;95d2
	ld (de),a			;95d4   ; POKE 0xDE29, 18
	inc de			;95d5
	ld a,008h		;95d6
	ld (de),a			;95d8   ; POKE 0xDE2A, 8
	inc de			;95d9
	ld a,0ffh		;95da
	ld (de),a			;95dc   ; POKE 0xDE2B, 255
pinta_vehiculo_heli:
	ld a,(0ceb2h)		;95dd   ; fase
	or a			;95e0
	jp z,pinta_vehiculo_vuelca		;95e1   ; IF fase = 0 GOTO pinta_vehiculo_vuelca
	ld hl,0de27h		;95e4
	ex de,hl			;95e7
	ld a,(0ceach)		;95e8   ; vehY
	ld c,006h		;95eb
	add a,c			;95ed
	ld (de),a			;95ee   ; POKE 0xDE27, vehY + 6
	inc de			;95ef
	ld a,(0cebch)		;95f0   ; vehX
	ld c,001h		;95f3
	add a,c			;95f5
	ld (de),a			;95f6   ; POKE 0xDE28, vehX + 1
	inc de			;95f7
	ld a,012h		;95f8
	ld (de),a			;95fa   ; POKE 0xDE29, 18
	inc de			;95fb
	ld a,008h		;95fc
	ld (de),a			;95fe   ; POKE 0xDE2A, 8
	inc de			;95ff
	ld a,0ffh		;9600
	ld (de),a			;9602   ; POKE 0xDE2B, 255
pinta_vehiculo_vuelca:
	call 0a988h		;9603   ; GOSUB v_pinta_dibujo
	ret			;9606   ; RETURN
salta_objeto_3:
	ld hl,(0d0cah)		;9607   ; n
	ex de,hl			;960a
	ld hl,00003h		;960b
	xor a			;960e
	sbc hl,de		;960f
	jp nz,pinta_objeto		;9611   ; IF n <> 3 GOTO pinta_objeto
	ret			;9614   ; RETURN
pinta_objeto:
	ld hl,00000h		;9615
	ld (0cee6h),hl		;9618   ; dibujo = 0
	ld a,(0cf24h)		;961b   ; dibujoObjeto
	ld (0cee6h),a		;961e   ; dibujo = dibujoObjeto
	ld a,(0cf26h)		;9621   ; objetoY
	ld (0cefch),a		;9624   ; pintaY = objetoY
	ld a,(0cf28h)		;9627   ; objetoX
	ld (0cefeh),a		;962a   ; pintaX = objetoX
	call color_del_objeto		;962d   ; GOSUB color_del_objeto
	call pinta_dibujo		;9630   ; GOSUB pinta_dibujo
	ld hl,0ab5ah		;9633   ; op_guarda_color
	ex de,hl			;9636
	ld a,0c9h		;9637
	ld (de),a			;9639   ; POKE 0xAB5A (op_guarda_color), 201
	ld a,(0cea4h)		;963a   ; estado
	ld hl,0ceb0h		;963d   ; en_tierra
	ld c,(hl)			;9640
	or c			;9641
	or a			;9642
	jp nz,pinta_objeto_guarda		;9643   ; IF (estado OR en_tierra) <> 0 GOTO pinta_objeto_guarda
	ld a,(0cf28h)		;9646   ; objetoX
	ld hl,0cf2ah		;9649   ; objetoDX
	ld c,(hl)			;964c
	add a,c			;964d
	ld (0cf28h),a		;964e   ; objetoX = objetoX + objetoDX
pinta_objeto_guarda:
	ld hl,(0cf2ch)		;9651   ; pObjeto
	ld bc,00001h		;9654
	add hl,bc			;9657
	ex de,hl			;9658
	ld a,(0cf26h)		;9659   ; objetoY
	ld (de),a			;965c   ; POKE pObjeto + 1, objetoY
	inc de			;965d
	ld a,(0cf28h)		;965e   ; objetoX
	ld (de),a			;9661   ; POKE pObjeto + 1 + 1, objetoX
	ret			;9662   ; RETURN

; ----------------------------------------------------------------------
; La clase decide lo que pasa al tocarlo: 1 el edificio donde acaba el puente, 2 plataforma de aterrizaje, 3 hueco del puente, 0 decorado
; ----------------------------------------------------------------------
clase_de_objeto:
	ld a,000h		;9663
	ld (0cee0h),a		;9665   ; claseObjeto = 0
	ld a,(0cee6h)		;9668   ; dibujo
	ld e,a			;966b
	ld a,052h		;966c
	cp e			;966e
	jp nz,clase_plataforma_1		;966f   ; IF dibujo <> 82 GOTO clase_plataforma_1
	ld a,001h		;9672
	ld (0cee0h),a		;9674   ; claseObjeto = 1
clase_plataforma_1:
	ld a,(0cee6h)		;9677   ; dibujo
	ld e,a			;967a
	ld a,036h		;967b
	cp e			;967d
	jp nz,clase_plataforma_2		;967e   ; IF dibujo <> 54 GOTO clase_plataforma_2
	ld a,002h		;9681
	ld (0cee0h),a		;9683   ; claseObjeto = 2
clase_plataforma_2:
	ld a,(0cee6h)		;9686   ; dibujo
	ld e,a			;9689
	ld a,05ah		;968a
	cp e			;968c
	jp nz,clase_hueco		;968d   ; IF dibujo <> 90 GOTO clase_hueco
	ld a,002h		;9690
	ld (0cee0h),a		;9692   ; claseObjeto = 2
clase_hueco:
	ld a,(0cee6h)		;9695   ; dibujo
	ld e,a			;9698
	ld a,04ch		;9699
	cp e			;969b
	jp nz,guarda_objeto		;969c   ; IF dibujo <> 76 GOTO guarda_objeto
	ld a,003h		;969f
	ld (0cee0h),a		;96a1   ; claseObjeto = 3
guarda_objeto:
	ld hl,(0cee6h)		;96a4   ; dibujo
	ld bc,06a28h		;96a7   ; dibujos
	add hl,bc			;96aa
	ld a,(hl)			;96ab
	inc hl			;96ac
	ld h,(hl)			;96ad
	ld l,a			;96ae
	ld bc,04150h		;96af
	add hl,bc			;96b2
	ld (0d09ah),hl		;96b3   ; parPuntero = DEEK(dibujo + &dibujos) + 0x4150
	ld hl,(0d09ah)		;96b6   ; parPuntero
	ld a,(hl)			;96b9
	ld (0cf2eh),a		;96ba   ; medidaA = PEEK(parPuntero)
	ld hl,(0d09ah)		;96bd   ; parPuntero
	ld bc,00001h		;96c0
	add hl,bc			;96c3
	ld a,(hl)			;96c4
	ld (0cf30h),a		;96c5   ; medidaB = PEEK(parPuntero + 1)
	ld a,(0cf32h)		;96c8   ; pieza
	or a			;96cb
	jp z,guarda_objeto_fin		;96cc   ; IF pieza = 0 GOTO guarda_objeto_fin
	ld hl,00000h		;96cf
	ld (0d098h),hl		;96d2   ; parY = 0
	ld a,(0cf32h)		;96d5   ; pieza
	ld c,001h		;96d8
	sub c			;96da
	ld c,008h		;96db
	call 0d16fh		;96dd
	ld (0d098h),a		;96e0   ; parY = (pieza - 1) * 8
	ld hl,075ech		;96e3   ; objetos
	ld bc,(0d098h)		;96e6   ; parY
	add hl,bc			;96ea
	ex de,hl			;96eb
	ld a,(0cee0h)		;96ec   ; claseObjeto
	ld (de),a			;96ef   ; POKE &objetos + parY, claseObjeto
	inc de			;96f0
	ld a,(0d0c8h)		;96f1   ; nuevoY
	ld (de),a			;96f4   ; POKE &objetos + parY + 1, nuevoY
	inc de			;96f5
	ld a,(0d0c6h)		;96f6   ; nuevoX
	ld (de),a			;96f9   ; POKE &objetos + parY + 1 + 1, nuevoX
	inc de			;96fa
	ld a,(0cf2eh)		;96fb   ; medidaA
	ld (de),a			;96fe   ; POKE &objetos + parY + 1 + 1 + 1, medidaA
	inc de			;96ff
	ld a,(0cf30h)		;9700   ; medidaB
	ld (de),a			;9703   ; POKE &objetos + parY + 1 + 1 + 1 + 1, medidaB
	inc de			;9704
	ld a,001h		;9705
	ld (de),a			;9707   ; POKE &objetos + parY + 1 + 1 + 1 + 1 + 1, 1
	inc de			;9708
	ld a,(0cee6h)		;9709   ; dibujo
	ld (de),a			;970c   ; POKE &objetos + parY + 1 + 1 + 1 + 1 + 1 + 1, dibujo
	inc de			;970d
	ld a,(0cf34h)		;970e   ; nuevoDX
	ld (de),a			;9711   ; POKE &objetos + parY + 1 + 1 + 1 + 1 + 1 + 1 + 1, nuevoDX
guarda_objeto_fin:
	ret			;9712   ; RETURN

; ----------------------------------------------------------------------
; Los cuatro objetos del decorado que corren (0x75EC, ocho bytes: clase, Y, X, alto, ancho, activo, dibujo, velocidad)
; ----------------------------------------------------------------------
objetos_todos:
	ld hl,00000h		;9713
	ld (0d0cah),hl		;9716   ; n = 0
	ld a,000h		;9719
	ld (0d0cah),a		;971b   ; n = 0
	ld a,003h		;971e
	ld (0d0feh),a		;9720   ; fin_n = 3
objetos_uno:
	ld hl,(0d0cah)		;9723   ; n
	ld bc,00008h		;9726
	call 0d16ch		;9729
	ld bc,075ech		;972c   ; objetos
	add hl,bc			;972f
	ld (0cf2ch),hl		;9730   ; pObjeto = (n) * 8 + &objetos
	ld hl,(0cf2ch)		;9733   ; pObjeto
	ld bc,00005h		;9736
	add hl,bc			;9739
	ld a,(hl)			;973a
	ld (0cea8h),a		;973b   ; objeto_activo = PEEK(pObjeto + 5)
	ld a,(0cea8h)		;973e   ; objeto_activo
	or a			;9741
	jp nz,objetos_mira		;9742   ; IF objeto_activo <> 0 GOTO objetos_mira
	jp objetos_siguiente		;9745   ; GOTO objetos_siguiente
objetos_mira:
	ld hl,(0cf2ch)		;9748   ; pObjeto
	ld bc,00002h		;974b
	add hl,bc			;974e
	ld a,(hl)			;974f
	ld (0cf28h),a		;9750   ; objetoX = PEEK(pObjeto + 2)
	ld hl,(0cf2ch)		;9753   ; pObjeto
	ld bc,00001h		;9756
	add hl,bc			;9759
	ld a,(hl)			;975a
	ld (0cf26h),a		;975b   ; objetoY = PEEK(pObjeto + 1)
	ld hl,(0cf2ch)		;975e   ; pObjeto
	ld bc,00006h		;9761
	add hl,bc			;9764
	ld a,(hl)			;9765
	ld (0cf24h),a		;9766   ; dibujoObjeto = PEEK(pObjeto + 6)
	ld hl,(0cf2ch)		;9769   ; pObjeto
	ld bc,00007h		;976c
	add hl,bc			;976f
	ld a,(hl)			;9770
	ld (0cf2ah),a		;9771   ; objetoDX = PEEK(pObjeto + 7)
	call salta_objeto_3		;9774   ; GOSUB salta_objeto_3
	ld a,(0cea4h)		;9777   ; estado
	or a			;977a
	jp nz,objetos_siguiente		;977b   ; IF estado <> 0 GOTO objetos_siguiente
	call choca_vehiculo_objetos		;977e   ; GOSUB choca_vehiculo_objetos
	ld a,(0cf0ah)		;9781   ; choque
	or a			;9784
	jp z,objetos_siguiente		;9785   ; IF choque = 0 GOTO objetos_siguiente
	call toca_objeto		;9788   ; GOSUB toca_objeto
objetos_siguiente:
	ld hl,0d0cah		;978b   ; n
	inc (hl)			;978e   ; n = n + 1
	ld a,(0d0feh)		;978f   ; fin_n
	cp (hl)			;9792
	jp nc,objetos_uno		;9793   ; IF fin_n >= n GOTO objetos_uno
	ret			;9796   ; RETURN
toca_objeto:
	ld a,(0cf0ah)		;9797   ; choque
	ld e,a			;979a
	ld a,001h		;979b
	cp e			;979d
	jp nz,toca_plataforma		;979e   ; IF choque <> 1 GOTO toca_plataforma
	ld a,(0cebch)		;97a1   ; vehX
	ld e,a			;97a4
	ld a,(0cf0ch)		;97a5   ; choqueX
	cp e			;97a8
	jp nc,toca_plataforma		;97a9   ; IF choqueX >= vehX GOTO toca_plataforma
	ld a,001h		;97ac
	ld (0cea4h),a		;97ae   ; estado = 1
	ld a,0ffh		;97b1
	ld (0cf36h),a		;97b3   ; soldadoFin = 255

; ----------------------------------------------------------------------
; El aterrizaje vale si el helicoptero esta entre 0 y 10 columnas a la derecha de la plataforma y a menos de 15 lineas por encima
; ----------------------------------------------------------------------
toca_plataforma:
	ld a,(0cf0ah)		;97b6   ; choque
	ld e,a			;97b9
	ld a,002h		;97ba
	cp e			;97bc
	jp nz,toca_hueco		;97bd   ; IF choque <> 2 GOTO toca_hueco
	ld a,(0cebch)		;97c0   ; vehX
	ld hl,0cf0ch		;97c3   ; choqueX
	ld c,(hl)			;97c6
	sub c			;97c7
	ld (0ceceh),a		;97c8   ; descentre = vehX - choqueX
	ld a,(0ceceh)		;97cb   ; descentre
	ld e,a			;97ce
	ld a,00ah		;97cf
	cp e			;97d1
	jp c,toca_hueco		;97d2   ; IF descentre > 10 GOTO toca_hueco
	ld a,(0cf0eh)		;97d5   ; choqueY
	ld hl,0ceach		;97d8   ; vehY
	ld c,(hl)			;97db
	sub c			;97dc
	ld e,a			;97dd
	ld a,00fh		;97de
	cp e			;97e0
	jp nc,toca_hueco		;97e1   ; IF choqueY - vehY <= 15 GOTO toca_hueco
	ld a,(0cf0eh)		;97e4   ; choqueY
	ld c,013h		;97e7
	sub c			;97e9
	ld (0ceach),a		;97ea   ; vehY = choqueY - 19
	ld a,004h		;97ed
	ld (0cea4h),a		;97ef   ; estado = 4
	ld hl,00000h		;97f2
	ld (0cee2h),hl		;97f5   ; giroHeli = 0
	ld a,001h		;97f8
	ld (0ceb0h),a		;97fa   ; en_tierra = 1
	ld a,000h		;97fd
	ld (0cecch),a		;97ff   ; sin_gasolina = 0
	call calcula_prima		;9802   ; GOSUB calcula_prima
	ld a,(0ceb2h)		;9805   ; fase
	ld e,a			;9808
	ld a,003h		;9809
	cp e			;980b
	jp nz,toca_hueco		;980c   ; IF fase <> 3 GOTO toca_hueco
	ld a,(0cf0ch)		;980f   ; choqueX
	ld c,00eh		;9812
	add a,c			;9814
	ld (0cf36h),a		;9815   ; soldadoFin = choqueX + 14
	ld a,001h		;9818
	ld (0cea4h),a		;981a   ; estado = 1
toca_hueco:
	ld a,(0cf0ah)		;981d   ; choque
	ld e,a			;9820
	ld a,003h		;9821
	cp e			;9823
	jp nz,toca_nada		;9824   ; IF choque <> 3 GOTO toca_nada
	ld a,(0ced4h)		;9827   ; en_hueco
	ld c,001h		;982a
	add a,c			;982c
	ld (0ced4h),a		;982d   ; en_hueco = en_hueco + 1
	ret			;9830   ; RETURN
toca_nada:
	ld a,000h		;9831
	ld (0ced4h),a		;9833   ; en_hueco = 0
	ret			;9836   ; RETURN
calcula_prima:
	ld a,(0ceceh)		;9837   ; descentre
	ld e,a			;983a
	ld a,005h		;983b
	cp e			;983d
	jp nc,calcula_prima_fin		;983e   ; IF descentre <= 5 GOTO calcula_prima_fin
	ld a,00ah		;9841
	ld hl,0ceceh		;9843   ; descentre
	ld c,(hl)			;9846
	sub c			;9847
	ld (0ceceh),a		;9848   ; descentre = 10 - descentre
calcula_prima_fin:
	ld a,(0ceceh)		;984b   ; descentre
	ld c,00ah		;984e
	call 0d16fh		;9850
	ld (0ceceh),a		;9853   ; descentre = (descentre) * 10
	ret			;9856   ; RETURN

; ----------------------------------------------------------------------
; Al llegar al final baja un soldado y corre hasta la base
; ----------------------------------------------------------------------
sale_soldado:
	ld a,003h		;9857
	ld (0cea4h),a		;9859   ; estado = 3
	ld a,(0cebch)		;985c   ; vehX
	ld c,01ah		;985f
	add a,c			;9861
	ld (0cf38h),a		;9862   ; soldadoMeta = vehX + 26
	ld a,(0cebch)		;9865   ; vehX
	ld (0cf3ah),a		;9868   ; soldadoX = vehX
	ld a,(0ceach)		;986b   ; vehY
	ld c,008h		;986e
	add a,c			;9870
	ld (0cf3ch),a		;9871   ; soldadoY = vehY + 8
	ld a,064h		;9874
	ld (0cf3eh),a		;9876   ; dibujoSoldado = 100
	ret			;9879   ; RETURN
corre_soldado:
	ld a,(0cf3ah)		;987a   ; soldadoX
	ld c,001h		;987d
	add a,c			;987f
	ld (0cf3ah),a		;9880   ; soldadoX = soldadoX + 1
	ld a,(0cf3eh)		;9883   ; dibujoSoldado
	ld e,a			;9886
	ld a,064h		;9887
	cp e			;9889
	jp nz,corre_soldado_2		;988a   ; IF dibujoSoldado <> 100 GOTO corre_soldado_2
	ld a,062h		;988d
	ld (0cf3eh),a		;988f   ; dibujoSoldado = 98
	jp corre_soldado_cae		;9892   ; GOTO corre_soldado_cae
corre_soldado_2:
	ld a,064h		;9895
	ld (0cf3eh),a		;9897   ; dibujoSoldado = 100
corre_soldado_cae:
	ld a,(0cf3ah)		;989a   ; soldadoX
	ld e,a			;989d
	ld a,(0cf36h)		;989e   ; soldadoFin
	cp e			;98a1
	jp nc,corre_soldado_pinta		;98a2   ; IF soldadoFin >= soldadoX GOTO corre_soldado_pinta
	ld a,(0cf3ch)		;98a5   ; soldadoY
	ld c,001h		;98a8
	add a,c			;98aa
	ld (0cf3ch),a		;98ab   ; soldadoY = soldadoY + 1
	ld a,062h		;98ae
	ld (0cf3eh),a		;98b0   ; dibujoSoldado = 98
corre_soldado_pinta:
	ld a,(0cf3ah)		;98b3   ; soldadoX
	ld (0cefeh),a		;98b6   ; pintaX = soldadoX
	ld a,(0cf3ch)		;98b9   ; soldadoY
	ld (0cefch),a		;98bc   ; pintaY = soldadoY
	ld a,(0cf3eh)		;98bf   ; dibujoSoldado
	ld (0cee6h),a		;98c2   ; dibujo = dibujoSoldado
	call pinta_dibujo		;98c5   ; GOSUB pinta_dibujo
	ld a,(0cf3ah)		;98c8   ; soldadoX
	ld e,a			;98cb
	ld a,(0cf38h)		;98cc   ; soldadoMeta
	cp e			;98cf
	jp nc,corre_soldado_fin		;98d0   ; IF soldadoMeta >= soldadoX GOTO corre_soldado_fin
	ld a,002h		;98d3
	ld (0cea4h),a		;98d5   ; estado = 2
corre_soldado_fin:
	ret			;98d8   ; RETURN

; ----------------------------------------------------------------------
; ===== LOS CHOQUES =====
; Cada una prepara un rectangulo y la lista de fichas contra la que se compara, y salta a 0x9A10
; ----------------------------------------------------------------------
choca_tiro_heli:
	ld hl,00002h		;98d9
	ld (0d0a2h),hl		;98dc   ; ancho = 2
	ld hl,00004h		;98df
	ld (0d0a0h),hl		;98e2   ; alto = 4
	ld hl,0d098h		;98e5   ; parY
	ex de,hl			;98e8
	ld a,(0cef8h)		;98e9   ; tiroY
	ld c,002h		;98ec
	add a,c			;98ee
	ld (de),a			;98ef   ; POKE 0xD098 (parY), tiroY + 2
	inc de			;98f0
	ld a,(0cef6h)		;98f1   ; tiroX
	ld c,002h		;98f4
	add a,c			;98f6
	ld (de),a			;98f7   ; POKE 0xD099 (parX), tiroX + 2
	ld hl,0de26h		;98f8   ; cajaVehiculo
	ld (0d09ah),hl		;98fb   ; parPuntero = &cajaVehiculo
	ld hl,0ae56h		;98fe   ; paso_fichas
	ex de,hl			;9901
	ld a,005h		;9902
	ld (de),a			;9904   ; POKE 0xAE56 (paso_fichas), 5
	jp choca		;9905   ; GOTO choca
choca_enemigo_vehiculo:
	ld hl,00006h		;9908
	ld (0d0a2h),hl		;990b   ; ancho = 6
	ld hl,00010h		;990e
	ld (0d0a0h),hl		;9911   ; alto = 16
	ld hl,0d098h		;9914   ; parY
	ex de,hl			;9917
	ld a,(0cf40h)		;9918   ; eneY
	ld c,004h		;991b
	add a,c			;991d
	ld (de),a			;991e   ; POKE 0xD098 (parY), eneY + 4
	inc de			;991f
	ld a,(0cf42h)		;9920   ; eneX
	ld c,002h		;9923
	add a,c			;9925
	ld (de),a			;9926   ; POKE 0xD099 (parX), eneX + 2
	ld hl,0de26h		;9927   ; cajaVehiculo
	ld (0d09ah),hl		;992a   ; parPuntero = &cajaVehiculo
	ld hl,0ae56h		;992d   ; paso_fichas
	ex de,hl			;9930
	ld a,005h		;9931
	ld (de),a			;9933   ; POKE 0xAE56 (paso_fichas), 5
	jp choca		;9934   ; GOTO choca
choca_tiro_con_vehiculo:
	ld a,(0ceb2h)		;9937   ; fase
	or a			;993a
	jp z,choca_tiro_jeep		;993b   ; IF fase = 0 GOTO choca_tiro_jeep
	jp choca_tiro_heli		;993e   ; GOTO choca_tiro_heli
choca_tiro_jeep:
	ld hl,00001h		;9941
	ld (0d0a2h),hl		;9944   ; ancho = 1
	ld hl,00001h		;9947
	ld (0d0a0h),hl		;994a   ; alto = 1
	ld hl,0d098h		;994d   ; parY
	ex de,hl			;9950
	ld a,(0cef8h)		;9951   ; tiroY
	ld c,007h		;9954
	add a,c			;9956
	ld (de),a			;9957   ; POKE 0xD098 (parY), tiroY + 7
	inc de			;9958
	ld a,(0cef6h)		;9959   ; tiroX
	ld c,001h		;995c
	sub c			;995e
	ld (de),a			;995f   ; POKE 0xD099 (parX), tiroX - 1
	ld hl,0de26h		;9960   ; cajaVehiculo
	ld (0d09ah),hl		;9963   ; parPuntero = &cajaVehiculo
	ld hl,0ae56h		;9966   ; paso_fichas
	ex de,hl			;9969
	ld a,005h		;996a
	ld (de),a			;996c   ; POKE 0xAE56 (paso_fichas), 5
	jp choca		;996d   ; GOTO choca
choca_nuevo_enemigo:
	ld a,(0cf2eh)		;9970   ; medidaA
	ld (0d0a2h),a		;9973   ; ancho = medidaA
	ld a,(0cf30h)		;9976   ; medidaB
	ld (0d0a0h),a		;9979   ; alto = medidaB
	ld hl,0d098h		;997c   ; parY
	ex de,hl			;997f
	ld a,(0cf40h)		;9980   ; eneY
	ld (de),a			;9983   ; POKE 0xD098 (parY), eneY
	inc de			;9984
	ld a,(0cf42h)		;9985   ; eneX
	ld (de),a			;9988   ; POKE 0xD099 (parX), eneX
	ld hl,07592h		;9989   ; enemigos
	ld (0d09ah),hl		;998c   ; parPuntero = &enemigos
	ld hl,0ae56h		;998f   ; paso_fichas
	ex de,hl			;9992
	ld a,00ah		;9993
	ld (de),a			;9995   ; POKE 0xAE56 (paso_fichas), 10
	jp choca		;9996   ; GOTO choca
choca_tiro_con_enemigos:
	ld hl,00002h		;9999
	ld (0d0a2h),hl		;999c   ; ancho = 2
	ld hl,00008h		;999f
	ld (0d0a0h),hl		;99a2   ; alto = 8
	ld hl,0d098h		;99a5   ; parY
	ex de,hl			;99a8
	ld a,(0cef8h)		;99a9   ; tiroY
	ld (de),a			;99ac   ; POKE 0xD098 (parY), tiroY
	inc de			;99ad
	ld a,(0cef6h)		;99ae   ; tiroX
	ld (de),a			;99b1   ; POKE 0xD099 (parX), tiroX
	ld hl,07592h		;99b2   ; enemigos
	ld (0d09ah),hl		;99b5   ; parPuntero = &enemigos
	ld hl,0ae56h		;99b8   ; paso_fichas
	ex de,hl			;99bb
	ld a,00ah		;99bc
	ld (de),a			;99be   ; POKE 0xAE56 (paso_fichas), 10
	jp choca		;99bf   ; GOTO choca
choca_enemigo_objetos:
	ld hl,00008h		;99c2
	ld (0d0a2h),hl		;99c5   ; ancho = 8
	ld hl,00018h		;99c8
	ld (0d0a0h),hl		;99cb   ; alto = 24
	ld hl,0d098h		;99ce   ; parY
	ex de,hl			;99d1
	ld a,(0cf40h)		;99d2   ; eneY
	ld c,001h		;99d5
	add a,c			;99d7
	ld (de),a			;99d8   ; POKE 0xD098 (parY), eneY + 1
	inc de			;99d9
	ld a,(0cf42h)		;99da   ; eneX
	ld c,002h		;99dd
	sub c			;99df
	ld (de),a			;99e0   ; POKE 0xD099 (parX), eneX - 2
	jp choca_objetos		;99e1   ; GOTO choca_objetos
choca_vehiculo_objetos:
	ld hl,00008h		;99e4
	ld (0d0a2h),hl		;99e7   ; ancho = 8
	ld hl,00018h		;99ea
	ld (0d0a0h),hl		;99ed   ; alto = 24
	ld hl,0d098h		;99f0   ; parY
	ex de,hl			;99f3
	ld a,(0ceach)		;99f4   ; vehY
	ld c,001h		;99f7
	add a,c			;99f9
	ld (de),a			;99fa   ; POKE 0xD098 (parY), vehY + 1
	inc de			;99fb
	ld a,(0cebch)		;99fc   ; vehX
	ld c,001h		;99ff
	sub c			;9a01
	ld (de),a			;9a02   ; POKE 0xD099 (parX), vehX - 1
choca_objetos:
	ld hl,075ech		;9a03   ; objetos
	ld (0d09ah),hl		;9a06   ; parPuntero = &objetos
	ld hl,0ae56h		;9a09   ; paso_fichas
	ex de,hl			;9a0c
	ld a,008h		;9a0d
	ld (de),a			;9a0f   ; POKE 0xAE56 (paso_fichas), 8
choca:
	call 0ae38h		;9a10   ; GOSUB busca_choque
	ld a,000h		;9a13
	ld (0cf0ah),a		;9a15   ; choque = 0
	ld hl,(0d09ch)		;9a18   ; halladoN
	ex de,hl			;9a1b
	ld hl,0ffffh		;9a1c
	xor a			;9a1f
	sbc hl,de		;9a20
	jp nz,choca_ficha		;9a22   ; IF halladoN <> 0xFFFF GOTO choca_ficha
	ret			;9a25   ; RETURN
choca_ficha:
	ld hl,(0d09eh)		;9a26   ; halladoFicha
	ld a,(hl)			;9a29
	ld (0cf0ah),a		;9a2a   ; choque = PEEK(halladoFicha)
	ld hl,(0d09eh)		;9a2d   ; halladoFicha
	ld bc,00001h		;9a30
	add hl,bc			;9a33
	ld a,(hl)			;9a34
	ld (0cf0eh),a		;9a35   ; choqueY = PEEK(halladoFicha + 1)
	ld hl,(0d09eh)		;9a38   ; halladoFicha
	ld bc,00002h		;9a3b
	add hl,bc			;9a3e
	ld a,(hl)			;9a3f
	ld (0cf0ch),a		;9a40   ; choqueX = PEEK(halladoFicha + 2)
	ld hl,(0d09eh)		;9a43   ; halladoFicha
	ld bc,00003h		;9a46
	add hl,bc			;9a49
	ld a,(hl)			;9a4a
	ld (0cf44h),a		;9a4b   ; choqueAlto = PEEK(halladoFicha + 3)
	ld hl,(0d09eh)		;9a4e   ; halladoFicha
	ld bc,00004h		;9a51
	add hl,bc			;9a54
	ld a,(hl)			;9a55
	ld (0cf46h),a		;9a56   ; choqueAncho = PEEK(halladoFicha + 4)
	ret			;9a59   ; RETURN

; ----------------------------------------------------------------------
; ===== LOS ENEMIGOS =====
; Dos a la vez como mucho (0x7592, diez bytes). Tipos: 1 helicoptero, 2 camion, 3 avion por detras y por debajo, 4 avion de frente, 5 avion por detras y por encima,
; 6 lanzador de la fase (0x757E)
; ----------------------------------------------------------------------
enemigos_todos:
	ld hl,00000h		;9a5a
	ld (0d0cah),hl		;9a5d   ; n = 0
	ld hl,00000h		;9a60
	ld (0d0cah),hl		;9a63   ; n = 0
	ld hl,00001h		;9a66
	inc hl			;9a69
	ld (0d0feh),hl		;9a6a   ; fin_n = 2
enemigos_uno:
	ld hl,(0d0cah)		;9a6d   ; n
	ld bc,0000ah		;9a70
	call 0d16ch		;9a73
	ld bc,07592h		;9a76   ; enemigos
	add hl,bc			;9a79
	ld (0cf48h),hl		;9a7a   ; pEnemigo = (n) * 10 + &enemigos
	ld hl,00000h		;9a7d
	ld (0cf4ah),hl		;9a80   ; enePaso = 0
	ld hl,(0cf48h)		;9a83   ; pEnemigo
	ld a,(hl)			;9a86
	ld (0cf4ah),a		;9a87   ; enePaso = PEEK(pEnemigo)
	ld a,(0cf4ah)		;9a8a   ; enePaso
	or a			;9a8d
	jp nz,enemigos_lee		;9a8e   ; IF enePaso <> 0 GOTO enemigos_lee
	jp enemigos_siguiente		;9a91   ; GOTO enemigos_siguiente
enemigos_lee:
	ld hl,(0cf48h)		;9a94   ; pEnemigo
	ld bc,00001h		;9a97
	add hl,bc			;9a9a
	ld a,(hl)			;9a9b
	ld (0cf40h),a		;9a9c   ; eneY = PEEK(pEnemigo + 1)
	ld hl,(0cf48h)		;9a9f   ; pEnemigo
	ld bc,00002h		;9aa2
	add hl,bc			;9aa5
	ld a,(hl)			;9aa6
	ld (0cf42h),a		;9aa7   ; eneX = PEEK(pEnemigo + 2)
	ld hl,(0cf48h)		;9aaa   ; pEnemigo
	ld bc,00005h		;9aad
	add hl,bc			;9ab0
	ld a,(hl)			;9ab1
	ld (0cf4ch),a		;9ab2   ; eneManiobra = PEEK(pEnemigo + 5)
	ld hl,(0cf48h)		;9ab5   ; pEnemigo
	ld bc,00006h		;9ab8
	add hl,bc			;9abb
	ld a,(hl)			;9abc
	ld (0cf4eh),a		;9abd   ; eneDibujo = PEEK(pEnemigo + 6)
	ld hl,(0cf48h)		;9ac0   ; pEnemigo
	ld bc,00007h		;9ac3
	add hl,bc			;9ac6
	ld a,(hl)			;9ac7
	ld (0cf16h),a		;9ac8   ; enemigo = PEEK(pEnemigo + 7)
	ld a,(0ceaeh)		;9acb   ; explota
	or a			;9ace
	jp nz,enemigos_tipo		;9acf   ; IF explota <> 0 GOTO enemigos_tipo
	call choca_enemigo_vehiculo		;9ad2   ; GOSUB choca_enemigo_vehiculo
	ld a,(0cf0ah)		;9ad5   ; choque
	or a			;9ad8
	jp z,enemigos_tipo		;9ad9   ; IF choque = 0 GOTO enemigos_tipo
	ld a,(0cf4ah)		;9adc   ; enePaso
	ld e,a			;9adf
	ld a,0c8h		;9ae0
	cp e			;9ae2
	jp c,enemigos_tipo		;9ae3   ; IF enePaso > 200 GOTO enemigos_tipo
	ld a,0c8h		;9ae6
	ld (0cf4ah),a		;9ae8   ; enePaso = 200
	ld a,(0cf42h)		;9aeb   ; eneX
	ld (0cef0h),a		;9aee   ; fuegoX = eneX
	ld a,(0cf40h)		;9af1   ; eneY
	ld (0cef2h),a		;9af4   ; fuegoY = eneY
	call fuego_arrastra		;9af7   ; GOSUB fuego_arrastra
	call fuego_nuevo		;9afa   ; GOSUB fuego_nuevo
	ld a,000h		;9afd
	ld (0cf10h),a		;9aff   ; fuegoDX = 0
	ld a,0c8h		;9b02
	ld (0cf4ah),a		;9b04   ; enePaso = 200
	ld a,001h		;9b07
	ld (0ceaeh),a		;9b09   ; explota = 1
enemigos_tipo:
	ld hl,00000h		;9b0c
	ld (0cee6h),hl		;9b0f   ; dibujo = 0
	ld a,(0cf16h)		;9b12   ; enemigo
	or a			;9b15
	jp nz,enemigo_helicoptero		;9b16   ; IF enemigo <> 0 GOTO enemigo_helicoptero
	jp enemigos_siguiente		;9b19   ; GOTO enemigos_siguiente
enemigo_helicoptero:
	ld a,(0cf16h)		;9b1c   ; enemigo
	ld e,a			;9b1f
	ld a,001h		;9b20
	cp e			;9b22
	jp nz,enemigo_camion		;9b23   ; IF enemigo <> 1 GOTO enemigo_camion
	call mueve_helicoptero		;9b26   ; GOSUB mueve_helicoptero
	ld hl,0ab5ah		;9b29   ; op_guarda_color
	ex de,hl			;9b2c
	ld a,0fdh		;9b2d
	ld (de),a			;9b2f   ; POKE 0xAB5A (op_guarda_color), 253
	jp enemigo_muere		;9b30   ; GOTO enemigo_muere
enemigo_camion:
	ld a,(0cf16h)		;9b33   ; enemigo
	ld e,a			;9b36
	ld a,002h		;9b37
	cp e			;9b39
	jp nz,enemigo_avion_sube		;9b3a   ; IF enemigo <> 2 GOTO enemigo_avion_sube
	call mueve_camion		;9b3d   ; GOSUB mueve_camion
	jp enemigo_muere		;9b40   ; GOTO enemigo_muere
enemigo_avion_sube:
	ld a,(0cf16h)		;9b43   ; enemigo
	ld e,a			;9b46
	ld a,003h		;9b47
	cp e			;9b49
	jp nz,enemigo_avion_baja		;9b4a   ; IF enemigo <> 3 GOTO enemigo_avion_baja
	ld a,0fch		;9b4d
	ld (0cf50h),a		;9b4f   ; eneDY = 252
	ld a,0feh		;9b52
	ld (0cf52h),a		;9b54   ; eneDY2 = 254
	call mueve_avion		;9b57   ; GOSUB mueve_avion
	ld a,014h		;9b5a
	ld hl,0cf4eh		;9b5c   ; eneDibujo
	ld c,(hl)			;9b5f
	add a,c			;9b60
	ld (0cee6h),a		;9b61   ; dibujo = 20 + eneDibujo
	jp enemigo_muere		;9b64   ; GOTO enemigo_muere
enemigo_avion_baja:
	ld a,(0cf16h)		;9b67   ; enemigo
	ld e,a			;9b6a
	ld a,005h		;9b6b
	cp e			;9b6d
	jp nz,enemigo_avion_frente		;9b6e   ; IF enemigo <> 5 GOTO enemigo_avion_frente
	ld a,002h		;9b71
	ld (0cf50h),a		;9b73   ; eneDY = 2
	ld a,002h		;9b76
	ld (0cf52h),a		;9b78   ; eneDY2 = 2
	call mueve_avion		;9b7b   ; GOSUB mueve_avion
	ld a,014h		;9b7e
	ld hl,0cf4eh		;9b80   ; eneDibujo
	ld c,(hl)			;9b83
	add a,c			;9b84
	ld (0cee6h),a		;9b85   ; dibujo = 20 + eneDibujo
	jp enemigo_muere		;9b88   ; GOTO enemigo_muere
enemigo_avion_frente:
	ld a,(0cf16h)		;9b8b   ; enemigo
	ld e,a			;9b8e
	ld a,004h		;9b8f
	cp e			;9b91
	jp nz,enemigo_lanzador		;9b92   ; IF enemigo <> 4 GOTO enemigo_lanzador
	call mueve_avion_frente		;9b95   ; GOSUB mueve_avion_frente
	ld a,022h		;9b98
	ld hl,0cf4eh		;9b9a   ; eneDibujo
	ld c,(hl)			;9b9d
	sub c			;9b9e
	ld (0cee6h),a		;9b9f   ; dibujo = 34 - eneDibujo
	jp enemigo_muere		;9ba2   ; GOTO enemigo_muere
enemigo_lanzador:
	ld a,(0cf16h)		;9ba5   ; enemigo
	ld e,a			;9ba8
	ld a,006h		;9ba9
	cp e			;9bab
	jp nz,enemigo_muere		;9bac   ; IF enemigo <> 6 GOTO enemigo_muere
	call mueve_lanzador		;9baf   ; GOSUB mueve_lanzador
enemigo_muere:
	ld a,(0cf4ah)		;9bb2   ; enePaso
	ld e,a			;9bb5
	ld a,0c7h		;9bb6
	cp e			;9bb8
	jp nc,enemigo_pinta		;9bb9   ; IF enePaso <= 199 GOTO enemigo_pinta
	ld a,(0cf4ah)		;9bbc   ; enePaso
	ld c,001h		;9bbf
	add a,c			;9bc1
	ld (0cf4ah),a		;9bc2   ; enePaso = enePaso + 1
	ld hl,(0cf48h)		;9bc5   ; pEnemigo
	ld bc,00001h		;9bc8
	add hl,bc			;9bcb
	ld a,(hl)			;9bcc
	ld (0cf40h),a		;9bcd   ; eneY = PEEK(pEnemigo + 1)
	ld hl,(0cf48h)		;9bd0   ; pEnemigo
	ld bc,00002h		;9bd3
	add hl,bc			;9bd6
	ld a,(hl)			;9bd7
	ld (0cf42h),a		;9bd8   ; eneX = PEEK(pEnemigo + 2)
	call lanzador_quieto		;9bdb   ; GOSUB lanzador_quieto
	ld a,(0cf4ah)		;9bde   ; enePaso
	ld e,a			;9be1
	ld a,0cah		;9be2
	cp e			;9be4
	jp nz,enemigo_pinta		;9be5   ; IF enePaso <> 202 GOTO enemigo_pinta
	ld a,000h		;9be8
	ld (0cf4ah),a		;9bea   ; enePaso = 0
	ld a,(0ceb6h)		;9bed   ; menu
	or a			;9bf0
	jp nz,enemigo_pinta		;9bf1   ; IF menu <> 0 GOTO enemigo_pinta
	ld hl,(0cf16h)		;9bf4   ; 25 puntos por tipo, que en el marcador son 250
	ld bc,00019h		;9bf7
	call 0d16ch		;9bfa
	ld bc,(0cee8h)		;9bfd   ; puntos
	add hl,bc			;9c01
	ld (0cee8h),hl		;9c02   ; puntos = (enemigo) * 25 + puntos
	call pinta_puntos		;9c05   ; GOSUB pinta_puntos
enemigo_pinta:
	ld hl,0d1bch		;9c08   ; color
	ex de,hl			;9c0b
	ld a,071h		;9c0c
	ld (de),a			;9c0e   ; POKE 0xD1BC (color), 113
	ld a,(0cf40h)		;9c0f   ; eneY
	ld (0cefch),a		;9c12   ; pintaY = eneY
	ld a,(0cf42h)		;9c15   ; eneX
	ld (0cefeh),a		;9c18   ; pintaX = eneX
	call pinta_dibujo		;9c1b   ; GOSUB pinta_dibujo
	ld hl,0ab5ah		;9c1e   ; op_guarda_color
	ex de,hl			;9c21
	ld a,0c9h		;9c22
	ld (de),a			;9c24   ; POKE 0xAB5A (op_guarda_color), 201
	ld hl,(0cf48h)		;9c25   ; pEnemigo
	ex de,hl			;9c28
	ld a,(0cf4ah)		;9c29   ; enePaso
	ld (de),a			;9c2c   ; POKE pEnemigo, enePaso
	inc de			;9c2d
	ld a,(0cf40h)		;9c2e   ; eneY
	ld (de),a			;9c31   ; POKE pEnemigo + 1, eneY
	inc de			;9c32
	ld a,(0cf42h)		;9c33   ; eneX
	ld (de),a			;9c36   ; POKE pEnemigo + 1 + 1, eneX
	ld hl,(0cf48h)		;9c37   ; pEnemigo
	ld bc,00005h		;9c3a
	add hl,bc			;9c3d
	ex de,hl			;9c3e
	ld a,(0cf4ch)		;9c3f   ; eneManiobra
	ld (de),a			;9c42   ; POKE pEnemigo + 5, eneManiobra
	inc de			;9c43
	ld a,(0cf4eh)		;9c44   ; eneDibujo
	ld (de),a			;9c47   ; POKE pEnemigo + 5 + 1, eneDibujo
	inc de			;9c48
	ld a,(0cf16h)		;9c49   ; enemigo
	ld (de),a			;9c4c   ; POKE pEnemigo + 5 + 1 + 1, enemigo
enemigos_siguiente:
	ld hl,(0d0cah)		;9c4d   ; n
	inc hl			;9c50
	ld (0d0cah),hl		;9c51   ; n = n + 1
	ld de,(0d0feh)		;9c54   ; fin_n
	xor a			;9c58
	sbc hl,de		;9c59
	jp c,enemigos_uno		;9c5b   ; IF n + 1 < fin_n GOTO enemigos_uno
	ret			;9c5e   ; RETURN
lanzador_quieto:
	ld a,(0cf16h)		;9c5f   ; enemigo
	ld e,a			;9c62
	ld a,006h		;9c63
	cp e			;9c65
	jp nz,lanzador_quieto_fin		;9c66   ; IF enemigo <> 6 GOTO lanzador_quieto_fin
	ld a,(0cf42h)		;9c69   ; eneX
	ld c,002h		;9c6c
	add a,c			;9c6e
	ld (0cf42h),a		;9c6f   ; eneX = eneX + 2
lanzador_quieto_fin:
	ret			;9c72   ; RETURN

; ----------------------------------------------------------------------
; Cada 13 vueltas (11, 9 y 7 en las fases siguientes) sale un enemigo si hay hueco. A partir del sitio 63 del mapa, ninguno
; ----------------------------------------------------------------------
saca_enemigo:
	ld a,(0ced6h)		;9c73   ; sitioMapa
	ld e,a			;9c76
	ld a,03eh		;9c77
	cp e			;9c79
	jp nc,saca_enemigo_cuenta		;9c7a   ; IF sitioMapa <= 62 GOTO saca_enemigo_cuenta
	ret			;9c7d   ; RETURN
saca_enemigo_cuenta:
	ld a,(0cf54h)		;9c7e   ; espera
	ld c,001h		;9c81
	add a,c			;9c83
	ld (0cf54h),a		;9c84   ; espera = espera + 1
	ld a,(0cf54h)		;9c87   ; espera
	ld e,a			;9c8a
	ld a,00ch		;9c8b
	ld hl,0ceb2h		;9c8d   ; fase
	ld c,(hl)			;9c90
	sub c			;9c91
	ld hl,0ceb2h		;9c92   ; fase
	ld c,(hl)			;9c95
	sub c			;9c96
	cp e			;9c97
	jp c,saca_enemigo_ya		;9c98   ; IF 12 - fase - fase < espera GOTO saca_enemigo_ya
	ret			;9c9b   ; RETURN
saca_enemigo_ya:
	ld a,000h		;9c9c
	ld (0cf54h),a		;9c9e   ; espera = 0
	ld hl,07592h		;9ca1   ; enemigos
	ld (0d0b2h),hl		;9ca4   ; i = &enemigos
	ld hl,07592h		;9ca7   ; enemigos
	ld bc,0000ah		;9caa
	add hl,bc			;9cad
	inc hl			;9cae
	ld (0d0e6h),hl		;9caf   ; fin_i = 0x759D
saca_enemigo_busca:
	ld hl,(0d0b2h)		;9cb2   ; i
	ld a,(hl)			;9cb5
	or a			;9cb6
	jp nz,saca_enemigo_siguiente		;9cb7   ; IF PEEK(i) <> 0 GOTO saca_enemigo_siguiente
	ld hl,(0d0b2h)		;9cba   ; i
	ld (0cf56h),hl		;9cbd   ; pHueco = i
	call sortea_enemigo		;9cc0   ; GOSUB sortea_enemigo
	jp saca_enemigo_guarda		;9cc3   ; GOTO saca_enemigo_guarda
saca_enemigo_siguiente:
	ld hl,(0d0b2h)		;9cc6   ; i
	ld bc,00009h		;9cc9
	add hl,bc			;9ccc
	ld (0d0b2h),hl		;9ccd   ; i = i + 9
	ld hl,(0d0b2h)		;9cd0   ; i
	inc hl			;9cd3
	ld (0d0b2h),hl		;9cd4   ; i = i + 1
	ld de,(0d0e6h)		;9cd7   ; fin_i
	xor a			;9cdb
	sbc hl,de		;9cdc
	jp c,saca_enemigo_busca		;9cde   ; IF i + 1 < fin_i GOTO saca_enemigo_busca
	ret			;9ce1   ; RETURN
saca_enemigo_guarda:
	call choca_nuevo_enemigo		;9ce2   ; GOSUB choca_nuevo_enemigo
	ld a,(0cf0ah)		;9ce5   ; choque
	or a			;9ce8
	jp nz,saca_enemigo_fin		;9ce9   ; IF choque <> 0 GOTO saca_enemigo_fin
	ld hl,(0cf56h)		;9cec   ; pHueco
	ex de,hl			;9cef
	ld a,(0cf4ah)		;9cf0   ; enePaso
	ld (de),a			;9cf3   ; POKE pHueco, enePaso
	inc de			;9cf4
	ld a,(0cf40h)		;9cf5   ; eneY
	ld (de),a			;9cf8   ; POKE pHueco + 1, eneY
	inc de			;9cf9
	ld a,(0cf42h)		;9cfa   ; eneX
	ld (de),a			;9cfd   ; POKE pHueco + 1 + 1, eneX
	inc de			;9cfe
	ld a,(0cf30h)		;9cff   ; medidaB
	ld (de),a			;9d02   ; POKE pHueco + 1 + 1 + 1, medidaB
	inc de			;9d03
	ld a,(0cf2eh)		;9d04   ; medidaA
	ld (de),a			;9d07   ; POKE pHueco + 1 + 1 + 1 + 1, medidaA
	inc de			;9d08
	ld a,000h		;9d09
	ld (de),a			;9d0b   ; POKE pHueco + 1 + 1 + 1 + 1 + 1, 0
	inc de			;9d0c
	ld a,000h		;9d0d
	ld (de),a			;9d0f   ; POKE pHueco + 1 + 1 + 1 + 1 + 1 + 1, 0
	inc de			;9d10
	ld a,(0cf16h)		;9d11   ; enemigo
	ld (de),a			;9d14   ; POKE pHueco + 1 + 1 + 1 + 1 + 1 + 1 + 1, enemigo
saca_enemigo_fin:
	ret			;9d15   ; RETURN

; ----------------------------------------------------------------------
; En la fase del jeep, camion con 131 de 256 y helicoptero con 125. En las otras: avion por detras 75, de frente 100 y lanzador 81
; ----------------------------------------------------------------------
sortea_enemigo:
	ld a,001h		;9d16
	ld (0cf4ah),a		;9d18   ; enePaso = 1
	call sortea		;9d1b   ; GOSUB sortea
	ld a,(0ceb2h)		;9d1e   ; fase
	or a			;9d21
	jp z,sortea_jeep		;9d22   ; IF fase = 0 GOTO sortea_jeep
	jp sortea_heli		;9d25   ; GOTO sortea_heli
sortea_jeep:
	ld a,(0cf58h)		;9d28   ; azar
	ld e,a			;9d2b
	ld a,082h		;9d2c
	cp e			;9d2e
	jp nc,sortea_camion		;9d2f   ; IF azar <= 130 GOTO sortea_camion
	jp nuevo_helicoptero		;9d32   ; GOTO nuevo_helicoptero
sortea_camion:
	call nuevo_camion		;9d35   ; GOSUB nuevo_camion
	ret			;9d38   ; RETURN
sortea_heli:
	ld a,(0cf58h)		;9d39   ; azar
	ld e,a			;9d3c
	ld a,0b4h		;9d3d
	cp e			;9d3f
	jp nc,sortea_heli_2		;9d40   ; IF azar <= 180 GOTO sortea_heli_2
	call nuevo_avion		;9d43   ; GOSUB nuevo_avion
	jp sortea_no_en_suelo		;9d46   ; GOTO sortea_no_en_suelo
sortea_heli_2:
	ld a,(0cf58h)		;9d49   ; azar
	ld e,a			;9d4c
	ld a,050h		;9d4d
	cp e			;9d4f
	jp nc,sortea_heli_3		;9d50   ; IF azar <= 80 GOTO sortea_heli_3
	call nuevo_avion_frente		;9d53   ; GOSUB nuevo_avion_frente
	jp sortea_no_en_suelo		;9d56   ; GOTO sortea_no_en_suelo
sortea_heli_3:
	ld a,(0ceb6h)		;9d59   ; menu
	or a			;9d5c
	jp z,sortea_heli_4		;9d5d   ; IF menu = 0 GOTO sortea_heli_4
	call nuevo_camion		;9d60   ; GOSUB nuevo_camion
	ld a,048h		;9d63
	ld (0cf40h),a		;9d65   ; eneY = 72
	ret			;9d68   ; RETURN
sortea_heli_4:
	ld a,(0ceb0h)		;9d69   ; en_tierra
	or a			;9d6c
	jp z,sortea_lanzador		;9d6d   ; IF en_tierra = 0 GOTO sortea_lanzador
	ld a,000h		;9d70
	ld (0cf4ah),a		;9d72   ; enePaso = 0
	ret			;9d75   ; RETURN
sortea_lanzador:
	jp nuevo_lanzador		;9d76   ; GOTO nuevo_lanzador
sortea_no_en_suelo:
	ld a,(0cf40h)		;9d79   ; eneY
	ld e,a			;9d7c
	ld a,044h		;9d7d
	cp e			;9d7f
	jp nc,sortea_fin		;9d80   ; IF eneY <= 68 GOTO sortea_fin
	ld a,(0cf40h)		;9d83   ; eneY
	ld e,a			;9d86
	ld a,080h		;9d87
	cp e			;9d89
	jp c,sortea_fin		;9d8a   ; IF eneY > 128 GOTO sortea_fin
	ld a,000h		;9d8d
	ld (0cf4ah),a		;9d8f   ; enePaso = 0
sortea_fin:
	ret			;9d92   ; RETURN

; ----------------------------------------------------------------------
; El camion tambien salta los huecos, con la curva del jeep. En el menu salta al azar en la columna 40
; ----------------------------------------------------------------------
mueve_camion:
	call choca_enemigo_objetos		;9d93   ; GOSUB choca_enemigo_objetos
	ld a,(0cf0ah)		;9d96   ; choque
	ld e,a			;9d99
	ld a,003h		;9d9a
	cp e			;9d9c
	jp nz,mueve_camion_menu		;9d9d   ; IF choque <> 3 GOTO mueve_camion_menu
	ld a,(0cf4ch)		;9da0   ; eneManiobra
	or a			;9da3
	jp nz,mueve_camion_menu		;9da4   ; IF eneManiobra <> 0 GOTO mueve_camion_menu
	ld a,011h		;9da7
	ld (0cf4ch),a		;9da9   ; eneManiobra = 17
	ld hl,00064h		;9dac
	ld (0cec6h),hl		;9daf   ; sonido = 100
	call suena		;9db2   ; GOSUB suena
mueve_camion_menu:
	ld a,(0ceb6h)		;9db5   ; menu
	or a			;9db8
	jp z,mueve_camion_salta		;9db9   ; IF menu = 0 GOTO mueve_camion_salta
	ld a,(0cf42h)		;9dbc   ; eneX
	ld e,a			;9dbf
	ld a,028h		;9dc0
	cp e			;9dc2
	jp nz,mueve_camion_salta		;9dc3   ; IF eneX <> 40 GOTO mueve_camion_salta
	call sortea		;9dc6   ; GOSUB sortea
	ld a,(0cf58h)		;9dc9   ; azar
	ld e,a			;9dcc
	ld a,064h		;9dcd
	cp e			;9dcf
	jp nc,mueve_camion_salta		;9dd0   ; IF azar <= 100 GOTO mueve_camion_salta
	ld a,(0cf4ch)		;9dd3   ; eneManiobra
	or a			;9dd6
	jp nz,mueve_camion_salta		;9dd7   ; IF eneManiobra <> 0 GOTO mueve_camion_salta
	ld a,011h		;9dda
	ld (0cf4ch),a		;9ddc   ; eneManiobra = 17
	ld hl,00064h		;9ddf
	ld (0cec6h),hl		;9de2   ; sonido = 100
	call suena		;9de5   ; GOSUB suena
mueve_camion_salta:
	ld a,(0cf4ch)		;9de8   ; eneManiobra
	or a			;9deb
	jp z,mueve_camion_anda		;9dec   ; IF eneManiobra = 0 GOTO mueve_camion_anda
	ld a,(0cf4ch)		;9def   ; eneManiobra
	ld c,001h		;9df2
	sub c			;9df4
	ld (0cf4ch),a		;9df5   ; eneManiobra = eneManiobra - 1
	ld hl,0761eh		;9df8   ; curvaPicado
	ld bc,(0cf4ch)		;9dfb   ; eneManiobra
	add hl,bc			;9dff
	ld a,(hl)			;9e00
	ld hl,0cf40h		;9e01   ; eneY
	ld c,(hl)			;9e04
	add a,c			;9e05
	ld (0cf40h),a		;9e06   ; eneY = PEEK(&curvaPicado + eneManiobra) + eneY
	ld a,(0cf42h)		;9e09   ; eneX
	ld c,001h		;9e0c
	sub c			;9e0e
	ld (0cf42h),a		;9e0f   ; eneX = eneX - 1
mueve_camion_anda:
	call avanza_izquierda		;9e12   ; GOSUB avanza_izquierda
	ld a,(0cf4eh)		;9e15   ; eneDibujo
	ld e,a			;9e18
	ld a,010h		;9e19
	cp e			;9e1b
	jp nz,mueve_camion_otro		;9e1c   ; IF eneDibujo <> 16 GOTO mueve_camion_otro
	ld a,012h		;9e1f
	ld (0cf4eh),a		;9e21   ; eneDibujo = 18
	jp mueve_camion_fin		;9e24   ; GOTO mueve_camion_fin
mueve_camion_otro:
	ld a,010h		;9e27
	ld (0cf4eh),a		;9e29   ; eneDibujo = 16
mueve_camion_fin:
	ld a,(0cf4eh)		;9e2c   ; eneDibujo
	ld (0cee6h),a		;9e2f   ; dibujo = eneDibujo
	ret			;9e32   ; RETURN

; ----------------------------------------------------------------------
; Se acerca, espera diez vueltas cerca del jeep y sube; con 55 de 256 suelta una bomba hacia atras
; ----------------------------------------------------------------------
mueve_helicoptero:
	call avanza_izquierda		;9e33   ; GOSUB avanza_izquierda
	ld a,006h		;9e36
	ld (0cf5ah),a		;9e38   ; inclinado = 6
	ld a,(0cf4ch)		;9e3b   ; eneManiobra
	ld e,a			;9e3e
	ld a,00ah		;9e3f
	cp e			;9e41
	jp nc,mueve_helicoptero_cerca		;9e42   ; IF eneManiobra <= 10 GOTO mueve_helicoptero_cerca
	ld a,(0cf40h)		;9e45   ; eneY
	ld c,002h		;9e48
	sub c			;9e4a
	ld (0cf40h),a		;9e4b   ; eneY = eneY - 2
	ld a,000h		;9e4e
	ld (0cf5ah),a		;9e50   ; inclinado = 0
mueve_helicoptero_cerca:
	ld a,(0cf42h)		;9e53   ; eneX
	ld e,a			;9e56
	ld a,(0cebch)		;9e57   ; vehX
	ld c,014h		;9e5a
	add a,c			;9e5c
	cp e			;9e5d
	jp c,mueve_helicoptero_helice		;9e5e   ; IF vehX + 20 < eneX GOTO mueve_helicoptero_helice
	ld a,(0cf4ch)		;9e61   ; eneManiobra
	ld e,a			;9e64
	ld a,00ah		;9e65
	cp e			;9e67
	jp c,mueve_helicoptero_helice		;9e68   ; IF eneManiobra > 10 GOTO mueve_helicoptero_helice
	ld a,(0cf4ch)		;9e6b   ; eneManiobra
	ld c,001h		;9e6e
	add a,c			;9e70
	ld (0cf4ch),a		;9e71   ; eneManiobra = eneManiobra + 1
	ld a,(0cf4ah)		;9e74   ; enePaso
	ld e,a			;9e77
	ld a,0c7h		;9e78
	cp e			;9e7a
	jp c,mueve_helicoptero_helice		;9e7b   ; IF enePaso > 199 GOTO mueve_helicoptero_helice
	call sortea		;9e7e   ; GOSUB sortea
	ld a,(0cf58h)		;9e81   ; azar
	ld e,a			;9e84
	ld a,0c8h		;9e85
	cp e			;9e87
	jp nc,mueve_helicoptero_helice		;9e88   ; IF azar <= 200 GOTO mueve_helicoptero_helice
	ld a,(0cf42h)		;9e8b   ; eneX
	ld c,004h		;9e8e
	add a,c			;9e90
	ld (0cef6h),a		;9e91   ; tiroX = eneX + 4
	ld a,(0cf40h)		;9e94   ; eneY
	ld c,00eh		;9e97
	add a,c			;9e99
	ld (0cef8h),a		;9e9a   ; tiroY = eneY + 14
	ld a,001h		;9e9d
	ld (0cef4h),a		;9e9f   ; trayectoria = 1
	call dispara_enemigo		;9ea2   ; GOSUB dispara_enemigo
mueve_helicoptero_helice:
	ld a,(0cf4eh)		;9ea5   ; eneDibujo
	ld c,002h		;9ea8
	add a,c			;9eaa
	ld (0cf4eh),a		;9eab   ; eneDibujo = eneDibujo + 2
	ld a,(0cf4eh)		;9eae   ; eneDibujo
	ld e,a			;9eb1
	ld a,006h		;9eb2
	cp e			;9eb4
	jp nz,mueve_helicoptero_fin		;9eb5   ; IF eneDibujo <> 6 GOTO mueve_helicoptero_fin
	ld a,000h		;9eb8
	ld (0cf4eh),a		;9eba   ; eneDibujo = 0
mueve_helicoptero_fin:
	ld a,(0cf5ah)		;9ebd   ; inclinado
	ld hl,0cf4eh		;9ec0   ; eneDibujo
	ld c,(hl)			;9ec3
	add a,c			;9ec4
	ld (0cee6h),a		;9ec5   ; dibujo = inclinado + eneDibujo
	ret			;9ec8   ; RETURN
avanza_izquierda:
	ld a,(0cf42h)		;9ec9   ; eneX
	ld c,002h		;9ecc
	sub c			;9ece
	ld (0cf42h),a		;9ecf   ; eneX = eneX - 2
	ld a,(0cf42h)		;9ed2   ; eneX
	ld e,a			;9ed5
	ld a,080h		;9ed6
	cp e			;9ed8
	jp nc,avanza_izquierda_fin		;9ed9   ; IF eneX <= 128 GOTO avanza_izquierda_fin
	ld a,(0cf42h)		;9edc   ; eneX
	ld e,a			;9edf
	ld a,0f4h		;9ee0
	cp e			;9ee2
	jp c,avanza_izquierda_fin		;9ee3   ; IF eneX > 244 GOTO avanza_izquierda_fin
	ld a,000h		;9ee6
	ld (0cf4ah),a		;9ee8   ; enePaso = 0
avanza_izquierda_fin:
	ret			;9eeb   ; RETURN

; ----------------------------------------------------------------------
; El avion llega por detras; a cuatro columnas del helicoptero hace el tonel (siete dibujos), dispara y se va por donde vino
; ----------------------------------------------------------------------
mueve_avion:
	ld a,(0cf4ch)		;9eec   ; eneManiobra
	or a			;9eef
	jp nz,mueve_avion_cerca		;9ef0   ; IF eneManiobra <> 0 GOTO mueve_avion_cerca
	ld a,(0cf42h)		;9ef3   ; eneX
	ld c,001h		;9ef6
	sub c			;9ef8
	ld (0cf42h),a		;9ef9   ; eneX = eneX - 1
	call avanza_izquierda		;9efc   ; GOSUB avanza_izquierda
mueve_avion_cerca:
	ld a,(0cf42h)		;9eff   ; eneX
	ld e,a			;9f02
	ld a,(0cebch)		;9f03   ; vehX
	ld c,004h		;9f06
	sub c			;9f08
	cp e			;9f09
	jp c,mueve_avion_tonel		;9f0a   ; IF vehX - 4 < eneX GOTO mueve_avion_tonel
	ld a,(0cf4ch)		;9f0d   ; eneManiobra
	or a			;9f10
	jp nz,mueve_avion_tonel		;9f11   ; IF eneManiobra <> 0 GOTO mueve_avion_tonel
	ld a,001h		;9f14
	ld (0cf4ch),a		;9f16   ; eneManiobra = 1
mueve_avion_tonel:
	ld a,(0cf4ch)		;9f19   ; eneManiobra
	ld e,a			;9f1c
	ld a,001h		;9f1d
	cp e			;9f1f
	jp nz,mueve_avion_ruido		;9f20   ; IF eneManiobra <> 1 GOTO mueve_avion_ruido
	ld a,(0cf4eh)		;9f23   ; eneDibujo
	ld c,002h		;9f26
	add a,c			;9f28
	ld (0cf4eh),a		;9f29   ; eneDibujo = eneDibujo + 2
	ld a,(0cf40h)		;9f2c   ; eneY
	ld hl,0cf50h		;9f2f   ; eneDY
	ld c,(hl)			;9f32
	add a,c			;9f33
	ld (0cf40h),a		;9f34   ; eneY = eneY + eneDY
	ld a,(0cf42h)		;9f37   ; eneX
	ld c,001h		;9f3a
	sub c			;9f3c
	ld (0cf42h),a		;9f3d   ; eneX = eneX - 1
	call avanza_izquierda		;9f40   ; GOSUB avanza_izquierda
	ld a,(0cf4eh)		;9f43   ; eneDibujo
	ld e,a			;9f46
	ld a,00eh		;9f47
	cp e			;9f49
	jp nz,mueve_avion_ruido		;9f4a   ; IF eneDibujo <> 14 GOTO mueve_avion_ruido
	ld a,00bh		;9f4d
	ld (0cf4ch),a		;9f4f   ; eneManiobra = 11
	ld a,(0cf42h)		;9f52   ; eneX
	ld c,006h		;9f55
	add a,c			;9f57
	ld (0cef6h),a		;9f58   ; tiroX = eneX + 6
	ld a,(0cf40h)		;9f5b   ; eneY
	ld c,00ah		;9f5e
	add a,c			;9f60
	ld hl,0cf50h		;9f61   ; eneDY
	ld c,(hl)			;9f64
	add a,c			;9f65
	ld (0cef8h),a		;9f66   ; tiroY = eneY + 10 + eneDY
	ld a,003h		;9f69
	ld (0cef4h),a		;9f6b   ; trayectoria = 3
	call dispara_enemigo		;9f6e   ; GOSUB dispara_enemigo
mueve_avion_ruido:
	ld a,(0cf4eh)		;9f71   ; eneDibujo
	ld e,a			;9f74
	ld a,006h		;9f75
	cp e			;9f77
	jp nz,mueve_avion_vuelve		;9f78   ; IF eneDibujo <> 6 GOTO mueve_avion_vuelve
	ld hl,0002ah		;9f7b
	ld (0cec6h),hl		;9f7e   ; sonido = 42
	call suena		;9f81   ; GOSUB suena
mueve_avion_vuelve:
	ld a,(0cf4ch)		;9f84   ; eneManiobra
	ld e,a			;9f87
	ld a,00ah		;9f88
	cp e			;9f8a
	jp nc,mueve_avion_fin		;9f8b   ; IF eneManiobra <= 10 GOTO mueve_avion_fin
	call avanza_derecha		;9f8e   ; GOSUB avanza_derecha
	ld a,(0cf40h)		;9f91   ; eneY
	ld e,a			;9f94
	ld a,044h		;9f95
	cp e			;9f97
	jp c,mueve_avion_fin		;9f98   ; IF eneY > 68 GOTO mueve_avion_fin
	ld a,(0cf40h)		;9f9b   ; eneY
	ld hl,0cf52h		;9f9e   ; eneDY2
	ld c,(hl)			;9fa1
	add a,c			;9fa2
	ld (0cf40h),a		;9fa3   ; eneY = eneY + eneDY2
mueve_avion_fin:
	ret			;9fa6   ; RETURN
avanza_derecha:
	ld a,(0cf42h)		;9fa7   ; eneX
	ld c,002h		;9faa
	add a,c			;9fac
	ld (0cf42h),a		;9fad   ; eneX = eneX + 2
	ld a,(0cf42h)		;9fb0   ; eneX
	ld e,a			;9fb3
	ld a,03dh		;9fb4
	cp e			;9fb6
	jp nc,avanza_derecha_fin		;9fb7   ; IF eneX <= 61 GOTO avanza_derecha_fin
	ld a,(0cf42h)		;9fba   ; eneX
	ld e,a			;9fbd
	ld a,080h		;9fbe
	cp e			;9fc0
	jp c,avanza_derecha_fin		;9fc1   ; IF eneX > 128 GOTO avanza_derecha_fin
	ld a,000h		;9fc4
	ld (0cf4ah),a		;9fc6   ; enePaso = 0
avanza_derecha_fin:
	ret			;9fc9   ; RETURN
mueve_avion_frente:
	ld a,(0cf4ch)		;9fca   ; eneManiobra
	or a			;9fcd
	jp nz,avion_frente_cerca		;9fce   ; IF eneManiobra <> 0 GOTO avion_frente_cerca
	ld a,(0cf42h)		;9fd1   ; eneX
	ld c,001h		;9fd4
	add a,c			;9fd6
	ld (0cf42h),a		;9fd7   ; eneX = eneX + 1
	call avanza_derecha		;9fda   ; GOSUB avanza_derecha
avion_frente_cerca:
	ld a,(0cebch)		;9fdd   ; vehX
	ld hl,0cf42h		;9fe0   ; eneX
	ld c,(hl)			;9fe3
	sub c			;9fe4
	ld e,a			;9fe5
	ld a,00fh		;9fe6
	cp e			;9fe8
	jp c,avion_frente_tonel		;9fe9   ; IF vehX - eneX > 15 GOTO avion_frente_tonel
	ld a,001h		;9fec
	ld (0cf4ch),a		;9fee   ; eneManiobra = 1
	ld a,(0cf42h)		;9ff1   ; eneX
	ld c,003h		;9ff4
	add a,c			;9ff6
	ld (0cef6h),a		;9ff7   ; tiroX = eneX + 3
	ld a,(0cf40h)		;9ffa   ; eneY
	ld c,010h		;9ffd
	add a,c			;9fff
	ld (0cef8h),a		;a000   ; tiroY = eneY + 16
	ld a,003h		;a003
	ld (0cef4h),a		;a005   ; trayectoria = 3
	call dispara_enemigo		;a008   ; GOSUB dispara_enemigo
avion_frente_tonel:
	ld a,(0cf4ch)		;a00b   ; eneManiobra
	ld e,a			;a00e
	ld a,001h		;a00f
	cp e			;a011
	jp nz,avion_frente_ruido		;a012   ; IF eneManiobra <> 1 GOTO avion_frente_ruido
	ld a,(0cf4eh)		;a015   ; eneDibujo
	ld c,002h		;a018
	add a,c			;a01a
	ld (0cf4eh),a		;a01b   ; eneDibujo = eneDibujo + 2
	ld a,(0cf40h)		;a01e   ; eneY
	ld c,002h		;a021
	add a,c			;a023
	ld (0cf40h),a		;a024   ; eneY = eneY + 2
	call avanza_izquierda		;a027   ; GOSUB avanza_izquierda
	ld a,(0cf4eh)		;a02a   ; eneDibujo
	ld e,a			;a02d
	ld a,00eh		;a02e
	cp e			;a030
	jp nz,avion_frente_ruido		;a031   ; IF eneDibujo <> 14 GOTO avion_frente_ruido
	ld a,00bh		;a034
	ld (0cf4ch),a		;a036   ; eneManiobra = 11
avion_frente_ruido:
	ld a,(0cf4eh)		;a039   ; eneDibujo
	ld e,a			;a03c
	ld a,006h		;a03d
	cp e			;a03f
	jp nz,avion_frente_vuelve		;a040   ; IF eneDibujo <> 6 GOTO avion_frente_vuelve
	ld hl,0002ah		;a043
	ld (0cec6h),hl		;a046   ; sonido = 42
	call suena		;a049   ; GOSUB suena
avion_frente_vuelve:
	ld a,(0cf4ch)		;a04c   ; eneManiobra
	ld e,a			;a04f
	ld a,00ah		;a050
	cp e			;a052
	jp nc,avion_frente_fin		;a053   ; IF eneManiobra <= 10 GOTO avion_frente_fin
	call avanza_izquierda		;a056   ; GOSUB avanza_izquierda
avion_frente_fin:
	ret			;a059   ; RETURN

; ----------------------------------------------------------------------
; Se mueve con el suelo. Con 51 de 256 dispara; en la fase 2 (el silo) antes se abre: dibujos 58, 60 y 62 y vuelta
; ----------------------------------------------------------------------
mueve_lanzador:
	call avanza_derecha		;a05a   ; GOSUB avanza_derecha
	call sortea		;a05d   ; GOSUB sortea
	ld a,(0cf58h)		;a060   ; azar
	ld e,a			;a063
	ld a,032h		;a064
	cp e			;a066
	jp c,lanzador_tira		;a067   ; IF azar > 50 GOTO lanzador_tira
	ld a,(0ceb2h)		;a06a   ; fase
	ld e,a			;a06d
	ld a,001h		;a06e
	cp e			;a070
	jp nz,lanzador_tira		;a071   ; IF fase <> 1 GOTO lanzador_tira
	ld a,(0cf4ch)		;a074   ; eneManiobra
	or a			;a077
	jp nz,lanzador_tira		;a078   ; IF eneManiobra <> 0 GOTO lanzador_tira
	ld a,001h		;a07b
	ld (0cf4ch),a		;a07d   ; eneManiobra = 1
	jp lanzador_abre		;a080   ; GOTO lanzador_abre
lanzador_tira:
	ld a,(0cf58h)		;a083   ; azar
	ld e,a			;a086
	ld a,032h		;a087
	cp e			;a089
	jp c,lanzador_abre		;a08a   ; IF azar > 50 GOTO lanzador_abre
	call lanzador_apunta		;a08d   ; GOSUB lanzador_apunta
lanzador_abre:
	ld a,(0cf4ch)		;a090   ; eneManiobra
	or a			;a093
	jp z,lanzador_dibujo		;a094   ; IF eneManiobra = 0 GOTO lanzador_dibujo
	ld a,(0cf4ch)		;a097   ; eneManiobra
	ld c,001h		;a09a
	add a,c			;a09c
	ld (0cf4ch),a		;a09d   ; eneManiobra = eneManiobra + 1
	ld a,(0cf4eh)		;a0a0   ; eneDibujo
	ld c,002h		;a0a3
	add a,c			;a0a5
	ld (0cf4eh),a		;a0a6   ; eneDibujo = eneDibujo + 2
	call lanzador_abierto		;a0a9   ; GOSUB lanzador_abierto
	ld a,(0cf4ch)		;a0ac   ; eneManiobra
	ld e,a			;a0af
	ld a,003h		;a0b0
	cp e			;a0b2
	jp nc,lanzador_dibujo		;a0b3   ; IF eneManiobra <= 3 GOTO lanzador_dibujo
	ld a,(0cf4eh)		;a0b6   ; eneDibujo
	ld c,004h		;a0b9
	sub c			;a0bb
	ld (0cf4eh),a		;a0bc   ; eneDibujo = eneDibujo - 4
	ld a,(0cf4ch)		;a0bf   ; eneManiobra
	ld e,a			;a0c2
	ld a,005h		;a0c3
	cp e			;a0c5
	jp nc,lanzador_dibujo		;a0c6   ; IF eneManiobra <= 5 GOTO lanzador_dibujo
	ld a,000h		;a0c9
	ld (0cf4ch),a		;a0cb   ; eneManiobra = 0
	ld a,000h		;a0ce
	ld (0cf4eh),a		;a0d0   ; eneDibujo = 0
lanzador_dibujo:
	call lee_lanzador		;a0d3   ; GOSUB lee_lanzador
	ld a,(0cee6h)		;a0d6   ; dibujo
	ld hl,0cf4eh		;a0d9   ; eneDibujo
	ld c,(hl)			;a0dc
	add a,c			;a0dd
	ld (0cee6h),a		;a0de   ; dibujo = dibujo + eneDibujo
	ret			;a0e1   ; RETURN
lanzador_abierto:
	ld a,(0cf4ch)		;a0e2   ; eneManiobra
	ld e,a			;a0e5
	ld a,004h		;a0e6
	cp e			;a0e8
	jp z,lanzador_apunta		;a0e9   ; IF eneManiobra = 4 GOTO lanzador_apunta
	ret			;a0ec   ; RETURN
lanzador_apunta:
	ld a,000h		;a0ed
	ld (0cef4h),a		;a0ef   ; trayectoria = 0
	ld a,(0cf58h)		;a0f2   ; azar
	ld e,a			;a0f5
	ld a,019h		;a0f6
	cp e			;a0f8
	jp c,lanzador_dispara		;a0f9   ; IF azar > 25 GOTO lanzador_dispara
	ld a,003h		;a0fc
	ld (0cef4h),a		;a0fe   ; trayectoria = 3
	ld a,(0ceb2h)		;a101   ; fase
	ld e,a			;a104
	ld a,002h		;a105
	cp e			;a107
	jp c,lanzador_dispara		;a108   ; IF fase > 2 GOTO lanzador_dispara
	ld a,005h		;a10b
	ld (0cef4h),a		;a10d   ; trayectoria = 5
lanzador_dispara:
	ld a,(0cf42h)		;a110   ; eneX
	ld hl,0cf5ch		;a113   ; bocaX
	ld c,(hl)			;a116
	add a,c			;a117
	ld (0cef6h),a		;a118   ; tiroX = eneX + bocaX
	ld a,(0cf40h)		;a11b   ; eneY
	ld hl,0cf5eh		;a11e   ; bocaY
	ld c,(hl)			;a121
	add a,c			;a122
	ld (0cef8h),a		;a123   ; tiroY = eneY + bocaY
	call dispara_enemigo		;a126   ; GOSUB dispara_enemigo
	ret			;a129   ; RETURN
nuevo_camion:
	ld a,030h		;a12a
	ld (0cf40h),a		;a12c   ; eneY = 48
	ld a,03eh		;a12f
	ld (0cf42h),a		;a131   ; eneX = 62
	ld a,002h		;a134
	ld (0cf16h),a		;a136   ; enemigo = 2
mide_camion:
	ld a,00ah		;a139
	ld (0cf2eh),a		;a13b   ; medidaA = 10
	ld a,018h		;a13e
	ld (0cf30h),a		;a140   ; medidaB = 24
	ret			;a143   ; RETURN
mide_avion:
	ld a,00ah		;a144
	ld (0cf2eh),a		;a146   ; medidaA = 10
	ld a,010h		;a149
	ld (0cf30h),a		;a14b   ; medidaB = 16
	ld a,0c3h		;a14e
	ld (0cf4ah),a		;a150   ; enePaso = 195
	ret			;a153   ; RETURN
nuevo_helicoptero:
	ld a,004h		;a154
	ld (0cf40h),a		;a156   ; eneY = 4
	ld a,03eh		;a159
	ld (0cf42h),a		;a15b   ; eneX = 62
	ld a,001h		;a15e
	ld (0cf16h),a		;a160   ; enemigo = 1
	ld a,0c3h		;a163
	ld (0cf4ah),a		;a165   ; enePaso = 195
	jp mide_camion		;a168   ; GOTO mide_camion
nuevo_avion:
	ld a,(0cf58h)		;a16b   ; azar
	ld e,a			;a16e
	ld a,0c8h		;a16f
	cp e			;a171
	jp nc,nuevo_avion_sube		;a172   ; IF azar <= 200 GOTO nuevo_avion_sube
	ld a,(0ceach)		;a175   ; vehY
	ld e,a			;a178
	ld a,00eh		;a179
	cp e			;a17b
	jp nc,nuevo_avion_sube		;a17c   ; IF vehY <= 14 GOTO nuevo_avion_sube
	jp nuevo_avion_baja		;a17f   ; GOTO nuevo_avion_baja
nuevo_avion_sube:
	ld a,(0ceach)		;a182   ; vehY
	ld c,023h		;a185
	add a,c			;a187
	ld (0cf40h),a		;a188   ; eneY = vehY + 35
	ld a,03eh		;a18b
	ld (0cf42h),a		;a18d   ; eneX = 62
	ld a,003h		;a190
	ld (0cf16h),a		;a192   ; enemigo = 3
	jp mide_avion		;a195   ; GOTO mide_avion
nuevo_avion_frente:
	ld a,(0ceach)		;a198   ; vehY
	ld (0cf40h),a		;a19b   ; eneY = vehY
	ld a,0f0h		;a19e
	ld (0cf42h),a		;a1a0   ; eneX = 240
	ld a,004h		;a1a3
	ld (0cf16h),a		;a1a5   ; enemigo = 4
	jp mide_avion		;a1a8   ; GOTO mide_avion
nuevo_avion_baja:
	ld a,(0ceach)		;a1ab   ; vehY
	ld c,018h		;a1ae
	sub c			;a1b0
	ld (0cf40h),a		;a1b1   ; eneY = vehY - 24
	ld a,03eh		;a1b4
	ld (0cf42h),a		;a1b6   ; eneX = 62
	ld a,005h		;a1b9
	ld (0cf16h),a		;a1bb   ; enemigo = 5
	jp mide_avion		;a1be   ; GOTO mide_avion
nuevo_lanzador:
	call lee_lanzador		;a1c1   ; GOSUB lee_lanzador
	ld hl,(0cee6h)		;a1c4   ; dibujo
	ld bc,06a28h		;a1c7   ; dibujos
	add hl,bc			;a1ca
	ld a,(hl)			;a1cb
	inc hl			;a1cc
	ld h,(hl)			;a1cd
	ld l,a			;a1ce
	ld bc,04150h		;a1cf
	add hl,bc			;a1d2
	ld (0d09ah),hl		;a1d3   ; parPuntero = DEEK(dibujo + &dibujos) + 0x4150
	ld hl,(0d09ah)		;a1d6   ; parPuntero
	ld bc,00001h		;a1d9
	add hl,bc			;a1dc
	ld a,(hl)			;a1dd
	ld (0cf2eh),a		;a1de   ; medidaA = PEEK(parPuntero + 1)
	ld hl,(0d09ah)		;a1e1   ; parPuntero
	ld a,(hl)			;a1e4
	ld (0cf30h),a		;a1e5   ; medidaB = PEEK(parPuntero)
	ld a,0c3h		;a1e8
	ld (0cf4ah),a		;a1ea   ; enePaso = 195
	ld a,062h		;a1ed
	ld hl,0cf30h		;a1ef   ; medidaB
	ld c,(hl)			;a1f2
	sub c			;a1f3
	ld (0cf40h),a		;a1f4   ; eneY = 98 - medidaB
	ld a,0f0h		;a1f7
	ld (0cf42h),a		;a1f9   ; eneX = 240
	ld a,006h		;a1fc
	ld (0cf16h),a		;a1fe   ; enemigo = 6
	ret			;a201   ; RETURN
lee_lanzador:
	ld hl,(0ceb2h)		;a202   ; fase
	ld bc,00005h		;a205
	call 0d16ch		;a208
	ld bc,0757eh		;a20b   ; lanzadores
	add hl,bc			;a20e
	ld (0cf60h),hl		;a20f   ; pLanzador = (fase) * 5 + &lanzadores
	ld hl,(0cf60h)		;a212   ; pLanzador
	ld a,(hl)			;a215
	ld (0cee6h),a		;a216   ; dibujo = PEEK(pLanzador)
	ld hl,(0cf60h)		;a219   ; pLanzador
	ld bc,00001h		;a21c
	add hl,bc			;a21f
	ld a,(hl)			;a220
	ld (0cf18h),a		;a221   ; canonX = PEEK(pLanzador + 1)
	ld hl,(0cf60h)		;a224   ; pLanzador
	ld bc,00002h		;a227
	add hl,bc			;a22a
	ld a,(hl)			;a22b
	ld (0cf1ah),a		;a22c   ; canonY = PEEK(pLanzador + 2)
	ld hl,(0cf60h)		;a22f   ; pLanzador
	ld bc,00003h		;a232
	add hl,bc			;a235
	ld a,(hl)			;a236
	ld (0cf5ch),a		;a237   ; bocaX = PEEK(pLanzador + 3)
	ld hl,(0cf60h)		;a23a   ; pLanzador
	ld bc,00004h		;a23d
	add hl,bc			;a240
	ld a,(hl)			;a241
	ld (0cf5eh),a		;a242   ; bocaY = PEEK(pLanzador + 4)
	ret			;a245   ; RETURN
pinta_dibujo:
	ld a,(0cee6h)		;a246   ; dibujo
	ld e,a			;a249
	ld a,066h		;a24a
	cp e			;a24c
	jp nz,pinta_dibujo_ya		;a24d   ; IF dibujo <> 102 GOTO pinta_dibujo_ya
	ld hl,0d1bch		;a250   ; color
	ex de,hl			;a253
	ld a,021h		;a254
	ld (de),a			;a256   ; POKE 0xD1BC (color), 33
	ld hl,0ab5ah		;a257   ; op_guarda_color
	ex de,hl			;a25a
	ld a,0fdh		;a25b
	ld (de),a			;a25d   ; POKE 0xAB5A (op_guarda_color), 253
pinta_dibujo_ya:
	ld hl,0d098h		;a25e   ; parY
	ex de,hl			;a261
	ld a,(0cefch)		;a262   ; pintaY
	ld (de),a			;a265   ; POKE 0xD098 (parY), pintaY
	inc de			;a266
	ld a,(0cefeh)		;a267   ; pintaX
	ld (de),a			;a26a   ; POKE 0xD099 (parX), pintaX
	ld hl,(0cee6h)		;a26b   ; dibujo
	ld bc,06a28h		;a26e   ; dibujos
	add hl,bc			;a271
	ld a,(hl)			;a272
	inc hl			;a273
	ld h,(hl)			;a274
	ld l,a			;a275
	ld bc,04150h		;a276
	add hl,bc			;a279
	ld (0d09ah),hl		;a27a   ; parPuntero = DEEK(dibujo + &dibujos) + 0x4150
	call 0a988h		;a27d   ; GOSUB v_pinta_dibujo
	ld hl,0ab5ah		;a280   ; op_guarda_color
	ex de,hl			;a283
	ld a,0c9h		;a284
	ld (de),a			;a286   ; POKE 0xAB5A (op_guarda_color), 201
	ret			;a287   ; RETURN

; ----------------------------------------------------------------------
; ===== EL FONDO =====
; El fondo de cada fase es una lista de ordenes de cuatro bytes: pieza, columna, linea y dato. Con dato 252 o 254 siguen dos mas:
; cuantas veces se repite, hacia la derecha o hacia abajo. El primer byte de la lista es su largo mas uno
; ----------------------------------------------------------------------
dibuja_fondo:
	ld a,000h		;a288
	ld (0cf62h),a		;a28a   ; piezasComunes = 0
	ld hl,0d1b4h		;a28d   ; aPantalla
	ex de,hl			;a290
	ld a,001h		;a291
	ld (de),a			;a293   ; POKE 0xD1B4 (aPantalla), 1
	call borra_ventana		;a294   ; GOSUB borra_ventana
	ld hl,07caeh		;a297   ; fondos
	ld bc,(0cedah)		;a29a   ; fondoFase
	add hl,bc			;a29e
	ld (0cf64h),hl		;a29f   ; pOrden = &fondos + fondoFase
	call borra_tiros		;a2a2   ; GOSUB borra_tiros
dibuja_ordenes:
	ld hl,(0cf64h)		;a2a5   ; pOrden
	ld a,(hl)			;a2a8
	ld c,001h		;a2a9
	sub c			;a2ab
	ld (0cf66h),a		;a2ac   ; ordenesQuedan = PEEK(pOrden) - 1
	ld hl,(0cf64h)		;a2af   ; pOrden
	ld bc,00001h		;a2b2
	add hl,bc			;a2b5
	ld (0cf64h),hl		;a2b6   ; pOrden = pOrden + 1
	call dibuja_orden		;a2b9   ; GOSUB dibuja_orden
	ld hl,0d098h		;a2bc   ; parY
	ex de,hl			;a2bf
	ld a,009h		;a2c0
	ld (de),a			;a2c2   ; POKE 0xD098 (parY), 9
	inc de			;a2c3
	ld a,000h		;a2c4
	ld (de),a			;a2c6   ; POKE 0xD099 (parX), 0
	ld hl,0007ah		;a2c7
	ld bc,(0ceb2h)		;a2ca   ; fase
	call 0d16ch		;a2ce
	ld bc,06a90h		;a2d1   ; coloresFondo
	add hl,bc			;a2d4
	ld (0d09ah),hl		;a2d5   ; parPuntero = (122) * fase + &coloresFondo
	call 0bc20h		;a2d8   ; GOSUB v_pone_colores
	ret			;a2db   ; RETURN
dibuja_orden:
	ld hl,(0cf64h)		;a2dc   ; pOrden
	ld a,(hl)			;a2df
	ld (0cf32h),a		;a2e0   ; pieza = PEEK(pOrden)
	ld hl,(0cf64h)		;a2e3   ; pOrden
	ld bc,00001h		;a2e6
	add hl,bc			;a2e9
	ld a,(hl)			;a2ea
	ld (0cf68h),a		;a2eb   ; piezaX = PEEK(pOrden + 1)
	ld hl,(0cf64h)		;a2ee   ; pOrden
	ld bc,00002h		;a2f1
	add hl,bc			;a2f4
	ld a,(hl)			;a2f5
	ld (0cf6ah),a		;a2f6   ; piezaY = PEEK(pOrden + 2)
	ld hl,(0cf64h)		;a2f9   ; pOrden
	ld bc,00003h		;a2fc
	add hl,bc			;a2ff
	ld a,(hl)			;a300
	ld (0cf6ch),a		;a301   ; repite = PEEK(pOrden + 3)
	ld a,(0cf6ch)		;a304   ; repite
	ld (0cf6eh),a		;a307   ; dato4 = repite
	ld a,(0cf62h)		;a30a   ; piezasComunes
	or a			;a30d
	jp nz,dibuja_orden_2		;a30e   ; IF piezasComunes <> 0 GOTO dibuja_orden_2
	ld a,(0cf68h)		;a311   ; piezaX
	ld c,002h		;a314
	call 0d175h		;a316
	ld (0cf68h),a		;a319   ; piezaX = (piezaX) / 2
dibuja_orden_2:
	ld a,(0cf6ch)		;a31c   ; repite
	ld e,a			;a31f
	ld a,0fbh		;a320
	cp e			;a322
	jp nc,dibuja_orden_una		;a323   ; IF repite <= 251 GOTO dibuja_orden_una
	ld hl,(0cf64h)		;a326   ; pOrden
	ld bc,00004h		;a329
	add hl,bc			;a32c
	ld a,(hl)			;a32d
	ld (0cf70h),a		;a32e   ; veces = PEEK(pOrden + 4)
	ld hl,(0cf64h)		;a331   ; pOrden
	ld bc,00005h		;a334
	add hl,bc			;a337
	ld a,(hl)			;a338
	ld (0cf6eh),a		;a339   ; dato4 = PEEK(pOrden + 5)
	jp dibuja_repite		;a33c   ; GOTO dibuja_repite
dibuja_orden_una:
	call dibuja_pieza		;a33f   ; GOSUB dibuja_pieza
dibuja_siguiente:
	ld hl,(0cf64h)		;a342   ; pOrden
	ld bc,00004h		;a345
	add hl,bc			;a348
	ld (0cf64h),hl		;a349   ; pOrden = pOrden + 4
	ld a,(0cf66h)		;a34c   ; ordenesQuedan
	ld c,004h		;a34f
	sub c			;a351
	ld (0cf66h),a		;a352   ; ordenesQuedan = ordenesQuedan - 4
	ld a,(0cf66h)		;a355   ; ordenesQuedan
	or a			;a358
	jp nz,dibuja_otra		;a359   ; IF ordenesQuedan <> 0 GOTO dibuja_otra
	ret			;a35c   ; RETURN
dibuja_otra:
	jp dibuja_orden		;a35d   ; GOTO dibuja_orden
dibuja_repite:
	ld a,001h		;a360
	ld (0d0a6h),a		;a362   ; i_rep = 1
	ld a,(0cf70h)		;a365   ; veces
	ld (0d0dah),a		;a368   ; fin_rep = veces
dibuja_repite_una:
	call dibuja_pieza		;a36b   ; GOSUB dibuja_pieza
	ld a,(0cf6ch)		;a36e   ; repite
	ld e,a			;a371
	ld a,0fch		;a372
	cp e			;a374
	jp nz,dibuja_repite_abajo		;a375   ; IF repite <> 252 GOTO dibuja_repite_abajo
	ld a,(0cf68h)		;a378   ; piezaX
	ld hl,0d0a2h		;a37b   ; ancho
	ld c,(hl)			;a37e
	add a,c			;a37f
	ld (0cf68h),a		;a380   ; piezaX = piezaX + ancho
dibuja_repite_abajo:
	ld a,(0cf6ch)		;a383   ; repite
	ld e,a			;a386
	ld a,0feh		;a387
	cp e			;a389
	jp nz,dibuja_repite_cuenta		;a38a   ; IF repite <> 254 GOTO dibuja_repite_cuenta
	ld a,(0cf6ah)		;a38d   ; piezaY
	ld hl,0d0a0h		;a390   ; alto
	ld c,(hl)			;a393
	add a,c			;a394
	ld (0cf6ah),a		;a395   ; piezaY = piezaY + alto
dibuja_repite_cuenta:
	ld hl,0d0a6h		;a398   ; i_rep
	inc (hl)			;a39b   ; i_rep = i_rep + 1
	ld a,(0d0dah)		;a39c   ; fin_rep
	cp (hl)			;a39f
	jp nc,dibuja_repite_una		;a3a0   ; IF fin_rep >= i_rep GOTO dibuja_repite_una
	ld hl,(0cf64h)		;a3a3   ; pOrden
	ld bc,00002h		;a3a6
	add hl,bc			;a3a9
	ld (0cf64h),hl		;a3aa   ; pOrden = pOrden + 2
	ld a,(0cf66h)		;a3ad   ; ordenesQuedan
	ld c,002h		;a3b0
	sub c			;a3b2
	ld (0cf66h),a		;a3b3   ; ordenesQuedan = ordenesQuedan - 2
	jp dibuja_siguiente		;a3b6   ; GOTO dibuja_siguiente
dibuja_pieza:
	ld a,(0cf62h)		;a3b9   ; piezasComunes
	or a			;a3bc
	jp nz,pieza_del_marco		;a3bd   ; IF piezasComunes <> 0 GOTO pieza_del_marco
	jp pieza_de_fase		;a3c0   ; GOTO pieza_de_fase
pieza_del_marco:
	ld hl,(0cf32h)		;a3c3   ; pieza
	ld bc,00002h		;a3c6
	call 0d16ch		;a3c9
	ld bc,0b77ah		;a3cc   ; piezasMarco
	add hl,bc			;a3cf
	ld a,(hl)			;a3d0
	inc hl			;a3d1
	ld h,(hl)			;a3d2
	ld l,a			;a3d3
	ld bc,0b25ch		;a3d4   ; baseMarco
	add hl,bc			;a3d7
	ld (0cee6h),hl		;a3d8   ; dibujo = DEEK((pieza) * 2 + &piezasMarco) + &baseMarco
	ld hl,(0cee6h)		;a3db   ; dibujo
	ld bc,00002h		;a3de
	add hl,bc			;a3e1
	ld (0d09ah),hl		;a3e2   ; parPuntero = dibujo + 2
	jp pinta_pieza		;a3e5   ; GOTO pinta_pieza

; ----------------------------------------------------------------------
; Las piezas de la 52 en adelante son las mismas dadas la vuelta (0xAEA8)
; ----------------------------------------------------------------------
pieza_de_fase:
	ld a,000h		;a3e8
	ld (0cf72h),a		;a3ea   ; espejada = 0
	ld hl,(0cf32h)		;a3ed   ; pieza
	ex de,hl			;a3f0
	ld hl,00033h		;a3f1
	xor a			;a3f4
	sbc hl,de		;a3f5
	jp nc,pieza_de_fase_2		;a3f7   ; IF pieza <= 51 GOTO pieza_de_fase_2
	ld hl,(0cf32h)		;a3fa   ; pieza
	ld bc,00034h		;a3fd
	xor a			;a400
	sbc hl,bc		;a401
	ld (0cf32h),hl		;a403   ; pieza = pieza - 52
	ld a,001h		;a406
	ld (0cf72h),a		;a408   ; espejada = 1
pieza_de_fase_2:
	ld hl,(0cf32h)		;a40b   ; pieza
	ld bc,00002h		;a40e
	call 0d16ch		;a411
	ld bc,06a28h		;a414   ; dibujos
	add hl,bc			;a417
	ld a,(hl)			;a418
	inc hl			;a419
	ld h,(hl)			;a41a
	ld l,a			;a41b
	ld bc,04150h		;a41c
	add hl,bc			;a41f
	ld (0cee6h),hl		;a420   ; dibujo = DEEK((pieza) * 2 + &dibujos) + 0x4150
	ld hl,(0cee6h)		;a423   ; dibujo
	ld (0d09ah),hl		;a426   ; parPuntero = dibujo
	ld hl,(0d09ah)		;a429   ; parPuntero
	ld (0cf74h),hl		;a42c   ; pPieza = parPuntero
	call 0aea8h		;a42f   ; GOSUB v_espeja
	ld a,(0cf72h)		;a432   ; espejada
	or a			;a435
	jp nz,pinta_pieza		;a436   ; IF espejada <> 0 GOTO pinta_pieza
	ld hl,(0cf74h)		;a439   ; pPieza
	ld (0d09ah),hl		;a43c   ; parPuntero = pPieza
pinta_pieza:
	ld hl,0d098h		;a43f   ; parY
	ex de,hl			;a442
	ld a,(0cf6ah)		;a443   ; piezaY
	ld (de),a			;a446   ; POKE 0xD098 (parY), piezaY
	inc de			;a447
	ld a,(0cf68h)		;a448   ; piezaX
	ld (de),a			;a44b   ; POKE 0xD099 (parX), piezaX
	ld hl,(0cee6h)		;a44c   ; dibujo
	ld a,(hl)			;a44f
	ld (0d0a0h),a		;a450   ; alto = PEEK(dibujo)
	ld hl,(0cee6h)		;a453   ; dibujo
	ld bc,00001h		;a456
	add hl,bc			;a459
	ld a,(hl)			;a45a
	ld (0d0a2h),a		;a45b   ; ancho = PEEK(dibujo + 1)
	ld a,(0cf62h)		;a45e   ; piezasComunes
	or a			;a461
	jp nz,pinta_pieza_ya		;a462   ; IF piezasComunes <> 0 GOTO pinta_pieza_ya
	call 0ba0ch		;a465   ; GOSUB v_compone_pieza
pinta_pieza_ya:
	call 0d24ch		;a468   ; GOSUB pinta_pieza_lib   ()
	ret			;a46b   ; RETURN

; ----------------------------------------------------------------------
; El marco de la partida; 0xB834 se cambia de 0 a 120 para que la ventana baje hasta el marcador
; ----------------------------------------------------------------------
dibuja_marcador:
	ld hl,0b7cfh		;a46c   ; ordenesMarcador
	ld (0cf64h),hl		;a46f   ; pOrden = &ordenesMarcador
	ld hl,0b7cfh		;a472   ; ordenesMarcador
	ld bc,00065h		;a475
	add hl,bc			;a478
	ex de,hl			;a479
	ld a,078h		;a47a
	ld (de),a			;a47c   ; POKE 0xB834 (lineaDelRotulo), 120
	call dibuja_marco		;a47d   ; GOSUB dibuja_marco
	ld hl,0b7cfh		;a480   ; ordenesMarcador
	ld bc,00065h		;a483
	add hl,bc			;a486
	ex de,hl			;a487
	ld a,000h		;a488
	ld (de),a			;a48a   ; POKE 0xB834 (lineaDelRotulo), 0
colorea_marcador:
	ld hl,00000h		;a48b
	ld (0d0b2h),hl		;a48e   ; i = 0
	ld hl,0003fh		;a491
	inc hl			;a494
	ld (0d0e6h),hl		;a495   ; fin_i = 64
colorea_marcador_1:
	ld hl,000a1h		;a498
	ld (0d098h),hl		;a49b   ; parY = 161
	ld hl,03068h		;a49e
	ld bc,(0d0b2h)		;a4a1   ; i
	add hl,bc			;a4a5
	ld (0d09ah),hl		;a4a6   ; parPuntero = 12392 + i
	call 0d334h		;a4a9   ; GOSUB vpoke   (hl=12392 + i, bc=i)
	ld hl,(0d0b2h)		;a4ac   ; i
	inc hl			;a4af
	ld (0d0b2h),hl		;a4b0   ; i = i + 1
	ld de,(0d0e6h)		;a4b3   ; fin_i
	xor a			;a4b7
	sbc hl,de		;a4b8
	jp c,colorea_marcador_1		;a4ba   ; IF i + 1 < fin_i GOTO colorea_marcador_1
	ld hl,00000h		;a4bd
	ld (0d0b2h),hl		;a4c0   ; i = 0
	ld hl,00027h		;a4c3
	inc hl			;a4c6
	ld (0d0e6h),hl		;a4c7   ; fin_i = 40
colorea_marcador_2:
	ld hl,000a1h		;a4ca
	ld (0d098h),hl		;a4cd   ; parY = 161
	ld hl,030c8h		;a4d0
	ld bc,(0d0b2h)		;a4d3   ; i
	add hl,bc			;a4d7
	ld (0d09ah),hl		;a4d8   ; parPuntero = 12488 + i
	call 0d334h		;a4db   ; GOSUB vpoke   (hl=12488 + i, bc=i)
	ld hl,(0d0b2h)		;a4de   ; i
	inc hl			;a4e1
	ld (0d0b2h),hl		;a4e2   ; i = i + 1
	ld de,(0d0e6h)		;a4e5   ; fin_i
	xor a			;a4e9
	sbc hl,de		;a4ea
	jp c,colorea_marcador_2		;a4ec   ; IF i + 1 < fin_i GOTO colorea_marcador_2
	ret			;a4ef   ; RETURN
dibuja_menu:
	ld hl,0b7a2h		;a4f0   ; ordenesMenu
	ld (0cf64h),hl		;a4f3   ; pOrden = &ordenesMenu
	call dibuja_marco		;a4f6   ; GOSUB dibuja_marco
	ret			;a4f9   ; RETURN
dibuja_marco:
	ld a,001h		;a4fa
	ld (0cf62h),a		;a4fc   ; piezasComunes = 1
	call borra_pantalla		;a4ff   ; GOSUB borra_pantalla
	ld hl,0d1b4h		;a502   ; aPantalla
	ex de,hl			;a505
	ld a,000h		;a506
	ld (de),a			;a508   ; POKE 0xD1B4 (aPantalla), 0
	ld hl,0d1bch		;a509   ; color
	ex de,hl			;a50c
	ld a,041h		;a50d
	ld (de),a			;a50f   ; POKE 0xD1BC (color), 65
	call 0d501h		;a510   ; GOSUB apaga_pantalla   (a=65, hl=&aPantalla)
	call dibuja_ordenes		;a513   ; GOSUB dibuja_ordenes
	call 0d4f0h		;a516   ; GOSUB enciende_pantalla   ()
	ret			;a519   ; RETURN
borra_pantalla:
	ld hl,0d1bch		;a51a   ; color
	ex de,hl			;a51d
	ld a,0f1h		;a51e
	ld (de),a			;a520   ; POKE 0xD1BC (color), 241
	call 0d187h		;a521   ; GOSUB v_cls   (a=241)
	ret			;a524   ; RETURN

; ----------------------------------------------------------------------
; DATOS resto_a525: Un RETURN suelto
;   0xa525..0xa526  (1 bytes)
DATA_resto_a525:
	defb 0c9h	; a525

; ======================================================================
; CODIGO 0xa526..0xa67e  (344 bytes)
; ======================================================================


sortea:
	call 0d17eh		;a526
	ld (0cf58h),a		;a529   ; azar = RND
	ret			;a52c   ; RETURN
espera_tecla:
	ld a,000h		;a52d
	call 0d196h		;a52f   ; PAUSE 0
	ret			;a532   ; RETURN
borra_tiros:
	ld hl,07bfah		;a533   ; tiros
	ld bc,00012h		;a536
	call 0d184h		;a539   ; FILL desde &tiros, 18 bytes
	ld hl,075ech		;a53c   ; objetos
	ld bc,00014h		;a53f
	call 0d184h		;a542   ; FILL desde &objetos, 20 bytes
	ret			;a545   ; RETURN

; ----------------------------------------------------------------------
; ===== EL AVANCE =====
; Cada diez vueltas entra el siguiente objeto del mapa y en cada una se gastan once de gasolina. La gasolina solo se muestra: lo que
; deja al helicoptero sin ella es pasar del sitio 68 del mapa
; ----------------------------------------------------------------------
avanza_mapa:
	ld a,(0ced2h)		;a546   ; pasoMapa
	ld c,001h		;a549
	add a,c			;a54b
	ld (0ced2h),a		;a54c   ; pasoMapa = pasoMapa + 1
	ld hl,(0cecah)		;a54f   ; gasolina
	ld a,h			;a552   ; op 7c
	or l			;a553   ; op b5
	jp z,avanza_mapa_10		;a554   ; IF ? = ? GOTO avanza_mapa_10
	ld hl,(0cecah)		;a557   ; gasolina
	ld bc,0000bh		;a55a
	xor a			;a55d
	sbc hl,bc		;a55e
	ld (0cecah),hl		;a560   ; gasolina = gasolina - 11
avanza_mapa_10:
	ld a,(0ced2h)		;a563   ; pasoMapa
	ld e,a			;a566
	ld a,00ah		;a567
	cp e			;a569
	jp nz,avanza_mapa_no		;a56a   ; IF pasoMapa <> 10 GOTO avanza_mapa_no
	ld a,(0ced6h)		;a56d   ; sitioMapa
	ld c,001h		;a570
	add a,c			;a572
	ld (0ced6h),a		;a573   ; sitioMapa = sitioMapa + 1
	ld a,000h		;a576
	ld (0ced2h),a		;a578   ; pasoMapa = 0
	jp avanza_mapa_si		;a57b   ; GOTO avanza_mapa_si
avanza_mapa_no:
	ret			;a57e   ; RETURN
avanza_mapa_si:
	ld a,(0ced6h)		;a57f   ; sitioMapa
	ld e,a			;a582
	ld a,044h		;a583
	cp e			;a585
	jp nc,avanza_mapa_objeto		;a586   ; IF sitioMapa <= 68 GOTO avanza_mapa_objeto
	ld a,001h		;a589
	ld (0cecch),a		;a58b   ; sin_gasolina = 1
	ret			;a58e   ; RETURN
avanza_mapa_objeto:
	call lee_mapa		;a58f   ; GOSUB lee_mapa
	call clase_de_objeto		;a592   ; GOSUB clase_de_objeto
	ret			;a595   ; RETURN
lee_mapa:
	ld hl,(0ced8h)		;a596   ; pMapa
	ld l,(hl)			;a599
	ld h,000h		;a59a
	ld (0cf32h),hl		;a59c   ; pieza = PEEK(pMapa)
	ld hl,(0ced8h)		;a59f   ; pMapa
	ld bc,00001h		;a5a2
	add hl,bc			;a5a5
	ld l,(hl)			;a5a6
	ld h,000h		;a5a7
	ld (0d0c6h),hl		;a5a9   ; nuevoX = PEEK(pMapa + 1)
	ld hl,(0ced8h)		;a5ac   ; pMapa
	ld bc,00002h		;a5af
	add hl,bc			;a5b2
	ld l,(hl)			;a5b3
	ld h,000h		;a5b4
	ld (0d0c8h),hl		;a5b6   ; nuevoY = PEEK(pMapa + 2)
	ld hl,(0ced8h)		;a5b9   ; pMapa
	ld bc,00003h		;a5bc
	add hl,bc			;a5bf
	ld l,(hl)			;a5c0
	ld h,000h		;a5c1
	ld (0cee6h),hl		;a5c3   ; dibujo = PEEK(pMapa + 3)
	ld hl,(0ced8h)		;a5c6   ; pMapa
	ld bc,00004h		;a5c9
	add hl,bc			;a5cc
	ld l,(hl)			;a5cd
	ld h,000h		;a5ce
	ld (0cf34h),hl		;a5d0   ; nuevoDX = PEEK(pMapa + 4)
	ld hl,(0ced8h)		;a5d3   ; pMapa
	ld bc,00005h		;a5d6
	add hl,bc			;a5d9
	ld (0ced8h),hl		;a5da   ; pMapa = pMapa + 5
	ret			;a5dd   ; RETURN

; ----------------------------------------------------------------------
; Un efecto: 0xDD36 + desplazamiento; el primer byte es la prioridad
; ----------------------------------------------------------------------
suena:
	ld hl,0dd36h		;a5de   ; efectos
	ld bc,(0cec6h)		;a5e1   ; sonido
	add hl,bc			;a5e5
	ld (0d09ah),hl		;a5e6   ; parPuntero = &efectos + sonido
	ld hl,(0d09ah)		;a5e9   ; parPuntero
	ld a,(hl)			;a5ec
	ld (0ceech),a		;a5ed   ; prioridadSonido = PEEK(parPuntero)
suena_ya:
	ld hl,0ba5dh		;a5f0   ; prioridad
	ex de,hl			;a5f3
	ld a,(0ceech)		;a5f4   ; prioridadSonido
	ld (de),a			;a5f7   ; POKE 0xBA5D (prioridad), prioridadSonido
	ld hl,(0d09ah)		;a5f8   ; parPuntero
	ld bc,00001h		;a5fb
	add hl,bc			;a5fe
	ld (0d09ah),hl		;a5ff   ; parPuntero = parPuntero + 1
	ld hl,00002h		;a602
	ld (0d098h),hl		;a605   ; parY = 2
	call 0ba5ah		;a608   ; GOSUB v_toca_efecto
	ret			;a60b   ; RETURN
nada:
	ret			;a60c   ; RETURN

; ----------------------------------------------------------------------
; Pasa el bufer a la pantalla (13 filas de 30 caracteres desde la fila 2, columna 1) y deshace lo pintado en el
; ----------------------------------------------------------------------
vuelca_ventana:
	ld hl,00102h		;a60d
	ld (0d098h),hl		;a610   ; parY = 258
	ld hl,0000dh		;a613
	ld (0d0a0h),hl		;a616   ; alto = 13
	ld hl,0001eh		;a619
	ld (0d0a2h),hl		;a61c   ; ancho = 30
	call 0ad13h		;a61f   ; GOSUB v_vuelca_ventana
	call 0a991h		;a622   ; GOSUB v_deshace
	ret			;a625   ; RETURN
borra_ventana:
	ld a,021h		;a626
	ld (0d0c0h),a		;a628   ; colorFondo = 33
	ld a,(0ceb2h)		;a62b   ; fase
	or a			;a62e
	jp z,borra_ventana_2		;a62f   ; IF fase = 0 GOTO borra_ventana_2
	ld a,071h		;a632
	ld (0d0c0h),a		;a634   ; colorFondo = 113
borra_ventana_2:
	ld a,(0ceb2h)		;a637   ; fase
	ld e,a			;a63a
	ld a,002h		;a63b
	cp e			;a63d
	jp nz,borra_ventana_3		;a63e   ; IF fase <> 2 GOTO borra_ventana_3
	ld a,0a1h		;a641
	ld (0d0c0h),a		;a643   ; colorFondo = 161
borra_ventana_3:
	ld a,(0ceb2h)		;a646   ; fase
	ld e,a			;a649
	ld a,003h		;a64a
	cp e			;a64c
	jp nz,borra_ventana_ya		;a64d   ; IF fase <> 3 GOTO borra_ventana_ya
	ld a,0f1h		;a650
	ld (0d0c0h),a		;a652   ; colorFondo = 241
borra_ventana_ya:
	ld hl,0d53dh		;a655   ; op_relleno
	ex de,hl			;a658
	ld a,000h		;a659
	ld (de),a			;a65b   ; POKE 0xD53D (op_relleno), 0
	ld hl,0bc66h		;a65c   ; buferPatrones
	ld bc,00c30h		;a65f
	call 0d184h		;a662   ; FILL desde &buferPatrones, 3120 bytes
	ld hl,0d53dh		;a665   ; op_relleno
	ex de,hl			;a668
	ld a,(0d0c0h)		;a669   ; colorFondo
	ld (de),a			;a66c   ; POKE 0xD53D (op_relleno), colorFondo
	ld hl,0c896h		;a66d   ; buferColores
	ld bc,00186h		;a670
	call 0d184h		;a673   ; FILL desde &buferColores, 390 bytes
	ld hl,0d53dh		;a676   ; op_relleno
	ex de,hl			;a679
	ld a,000h		;a67a
	ld (de),a			;a67c   ; POKE 0xD53D (op_relleno), 0
	ret			;a67d   ; RETURN

; ----------------------------------------------------------------------
; DATOS resto_a67e: Codigo sin camino de llegada: escribe 0x51 en los dos
;   extremos de 13 renglones de 32 columnas en 0xC896, el bufer de colores.
;   Hoy el bufer tiene 30 columnas
;   0xa67e..0xa6c3  (69 bytes)
DATA_resto_a67e:
	defb 021h,000h,000h,022h,0b2h,0d0h,021h,00ch,000h,023h,022h,0e6h,0d0h,02ah,0b2h,0d0h	; a67e  !.."..!..#"..*..
	defb 001h,020h,000h,0cdh,06ch,0d1h,001h,096h,0c8h,009h,0ebh,03eh,051h,012h,02ah,0b2h	; a68e  . ..l......>Q.*.
	defb 0d0h,001h,020h,000h,0cdh,06ch,0d1h,001h,096h,0c8h,009h,001h,01fh,000h,009h,0ebh	; a69e  .. ..l..........
	defb 03eh,051h,012h,02ah,0b2h,0d0h,023h,022h,0b2h,0d0h,0edh,05bh,0e6h,0d0h,0afh,0edh	; a6ae  >Q.*..#"...[....
	defb 052h,0dah,08bh,0a6h,0c9h	; a6be

; ======================================================================
; CODIGO 0xa6c3..0xa6d9  (22 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Lo contrario de 0xA60D: trae la ventana de la pantalla al bufer
; ----------------------------------------------------------------------
lee_ventana:
	ld hl,00102h		;a6c3
	ld (0d098h),hl		;a6c6   ; parY = 258
	ld hl,0000dh		;a6c9
	ld (0d0a0h),hl		;a6cc   ; alto = 13
	ld hl,0001eh		;a6cf
	ld (0d0a2h),hl		;a6d2   ; ancho = 30
	call 0ad11h		;a6d5   ; GOSUB v_lee_ventana
	ret			;a6d8   ; RETURN

; ----------------------------------------------------------------------
; DATOS salida_basic: jp 0xD178: el final del programa compilado. No se llega
;   nunca
;   0xa6d9..0xa6dc  (3 bytes)
DATA_salida_basic:
	defb 0c3h,078h,0d1h	; a6d9

; ----------------------------------------------------------------------
; DATOS resto_a6dc: 684 bytes detras del programa: son los de grppe, que
;   estaban ahi (carga en 0x9024) cuando se grabo este fichero. Iguales a los
;   de 0x57A4 de los datos
;   0xa6dc..0xa988  (684 bytes)
DATA_resto_a6dc:
	defb 0ffh,0feh,000h,000h,000h,000h,07fh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h	; a6dc  ................
	defb 0ffh,0ffh,0f8h,000h,000h,03fh,0ffh,0ffh,008h,010h,000h,000h,000h,000h,000h,000h	; a6ec  .....?..........
	defb 000h,000h,0ffh,0ffh,0fch,000h,000h,01fh,0ffh,0ffh,000h,000h,003h,0e0h,000h,0e0h	; a6fc  ................
	defb 000h,000h,0ffh,0feh,000h,000h,000h,000h,07fh,0ffh,000h,001h,0ffh,0e0h,000h,0ffh	; a70c  ................
	defb 080h,000h,0feh,000h,000h,000h,000h,000h,000h,07fh,001h,0ffh,0ffh,0c0h,001h,0ffh	; a71c  ................
	defb 0ffh,080h,0f0h,000h,000h,000h,000h,000h,000h,00fh,001h,0ffh,0ffh,0c0h,001h,0ffh	; a72c  ................
	defb 0ffh,080h,0f0h,000h,000h,000h,000h,000h,000h,00fh,000h,001h,0ffh,080h,003h,0ffh	; a73c  ................
	defb 080h,000h,0feh,000h,000h,000h,000h,000h,000h,07fh,000h,000h,007h,080h,003h,0c0h	; a74c  ................
	defb 000h,000h,0ffh,0feh,000h,000h,000h,000h,07fh,0ffh,000h,000h,000h,000h,000h,000h	; a75c  ................
	defb 000h,000h,0ffh,0ffh,0f8h,000h,000h,03fh,0ffh,0ffh,008h,010h,000h,000h,000h,000h	; a76c  .......?........
	defb 000h,000h,000h,000h,0ffh,0ffh,0fch,000h,000h,01fh,0ffh,0ffh,000h,000h,000h,000h	; a77c  ................
	defb 000h,000h,000h,000h,0ffh,0feh,000h,000h,000h,000h,07fh,0ffh,000h,001h,0e0h,000h	; a78c  ................
	defb 000h,003h,080h,000h,0feh,000h,000h,000h,000h,000h,000h,07fh,001h,0ffh,0e0h,000h	; a79c  ................
	defb 000h,003h,0ffh,080h,0f0h,000h,000h,000h,000h,000h,000h,00fh,001h,0ffh,0c0h,000h	; a7ac  ................
	defb 000h,007h,0ffh,080h,0f0h,000h,000h,000h,000h,000h,000h,00fh,000h,001h,0c0h,000h	; a7bc  ................
	defb 000h,007h,080h,000h,0feh,000h,000h,000h,000h,000h,000h,07fh,000h,000h,000h,000h	; a7cc  ................
	defb 000h,000h,000h,000h,0ffh,0feh,000h,000h,000h,000h,07fh,0ffh,000h,000h,000h,000h	; a7dc  ................
	defb 000h,000h,000h,000h,0ffh,0ffh,0f8h,000h,000h,03fh,0ffh,0ffh,010h,00ah,000h,000h	; a7ec  .........?......
	defb 005h,080h,000h,0ffh,0ffh,0f8h,07fh,0ffh,000h,000h,02ah,0a0h,000h,0ffh,0ffh,0c0h	; a7fc  ..........*.....
	defb 01fh,0ffh,000h,000h,0d5h,0e0h,000h,0ffh,0ffh,000h,01fh,0ffh,000h,000h,0afh,0f0h	; a80c  ................
	defb 000h,0ffh,0ffh,000h,00fh,0ffh,000h,005h,017h,0f8h,000h,0ffh,0f8h,000h,007h,0ffh	; a81c  ................
	defb 000h,00fh,08bh,0f1h,000h,0ffh,0f0h,000h,000h,0ffh,000h,037h,0e7h,0e7h,080h,0ffh	; a82c  ...........7....
	defb 0c0h,000h,000h,07fh,000h,0afh,0f7h,0edh,080h,0ffh,000h,000h,000h,07fh,000h,09fh	; a83c  ................
	defb 0f7h,0ffh,080h,0ffh,000h,000h,000h,07fh,000h,06fh,0ffh,0f7h,0e0h,0feh,000h,000h	; a84c  .........o......
	defb 000h,01fh,00fh,027h,0ffh,0e9h,0e0h,0f0h,000h,000h,000h,01fh,076h,0e9h,0b7h,0e7h	; a85c  ...'........v...
	defb 0f4h,080h,000h,000h,000h,003h,0bfh,055h,06fh,0f3h,0fch,000h,000h,000h,000h,001h	; a86c  .......Uo.......
	defb 0ffh,0b4h,0ffh,0f5h,07fh,000h,000h,000h,000h,000h,027h,0fdh,0a7h,0aah,0b5h,0d8h	; a87c  ..........'.....
	defb 000h,010h,000h,000h,001h,0a4h,005h,0e5h,024h,0feh,003h,0f8h,018h,0dbh,010h,016h	; a88c  ........$.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh	; a89c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,001h,040h,000h,000h,000h,000h,000h,000h	; a8ac  .........@......
	defb 000h,0ffh,0ffh,0feh,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,002h,0b0h	; a8bc  ....?...........
	defb 000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0f8h,00fh,0ffh,0ffh,0ffh,0ffh,0ffh	; a8cc  ................
	defb 0ffh,0ffh,000h,02bh,005h,0fah,000h,000h,000h,000h,000h,000h,000h,0ffh,0c0h,0c0h	; a8dc  ...+............
	defb 001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,001h,057h,0c2h,0f9h,000h,000h,000h,000h	; a8ec  .........W......
	defb 000h,000h,000h,0feh,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,002h,0bfh	; a8fc  ................
	defb 0e5h,0f3h,080h,000h,000h,000h,000h,000h,000h,0fch,000h,000h,000h,07fh,0ffh,0ffh	; a90c  ................
	defb 0ffh,0ffh,0ffh,0ffh,001h,07fh,0fah,0ffh,0e6h,00fh,000h,000h,000h,000h,000h,0f8h	; a91c  ................
	defb 000h,000h,000h,019h,0f0h,0ffh,0ffh,0ffh,0ffh,0ffh,00ch,0afh,0fdh,07fh,0bfh,017h	; a92c  ................
	defb 080h,000h,000h,000h,000h,0e0h,000h,000h,000h,000h,0e0h,07fh,0ffh,0ffh,0feh,07fh	; a93c  ................
	defb 02eh,057h,0ffh,0fbh,057h,0afh,080h,000h,024h,001h,080h,0c0h,000h,000h,000h,000h	; a94c  .W..W...$.......
	defb 040h,07fh,0ffh,0dbh,0fch,003h,05fh,0bfh,0bfh,0f7h,0afh,0d5h,064h,007h,0bfh,0e7h	; a95c  @....._.....d...
	defb 0feh,080h,000h,000h,000h,000h,000h,01ah,070h,040h,000h,000h,0bfh,0ffh,0dfh,0ebh	; a96c  ........p@......
	defb 0f5h,06ah,0fdh,06fh,0ffh,0ffh,0e7h,000h,000h,000h,000h,000h	; a97c  .j.o........
