; ==========================================================================
; ARMY MOVES - MSX (Dinamic) - el motor de la segunda parte (fichero cospe, cara B)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0a988


; ======================================================================
; CODIGO 0xa988..0xa994  (12 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL MOTOR: DIBUJOS CON MASCARA SOBRE UN BUFER =====
; El programa no pinta en la pantalla: lo hace todo en un bufer de 30 columnas x 13 filas (patrones en 0xBC66, colores en 0xC896)
; y al final de cada vuelta 0xAD13 lo pasa a la VRAM. El programa deja los parametros en 0xD098 (Y, X) y 0xD09A (puntero).
; ----------------------------------------------------------------------
v_pinta_dibujo:
	jp pinta_dibujo		;a988   ; pinta el dibujo de (0xD09A) en (Y, X)
v_pinta_recortado:
	jp pinta_recortado		;a98b   ; lo mismo, con el alto y el ancho ya puestos en 0xA994
v_borra_listas:
	jp borra_listas		;a98e   ; vacia las dos listas de lo tapado
v_deshace:
	jp deshace		;a991   ; repone lo que habia debajo de los dibujos, del ultimo al primero

; ----------------------------------------------------------------------
; DATOS recorte: Alto en lineas y ancho en columnas de medio caracter del
;   dibujo que se pinta
;   0xa994..0xa996  (2 bytes)
DATA_recorte:
	defb 000h,000h	; a994

; ----------------------------------------------------------------------
; DATOS pTapado: Donde se guardara lo siguiente que se tape (patrones).
;   Empieza en 0xDE44
;   0xa996..0xa998  (2 bytes)
DATA_pTapado:
	defb 044h,0deh	; a996

; ----------------------------------------------------------------------
; DATOS pTapadoColor: Lo mismo de los colores. Empieza en 0xCA1C
;   0xa998..0xa99a  (2 bytes)
DATA_pTapadoColor:
	defb 01ch,0cah	; a998

; ----------------------------------------------------------------------
; DATOS nTapados: Cuantos trozos hay guardados, menos uno
;   0xa99a..0xa99b  (1 bytes)
DATA_nTapados:
	defb 0ffh	; a99a

; ----------------------------------------------------------------------
; DATOS nTapadosColor: Lo mismo de los colores
;   0xa99b..0xa99c  (1 bytes)
DATA_nTapadosColor:
	defb 0ffh	; a99b

; ----------------------------------------------------------------------
; DATOS listaTapados: Sitio de cada trozo guardado (25 punteros). En la cinta
;   va a cero
;   0xa99c..0xa9ce  (50 bytes)
DATA_listaTapados:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a99c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a9ac  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a9bc  ................
	defb 000h,000h	; a9cc

; ----------------------------------------------------------------------
; DATOS listaTapadosColor: Lo mismo de los colores
;   0xa9ce..0xaa00  (50 bytes)
DATA_listaTapadosColor:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a9ce  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a9de  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a9ee  ................
	defb 000h,000h	; a9fe

; ----------------------------------------------------------------------
; DATOS dibujoVars: Linea, lineas que se pintan, columna, ancho y columnas de
;   la izquierda que se saltan
;   0xaa00..0xaa06  (6 bytes)
DATA_dibujoVars:
	defb 000h,000h,000h,000h,000h,000h	; aa00

; ----------------------------------------------------------------------
; DATOS dibujoLinea: Bufer de una linea: dibujo y mascara, desplazados medio
;   caracter si la X es impar
;   0xaa06..0xaa3f  (57 bytes)
DATA_dibujoLinea:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aa06  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aa16  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aa26  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h	; aa36  .........

; ======================================================================
; CODIGO 0xaa3f..0xad15  (726 bytes)
; ======================================================================


pinta_dibujo:
	ld hl,(0d09ah)		;aa3f   ; el dibujo empieza por su alto y su ancho
	ld c,(hl)			;aa42   ; alto en lineas
	inc hl			;aa43
	ld b,(hl)			;aa44   ; ancho en columnas de medio caracter
	inc hl			;aa45
	ld (0d09ah),hl		;aa46   ; detras van las lineas: ancho/2 bytes de dibujo y ancho/2 de mascara, con un 1 donde se ve el fondo
	ld (0a994h),bc		;aa49   ; a 0xA994
pinta_recortado:
	ld ix,0d098h		;aa4d   ; IX, los parametros; IY, las variables de aqui
	ld iy,0aa00h		;aa51   ; dibujoVars
	call recorta		;aa55   ; que parte cae dentro de la ventana
	call elige_lector		;aa58   ; pone el lector de lineas que toca: recto o desplazado medio caracter
	call salta_lineas		;aa5b   ; salta las lineas de arriba que no se ven
	jp pinta		;aa5e   ; y pinta
recorta:
	ld a,(0a995h)		;aa61   ; ancho en medios caracteres
	srl a		;aa64   ; a caracteres
	ld c,(ix+001h)		;aa66   ; X en medios caracteres
	srl c		;aa69   ; a caracteres; el bit que sale dice si va desplazado
	jr nc,recorta_x		;aa6b   ; X par: cabe en su ancho justo
	inc a			;aa6d   ; X impar: un caracter mas
recorta_x:
	ld (iy+003h),a		;aa6e   ; caracteres que ocupa
	bit 6,c		;aa71   ; X negativa: el bit 6 pasa a ser el signo
	jr z,recorta_y		;aa73   ; no lo es
	set 7,c		;aa75   ; signo
recorta_y:
	ld (iy+002h),c		;aa77   ; columna del bufer
	ld b,(ix+000h)		;aa7a   ; Y
	ld (iy+000h),b		;aa7d   ; linea del bufer
	ld a,(0a994h)		;aa80   ; alto
	ld (iy+001h),a		;aa83   ; lineas que se pintan
	add a,b			;aa86   ; Y + alto: por donde acaba
	ld c,a			;aa87   ; C = Y + alto
recorta_y_otra:
	ld a,(iy+000h)		;aa88
	ld h,000h		;aa8b
	ld l,068h		;aa8d   ; el fondo de la ventana son 104 lineas (0x68)
	cp l			;aa8f   ; empieza por debajo, o por encima de la linea 0
	jr nc,recorta_arriba		;aa90   ; mira si asoma por arriba
	cp h			;aa92   ; empieza dentro
	jr nc,recorta_abajo		;aa93   ; mira si se sale por abajo
	ld a,c			;aa95   ; acaba antes de la linea 0: nada que pintar
	sub h			;aa96
	jr c,no_se_ve		;aa97   ; nada
	ld (iy+001h),a		;aa99   ; las lineas que asoman
	ld (iy+000h),h		;aa9c   ; desde la linea 0
	jr recorta_lados		;aa9f
recorta_arriba:
	add a,(iy+001h)		;aaa1   ; Y negativa: quedan alto + Y lineas
	jp m,no_se_ve		;aaa4   ; ninguna
	cp (iy+001h)		;aaa7   ; tampoco
	jr nc,no_se_ve		;aaaa   ; Y pasa de 104 sin dar la vuelta: fuera por abajo
	ld (iy+001h),a		;aaac   ; lineas que quedan
	xor a			;aaaf   ; y se empieza en la linea 0
	ld (iy+000h),a		;aab0
	jr recorta_y_otra		;aab3   ; y ahora mira si se sale por abajo
recorta_abajo:
	ld a,c			;aab5
	cp l			;aab6   ; si acaba por debajo de la linea 104, se corta ahi
	jr c,recorta_lados		;aab7   ; cabe entero
	ld b,(iy+000h)		;aab9
	ld a,l			;aabc
	sub b			;aabd   ; hasta el fondo
	ld (iy+001h),a		;aabe   ; lineas que caben
recorta_lados:
	ld c,(iy+003h)		;aac1   ; caracteres que ocupa
	xor a			;aac4
	ld (iy+004h),a		;aac5   ; columnas de la izquierda que se saltan
	ld a,(iy+002h)		;aac8
	ld d,a			;aacb   ; D = primera columna
	add a,c			;aacc
	ld e,a			;aacd   ; E = la que sigue a la ultima
	ld a,d			;aace
	ld h,000h		;aacf
	ld l,01eh		;aad1   ; la ventana son 30 columnas (0x1E)
	cp l			;aad3
	jr nc,recorta_x_negativa		;aad4   ; columna negativa, o la 30 en adelante
	cp h			;aad6   ; empieza dentro
	jr nc,recorta_derecha		;aad7   ; mira si se sale por la derecha
	ld a,e			;aad9   ; acaba justo antes: nada
	sub h			;aada
	jr c,no_se_ve		;aadb
	jr z,no_se_ve		;aadd
recorta_izquierda:
	ld (iy+003h),a		;aadf
	ld a,h			;aae2
	ld (iy+002h),a		;aae3
	sub d			;aae6   ; columnas que se saltan
	ld (iy+004h),a		;aae7
	ret			;aaea
recorta_x_negativa:
	add a,c			;aaeb   ; X negativa: quedan ancho + X columnas
	sub h			;aaec   ; de ancho + X
	jp m,no_se_ve		;aaed   ; todo fuera
	jr z,no_se_ve		;aaf0   ; tambien
	cp c			;aaf2
	jr nc,no_se_ve		;aaf3   ; X de 30 en adelante: fuera por la derecha
	push af			;aaf5
	sub c			;aaf6   ; las que se han salido
	ld d,a			;aaf7
	pop af			;aaf8
	jr recorta_izquierda		;aaf9
recorta_derecha:
	ld a,e			;aafb   ; si acaba dentro, no se corta
	cp l			;aafc
	ret c			;aafd   ; cabe
	ld a,l			;aafe
	sub d			;aaff   ; hasta la columna 30
	ld (iy+003h),a		;ab00   ; columnas que caben
	ret			;ab03
no_se_ve:
	xor a			;ab04   ; cero lineas: no se pinta
	ld (iy+001h),a		;ab05
	ret			;ab08
salta_lineas:
	ld a,(0d098h)		;ab09   ; parametros
	sub (iy+000h)		;ab0c   ; Y menos la primera linea visible: las que hay que saltar
	ld hl,00000h		;ab0f
	jr z,salta_lineas_fin		;ab12   ; no se ha saltado ninguna
	bit 7,a		;ab14
	jr z,salta_lineas_n		;ab16   ; bajan
	neg		;ab18   ; en positivo
salta_lineas_n:
	ld b,a			;ab1a   ; B = lineas que se saltan
	ld a,(0a995h)		;ab1b   ; cada linea del dibujo ocupa tantos bytes como su ancho en medios caracteres
	ld e,a			;ab1e
	ld d,000h		;ab1f
salta_lineas_una:
	add hl,de			;ab21   ; un ancho por linea
	djnz salta_lineas_una		;ab22
salta_lineas_fin:
	ld de,(0d09ah)		;ab24   ; el puntero
	add hl,de			;ab28   ; y el puntero del dibujo queda en la primera linea que se ve
	ld (0d09ah),hl		;ab29   ; a el puntero
	ret			;ab2c
elige_lector:
	ld a,(0a995h)		;ab2d
	bit 0,(ix+001h)		;ab30   ; bit 0 de la X: medio caracter
	jr nz,elige_lector_medio		;ab34   ; impar
	ld (0ac1ch),a		;ab36   ; recto: 0xAC18 copia la linea entera
	ld hl,lee_linea		;ab39   ; la rutina de la X par
	srl a		;ab3c   ; bytes de dibujo, que es lo que hay hasta la mascara
	ld c,a			;ab3e
	jr elige_lector_pon		;ab3f
elige_lector_medio:
	srl a		;ab41   ; bytes de dibujo de una linea
	ld (0abf6h),a		;ab43   ; desplazado: 0xABF2 copia dibujo y mascara y los corre cuatro puntos
	ld (0ac02h),a		;ab46   ; escribe dentro de la instruccion de 0xAC01
	inc a			;ab49   ; el byte de mas del desplazamiento
	ld c,a			;ab4a
	add a,c			;ab4b   ; los tres largos se escriben dentro de la propia rutina
	ld (0ac11h),a		;ab4c   ; escribe dentro de la instruccion de 0xAC10
	ld hl,lee_linea_medio		;ab4f   ; la rutina de la X impar
elige_lector_pon:
	ld (0abcbh),hl		;ab52   ; la llamada de 0xABCA
	ld a,c			;ab55
	ld (0abdah),a		;ab56   ; lo que hay del dibujo a su mascara, en 0xABD8
	ret			;ab59

; ----------------------------------------------------------------------
; El programa cambia el primer byte de 0xAB5A: con 0xFD (ld a,(iy+1)) el dibujo lleva su color y con 0xC9 (ret) toma el del fondo
; ----------------------------------------------------------------------
colorea:
	ld a,(iy+001h)		;ab5a   ; lineas que se pintan
	or a			;ab5d   ; ninguna
	ret z			;ab5e
	ld hl,(0d1bah)		;ab5f   ; el caracter de color de la esquina (lo ha calculado 0xD1AE)
	call apunta_color		;ab62   ; apunta donde va lo que se guarda
	ld a,(iy+001h)		;ab65   ; lineas que se pintan
	srl a		;ab68   ; entre ocho
	srl a		;ab6a
	srl a		;ab6c
	inc a			;ab6e   ; filas de caracteres, una de mas. El programa de la segunda parte pone un nop aqui: justas
	ld b,a			;ab6f   ; cuantas filas
	ld (de),a			;ab70   ; delante de lo guardado, las filas
	inc de			;ab71
	ld a,(0d1bch)		;ab72   ; cuantas columnas, delante de lo guardado
	ld (0ab85h),a		;ab75   ; el color se escribe dentro del bucle, en 0xAB85
	ld a,(iy+003h)		;ab78
	ld (de),a			;ab7b   ; y las columnas
	inc de			;ab7c
colorea_fila:
	push bc			;ab7d
	ld b,(iy+003h)		;ab7e   ; una fila de colores
colorea_caracter:
	ld a,(hl)			;ab81   ; guarda el color que habia
	ld (de),a			;ab82   ; a la lista de lo tapado
	inc de			;ab83
	ld (hl),000h		;ab84   ; y pone el del dibujo
	inc hl			;ab86
	djnz colorea_caracter		;ab87
	ld bc,0001eh		;ab89   ; a la fila siguiente del bufer
	add hl,bc			;ab8c
	pop bc			;ab8d
	djnz colorea_fila		;ab8e   ; todas las filas
	ld (0a998h),de		;ab90   ; lo siguiente se guardara detras
	ret			;ab94
pinta:
	ld a,(iy+003h)		;ab95   ; columnas que se pintan
	ld (0abd3h),a		;ab98   ; escribe dentro de la instruccion de 0xABD2
	ld b,a			;ab9b   ; del ancho que se pinta
	ld a,(0d1b5h)		;ab9c   ; anchoBufer
	sub b			;ab9f   ; y las 30 columnas sale el salto a la linea siguiente
	ld (0abe7h),a		;aba0   ; escribe dentro de la instruccion de 0xABE6
	ld (0ab8ah),a		;aba3   ; escribe dentro de la instruccion de 0xAB89
	ld hl,0aa06h		;aba6   ; columnas de la izquierda que no se ven
	ld de,(0aa04h)		;aba9
	add hl,de			;abad
	ld (0abd0h),hl		;abae   ; escribe dentro de la instruccion de 0xABCE
	ld e,(iy+002h)		;abb1   ; columna y linea en el bufer
	ld a,(iy+000h)		;abb4
	call v_direccion		;abb7   ; HL = 0xBC66 + linea x 30 + columna
	push hl			;abba
	call colorea		;abbb   ; el color, si lo lleva
	pop hl			;abbe
	ld a,(iy+001h)		;abbf
	or a			;abc2
	ret z			;abc3   ; nada que pintar
	call apunta_tapado		;abc4   ; apunta donde se va a guardar lo tapado
	ld b,a			;abc7   ; una vuelta por linea
pinta_linea:
	push bc			;abc8
	push hl			;abc9   ; HL, el sitio en el bufer
	call lee_linea		;abca   ; lee la linea del dibujo (0xAC18 o 0xABF2)
	pop hl			;abcd
	ld iy,0aa06h		;abce   ; el dibujo de la primera columna que se ve; su mascara va detras
	ld b,004h		;abd2   ; columnas
pinta_byte:
	ld a,(hl)			;abd4   ; lo que habia
	ld (ix+000h),a		;abd5   ; se guarda
	and (iy+003h)		;abd8   ; deja lo que la mascara permite
	or (iy+000h)		;abdb   ; y encima el dibujo
	ld (hl),a			;abde   ; al bufer
	inc hl			;abdf
	inc ix		;abe0
	inc iy		;abe2
	djnz pinta_byte		;abe4   ; toda la linea
	ld bc,00000h		;abe6   ; a la linea siguiente
	add hl,bc			;abe9
	pop bc			;abea
	djnz pinta_linea		;abeb   ; todas las lineas
	ld (0a996h),ix		;abed   ; lo siguiente se guardara detras
	ret			;abf1
lee_linea_medio:
	ld de,0aa06h		;abf2   ; a 0xAA06, el dibujo
	ld bc,00002h		;abf5   ; su ancho: lo escribe 0xAB43
	ld hl,(0d09ah)		;abf8   ; el puntero
	ldir		;abfb   ; copia el dibujo
	ld a,00fh		;abfd   ; al correrse, un 0 entra por delante del dibujo y un 0xF por delante de la mascara
	ld (de),a			;abff   ; detras del dibujo
	inc de			;ac00
	ld bc,00002h		;ac01   ; la mascara
	ldir		;ac04   ; copia la mascara
	ld (0d09ah),hl		;ac06   ; a el puntero
	ld a,0ffh		;ac09   ; 0xFF: el medio caracter de mas de la mascara, transparente
	ld (de),a			;ac0b
	ld hl,0aa06h		;ac0c   ; todo cuatro puntos a la derecha
	xor a			;ac0f   ; por la izquierda entra un 0
	ld b,006h		;ac10   ; dibujo y mascara, con sus bytes de mas; lo escribe 0xAC49
lee_linea_medio_corre:
	rrd		;ac12   ; rrd: medio byte a la derecha
	inc hl			;ac14
	djnz lee_linea_medio_corre		;ac15   ; los corre todos
	ret			;ac17
lee_linea:
	ld de,0aa06h		;ac18   ; a 0xAA06, dibujo y mascara seguidos
	ld bc,00004h		;ac1b   ; el largo lo escribe 0xAB36
	ld hl,(0d09ah)		;ac1e   ; el puntero
	ldir		;ac21   ; la linea entera
	ld (0d09ah),hl		;ac23   ; a el puntero
	ret			;ac26
apunta_tapado:
	push af			;ac27
	push hl			;ac28
	ld a,(0a99ah)		;ac29   ; uno mas en la lista
	inc a			;ac2c
	ld (0a99ah),a		;ac2d   ; a nTapados
	add a,a			;ac30   ; dos bytes por puntero
	ld l,a			;ac31
	ld h,000h		;ac32
	ld bc,0a99ch		;ac34   ; listaTapados
	add hl,bc			;ac37
	ld de,(0a996h)		;ac38   ; en la lista, donde empieza lo guardado
	ld (hl),e			;ac3c   ; el puntero, en la lista
	inc hl			;ac3d
	ld (hl),d			;ac3e
	push iy		;ac3f
	ld b,004h		;ac41   ; delante van las cuatro variables: linea, alto, columna y ancho
apunta_tapado_var:
	ld a,(iy+000h)		;ac43
	ld (de),a			;ac46
	inc de			;ac47
	inc iy		;ac48
	djnz apunta_tapado_var		;ac4a
	pop iy		;ac4c
	push de			;ac4e   ; IX: donde ira guardando 0xABD5
	pop ix		;ac4f
	pop hl			;ac51
	pop af			;ac52
	ret			;ac53
apunta_color:
	push hl			;ac54
	ld a,(0a99bh)		;ac55   ; uno mas en la lista de colores
	inc a			;ac58
	ld (0a99bh),a		;ac59   ; a nTapadosColor
	rlca			;ac5c   ; dos bytes por puntero
	ld l,a			;ac5d   ; dos bytes por puntero
	ld h,000h		;ac5e
	ld bc,0a9ceh		;ac60   ; listaTapadosColor
	add hl,bc			;ac63
	ld de,(0a998h)		;ac64   ; donde empieza lo guardado
	ld (hl),e			;ac68   ; el puntero, en la lista
	inc hl			;ac69
	ld (hl),d			;ac6a
	pop hl			;ac6b
	ld a,l			;ac6c
	ld (de),a			;ac6d   ; delante, la direccion del bufer de donde sale
	inc de			;ac6e
	ld a,h			;ac6f
	ld (de),a			;ac70
	inc de			;ac71
	ret			;ac72
deshace:
	ld a,(0a99ah)		;ac73   ; nTapados
	cp 0ffh		;ac76   ; quedan patrones por reponer
	jr nz,deshace_uno		;ac78   ; hay alguno
	call deshace_color		;ac7a   ; si no, los colores
borra_listas:
	ld hl,0de44h		;ac7d   ; los patrones tapados van desde 0xDE44
	ld (0a996h),hl		;ac80   ; a pTapado
	ld hl,0ca1ch		;ac83   ; y los colores, desde 0xCA1C
	ld (0a998h),hl		;ac86   ; a pTapadoColor
	ld a,0ffh		;ac89   ; 0xFF: ninguno
	ld (0a99ah),a		;ac8b   ; a nTapados
	ld (0a99bh),a		;ac8e   ; a nTapadosColor
	ret			;ac91   ; las listas, vacias
deshace_uno:
	add a,a			;ac92
	ld l,a			;ac93   ; el puntero del ultimo
	ld h,000h		;ac94
	ld de,0a99ch		;ac96   ; listaTapados
	add hl,de			;ac99
	ld e,(hl)			;ac9a
	inc hl			;ac9b
	ld d,(hl)			;ac9c
	push de			;ac9d   ; IY: lo guardado
	pop iy		;ac9e
	ld hl,0a99ah		;aca0   ; nTapados
	dec (hl)			;aca3   ; uno menos
	ld e,(iy+002h)		;aca4   ; columna
	ld a,(iy+000h)		;aca7   ; linea
	call v_direccion		;acaa   ; linea y columna
	ld a,(iy+003h)		;acad   ; su ancho
	ld (0acc7h),a		;acb0   ; su ancho, dentro del bucle
	ld b,a			;acb3
	ld a,(0d1b5h)		;acb4   ; anchoBufer
	sub b			;acb7
	ld (0accdh),a		;acb8   ; 30 menos el ancho
	push iy		;acbb   ; detras de las cuatro variables van los bytes
	pop de			;acbd
	inc de			;acbe
	inc de			;acbf
	inc de			;acc0
	inc de			;acc1
	ld a,(iy+001h)		;acc2   ; cuantas lineas
deshace_linea:
	ex de,hl			;acc5
	ld bc,00004h		;acc6   ; el largo lo escribe 0xACB0
	ldir		;acc9   ; los que habia
	ex de,hl			;accb
	ld bc,0001eh		;accc   ; a la linea siguiente; lo escribe 0xACB8
	add hl,bc			;accf
	dec a			;acd0
	jr nz,deshace_linea		;acd1   ; todas las lineas
	jr deshace		;acd3   ; a por el anterior
deshace_color:
	ld a,(0a99bh)		;acd5   ; nTapadosColor
	cp 0ffh		;acd8   ; ninguno: se acabo
	ret z			;acda
	rlca			;acdb
	ld l,a			;acdc
	ld h,000h		;acdd
	ld de,0a9ceh		;acdf   ; listaTapadosColor
	add hl,de			;ace2
	ld e,(hl)			;ace3
	inc hl			;ace4
	ld d,(hl)			;ace5
	ld hl,0a99bh		;ace6   ; nTapadosColor
	dec (hl)			;ace9   ; uno menos
	ld a,(de)			;acea   ; la direccion del bufer
	ld l,a			;aceb
	inc de			;acec
	ld a,(de)			;aced
	ld h,a			;acee
	inc de			;acef
	ld a,(de)			;acf0   ; filas
	inc de			;acf1
	push af			;acf2
	ld a,(de)			;acf3   ; columnas
	inc de			;acf4
	ld (0ad03h),a		;acf5   ; escribe dentro de la instruccion de 0xAD02
	ld b,a			;acf8
	ld a,(0d1b5h)		;acf9   ; anchoBufer
	sub b			;acfc
	ld (0ad09h),a		;acfd   ; escribe dentro de la instruccion de 0xAD08
	pop af			;ad00
deshace_color_fila:
	ex de,hl			;ad01
	ld bc,00004h		;ad02   ; el largo lo escribe 0xACF5
	ldir		;ad05   ; repone una fila de colores
	ex de,hl			;ad07
	ld bc,0001eh		;ad08   ; a la fila siguiente; lo escribe 0xACFD
	add hl,bc			;ad0b
	dec a			;ad0c
	jr nz,deshace_color_fila		;ad0d   ; todas las filas
	jr deshace_color		;ad0f   ; a por el anterior
v_lee_ventana:
	jr $+8		;ad11   ; de la pantalla al bufer
v_vuelca_ventana:
	jr $+14		;ad13   ; del bufer a la pantalla

; ----------------------------------------------------------------------
; DATOS pPatrones: Por donde va el bufer de patrones
;   0xad15..0xad17  (2 bytes)
DATA_pPatrones:
	defb 000h,000h	; ad15

; ----------------------------------------------------------------------
; DATOS pColores: Por donde va el bufer de colores
;   0xad17..0xad19  (2 bytes)
DATA_pColores:
	defb 000h,000h	; ad17

; ======================================================================
; CODIGO 0xad19..0xae19  (256 bytes)
; ======================================================================


lee_ventana_ya:
	ld hl,lee_patrones		;ad19   ; la rutina de los patrones y la de los colores
	ld de,lee_colores		;ad1c   ; y la de los colores
	jr ventana		;ad1f
vuelca_ventana_ya:
	ld hl,escribe_patrones		;ad21   ; las dos de escribir
	ld de,escribe_colores		;ad24   ; y la de los colores

; ----------------------------------------------------------------------
; La ventana: fila 2, columna 1, 13 filas x 30 caracteres. Las direcciones de las rutinas se escriben en los dos `call` de dentro
; ----------------------------------------------------------------------
ventana:
	ld (0ad52h),hl		;ad27   ; las dos llamadas
	ld (0ade7h),de		;ad2a   ; escribe dentro de la instruccion de 0xADE6
	ld hl,(0d1b6h)		;ad2e   ; el bufer de patrones
	ld (0ad15h),hl		;ad31   ; a pPatrones
	ld hl,(0d1b8h)		;ad34   ; y el de colores
	ld (0ad17h),hl		;ad37   ; a pColores
	call esquina		;ad3a   ; la direccion de VRAM de la esquina
	ld (0ad5bh),a		;ad3d   ; 240: de una fila de caracteres del bufer a la siguiente
	ld a,e			;ad40
	ld (0ad78h),a		;ad41   ; el ancho en bytes, para el paso entre lineas
	ld (0adb0h),a		;ad44   ; escribe dentro de la instruccion de 0xADAF
	ld (0ade5h),a		;ad47   ; escribe dentro de la instruccion de 0xADE4
	ld a,(0d0a0h)		;ad4a   ; cuantas filas
ventana_fila:
	push af			;ad4d
	push hl			;ad4e
	ld a,l			;ad4f
	di			;ad50   ; la interrupcion tambien usa el puerto 0x99
	call lee_patrones		;ad51   ; los patrones de la fila (0xAD68 o 0xAD9E)
	call ventana_colores		;ad54   ; sus colores
	ld hl,(0ad15h)		;ad57   ; a la fila siguiente del bufer
	ld bc,00000h		;ad5a   ; 240, que lo escribe 0xAD3D
	add hl,bc			;ad5d
	ld (0ad15h),hl		;ad5e   ; a pPatrones
	pop hl			;ad61
	inc h			;ad62   ; y de la VRAM: 256 bytes
	pop af			;ad63
	dec a			;ad64
	jr nz,ventana_fila		;ad65   ; las 13 filas
	ret			;ad67
lee_patrones:
	out (099h),a		;ad68   ; direccion de lectura
	ld a,h			;ad6a
	out (099h),a		;ad6b
	ei			;ad6d   ; ya esta la direccion puesta
	or 020h		;ad6e   ; la de los colores es la misma mas 0x2000
	ld h,a			;ad70
	ld (ventana_colores+1),hl		;ad71   ; escribe dentro de la instruccion de 0xADD6
	ld hl,(0ad15h)		;ad74   ; pPatrones
	ld b,01eh		;ad77   ; 30 caracteres
lee_caracter:
	push hl			;ad79
	in a,(098h)		;ad7a   ; ocho lineas, cada una 30 bytes mas abajo en el bufer
	ld (hl),a			;ad7c
	add hl,de			;ad7d
	in a,(098h)		;ad7e
	ld (hl),a			;ad80
	add hl,de			;ad81
	in a,(098h)		;ad82
	ld (hl),a			;ad84
	add hl,de			;ad85
	in a,(098h)		;ad86
	ld (hl),a			;ad88
	add hl,de			;ad89
	in a,(098h)		;ad8a
	ld (hl),a			;ad8c
	add hl,de			;ad8d
	in a,(098h)		;ad8e
	ld (hl),a			;ad90
	add hl,de			;ad91
	in a,(098h)		;ad92
	ld (hl),a			;ad94
	add hl,de			;ad95
	in a,(098h)		;ad96
	ld (hl),a			;ad98
	pop hl			;ad99
	inc hl			;ad9a
	djnz lee_caracter		;ad9b   ; los 30 caracteres
	ret			;ad9d
escribe_patrones:
	out (099h),a		;ad9e
	ld a,h			;ada0
	or 040h		;ada1   ; bit 6: escribir
	out (099h),a		;ada3   ; direccion de escritura
	ei			;ada5
	or 020h		;ada6   ; y la de los colores, 0x2000 mas arriba
	ld h,a			;ada8
	ld (ventana_colores+1),hl		;ada9   ; escribe dentro de la instruccion de 0xADD6
	ld hl,(0ad15h)		;adac   ; pPatrones
	ld b,01eh		;adaf   ; 30 caracteres
escribe_caracter:
	push hl			;adb1
	ld a,(hl)			;adb2   ; ocho lineas, cada una 30 bytes mas abajo
	out (098h),a		;adb3
	add hl,de			;adb5
	ld a,(hl)			;adb6
	out (098h),a		;adb7
	add hl,de			;adb9
	ld a,(hl)			;adba
	out (098h),a		;adbb
	add hl,de			;adbd
	ld a,(hl)			;adbe
	out (098h),a		;adbf
	add hl,de			;adc1
	ld a,(hl)			;adc2
	out (098h),a		;adc3
	add hl,de			;adc5   ; una linea mas abajo
	ld a,(hl)			;adc6
	out (098h),a		;adc7
	add hl,de			;adc9
	ld a,(hl)			;adca
	out (098h),a		;adcb
	add hl,de			;adcd
	ld a,(hl)			;adce
	out (098h),a		;adcf
	pop hl			;add1
	inc hl			;add2
	djnz escribe_caracter		;add3   ; los 30 caracteres
	ret			;add5
ventana_colores:
	ld hl,00000h		;add6   ; la direccion la escribio 0xAD71 o 0xADA9
	ld a,l			;add9
	di			;adda   ; que no entre la interrupcion a medias
	out (099h),a		;addb
	ld a,h			;addd
	out (099h),a		;adde   ; direccion de los colores
	ei			;ade0
	ld hl,(0ad17h)		;ade1   ; el bufer de colores
	ld c,01eh		;ade4
	call lee_colores		;ade6   ; lee o escribe 30 colores (0xAE01 o 0xAE0D)
	ld (0ad17h),hl		;ade9   ; a pColores
	ret			;adec
esquina:
	ld a,(0d098h)		;aded   ; la fila es el byte alto: una fila de caracteres son 256 bytes
	ld h,a			;adf0
	ld a,(0d099h)		;adf1   ; y la columna x 8, el bajo
	rlca			;adf4
	rlca			;adf5
	rlca			;adf6   ; x 8
	ld l,a			;adf7
	ld de,(0d0a2h)		;adf8   ; el ancho x 8
	ld a,e			;adfc
	rlca			;adfd
	rlca			;adfe
	rlca			;adff   ; x 8
	ret			;ae00
lee_colores:
	ld b,008h		;ae01   ; los ocho bytes de color de cada caracter son iguales
lee_color:
	in a,(098h)		;ae03
	djnz lee_color		;ae05
	ld (hl),a			;ae07   ; vale con guardar el ultimo
	inc hl			;ae08
	dec c			;ae09
	jr nz,lee_colores		;ae0a   ; los 30
	ret			;ae0c
escribe_colores:
	ld a,(hl)			;ae0d   ; el color del caracter
	inc hl			;ae0e
	ld b,008h		;ae0f   ; el mismo a sus ocho lineas
escribe_color:
	out (098h),a		;ae11
	djnz escribe_color		;ae13
	dec c			;ae15
	jr nz,escribe_colores		;ae16   ; los 30
	ret			;ae18

; ----------------------------------------------------------------------
; DATOS resto_ae19: Un nop y un ret sin camino de llegada
;   0xae19..0xae1b  (2 bytes)
DATA_resto_ae19:
	defb 000h,0c9h	; ae19

; ======================================================================
; CODIGO 0xae1b..0xae36  (27 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; La misma rutina con las ocho escrituras seguidas. Ningun call ni jp de las dos partes llega aqui
; ----------------------------------------------------------------------
escribe_colores_seguido:
	ld a,(hl)			;ae1b   ; el mismo color a las ocho lineas del caracter
	out (098h),a		;ae1c
	nop			;ae1e
	out (098h),a		;ae1f
	nop			;ae21
	out (098h),a		;ae22
	nop			;ae24
	out (098h),a		;ae25
	inc hl			;ae27
	out (098h),a		;ae28
	nop			;ae2a
	out (098h),a		;ae2b
	nop			;ae2d
	out (098h),a		;ae2e
	nop			;ae30
	out (098h),a		;ae31
	djnz escribe_colores_seguido		;ae33
	ret			;ae35

; ----------------------------------------------------------------------
; DATOS resto_ae36: Dos bytes a cero
;   0xae36..0xae38  (2 bytes)
DATA_resto_ae36:
	defb 000h,000h	; ae36

; ======================================================================
; CODIGO 0xae38..0xaea3  (107 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL CHOQUE DE UN RECTANGULO CON UNA LISTA =====
; IX recorre fichas de clase, Y, X, alto, ancho... La clase 0 esta libre y 0xFF acaba la lista. El paso entre fichas lo pone el
; programa en 0xAE56 (5, 8, 10 o 13). Devuelve en 0xD09E la ficha y en 0xD09C, 0xFFFF si no ha chocado con ninguna.
; ----------------------------------------------------------------------
busca_choque:
	ld ix,(0d09ah)		;ae38   ; la lista
	ld iy,0d098h		;ae3c   ; el rectangulo: Y, X, alto (+8) y ancho (+10)
	ld hl,0ffffh		;ae40   ; de momento, ninguna
	ld (0d09ch),hl		;ae43   ; a 0xFFFF: ninguna
	jr choque_ficha		;ae46
choque_mira:
	call choque_compara		;ae48   ; se tocan?
	ld a,000h		;ae4b   ; el resultado lo escribe 0xAE71 en este mismo ld
	or a			;ae4d
	jr z,choque_siguiente		;ae4e   ; no
	ld (0d09eh),ix		;ae50   ; esta
	ret			;ae54
choque_siguiente:
	ld de,00014h		;ae55   ; el paso entre fichas, que cambia el programa
	add ix,de		;ae58   ; la ficha siguiente
choque_ficha:
	ld a,(ix+000h)		;ae5a   ; la clase
	cp 0ffh		;ae5d
	jr z,choque_nada		;ae5f   ; fin de la lista
	cp 000h		;ae61
	jr z,choque_siguiente		;ae63   ; libre
	inc (iy+004h)		;ae65   ; lleva la cuenta de las que mira
	jr choque_mira		;ae68
choque_nada:
	ld hl,0ffffh		;ae6a   ; 0xFFFF: ninguna
	ld (0d09ch),hl		;ae6d   ; a 0xFFFF: ninguna
	ret			;ae70
choque_compara:
	xor a			;ae71
	ld (0ae4ch),a		;ae72   ; escribe dentro de la instruccion de 0xAE4B
	ld a,(ix+001h)		;ae75   ; Y de la ficha menos Y del rectangulo
	sub (iy+000h)		;ae78
	jr nc,choque_compara_abajo		;ae7b   ; empieza mas abajo o a la misma altura
	neg		;ae7d   ; la ficha empieza mas arriba
	cp (ix+003h)		;ae7f   ; no llega con su alto
	ret nc			;ae82   ; por encima: no se tocan
	jr choque_compara_x		;ae83
choque_compara_abajo:
	cp (iy+008h)		;ae85   ; empieza mas abajo que el alto del rectangulo
	ret nc			;ae88   ; por debajo: no se tocan
choque_compara_x:
	ld a,(ix+002h)		;ae89   ; lo mismo con la X
	sub (iy+001h)		;ae8c   ; menos la X del rectangulo
	jr nc,choque_compara_derecha		;ae8f   ; empieza mas a la derecha o igual
	neg		;ae91
	cp (ix+004h)		;ae93   ; no llega con su ancho
	jr c,choque_si		;ae96
	ret			;ae98   ; no se tocan
choque_compara_derecha:
	cp (iy+00ah)		;ae99
	ret nc			;ae9c   ; por la derecha: tampoco
choque_si:
	ld a,001h		;ae9d   ; se tocan
	ld (0ae4ch),a		;ae9f   ; escribe dentro de la instruccion de 0xAE4B
	ret			;aea2

; ----------------------------------------------------------------------
; DATOS resto_aea3: Tres bytes a 0xFF
;   0xaea3..0xaea6  (3 bytes)
DATA_resto_aea3:
	defb 0ffh,0ffh,0ffh	; aea3

; ======================================================================
; CODIGO 0xaea6..0xaeaa  (4 bytes)
; ======================================================================


v_pone_del_reves:
	jr $+12		;aea6   ; una pieza boca abajo. Ningun call ni jp de las dos partes llega aqui
v_espeja:
	jr $+55		;aea8   ; una pieza vista en el espejo

; ----------------------------------------------------------------------
; DATOS pEspejo: Donde se deja la pieza dada la vuelta: 0xAF2E
;   0xaeaa..0xaeac  (2 bytes)
DATA_pEspejo:
	defb 02eh,0afh	; aeaa

; ----------------------------------------------------------------------
; ESPEJO 0xaeac..0xaeae  (2 bytes): Su alto en lineas
; ----------------------------------------------------------------------
	org 0x0aeae

; ----------------------------------------------------------------------
; ESPEJO 0xaeae..0xaeb0  (2 bytes): Su ancho en caracteres
; ----------------------------------------------------------------------
	org 0x0aeb0

; ----------------------------------------------------------------------
; ESPEJO 0xaeb0..0xaeb2  (2 bytes): Cuatro veces el ancho
; ----------------------------------------------------------------------
	org 0x0aeb2

; ======================================================================
; CODIGO 0xaeb2..0xaf2e  (124 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Copia las lineas de la ultima a la primera. Su call 0xD720 cae en el final del INPUT y no en la multiplicacion (0xD724): tal como
; esta no funciona. Nadie la llama
; ----------------------------------------------------------------------
pone_del_reves:
	call espejo_cabecera		;aeb2   ; cabecera de la copia
	push de			;aeb5
	push hl			;aeb6
	ld bc,(0aeach)		;aeb7   ; espejoAlto
	dec bc			;aebb
	ld hl,(0aeaeh)		;aebc   ; espejoAncho
	call input_borra_2		;aebf   ; aqui tendria que ir la multiplicacion
	pop de			;aec2
	add hl,de			;aec3
	pop de			;aec4
	ld a,(0aeach)		;aec5   ; espejoAlto
pone_del_reves_linea:
	ld bc,(0aeaeh)		;aec8   ; espejoAncho
	ldir		;aecc   ; una linea
	ld bc,(0aeb0h)		;aece   ; espejoFila
	or a			;aed2
	sbc hl,bc		;aed3   ; a la linea de antes
	dec a			;aed5
	jr nz,pone_del_reves_linea		;aed6
espejo_fin:
	ld hl,(0aeaah)		;aed8   ; el programa sigue con la copia
	ld (0d09ah),hl		;aedb   ; a el puntero
	ret			;aede
espeja:
	call espejo_cabecera		;aedf   ; cabecera de la copia
	ex de,hl			;aee2
	ld a,(0aeach)		;aee3   ; cuantas lineas
espeja_linea_dos:
	push af			;aee6
	call espeja_linea		;aee7   ; cada linea del dibujo, en dos veces
	call espeja_linea		;aeea   ; la segunda mitad de la linea: la mascara
	pop af			;aeed
	dec a			;aeee
	jr nz,espeja_linea_dos		;aeef   ; todas las lineas
	jr espejo_fin		;aef1
espeja_linea:
	ld bc,00002h		;aef3   ; el ancho lo escribe 0xAF20
	add hl,bc			;aef6
	push hl			;aef7
	dec hl			;aef8   ; se escribe desde el final de la linea
	ld c,002h		;aef9   ; el ancho lo escribe 0xAF23
espeja_byte:
	ld a,(de)			;aefb   ; un byte
	ld b,008h		;aefc   ; ocho puntos
espeja_bit:
	sla a		;aefe   ; el bit que sale por la izquierda entra por la derecha
	rr (hl)		;af00   ; y entra en el byte de destino por el otro lado
	djnz espeja_bit		;af02
	inc de			;af04
	dec hl			;af05
	dec c			;af06
	jr nz,espeja_byte		;af07   ; todos los bytes
	pop hl			;af09
	ret			;af0a
espejo_cabecera:
	ld de,(0aeaah)		;af0b   ; pEspejo
	ld hl,(0d09ah)		;af0f   ; el puntero
	ld a,(hl)			;af12   ; el alto
	ld (de),a			;af13
	ld (0aeach),a		;af14   ; a espejoAlto
	inc de			;af17   ; la copia
	inc hl			;af18   ; el dibujo
	ld a,(hl)			;af19
	ld (de),a			;af1a   ; el ancho
	ld (0aeaeh),a		;af1b   ; a espejoAncho
	srl a		;af1e   ; la mitad; se escribe dentro de 0xAEF3
	ld (espeja_linea+1),a		;af20   ; escribe dentro de la instruccion de 0xAEF3
	ld (0aefah),a		;af23   ; escribe dentro de la instruccion de 0xAEF9
	add a,a			;af26
	add a,a			;af27
	ld (0aeb0h),a		;af28   ; a espejoFila
	inc de			;af2b
	inc hl			;af2c
	ret			;af2d

; ----------------------------------------------------------------------
; DATOS buferEspejo: La pieza dada la vuelta. En la cinta va con lo que habia
;   en la memoria
;   0xaf2e..0xb06e  (320 bytes)
DATA_buferEspejo:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; af2e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; af3e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; af4e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; af5e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; af6e  ................
	defb 000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af7e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af8e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af9e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; afae  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; afbe  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; afce  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; afde  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; afee  ................
	defb 0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; affe  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b00e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b01e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b02e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b03e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b04e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b05e  ................

; ======================================================================
; CODIGO 0xb06e..0xb074  (6 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL FONDO QUE CORRE ===== Franjas del bufer que dan la vuelta byte a byte o medio byte cada vez
; ----------------------------------------------------------------------
v_corre_izquierda:
	jp corre_izquierda		;b06e   ; franja hacia la izquierda
v_corre_derecha:
	jp corre_derecha		;b071   ; franja hacia la derecha

; ----------------------------------------------------------------------
; DATOS pLineas: La tabla de lineas del bufer: 0xB18C
;   0xb074..0xb076  (2 bytes)
DATA_pLineas:
	defb 08ch,0b1h	; b074

; ----------------------------------------------------------------------
; DATOS franjaLinea: Linea donde empieza
;   0xb076..0xb077  (1 bytes)
DATA_franjaLinea:
	defb 048h	; b076

; ----------------------------------------------------------------------
; DATOS franjaColumna: Columna donde empieza
;   0xb077..0xb078  (1 bytes)
DATA_franjaColumna:
	defb 000h	; b077

; ----------------------------------------------------------------------
; DATOS franjaAlto: Lineas
;   0xb078..0xb079  (1 bytes)
DATA_franjaAlto:
	defb 010h	; b078

; ----------------------------------------------------------------------
; DATOS franjaAncho: Columnas
;   0xb079..0xb07a  (1 bytes)
DATA_franjaAncho:
	defb 01eh	; b079

; ----------------------------------------------------------------------
; DATOS franjaPaso: Medios caracteres que corre
;   0xb07a..0xb07b  (1 bytes)
DATA_franjaPaso:
	defb 001h	; b07a

; ----------------------------------------------------------------------
; DATOS franjaGuarda: Los bytes que salen por un lado y entran por el otro
;   0xb07b..0xb083  (8 bytes)
DATA_franjaGuarda:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b07b  ........

; ======================================================================
; CODIGO 0xb083..0xb18c  (265 bytes)
; ======================================================================


corre_izquierda:
	ld a,(0b076h)		;b083   ; IX = direccion de la primera linea
	call direccion_de_linea		;b086
	ld hl,guarda_byte		;b089
	ld a,(0b07ah)		;b08c   ; con paso impar hay que correr medio byte
	srl a		;b08f
	jr nc,corre_izquierda_2		;b091
	ld hl,corre_medio_izq		;b093   ; medio byte: 0xB0BF
corre_izquierda_2:
	ld (0b0fch),hl		;b096   ; las rutinas y los largos se escriben dentro del bucle
	ld (copia_byte+1),a		;b099   ; escribe dentro de la instruccion de 0xB107
	ld b,a			;b09c
	ld a,(0b079h)		;b09d   ; franjaAncho
	sub b			;b0a0
	ld (0b0b4h),a		;b0a1   ; escribe dentro de la instruccion de 0xB0B3
	ld a,(0b077h)		;b0a4   ; franjaColumna
	ld (linea_de_franja+1),a		;b0a7   ; escribe dentro de la instruccion de 0xB0ED
	ld a,(0b078h)		;b0aa   ; franjaAlto
corre_izquierda_linea:
	call linea_de_franja		;b0ad   ; HL = principio de la linea; guarda lo que se sale
	ld de,00000h		;b0b0   ; las columnas que quedan, hacia la izquierda
	ld bc,00002h		;b0b3
	ldir		;b0b6   ; corre la linea
	call repone_byte		;b0b8   ; y lo guardado, al final
corre_izquierda_sig:
	dec a			;b0bb
	jr nz,corre_izquierda_linea		;b0bc   ; todas
	ret			;b0be
corre_medio_izq:
	push af			;b0bf   ; medio byte: toda la linea con rld, de derecha a izquierda
	push hl			;b0c0
	ld e,(hl)			;b0c1   ; el primer byte da la vuelta
	ld a,(0b079h)		;b0c2   ; franjaAncho
	ld c,a			;b0c5
	ld b,000h		;b0c6
	add hl,bc			;b0c8
	ld a,e			;b0c9
	rrca			;b0ca
	rrca			;b0cb
	rrca			;b0cc
	rrca			;b0cd   ; su mitad alta, abajo
	ld b,c			;b0ce
corre_medio_izq_byte:
	dec hl			;b0cf
	rld		;b0d0   ; rld: medio byte a la izquierda
	djnz corre_medio_izq_byte		;b0d2
	ld a,(0b07ah)		;b0d4   ; franjaPaso
	cp 002h		;b0d7
	jr c,corre_medio_izq_fin		;b0d9   ; solo medio: ya esta
	pop hl			;b0db
	pop af			;b0dc
	jp guarda_byte		;b0dd   ; le queda un byte entero
corre_medio_izq_fin:
	pop hl			;b0e0
	pop af			;b0e1
	pop de			;b0e2   ; se salta la copia de bytes
	jp corre_izquierda_sig		;b0e3
repone_byte_der:
	ex de,hl			;b0e6
	inc de			;b0e7
repone_byte:
	ld hl,0b07bh		;b0e8   ; lo guardado
	jr copia_byte		;b0eb
linea_de_franja:
	ld bc,00007h		;b0ed   ; la columna; la escribe el principio
	ld l,(ix+000h)		;b0f0   ; la direccion de la linea, de la tabla
	inc ix		;b0f3
	ld h,(ix+000h)		;b0f5
	inc ix		;b0f8
	add hl,bc			;b0fa
	jp corre_medio_izq		;b0fb   ; corre medio byte (0xB0BF, 0xB14E) o no (0xB0FE)
guarda_byte:
	ld (0b0b1h),hl		;b0fe   ; escribe dentro de la instruccion de 0xB0B0
	ld (0b13dh),hl		;b101   ; escribe dentro de la instruccion de 0xB13C
	ld de,0b07bh		;b104   ; franjaGuarda
copia_byte:
	ld bc,00000h		;b107
	ldir		;b10a   ; de la linea a la guarda, o al reves
	ret			;b10c
corre_derecha:
	ld a,(0b076h)		;b10d   ; IX = direccion de la primera linea
	call direccion_de_linea		;b110
	ld hl,guarda_byte		;b113
	ld a,(0b07ah)		;b116   ; con paso impar, medio byte
	srl a		;b119
	jr nc,corre_derecha_2		;b11b
	ld hl,corre_medio_der		;b11d   ; medio byte: 0xB14E
corre_derecha_2:
	ld (0b0fch),hl		;b120   ; escribe dentro de la instruccion de 0xB0FB
	ld (copia_byte+1),a		;b123   ; escribe dentro de la instruccion de 0xB107
	ld b,a			;b126
	ld a,(0b079h)		;b127   ; franjaAncho
	sub b			;b12a
	ld (0b143h),a		;b12b   ; escribe dentro de la instruccion de 0xB142
	ld b,a			;b12e
	ld a,(0b077h)		;b12f   ; aqui se empieza por el final de la linea
	add a,b			;b132
	ld (linea_de_franja+1),a		;b133   ; escribe dentro de la instruccion de 0xB0ED
	ld a,(0b078h)		;b136   ; franjaAlto
corre_derecha_linea:
	call linea_de_franja		;b139
	ld de,00000h		;b13c
	ex de,hl			;b13f
	dec hl			;b140
	dec de			;b141   ; de atras adelante
	ld bc,00002h		;b142   ; hacia la derecha
	lddr		;b145   ; corre la linea
	call repone_byte_der		;b147
L_B14A:
	dec a			;b14a
	jr nz,corre_derecha_linea		;b14b   ; todas
	ret			;b14d
corre_medio_der:
	push af			;b14e   ; medio byte a la derecha, con rrd
	push hl			;b14f
	ld l,(ix-002h)		;b150   ; la direccion de la linea: IX ya va por la siguiente
	ld h,(ix-001h)		;b153
	ld a,(0b077h)		;b156   ; franjaColumna
	ld c,a			;b159
	ld b,000h		;b15a
	add hl,bc			;b15c
	push hl			;b15d
	ld a,(0b079h)		;b15e   ; franjaAncho
	ld c,a			;b161
	ld b,000h		;b162
	add hl,bc			;b164
	dec hl			;b165
	ld a,(hl)			;b166   ; el ultimo byte da la vuelta
	pop hl			;b167
	ld b,c			;b168
corre_medio_der_byte:
	rrd		;b169   ; rrd: medio byte a la derecha
	inc hl			;b16b
	djnz corre_medio_der_byte		;b16c
	ld a,(0b07ah)		;b16e   ; franjaPaso
	cp 002h		;b171
	jr c,L_B17A		;b173   ; solo medio: ya esta
	pop hl			;b175
	pop af			;b176
	jp guarda_byte		;b177   ; le queda un byte entero
L_B17A:
	pop hl			;b17a
	pop af			;b17b
	pop de			;b17c
	jp L_B14A		;b17d
direccion_de_linea:
	ld ix,(0b074h)		;b180   ; dos bytes por linea
	ld l,a			;b184
	ld h,000h		;b185
	add hl,hl			;b187   ; dos bytes por linea
	ex de,hl			;b188
	add ix,de		;b189   ; la primera linea en la tabla
	ret			;b18b

; ----------------------------------------------------------------------
; DATOS lineas: Direccion en el bufer de cada una de las 104 lineas: 0xBC66 +
;   30 x n
;   0xb18c..0xb25c  (208 bytes)
DATA_lineas:
	defw 0bc66h,0bc84h,0bca2h,0bcc0h,0bcdeh,0bcfch,0bd1ah,0bd38h	; b18c
	defw 0bd56h,0bd74h,0bd92h,0bdb0h,0bdceh,0bdech,0be0ah,0be28h	; b19c
	defw 0be46h,0be64h,0be82h,0bea0h,0bebeh,0bedch,0befah,0bf18h	; b1ac
	defw 0bf36h,0bf54h,0bf72h,0bf90h,0bfaeh,0bfcch,0bfeah,0c008h	; b1bc
	defw 0c026h,0c044h,0c062h,0c080h,0c09eh,0c0bch,0c0dah,0c0f8h	; b1cc
	defw 0c116h,0c134h,0c152h,0c170h,0c18eh,0c1ach,0c1cah,0c1e8h	; b1dc
	defw 0c206h,0c224h,0c242h,0c260h,0c27eh,0c29ch,0c2bah,0c2d8h	; b1ec
	defw 0c2f6h,0c314h,0c332h,0c350h,0c36eh,0c38ch,0c3aah,0c3c8h	; b1fc
	defw 0c3e6h,0c404h,0c422h,0c440h,0c45eh,0c47ch,0c49ah,0c4b8h	; b20c
	defw 0c4d6h,0c4f4h,0c512h,0c530h,0c54eh,0c56ch,0c58ah,0c5a8h	; b21c
	defw 0c5c6h,0c5e4h,0c602h,0c620h,0c63eh,0c65ch,0c67ah,0c698h	; b22c
	defw 0c6b6h,0c6d4h,0c6f2h,0c710h,0c72eh,0c74ch,0c76ah,0c788h	; b23c
	defw 0c7a6h,0c7c4h,0c7e2h,0c800h,0c81eh,0c83ch,0c85ah,0c878h	; b24c

; ----------------------------------------------------------------------
; DATOS piezasMarcoDatos: El marco del menu y de la partida: 20 piezas de alto
;   en lineas, ancho en caracteres y sus lineas. 0xB77A dice donde empieza
;   cada una
;   0xb25c..0xb77a  (1310 bytes)
DATA_piezasMarcoDatos:
	defb 018h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b25c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b26c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b27c  ................
	defb 0ffh,0ffh,0ffh,0feh,000h,043h,000h,002h,001h,0ffh,0fch,000h,000h,000h,000h,000h	; b28c  .....C..........
	defb 0ffh,0fch,0ffh,09ch,0e7h,0fch,0f0h,0ffh,0fch,0ffh,09ch,0e7h,0fch,0f0h,0ffh,0fch	; b29c  ................
	defb 0f0h,01ch,0e7h,000h,0f0h,0ffh,0fch,0ffh,01ch,0e7h,0e0h,0f0h,03fh,0fch,0f0h,01ch	; b2ac  ............?...
	defb 0e7h,000h,0ffh,01fh,0fch,0f0h,01fh,0e7h,0fch,0ffh,01fh,0fch,0f0h,00fh,0c7h,0fch	; b2bc  ................
	defb 0ffh,01fh,0fch,007h,080h,000h,000h,000h,01fh,0feh,00fh,0e0h,030h,001h,000h,03fh	; b2cc  ............0..?
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b2dc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b2ec  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,018h,007h,0ffh,0ffh,0ffh,0ffh	; b2fc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h	; b30c  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b31c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,000h,060h	; b32c  ...............`
	defb 01ch,007h,000h,03fh,0fch,000h,000h,000h,000h,000h,01fh,0fch,0ffh,08fh,0e3h,0fch	; b33c  ...?............
	defb 0ffh,01fh,0fch,0ffh,09fh,0f7h,0fch,0ffh,01fh,0fch,0e0h,01ch,077h,080h,0f0h,03fh	; b34c  ............w..?
	defb 0fch,0ffh,01ch,073h,0f8h,0feh,03fh,0fch,0e0h,01fh,0f0h,03ch,0f0h,03fh,0fch,0e0h	; b35c  ...s..?....<.?..
	defb 01ch,077h,0fch,0ffh,01fh,0fch,0e0h,01ch,077h,0f8h,0ffh,01fh,0fch,007h,080h,000h	; b36c  .w......w.......
	defb 000h,000h,01fh,0feh,00fh,0c0h,010h,007h,000h,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b37c  .........?......
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b38c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b39c  ................
	defb 0ffh,0ffh,0ffh,0ffh,018h,008h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b3ac  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh	; b3bc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b3cc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,030h	; b3dc  ...............0
	defb 0e0h,018h,000h,030h,03ch,001h,000h,000h,000h,000h,000h,000h,000h,000h,03fh,0c7h	; b3ec  ...0<.........?.
	defb 039h,0c7h,07fh,0cfh,0c7h,0fch,038h,0e7h,039h,0e7h,07fh,0dfh,0efh,0fch,038h,0e7h	; b3fc  9.....8.9.....8.
	defb 039h,0f7h,00eh,01ch,06eh,000h,03fh,0e7h,039h,0dfh,00eh,01ch,067h,0f8h,03fh,0c7h	; b40c  9...n.?.9...g.?.
	defb 039h,0cfh,00eh,01ch,060h,03ch,038h,007h,0f9h,0c7h,00eh,01fh,0efh,0fch,038h,003h	; b41c  9...`<8.......8.
	defb 0f1h,0c7h,00eh,00fh,0cfh,0f8h,000h,0f0h,000h,000h,000h,000h,000h,000h,0c3h,0fch	; b42c  ................
	defb 00ch,038h,030h,0f0h,030h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b43c  .80.0...........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b44c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b45c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,008h,001h,0ffh,0ffh,0c0h,0cdh,0d6h,0dah,0cch,0d1h	; b46c  ................
	defb 008h,001h,0ffh,0ffh,000h,0ffh,0ffh,0ffh,000h,0ffh,008h,001h,0ffh,0ffh,001h,0d9h	; b47c  ................
	defb 0b5h,0adh,019h,085h,008h,001h,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,038h,001h	; b48c  ..............8.
	defb 0ddh,0ddh,0dch,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh	; b49c  ................
	defb 0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh	; b4ac  ................
	defb 0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh	; b4bc  ................
	defb 0dfh,0d3h,0cdh,0dah,0d6h,0cdh,0c0h,0ffh,038h,001h,0ffh,0ffh,000h,0ffh,0ffh,0ffh	; b4cc  ........8.......
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b4dc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b4ec  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b4fc  ................
	defb 000h,0ffh,038h,001h,0ddh,0ddh,01dh,0fdh,0fdh,0fdh,0fdh,0fdh,0fdh,0fdh,0fdh,0fdh	; b50c  ..8.............
	defb 0fdh,0fdh,0fdh,0fdh,0fdh,0fdh,0fdh,0fdh,0fdh,0fdh,0fdh,0fdh,0fdh,0fdh,0fdh,0fdh	; b51c  ................
	defb 0fdh,0fdh,0fdh,0fdh,0fdh,0fdh,0fdh,0fdh,0fdh,0fdh,0fdh,0fdh,0fdh,0fdh,0fdh,0fdh	; b52c  ................
	defb 0fdh,0fdh,0fdh,0fdh,0fdh,0e5h,0d9h,0adh,0b5h,0d9h,001h,0ffh,008h,001h,0ddh,0d1h	; b53c  ................
	defb 0cch,0dah,0d6h,0cdh,0c0h,0ffh,008h,001h,0ddh,0c5h,019h,0adh,0b5h,0d9h,001h,0ffh	; b54c  ................
	defb 018h,001h,000h,07fh,07fh,060h,06fh,06fh,06fh,06eh,06eh,06eh,06eh,06eh,06eh,06eh	; b55c  .....`ooonnnnnnn
	defb 06eh,06eh,06eh,06fh,06fh,06fh,060h,055h,02ah,000h,018h,001h,000h,0ffh,0ffh,000h	; b56c  nnnooo`U*.......
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh	; b57c  ................
	defb 000h,055h,0aah,000h,018h,001h,000h,0fch,0fah,004h,0f2h,0f4h,0f2h,074h,072h,074h	; b58c  .U...........trt
	defb 072h,074h,072h,074h,072h,074h,072h,0f4h,0f2h,0f4h,002h,054h,0aah,000h,028h,001h	; b59c  rtrtrtr....T..(.
	defb 000h,07fh,07fh,060h,06fh,06fh,06fh,06eh,06eh,06eh,06eh,06eh,06eh,06eh,06eh,06eh	; b5ac  ...`ooonnnnnnnnn
	defb 06eh,06eh,06eh,06eh,06eh,06eh,06eh,06eh,06eh,06eh,06eh,06eh,06eh,06eh,06eh,06eh	; b5bc  nnnnnnnnnnnnnnnn
	defb 06eh,06fh,06fh,06fh,060h,055h,02ah,000h,028h,001h,000h,0ffh,0ffh,000h,0ffh,0ffh	; b5cc  nooo`U*.(.......
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5dc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,000h,055h	; b5ec  ...............U
	defb 0aah,000h,028h,001h,000h,0fch,0fah,004h,0f2h,0f4h,0f2h,074h,072h,074h,072h,074h	; b5fc  ..(........trtrt
	defb 072h,074h,072h,074h,072h,074h,072h,074h,072h,074h,072h,074h,072h,074h,072h,074h	; b60c  rtrtrtrtrtrtrtrt
	defb 072h,074h,072h,074h,072h,0f4h,0f2h,0f4h,002h,054h,0aah,000h,018h,00eh,0ffh,0ffh	; b61c  rtrtr....T......
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b62c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0eah,0aah,0aah,0a8h,0aah,0aah	; b63c  ................
	defb 095h,055h,02ah,0aah,0aah,0aah,0a8h,01fh,0f5h,0f8h,05fh,0fch,05fh,04fh,08fh,08fh	; b64c  .U*......._._O..
	defb 015h,055h,055h,055h,053h,08fh,0ebh,0fch,0afh,00eh,03fh,09fh,087h,08eh,02ah,0aah	; b65c  .UUUS.....?...*.
	defb 0aah,0aah,0a7h,027h,0f7h,09ch,05fh,00eh,05fh,0ffh,093h,0dch,055h,055h,055h,055h	; b66c  ...'.._._...UUUU
	defb 056h,067h,0efh,00eh,02fh,0feh,03fh,0ffh,089h,0f8h,0aah,0aah,0aah,0aah,0a4h,0e7h	; b67c  Vg../.?.........
	defb 0f7h,0feh,05fh,01ch,05eh,067h,094h,0f1h,055h,055h,055h,055h,051h,0c7h,0efh,00fh	; b68c  .._.^g..UUUUQ...
	defb 02fh,01eh,03eh,007h,089h,0f8h,0aah,0aah,0aah,0aah,0a8h,00fh,0ffh,00fh,01fh,01eh	; b69c  /.>.............
	defb 05fh,00fh,097h,0fch,055h,055h,055h,055h,055h,057h,0e8h,020h,020h,000h,000h,000h	; b6ac  _...UUUUUW.  ...
	defb 008h,000h,0aah,0aah,0aah,0aah,0aah,0afh,0f0h,050h,050h,040h,040h,010h,014h,001h	; b6bc  .........PP@@...
	defb 055h,055h,055h,055h,055h,057h,0eah,0aah,0aah,0abh,0e5h,0f2h,0bfh,00ah,0f0h,0f2h	; b6cc  UUUUUW..........
	defb 0ffh,0f2h,0ffh,0efh,0f5h,055h,055h,057h,0f3h,0f1h,0f3h,0c5h,0f0h,0f1h,0f0h,071h	; b6dc  .....UUW.......q
	defb 0ffh,0e7h,0e8h,02ah,0aah,0abh,0ffh,0f3h,0e1h,0e2h,0f0h,0f2h,0f3h,003h,0e0h,007h	; b6ec  ...*............
	defb 0f3h,085h,055h,057h,0ffh,0f1h,0e1h,0e5h,070h,0e1h,0ffh,001h,0ffh,0c7h,0e7h,022h	; b6fc  ..UW....p......"
	defb 0aah,0abh,0cch,0f3h,0e1h,0e2h,039h,0c2h,0f3h,002h,080h,0e7h,0f6h,065h,055h,057h	; b70c  ......9......eUW
	defb 0c0h,0f1h,0f3h,0c5h,01fh,085h,0f0h,071h,0ffh,0e7h,0e4h,0e2h,0aah,0abh,0e9h,0f2h	; b71c  .......q........
	defb 03fh,00ah,08fh,00ah,0ffh,0f3h,0ffh,0c7h,0f1h,0c5h,055h,054h,004h,001h,000h,015h	; b72c  ?.........UT....
	defb 040h,015h,000h,001h,040h,007h,0e8h,00ah,0aah,0aah,00ah,002h,080h,02ah,0a0h,02ah	; b73c  @...@........*.*
	defb 080h,002h,0a0h,00fh,0f5h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h	; b74c  .....UUUUUUUUUUU
	defb 055h,057h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b75c  UW..............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b76c  ..............

; ----------------------------------------------------------------------
; DATOS piezasMarcoTabla: Desplazamiento de cada pieza desde 0xB25C
;   0xb77a..0xb7a2  (40 bytes)
DATA_piezasMarcoTabla:
	defw 00000h,000aah,00154h,00216h,00220h,0022ah,00234h,0023eh,00278h,002b2h	; b77a
	defw 002ech,002f6h,00300h,0031ah,00334h,0034eh,00378h,003a2h,003cch,00000h	; b78e

; ----------------------------------------------------------------------
; DATOS ordenesMenu: El marco del menu: un byte con el largo y ordenes de
;   pieza, columna, linea y dato (con 252 o 254, veces y dato)
;   0xb7a2..0xb7cf  (45 bytes)
DATA_ordenesMenu:
	defb 02dh	; b7a2
	defb 003h,000h,008h,000h,004h,001h,008h,0fch,01eh,000h,005h,01fh,008h,000h,006h,000h	; b7a3  ................
	defb 010h,0feh,014h,000h,006h,01fh,010h,0feh,014h,000h,00ah,000h,0b0h,000h,004h,001h	; b7b3  ................
	defb 0b0h,0fch,01eh,000h,00bh,01fh,0b0h,000h,012h,009h,0a8h,000h	; b7c3  ............

; ----------------------------------------------------------------------
; DATOS ordenesMarcador: Lo mismo para la partida
;   0xb7cf..0xb83c  (109 bytes)
DATA_ordenesMarcador:
	defb 067h	; b7cf
	defb 003h,000h,008h,000h,004h,001h,008h,0fch,01eh,000h,005h,01fh,008h,000h,006h,000h	; b7d0  ................
	defb 010h,0feh,00dh,000h,006h,01fh,010h,0feh,00dh,000h,007h,000h,078h,000h,008h,001h	; b7e0  ............x...
	defb 078h,0fch,01eh,000h,009h,01fh,078h,000h,00ch,001h,088h,000h,00dh,002h,088h,000h	; b7f0  x.....x.........
	defb 00eh,003h,088h,000h,00fh,004h,080h,000h,010h,005h,080h,0fch,005h,000h,011h,00ah	; b800  ................
	defb 080h,000h,00ch,00dh,090h,000h,00dh,00eh,090h,0fch,006h,000h,00eh,014h,090h,000h	; b810  ................
	defb 00ch,018h,090h,000h,00dh,019h,090h,0fch,005h,000h,00eh,01eh,090h,000h,002h,00dh	; b820  ................
	defb 078h,000h,000h,018h,000h,000h,000h,000h,000h,000h,000h,000h	; b830  x...........

; ----------------------------------------------------------------------
; DATOS letrasDatos: La letra: ocho bytes por caracter, del ! a la Z (0xB734 +
;   8 x codigo)
;   0xb83c..0xba0c  (464 bytes)
DATA_letrasDatos:
	defb 000h,010h,010h,010h,010h,000h,010h,000h	; b83c  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b844  ........
	defb 000h,024h,07eh,024h,024h,07eh,024h,000h	; b84c  .$~$$~$.
	defb 000h,008h,03eh,028h,03eh,00ah,03eh,008h	; b854  ..>(>.>.
	defb 000h,062h,064h,008h,010h,026h,046h,000h	; b85c  .bd..&F.
	defb 000h,010h,028h,010h,02ah,044h,03ah,000h	; b864  ..(.*D:.
	defb 000h,008h,010h,000h,000h,000h,000h,000h	; b86c  ........
	defb 000h,004h,008h,008h,008h,008h,004h,000h	; b874  ........
	defb 000h,020h,010h,010h,010h,010h,020h,000h	; b87c  . .... .
	defb 000h,000h,010h,038h,07ch,038h,010h,000h	; b884  ...8|8..
	defb 000h,000h,010h,010h,07ch,010h,010h,000h	; b88c  ....|...
	defb 000h,000h,000h,000h,000h,030h,020h,040h	; b894  .....0 @
	defb 000h,000h,000h,000h,07eh,000h,000h,000h	; b89c  ....~...
	defb 000h,000h,000h,000h,000h,000h,030h,030h	; b8a4  ......00
	defb 000h,000h,002h,004h,008h,010h,020h,000h	; b8ac  ...... .
	defb 000h,03ch,066h,066h,06eh,076h,066h,03ch	; b8b4  .<ffnvf<
	defb 000h,008h,018h,038h,018h,018h,018h,03ch	; b8bc  ...8...<
	defb 000h,03ch,066h,006h,00ch,018h,030h,07eh	; b8c4  .<f...0~
	defb 000h,03ch,066h,006h,01ch,006h,066h,03ch	; b8cc  .<f...f<
	defb 000h,004h,00ch,01ch,02ch,04ch,0feh,00ch	; b8d4  ....,L..
	defb 000h,07eh,060h,060h,07ch,006h,066h,03ch	; b8dc  .~``|.f<
	defb 000h,03ch,066h,060h,07ch,066h,066h,03ch	; b8e4  .<f`|ff<
	defb 000h,07eh,006h,006h,00ch,018h,018h,018h	; b8ec  .~......
	defb 000h,03ch,066h,066h,03ch,066h,066h,03ch	; b8f4  .<ff<ff<
	defb 000h,03ch,066h,066h,03eh,006h,066h,03ch	; b8fc  .<ff>.f<
	defb 000h,000h,030h,030h,000h,030h,030h,000h	; b904  ..00.00.
	defb 000h,000h,030h,030h,000h,030h,020h,040h	; b90c  ..00.0 @
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b914  ........
	defb 000h,000h,07eh,000h,07eh,000h,000h,000h	; b91c  ..~.~...
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b924  ........
	defb 000h,03ch,066h,006h,00ch,018h,000h,018h	; b92c  .<f.....
	defb 000h,03ch,04ah,056h,05eh,040h,03ch,000h	; b934  .<JV^@<.
	defb 000h,018h,018h,02ch,02ch,07eh,046h,0efh	; b93c  ...,,~F.
	defb 000h,0ech,066h,066h,06ch,066h,066h,0ech	; b944  ..fflff.
	defb 000h,06ch,0c2h,0c0h,0c0h,0c0h,0c2h,06ch	; b94c  .l.....l
	defb 000h,0ech,066h,066h,066h,066h,066h,0ech	; b954  ..fffff.
	defb 000h,0eeh,062h,064h,06ch,064h,062h,0eeh	; b95c  ..bdldb.
	defb 000h,0eeh,062h,064h,06ch,064h,060h,0f0h	; b964  ..bdld`.
	defb 000h,06ch,0c2h,0c0h,0c6h,0c2h,0c2h,06ch	; b96c  .l.....l
	defb 000h,0e7h,066h,066h,06eh,066h,066h,0e7h	; b974  ..ffnff.
	defb 000h,03ch,018h,018h,018h,018h,018h,03ch	; b97c  .<.....<
	defb 000h,01eh,00ch,00ch,00ch,00ch,08ch,058h	; b984  .......X
	defb 000h,0f6h,064h,068h,078h,06ch,066h,0f7h	; b98c  ..dhxlf.
	defb 000h,0f0h,060h,060h,060h,062h,062h,0eeh	; b994  ..```bb.
	defb 000h,0c6h,0ech,0fah,0d2h,0c2h,0c2h,0e7h	; b99c  ........
	defb 000h,0c7h,062h,032h,05ah,04eh,046h,0e2h	; b9a4  ..b2ZNF.
	defb 000h,06ch,0c6h,0c6h,0c6h,0c6h,0c6h,06ch	; b9ac  .l.....l
	defb 000h,0ech,066h,066h,06ch,060h,060h,0f0h	; b9b4  ..ffl``.
	defb 000h,06ch,0c6h,0c6h,0c6h,0d6h,0ceh,074h	; b9bc  .l.....t
	defb 000h,0ech,066h,066h,06ch,064h,062h,0f3h	; b9c4  ..ffldb.
	defb 000h,076h,0c2h,0f0h,07ch,01eh,086h,0dch	; b9cc  .v..|...
	defb 000h,0dbh,099h,018h,018h,018h,018h,03ch	; b9d4  .......<
	defb 000h,0e7h,062h,062h,062h,062h,062h,034h	; b9dc  ..bbbbb4
	defb 000h,0e3h,062h,064h,034h,030h,018h,018h	; b9e4  ..bd40..
	defb 000h,0e7h,0c2h,0c2h,0d2h,0fah,0ech,0c6h	; b9ec  ........
	defb 000h,083h,0c4h,068h,030h,018h,04ch,087h	; b9f4  ...h0.L.
	defb 000h,0c1h,062h,030h,018h,018h,018h,018h	; b9fc  ..b0....
	defb 000h,0f6h,08eh,01ch,038h,070h,0e2h,0deh	; ba04  ....8p..

; ======================================================================
; CODIGO 0xba0c..0xba10  (4 bytes)
; ======================================================================


v_compone_pieza:
	jr $+8		;ba0c   ; copia un dibujo sin su mascara
v_ba0e:
	jr $+22		;ba0e   ; salta a 0xBA24, en mitad de la rutina. Nadie entra por aqui

; ----------------------------------------------------------------------
; DATOS pCopia: Donde se copia: 0xAF2E
;   0xba10..0xba12  (2 bytes)
DATA_pCopia:
	defb 02eh,0afh	; ba10

; ----------------------------------------------------------------------
; DATOS copiaMedidas: Alto y ancho
;   0xba12..0xba14  (2 bytes)
DATA_copiaMedidas:
	defb 000h,000h	; ba12

; ======================================================================
; CODIGO 0xba14..0xba52  (62 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Los dibujos que se mueven llevan mascara: aqui se copian solo los bytes de dibujo, para pintarlos sueltos en el marcador
; ----------------------------------------------------------------------
compone_pieza:
	ld hl,(0d09ah)		;ba14   ; alto y ancho
	ld e,(hl)			;ba17
	inc hl			;ba18
	ld d,(hl)			;ba19
	srl d		;ba1a   ; el ancho cuenta la mascara, que va detras: la mitad
	inc hl			;ba1c
	ld (0d09ah),hl		;ba1d   ; a el puntero
	ld (0ba12h),de		;ba20   ; las medidas, para quien lo pinte
L_BA24:
	ld a,(0ba13h)		;ba24
	ld l,a			;ba27
	ld h,000h		;ba28
	ld (0d0a2h),hl		;ba2a   ; a ancho
	ld (0ba46h),a		;ba2d   ; el ancho, dentro del bucle
	ld (0ba4bh),a		;ba30   ; escribe dentro de la instruccion de 0xBA4A
	ld a,(0ba12h)		;ba33   ; copiaMedidas
	ld l,a			;ba36
	ld (0d0a0h),hl		;ba37   ; a alto
	ld hl,(0d09ah)		;ba3a   ; el puntero pasa a ser la copia
	ld de,(0ba10h)		;ba3d   ; pCopia
	ld (0d09ah),de		;ba41   ; a el puntero
	ld bc,00000h		;ba45
compone_linea:
	ldir		;ba48   ; el dibujo de una linea
	ld bc,00000h		;ba4a   ; salta la mascara de la siguiente
	add hl,bc			;ba4d   ; y sigue detras de la mascara
	dec a			;ba4e
	jr nz,compone_linea		;ba4f   ; todas las lineas
	ret			;ba51

; ----------------------------------------------------------------------
; DATOS resto_ba52: Dos bytes a cero
;   0xba52..0xba54  (2 bytes)
DATA_resto_ba52:
	defb 000h,000h	; ba52

; ======================================================================
; CODIGO 0xba54..0xba5c  (8 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LA MUSICA Y LOS EFECTOS ===== Los toca la interrupcion: aqui se elige que rutina llama 0xD49A en cada cuadro
; ----------------------------------------------------------------------
v_solo_efectos:
	jr $+113		;ba54   ; calla la cancion y deja los efectos
v_toca_cancion:
	jr $+9		;ba56   ; empieza la cancion de (0xD098)
v_sigue_cancion:
	jr $+89		;ba58   ; vuelve a poner la cancion donde estaba. Nadie entra por aqui
v_toca_efecto:
	jr $+112		;ba5a   ; empieza el efecto de (0xD09A)

; ----------------------------------------------------------------------
; DATOS cancionUnaVez: Con 1, la cancion no se repetiria. Nadie lo pone
;   0xba5c..0xba5d  (1 bytes)
DATA_cancionUnaVez:
	defb 000h	; ba5c

; ----------------------------------------------------------------------
; DATOS efectoEspera: Cuadros de espera entre pasos del efecto
;   0xba5d..0xba5e  (1 bytes)
DATA_efectoEspera:
	defb 005h	; ba5d

; ----------------------------------------------------------------------
; DATOS efectoFijo: Con algo distinto de 0, un efecto no cortaria al que
;   suena. Nadie lo pone
;   0xba5e..0xba5f  (1 bytes)
DATA_efectoFijo:
	defb 000h	; ba5e

; ======================================================================
; CODIGO 0xba5f..0xbafd  (158 bytes)
; ======================================================================


toca_cancion:
	ld hl,(0d098h)		;ba5f   ; parametros
	di			;ba62   ; que no la llame la interrupcion a medio cambiar
	ld (0bbe1h),hl		;ba63   ; el principio, para cuando se repita
toca_desde_aqui:
	ld (0bbdfh),hl		;ba66   ; por donde va la lista
toca_patron:
	ld hl,(0bbdfh)		;ba69   ; pLista
	ld iy,0bbe3h		;ba6c   ; canales
	ld b,003h		;ba70   ; los tres canales
toca_canal:
	ld (iy+000h),000h		;ba72   ; volumen al principio de la envolvente
	ld (iy+001h),000h		;ba76
	ld e,(hl)			;ba7a   ; la melodia del canal
	inc hl			;ba7b
	ld d,(hl)			;ba7c
	inc hl			;ba7d
	ld a,e			;ba7e   ; 0xFFFF: se acabo la lista
	and d			;ba7f
	cp 0ffh		;ba80
	jr nz,toca_canal_pon		;ba82   ; hay melodia
	ld a,(0ba5ch)		;ba84   ; se repite siempre, porque 0xBA5C vale 0
	or a			;ba87
	ld a,000h		;ba88
	ld (0ba5ch),a		;ba8a   ; a cancionUnaVez
	jr nz,solo_efectos		;ba8d   ; no se repite: solo efectos
	ld hl,(0bbe1h)		;ba8f   ; desde el principio
	jr toca_desde_aqui		;ba92
toca_canal_pon:
	ld (iy+002h),e		;ba94   ; la melodia del canal
	ld (iy+003h),d		;ba97
	ld de,00008h		;ba9a
	add iy,de		;ba9d   ; el canal siguiente
	djnz toca_canal		;ba9f
toca_volumenes:
	ld e,(hl)			;baa1   ; la cuarta palabra: 30 bytes de volumenes, diez por canal
	inc hl			;baa2
	ld d,(hl)			;baa3
	inc hl			;baa4
	ld (0bbdfh),hl		;baa5   ; a pLista
	ld hl,0bbffh		;baa8   ; volumenes
	ex de,hl			;baab
	ld bc,0001eh		;baac   ; a la copia de 0xBBFF
	ldir		;baaf
L_BAB1:
	ld hl,0bb02h		;bab1   ; la rutina de cada cuadro sera 0xBB02
pone_rutina:
	di			;bab4
	ld a,007h		;bab5   ; mezclador: tres tonos y ningun ruido
	ld c,0b8h		;bab7   ; 0xB8
	call escribe_psg		;bab9   ; registro 7
	xor a			;babc
	ld (0bbfbh),a		;babd   ; ningun efecto en marcha
	ld (0d49bh),hl		;bac0   ; se escribe en el call de la interrupcion, 0xD49A
	jr calla		;bac3   ; y calla lo que sonaba
solo_efectos:
	ld hl,0bb5dh		;bac5   ; la rutina de cada cuadro sera 0xBB5D
	jr pone_rutina		;bac8
toca_efecto:
	ld hl,(0bbedh)		;baca   ; el puntero de la melodia del canal 2: si la cancion lo usa, no hay efecto
	ld a,h			;bacd
	or l			;bace
	ret nz			;bacf   ; la cancion usa el canal B
	ld a,(0bbfbh)		;bad0   ; suena otro?
	or a			;bad3
	jr z,toca_efecto_ya		;bad4   ; no suena ninguno
	ld a,(0ba5eh)		;bad6   ; y no se puede cortar: 0xBA5E
	or a			;bad9
	ret nz			;bada   ; no se puede cortar
toca_efecto_ya:
	ld hl,(0d09ah)		;badb   ; el puntero
	di			;bade   ; no a medias
	ld (0bbfdh),hl		;badf   ; sus datos
	ld hl,00001h		;bae2
	ld (0bbfbh),hl		;bae5   ; en marcha, sin espera
	ld a,009h		;bae8   ; volumen del canal B, con envolvente
	ld c,010h		;baea
	call escribe_psg		;baec   ; registro 8 + 1
	ld a,006h		;baef   ; ruido, el periodo mas largo
	ld c,01fh		;baf1
	call escribe_psg		;baf3   ; registro 6
	ei			;baf6
	ret			;baf7
calla:
	call 00090h		;baf8   ; BIOS GICINI - Initialises PSG and sets initial value for the PLAY statement | GICINI: el PSG como al encender
	ei			;bafb
	ret			;bafc

; ----------------------------------------------------------------------
; DATOS resto_bafd: Codigo sin camino de llegada: ld c,0 / jp 0xBBD9
;   0xbafd..0xbb02  (5 bytes)
DATA_resto_bafd:
	defb 00eh,000h,0c3h,0d9h,0bbh	; bafd

; ======================================================================
; CODIGO 0xbb02..0xbbdf  (221 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Una vez por cuadro. Cada canal tiene ocho bytes en 0xBBE3: paso de la envolvente, cuadros que faltan, puntero, volumenes, registro
; de tono y registro de volumen
; ----------------------------------------------------------------------
cada_cuadro_cancion:
	ld iy,0bbe3h		;bb02   ; canales
	ld b,003h		;bb06   ; tres canales
canal_paso:
	push bc			;bb08
	ld l,(iy+002h)		;bb09
	ld h,(iy+003h)		;bb0c
	ld a,h			;bb0f   ; sin melodia
	or l			;bb10
	jr z,canal_siguiente		;bb11   ; no suena
	ld a,(iy+001h)		;bb13   ; le quedan cuadros a la nota
	or a			;bb16
	jr z,nota_nueva		;bb17   ; hay que leer otra nota
	dec (iy+001h)		;bb19   ; un cuadro menos
	jr nota_volumen		;bb1c
nota_nueva:
	ld a,(hl)			;bb1e   ; cuadros que dura
	dec a			;bb1f
	ld (iy+001h),a		;bb20   ; cuadros que quedan
	ld (iy+000h),0ffh		;bb23   ; la envolvente, desde el principio
	inc hl			;bb27
	ld d,(iy+006h)		;bb28   ; registro del tono
	call escribe_tono		;bb2b   ; el tono
	ld a,(hl)			;bb2e   ; lo que viene despues
	cp 0ffh		;bb2f   ; 0xFF: se acabo la melodia
	jr nz,nota_guarda		;bb31   ; otra nota
	xor a			;bb33   ; mientras se cambia de trozo, el salto de 0xBAFA cae en el ret
	ld (0bafbh),a		;bb34   ; escribe dentro de la instruccion de 0xBAFB
	call toca_patron		;bb37   ; el siguiente juego de tres melodias
	ld a,0fbh		;bb3a
	ld (0bafbh),a		;bb3c   ; escribe dentro de la instruccion de 0xBAFB
	pop bc			;bb3f
	jr cada_cuadro_efecto		;bb40   ; y el efecto
nota_guarda:
	ld (iy+002h),l		;bb42   ; por donde sigue
	ld (iy+003h),h		;bb45
nota_volumen:
	ld a,(iy+000h)		;bb48
	cp 009h		;bb4b   ; la envolvente tiene diez pasos y se queda en el ultimo
	jr z,nota_volumen_pon		;bb4d
	inc (iy+000h)		;bb4f   ; un paso mas
nota_volumen_pon:
	call escribe_volumen		;bb52
canal_siguiente:
	ld de,00008h		;bb55
	add iy,de		;bb58   ; los ocho bytes del canal siguiente
	pop bc			;bb5a
	djnz canal_paso		;bb5b
cada_cuadro_efecto:
	ld a,(0bbfbh)		;bb5d   ; hay algun efecto?
	or a			;bb60
	ret z			;bb61   ; no hay efecto
	ld a,(0bbfch)		;bb62   ; espera entre pasos
	or a			;bb65
	jr z,efecto_paso		;bb66   ; ya toca
	dec a			;bb68
	ld (0bbfch),a		;bb69   ; a esperaEfecto
	ret			;bb6c   ; todavia no
efecto_paso:
	ld a,(0ba5dh)		;bb6d   ; la espera, otra vez
	ld (0bbfch),a		;bb70   ; a esperaEfecto
	ld hl,(0bbfdh)		;bb73   ; pEfecto
	ld a,(hl)			;bb76   ; el paso
	cp 0ffh		;bb77   ; 0xFF: se acabo
	jr nz,efecto_lee		;bb79
	xor a			;bb7b   ; efecto acabado
	ld (0bbfbh),a		;bb7c   ; a hayEfecto
	ld c,000h		;bb7f   ; volumen 0
	jr efecto_volumen		;bb81
efecto_lee:
	ld d,a			;bb83
	bit 2,d		;bb84   ; bit 2 del primer byte: con ruido
	jr z,efecto_solo_tono		;bb86
	ld c,0a8h		;bb88   ; tono y ruido en el canal B
	jr efecto_pon		;bb8a
efecto_solo_tono:
	ld c,0b8h		;bb8c   ; 0xB8: solo tonos
efecto_pon:
	ld a,007h		;bb8e
	call escribe_psg		;bb90   ; mezclador
	inc hl			;bb93
	ld c,(hl)			;bb94   ; segundo byte: periodo, parte baja
	inc hl			;bb95
	ld (0bbfdh),hl		;bb96   ; a pEfecto
	ld a,002h		;bb99
	push af			;bb9b
	call escribe_psg		;bb9c   ; registro 2: periodo del canal B
	ld a,d			;bb9f
	and 003h		;bba0   ; bits 0-1 del primero: parte alta
	ld c,a			;bba2
	pop af			;bba3
	inc a			;bba4
	call escribe_psg		;bba5   ; registro 3
	ld c,d			;bba8   ; bits 4-7: volumen
	srl c		;bba9
	srl c		;bbab
	srl c		;bbad
	srl c		;bbaf   ; el volumen
efecto_volumen:
	ld a,009h		;bbb1   ; registro 9
	jr escribe_psg		;bbb3
escribe_tono:
	ld a,d			;bbb5   ; el registro va en D
	ld c,(hl)			;bbb6
	inc hl			;bbb7
	call escribe_psg		;bbb8   ; periodo, parte baja
	ld a,d			;bbbb
	inc a			;bbbc   ; el registro de al lado
	ld c,(hl)			;bbbd
	inc hl			;bbbe
	jr escribe_psg		;bbbf   ; periodo, parte alta
escribe_volumen:
	ld c,000h		;bbc1
	dec hl			;bbc3   ; periodo 0: silencio
	ld a,(hl)			;bbc4
	dec hl			;bbc5
	or (hl)			;bbc6   ; el periodo es 0
	jr z,escribe_volumen_ya		;bbc7
	ld e,(iy+000h)		;bbc9   ; el paso de la envolvente
	ld d,000h		;bbcc
	ld l,(iy+004h)		;bbce
	ld h,(iy+005h)		;bbd1   ; el volumen de este paso
	add hl,de			;bbd4   ; su sitio en los diez volumenes
	ld c,(hl)			;bbd5
escribe_volumen_ya:
	ld a,(iy+007h)		;bbd6
escribe_psg:
	ld e,c			;bbd9
	call 00093h		;bbda   ; BIOS WRTPSG - Writes data to PSG-register | WRTPSG: el registro en A y el valor en E
	di			;bbdd   ; WRTPSG deja las interrupciones puestas
	ret			;bbde

; ----------------------------------------------------------------------
; DATOS pLista: Por donde va la lista de melodias
;   0xbbdf..0xbbe1  (2 bytes)
DATA_pLista:
	defb 000h,000h	; bbdf

; ----------------------------------------------------------------------
; DATOS pListaInicio: Su principio
;   0xbbe1..0xbbe3  (2 bytes)
DATA_pListaInicio:
	defb 000h,000h	; bbe1

; ----------------------------------------------------------------------
; DATOS canales: Los tres canales, ocho bytes cada uno
;   0xbbe3..0xbbfb  (24 bytes)
DATA_canales:
	defb 000h,000h,000h,000h,0ffh,0bbh,000h,008h	; bbe3  ........
	defb 000h,000h,000h,000h,009h,0bch,002h,009h	; bbeb  ........
	defb 000h,000h,000h,000h,013h,0bch,004h,00ah	; bbf3  ........

; ----------------------------------------------------------------------
; DATOS hayEfecto: 1 si hay un efecto en marcha
;   0xbbfb..0xbbfc  (1 bytes)
DATA_hayEfecto:
	defb 000h	; bbfb

; ----------------------------------------------------------------------
; DATOS esperaEfecto: Cuadros que faltan para el paso siguiente
;   0xbbfc..0xbbfd  (1 bytes)
DATA_esperaEfecto:
	defb 000h	; bbfc

; ----------------------------------------------------------------------
; DATOS pEfecto: Por donde va
;   0xbbfd..0xbbff  (2 bytes)
DATA_pEfecto:
	defb 000h,000h	; bbfd

; ----------------------------------------------------------------------
; DATOS volumenes: Diez volumenes por canal; los pisa cada cancion
;   0xbbff..0xbc1d  (30 bytes)
DATA_volumenes:
	defb 00dh,00ch,00bh,00ah,009h,008h,007h,006h,005h,004h	; bbff  ..........
	defb 00dh,00ch,00bh,00ah,009h,008h,007h,006h,005h,004h	; bc09  ..........
	defb 00dh,00ch,00bh,00ah,009h,008h,007h,006h,005h,004h	; bc13  ..........

; ----------------------------------------------------------------------
; DATOS resto_bc1d: Un ret y dos ceros
;   0xbc1d..0xbc20  (3 bytes)
DATA_resto_bc1d:
	defb 0c9h,000h,000h	; bc1d

; ======================================================================
; CODIGO 0xbc20..0xbc22  (2 bytes)
; ======================================================================


v_pone_colores:
	jr $+4		;bc20   ; copia un bloque de colores al bufer

; ----------------------------------------------------------------------
; DATOS pBuferColores: 0xC878: el bufer de colores, una fila antes
;   0xbc22..0xbc24  (2 bytes)
DATA_pBuferColores:
	defb 078h,0c8h	; bc22

; ======================================================================
; CODIGO 0xbc24..0xbc62  (62 bytes)
; ======================================================================


pone_colores:
	ld a,(0d098h)		;bc24   ; la fila
	inc a			;bc27
	ld b,a			;bc28
	ld de,0001eh		;bc29   ; 30 caracteres por fila
	ld hl,00000h		;bc2c
pone_colores_fila:
	add hl,de			;bc2f
	djnz pone_colores_fila		;bc30   ; filas x 30
	ld de,(0bc22h)		;bc32   ; pBuferColores
	add hl,de			;bc36   ; mas el principio
	ld a,(0d099h)		;bc37   ; y la columna
	ld e,a			;bc3a
	ld d,000h		;bc3b
	add hl,de			;bc3d
	ld de,(0d09ah)		;bc3e   ; detras de las medidas van los colores
	ld a,(de)			;bc42   ; filas y columnas
	inc de			;bc43
	ld b,a			;bc44
	ld a,(de)			;bc45
	inc de			;bc46
	ld (0bc53h),a		;bc47   ; escribe dentro de la instruccion de 0xBC52
	ld c,a			;bc4a
	ld a,01eh		;bc4b   ; lo que falta hasta 30
	sub c			;bc4d
	ld (0bc5bh),a		;bc4e   ; escribe dentro de la instruccion de 0xBC5A
pone_colores_linea:
	push bc			;bc51
	ld b,000h		;bc52
pone_color:
	ld a,(de)			;bc54
	ld (hl),a			;bc55
	inc de			;bc56
	inc hl			;bc57
	djnz pone_color		;bc58   ; una fila
	ld bc,00000h		;bc5a
	add hl,bc			;bc5d
	pop bc			;bc5e
	djnz pone_colores_linea		;bc5f   ; todas
	ret			;bc61

; ----------------------------------------------------------------------
; DATOS resto_bc62: Cuatro bytes a cero
;   0xbc62..0xbc66  (4 bytes)
DATA_resto_bc62:
	defb 000h,000h,000h,000h	; bc62

; ----------------------------------------------------------------------
; DATOS buferPatronesDatos: El bufer de patrones: 104 lineas x 30 columnas. En
;   la cinta va con lo que habia en la memoria
;   0xbc66..0xc896  (3120 bytes)
DATA_buferPatronesDatos:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh	; bc66  ..............................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc84  ..............................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bca2  ..............................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bcc0  ..............................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bcde  ..............................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bcfc  ..............................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd1a  ..............................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd38  ..............................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd56  ..............................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd74  ..............................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd92  ..............................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bdb0  ..............................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bdce  ..............................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bdec  ..............................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be0a  ..............................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be28  ..............................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be46  ..............................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh	; be64  ..............................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be82  ..............................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bea0  ..............................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bebe  ..............................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bedc  ..............................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; befa  ..............................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf18  ..............................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf36  ..............................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf54  ..............................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf72  ..............................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf90  ..............................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfae  ..............................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfcc  ..............................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h	; bfea  ..............................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c008  ..............................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c026  ..............................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c044  ..............................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c062  ..............................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c080  ..............................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c09e  ..............................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c0bc  ..............................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c0da  ..............................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c0f8  ..............................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c116  ..............................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c134  ..............................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c152  ..............................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0eah,05fh	; c170  ............................._
	defb 0eah,05fh,0eah,05fh,0eah,05fh,0b6h,05fh,02bh,060h,09ch,09fh,092h,0f3h,014h,0fch,014h,003h,0c8h,0fch,0c0h,0fch,01ah,012h,0aeh,00ch,002h,00dh,0c1h,0f1h	; c18e  ._._._._+`....................
	defb 014h,003h,040h,000h,0c0h,0fch,0ach,0f3h,0c8h,0fch,054h,000h,05bh,00bh,0e4h,0fbh,0efh,0fbh,041h,00dh,0e8h,00ch,0c1h,0f1h,014h,003h,023h,044h,041h,002h	; c1ac  ..@.......T.[.....A.......#DA.
	defb 092h,0f3h,010h,0fch,0ceh,0ffh,0e0h,0ffh,014h,003h,0c1h,0f1h,061h,074h,041h,002h,043h,078h,097h,0f1h,0f9h,001h,092h,0f3h,014h,0fch,014h,003h,0c8h,0fch	; c1ca  ............atA.Cx............
	defb 0f3h,0f1h,0deh,0f1h,016h,047h,097h,0f1h,0f9h,001h,002h,001h,0d1h,044h,0bch,042h,09ch,08bh,099h,0dbh,060h,05ch,0cch,05bh,000h,000h,000h,000h,000h,000h	; c1e8  .....G.......D.B....`\.[......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c206  ..............................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c224  ..............................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c242  ..............................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c260  ..............................
	defb 000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c27e  ..............................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c29c  ..............................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c2ba  ..............................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c2d8  ..............................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c2f6  ..............................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c314  ..............................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c332  ..............................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c350  ..............................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c36e  ..............................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0eah,05fh,0eah,05fh,0b6h,05fh,02bh,060h	; c38c  ......................._._._+`
	defb 0eah,05fh,0eah,05fh,0b6h,05fh,02bh,060h,09ch,09fh,092h,0f3h,014h,0fch,014h,003h,0c8h,0fch,0c0h,0fch,01ah,012h,0aeh,00ch,0e8h,00ch,0eah,05fh,0eah,05fh	; c3aa  ._._._+`..................._._
	defb 0b6h,05fh,02bh,060h,0eah,05fh,0eah,05fh,0b6h,05fh,02bh,060h,09ch,09fh,092h,0f3h,014h,0fch,014h,003h,0c8h,0fch,0c0h,0fch,0eah,05fh,0eah,05fh,0b6h,05fh	; c3c8  ._+`._._._+`............._._._
	defb 02bh,060h,09ch,09fh,092h,0f3h,014h,0fch,014h,003h,0c8h,0fch,0c0h,0fch,01ah,012h,0aeh,00ch,002h,00dh,0c1h,0f1h,014h,003h,010h,0fch,0f3h,004h,00ch,055h	; c3e6  +`...........................U
	defb 00fh,044h,044h,000h,092h,0f3h,010h,0fch,0ceh,0ffh,0e5h,074h,00ah,00dh,015h,000h,081h,0c3h,0afh,074h,053h,074h,092h,0f3h,014h,0fch,014h,003h,0c8h,0fch	; c404  .DD........t.......tSt........
	defb 0c0h,0fch,0aeh,0f3h,080h,060h,081h,0abh,092h,0deh,097h,0f1h,069h,047h,0f8h,019h,051h,000h,081h,0abh,076h,04dh,0bbh,019h,03fh,000h,019h,000h,0c8h,047h	; c422  .....`......iG..Q...vM..?....G
	defb 092h,071h,05dh,06ah,035h,0f4h,092h,0f3h,014h,0f0h,014h,003h,0c8h,0fch,0c0h,0f0h,0aeh,0f3h,091h,0deh,001h,046h,000h,000h,000h,000h,000h,000h,000h,000h	; c440  .q]j5................F........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c45e  ..............................
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c47c  ..............................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c49a  ..............................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c4b8  ..............................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c4d6  ..............................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c4f4  ..............................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,026h,0c5h,02fh,0c6h,002h,092h,0deh,000h,000h,000h,000h,000h,000h,000h	; c512  ................&./...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c530  ..............................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c54e  ..............................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c56c  ..............................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c58a  ..............................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c5a8  ..............................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c5c6  ..............................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h	; c5e4  ..............................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c602  ..............................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c620  ..............................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c63e  ..............................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c65c  ..............................
	defb 000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c67a  ..............................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c698  ..............................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c6b6  ..............................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c6d4  ..............................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c6f2  ..............................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c710  ..............................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c72e  ..............................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c74c  ..............................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c76a  ..............................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c788  ..............................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c7a6  ..............................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c7c4  ..............................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c7e2  ..............................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c800  ..............................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c81e  ..............................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c83c  ..............................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c85a  ..............................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c878  ..............................

; ----------------------------------------------------------------------
; DATOS buferColoresDatos: El bufer de colores: 13 filas x 30
;   0xc896..0xca1c  (390 bytes)
DATA_buferColoresDatos:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c896  ..............................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c8b4  ..............................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c8d2  ..............................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c8f0  ..............................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c90e  ..............................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c92c  ..............................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c94a  ..............................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c968  ..............................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c986  ..............................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c9a4  ..............................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c9c2  ..............................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c9e0  ..............................
	defb 0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c9fe  ..............................

; ----------------------------------------------------------------------
; DATOS tapadoColores: Desde aqui se guardan los colores tapados. Mas arriba,
;   las variables del programa (0xCEA4 en adelante)
;   0xca1c..0xd098  (1660 bytes)
DATA_tapadoColores:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ca1c  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ca3c  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ca5c  ................................
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ca7c  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ca9c  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cabc  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cadc  ................................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cafc  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cb1c  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cb3c  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cb5c  ................................
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cb7c  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cb9c  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cbbc  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cbdc  ................................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cbfc  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cc1c  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cc3c  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cc5c  ................................
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cc7c  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cc9c  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ccbc  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ccdc  ................................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ccfc  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cd1c  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cd3c  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cd5c  ................................
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cd7c  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cd9c  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cdbc  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cddc  ................................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cdfc  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ce1c  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ce3c  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ce5c  ................................
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ce7c  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ce9c  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cebc  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cedc  ................................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cefc  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cf1c  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cf3c  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cf5c  ................................
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cf7c  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cf9c  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cfbc  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cfdc  ................................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cffc  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d01c  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d03c  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d05c  ................................
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; d07c  ............................

; ----------------------------------------------------------------------
; DATOS parametros: Parametros del motor y contadores de los FOR del programa.
;   En la cinta, casi todo a 0xFF
;   0xd098..0xd100  (104 bytes)
DATA_parametros:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; d098  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; d0a8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; d0b8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; d0c8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; d0d8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; d0e8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; d0f8  ........

; ----------------------------------------------------------------------
; DATOS nombresTeclas: Los ocho rotulos de definir las teclas, de nueve
;   letras: DERECHA, IZQUIERDA, ARRIBA, FUEGO-1, ABAJO, FUEGO-2, REINICIAR y
;   PAUSA
;   0xd100..0xd148  (72 bytes)
DATA_nombresTeclas:
	defb 020h,044h,045h,052h,045h,043h,048h,041h,020h	; d100   DERECHA 
	defb 049h,05ah,051h,055h,049h,045h,052h,044h,041h	; d109  IZQUIERDA
	defb 020h,041h,052h,052h,049h,042h,041h,020h,020h	; d112   ARRIBA  
	defb 020h,046h,055h,045h,047h,04fh,02dh,031h,020h	; d11b   FUEGO-1 
	defb 020h,020h,041h,042h,041h,04ah,04fh,020h,020h	; d124    ABAJO  
	defb 020h,046h,055h,045h,047h,04fh,02dh,032h,020h	; d12d   FUEGO-2 
	defb 052h,045h,049h,04eh,049h,043h,049h,041h,052h	; d136  REINICIAR
	defb 020h,020h,050h,041h,055h,053h,041h,020h,020h	; d13f    PAUSA  

; ----------------------------------------------------------------------
; DATOS resto_d148: Veintisiete bytes que no se leen
;   0xd148..0xd163  (27 bytes)
DATA_resto_d148:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d148  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0c3h,058h,0d3h	; d158  .........X.

; ======================================================================
; CODIGO 0xd163..0xd1b1  (78 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LA BIBLIOTECA DEL COMPILADOR =====
; Todo lo que un BASIC compilado necesita: pantalla, teclado, numeros, azar. Se llega por estos saltos. Viaja dos veces en cada
; cara: con la pantalla de carga y con el motor.
; ----------------------------------------------------------------------
v_azar_entre:
	jp azar_entre		;d163   ; azar entre dos numeros. Nadie
v_input:
	jp input_texto		;d166   ; INPUT de un texto. Nadie
v_espera_tecla:
	jp espera_tecla_lib		;d169   ; espera a que se suelte todo y se pulse una tecla. Nadie
v_multiplica:
	jp multiplica		;d16c   ; HL = HL x BC
v_multiplica_byte:
	jp multiplica_byte		;d16f   ; A = A x C
v_divide:
	jp divide		;d172   ; HL = HL / BC
v_divide_byte:
	jp divide_byte		;d175   ; A = A / C
v_vuelve_al_basic:
	jp vuelve_al_basic		;d178   ; devuelve la ROM y vuelve al BASIC
v_inkey:
	jp inkey		;d17b   ; mira una tecla por su numero
v_azar:
	jp azar		;d17e   ; RND
v_borde:
	jp borde		;d181   ; color del borde
v_llena:
	jp llena		;d184   ; llena BC bytes desde HL
v_cls:
	jp cls		;d187   ; borra la pantalla
v_tinta:
	jp tinta		;d18a   ; color de las letras. Nadie
v_input_numero:
	jp input_numero		;d18d   ; INPUT de un numero
v_papel:
	jp papel		;d190   ; color del fondo. Nadie
v_doke:
	jp doke		;d193   ; escribe una palabra
v_pausa:
	jp pausa		;d196   ; PAUSE; con 0, espera una tecla
v_print:
	jp imprime_texto		;d199   ; PRINT del texto que va detras de la llamada, hasta un 0
v_print_numero:
	jp imprime_numero		;d19c   ; PRINT de un entero
v_print_byte:
	jp imprime_byte		;d19f   ; PRINT de un byte
v_lee_teclado:
	jp lee_teclado		;d1a2   ; lee el teclado entero. Nadie
v_mira_tecla:
	jp mira_tecla		;d1a5   ; busca el bit de una tecla. Nadie
v_llena_pieza:
	jp llena_pieza		;d1a8   ; llena el sitio de una pieza con un valor. Nadie
v_pinta_pieza:
	jp pinta_pieza_lib		;d1ab   ; pinta una pieza. Nadie: el programa llama a 0xD24C
v_direccion:
	jp direccion		;d1ae   ; direccion en el bufer de una linea y una columna

; ----------------------------------------------------------------------
; DATOS modoNumero: Los ceros de delante de los numeros: 0, no salen; 1,
;   salen; 2, espacios
;   0xd1b1..0xd1b2  (1 bytes)
DATA_modoNumero:
	defb 000h	; d1b1

; ----------------------------------------------------------------------
; DATOS modoHexa: Con algo distinto de 0, en hexadecimal
;   0xd1b2..0xd1b3  (1 bytes)
DATA_modoHexa:
	defb 000h	; d1b2

; ----------------------------------------------------------------------
; DATOS anchoTab: Columnas del tabulador
;   0xd1b3..0xd1b4  (1 bytes)
DATA_anchoTab:
	defb 008h	; d1b3

; ----------------------------------------------------------------------
; DATOS aPantalla: 0: las letras y las piezas van a la pantalla; 1: al bufer
;   0xd1b4..0xd1b5  (1 bytes)
DATA_aPantalla:
	defb 000h	; d1b4

; ----------------------------------------------------------------------
; DATOS anchoBufer: Columnas del bufer o de la pantalla
;   0xd1b5..0xd1b6  (1 bytes)
DATA_anchoBufer:
	defb 020h	; d1b5

; ----------------------------------------------------------------------
; DATOS pBufPatrones: Bufer de patrones
;   0xd1b6..0xd1b8  (2 bytes)
DATA_pBufPatrones:
	defb 028h,0a0h	; d1b6

; ----------------------------------------------------------------------
; DATOS pBufColores: Bufer de colores
;   0xd1b8..0xd1ba  (2 bytes)
DATA_pBufColores:
	defb 0e0h,0abh	; d1b8

; ----------------------------------------------------------------------
; DATOS pColorAqui: El color de la ultima direccion calculada
;   0xd1ba..0xd1bc  (2 bytes)
DATA_pColorAqui:
	defb 000h,000h	; d1ba

; ----------------------------------------------------------------------
; DATOS colorLetras: Color de las letras, uno por linea. El programa solo
;   cambia el primero
;   0xd1bc..0xd1c4  (8 bytes)
DATA_colorLetras:
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; d1bc  ........

; ----------------------------------------------------------------------
; DATOS registrosVDP: Los ocho registros del VDP: SCREEN 2
;   0xd1c4..0xd1cc  (8 bytes)
DATA_registrosVDP:
	defb 002h,0e0h,006h,0ffh,003h,036h,007h,004h	; d1c4  .....6..

; ----------------------------------------------------------------------
; DATOS pLetras: Donde empieza la letra
;   0xd1cc..0xd1ce  (2 bytes)
DATA_pLetras:
	defb 0bfh,01bh	; d1cc

; ----------------------------------------------------------------------
; DATOS pCodigos: La tabla de teclas a letras
;   0xd1ce..0xd1d0  (2 bytes)
DATA_pCodigos:
	defb 0d0h,0d1h	; d1ce

; ----------------------------------------------------------------------
; DATOS codigosTeclas: Que letra da cada tecla, por fila y bit
;   0xd1d0..0xd218  (72 bytes)
DATA_codigosTeclas:
	defb 030h,031h,032h,033h,034h,035h,036h,037h	; d1d0  01234567
	defb 038h,039h,02dh,03dh,05ch,028h,029h,03ah	; d1d8  89-=\():
	defb 02ch,03bh,02ch,026h,02fh,040h,041h,042h	; d1e0  ,;,&/@AB
	defb 043h,044h,045h,046h,047h,048h,049h,04ah	; d1e8  CDEFGHIJ
	defb 04bh,04ch,04dh,04eh,04fh,050h,051h,052h	; d1f0  KLMNOPQR
	defb 053h,054h,055h,056h,057h,058h,059h,05ah	; d1f8  STUVWXYZ
	defb 001h,002h,003h,004h,006h,031h,032h,033h	; d200  .....123
	defb 034h,035h,005h,009h,00ah,010h,00bh,00dh	; d208  45......
	defb 020h,014h,015h,016h,010h,002h,001h,009h	; d210   .......

; ----------------------------------------------------------------------
; DATOS bitsPalanca: Que bit se apaga por cada direccion de la palanca
;   0xd218..0xd221  (9 bytes)
DATA_bitsPalanca:
	defb 0ffh,0dfh,05fh,07fh,03fh,0bfh,0afh,0efh,0cfh	; d218  .._.?....

; ----------------------------------------------------------------------
; DATOS ranuras: Ranura de la ROM, ranura de la RAM, contadores de la busqueda
;   y la pila de antes
;   0xd221..0xd229  (8 bytes)
DATA_ranuras:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d221  ........

; ----------------------------------------------------------------------
; DATOS firmaRAM: Los siete bytes DiNaMiC, con los que se prueba si hay RAM en
;   la pagina 1; detras, el mensaje Insuficiente Ram+:
;   0xd229..0xd241  (24 bytes)
DATA_firmaRAM:
	defb 044h,069h,04eh,061h,04dh,069h,043h,049h,06eh,073h,075h,066h,069h,063h,069h,065h	; d229  DiNaMiCInsuficie
	defb 06eh,074h,065h,020h,052h,061h,06dh,02bh	; d239  nte Ram+

; ======================================================================
; CODIGO 0xd241..0xd9b6  (1909 bytes)
; ======================================================================


llena_pieza:
	ld a,(0d1b4h)		;d241   ; a la pantalla o al bufer?
	or a			;d244
	jr nz,llena_pieza_bufer		;d245   ; al bufer
	ld hl,0003eh		;d247   ; 0x3E: el valor de detras, en vez del dibujo
	jr pinta_pieza_vram		;d24a
pinta_pieza_lib:
	ld a,(0d1b4h)		;d24c   ; a la pantalla o al bufer?
	or a			;d24f
	jr nz,pinta_pieza_bufer		;d250   ; al bufer
	ld hl,0007eh		;d252   ; 0x7E: ld a,(hl), byte a byte

; ----------------------------------------------------------------------
; A la pantalla: por caracteres, y luego los colores con el mismo bucle cambiando su primera instruccion
; ----------------------------------------------------------------------
pinta_pieza_vram:
	ld (pinta_pieza_byte),hl		;d255   ; la instruccion de 0xD2A7
	ld a,(0d099h)		;d258   ; columna x 8
	rlca			;d25b
	rlca			;d25c
	rlca			;d25d   ; x 8
	ld l,a			;d25e
	ld a,(0d098h)		;d25f   ; linea / 8 es el byte alto
	srl a		;d262
	srl a		;d264
	srl a		;d266   ; linea / 8
	or 040h		;d268   ; bit 6: escribir
	ld h,a			;d26a
	ld de,(0d0a2h)		;d26b   ; ancho x 8, para el paso
	ld a,e			;d26f
	rlca			;d270
	rlca			;d271
	rlca			;d272   ; x 8
	ld (0d2b7h),a		;d273   ; escribe dentro de la instruccion de 0xD2B6
	push hl			;d276
	call pinta_pieza_filas		;d277   ; los patrones
	ld a,(0d1bch)		;d27a   ; y ahora los colores: ld a,color
	ld h,a			;d27d
	ld l,03eh		;d27e
	ld (pinta_pieza_byte),hl		;d280   ; escribe dentro de la instruccion de 0xD2A7
	pop hl			;d283   ; la misma direccion
	ld a,h			;d284
	or 020h		;d285   ; 0x2000 mas arriba
	ld h,a			;d287
pinta_pieza_filas:
	ld a,(0d0a0h)		;d288   ; lineas / 8
	srl a		;d28b
	srl a		;d28d
	srl a		;d28f
	ld b,a			;d291
pinta_pieza_fila:
	push bc			;d292
	push hl			;d293
	ld a,l			;d294   ; direccion de la VRAM
	di			;d295   ; que no entre la interrupcion a medias
	out (099h),a		;d296
	ld a,h			;d298
	out (099h),a		;d299   ; direccion
	ei			;d29b
	ld hl,(0d09ah)		;d29c   ; el puntero
	ld a,(0d0a2h)		;d29f   ; ancho
	ld b,a			;d2a2
pinta_pieza_caracter:
	push bc			;d2a3
	push hl			;d2a4
	ld b,008h		;d2a5   ; ocho lineas
pinta_pieza_byte:
	ld a,(hl)			;d2a7   ; la cambian 0xD255 y 0xD280
	nop			;d2a8
	out (098h),a		;d2a9   ; a la VRAM
	add hl,de			;d2ab   ; a la linea de abajo del caracter: DE es el ancho
	djnz pinta_pieza_byte		;d2ac   ; ocho lineas
	pop hl			;d2ae
	inc hl			;d2af   ; el caracter siguiente
	pop bc			;d2b0
	djnz pinta_pieza_caracter		;d2b1   ; todos los caracteres
	ld hl,(0d09ah)		;d2b3   ; el puntero
	ld bc,00000h		;d2b6   ; 7 x ancho; lo escribe 0xD273
	add hl,bc			;d2b9   ; a la fila siguiente de la pieza
	ld (0d09ah),hl		;d2ba   ; a el puntero
	pop hl			;d2bd
	inc h			;d2be   ; una fila mas
	pop bc			;d2bf
	djnz pinta_pieza_fila		;d2c0   ; todas las filas
	ret			;d2c2
llena_pieza_bufer:
	ld hl,borra_linea		;d2c3   ; llenando con ceros: 0xD308
	jr pinta_pieza_bufer_2		;d2c6
pinta_pieza_bufer:
	ld hl,copia_linea		;d2c8   ; copiando: 0xD300
pinta_pieza_bufer_2:
	ld (0d2f5h),hl		;d2cb   ; la rutina de copiar una linea
	ld a,(0d0a2h)		;d2ce   ; ancho
	ld (0d2f3h),a		;d2d1   ; escribe dentro de la instruccion de 0xD2F2
	ld b,a			;d2d4
	ld a,(0d1b5h)		;d2d5   ; 30 menos el ancho: el paso
	sub b			;d2d8
	ld (0d2f8h),a		;d2d9   ; escribe dentro de la instruccion de 0xD2F7
	ld (0d32dh),a		;d2dc   ; escribe dentro de la instruccion de 0xD32C
	ld a,(0d099h)		;d2df   ; columna
	ld e,a			;d2e2
	ld a,(0d098h)		;d2e3   ; parametros
	call direccion		;d2e6   ; HL = direccion en el bufer
	ld de,(0d09ah)		;d2e9   ; el puntero
	ld a,(0d0a0h)		;d2ed   ; alto
	ld b,a			;d2f0
pinta_pieza_linea:
	push bc			;d2f1
	ld b,004h		;d2f2   ; el ancho lo escribe 0xD2D1
	call copia_linea		;d2f4   ; copia una linea (0xD300) o la borra (0xD308)
	ld bc,0001eh		;d2f7   ; el paso lo escribe 0xD2D9
	add hl,bc			;d2fa
	pop bc			;d2fb
	djnz pinta_pieza_linea		;d2fc   ; todas las lineas
	jr pinta_pieza_colores		;d2fe   ; al acabar, los colores (0xD30E). El programa pone aqui un ret (0xC9) para que la pieza no cambie el color
copia_linea:
	ld a,(de)			;d300
	nop			;d301   ; un nop: el sitio justo para un and, or o xor (hl)
	ld (hl),a			;d302   ; al bufer
	inc de			;d303
	inc hl			;d304
	djnz copia_linea		;d305
	ret			;d307
borra_linea:
	ld (hl),000h		;d308
	inc hl			;d30a
	djnz borra_linea		;d30b
	ret			;d30d
pinta_pieza_colores:
	ld hl,(0d1bah)		;d30e   ; el sitio del bufer de colores
	ld a,(0d0a0h)		;d311   ; filas, una de mas
	srl a		;d314
	srl a		;d316
	srl a		;d318   ; lineas / 8
	inc a			;d31a
	ld b,a			;d31b
	ld a,(0d1bch)		;d31c   ; colorLetras
	ld (pinta_pieza_color+1),a		;d31f   ; escribe dentro de la instruccion de 0xD327
pinta_pieza_colores_fila:
	push bc			;d322
	ld a,(0d0a2h)		;d323   ; ancho
	ld b,a			;d326
pinta_pieza_color:
	ld (hl),000h		;d327   ; el color lo escribe 0xD31C
	inc hl			;d329
	djnz pinta_pieza_color		;d32a   ; una fila
	ld bc,00000h		;d32c   ; a la fila siguiente; lo escribe 0xD2DC
	add hl,bc			;d32f
	pop bc			;d330
	djnz pinta_pieza_colores_fila		;d331   ; todas
	ret			;d333

; ----------------------------------------------------------------------
; VPOKE: direccion en 0xD09A y valor en 0xD098
; ----------------------------------------------------------------------
vpoke:
	ld hl,(0d09ah)		;d334   ; el puntero
	ld a,l			;d337
	di			;d338
	out (099h),a		;d339
	ld a,h			;d33b
	or 040h		;d33c   ; bit 6: escribir
	out (099h),a		;d33e
	ei			;d340
	ld a,(0d098h)		;d341   ; el valor
	out (098h),a		;d344   ; a la VRAM
	ret			;d346
vpeek:
	ld hl,(0d09ah)		;d347   ; VPEEK. Nadie
	ld a,l			;d34a
	di			;d34b
	out (099h),a		;d34c
	ld a,h			;d34e
	out (099h),a		;d34f
	ei			;d351
	in a,(098h)		;d352   ; lee
	ld (0d098h),a		;d354   ; a parametros
	ret			;d357

; ----------------------------------------------------------------------
; ===== EL ARRANQUE DE LA BIBLIOTECA =====
; Busca RAM para la pagina 1 (0x4000-0x7FFF), donde el MSX tiene el BASIC, y pone su propia interrupcion en modo 2
; ----------------------------------------------------------------------
arranca:
	di			;d358   ; nada de interrupciones mientras tanto
	in a,(099h)		;d359   ; borra el aviso del VDP
	pop hl			;d35b   ; la direccion de vuelta, antes de cambiar de pila
	ld (0d227h),sp		;d35c   ; la pila del BASIC, para volver
	ld sp,0f55ch		;d360   ; la pila nueva
	push hl			;d363   ; la direccion de vuelta, en la pila nueva
	ld b,001h		;d364   ; que ranura hay en la pagina 1
	call ranura_de_pagina		;d366   ; A = su numero de ranura
	ld (0d221h),a		;d369   ; la del BASIC
	ld a,040h		;d36c   ; busca RAM en la pagina 0x40
	ld (0d225h),a		;d36e
	call busca_ram		;d371
	jr c,sin_ram		;d374   ; no hay
	ld a,(0d226h)		;d376   ; la ranura encontrada
	ld (0d222h),a		;d379
	ld hl,04111h		;d37c   ; variables de 0x4111-0x4115 a cero
	ld bc,00005h		;d37f
	call llena		;d382
	call pone_registros		;d385   ; los registros del VDP
	ld a,0c3h		;d388   ; un jp en 0xFEE4, el gancho de escribir en pantalla de la BIOS: el rst 0x18 acaba en 0xD8DF
	ld (0fee4h),a		;d38a   ; 0xC3: jp
	ld hl,gancho_de_letra		;d38d
	ld (0fee5h),hl		;d390
	ld hl,04000h		;d393   ; la tabla del modo 2: 257 bytes iguales a 0x41 en 0x4000-0x4100
	ld bc,00041h		;d396
arranca_tabla:
	ld (hl),c			;d399
	inc hl			;d39a
	djnz arranca_tabla		;d39b
	ld (hl),c			;d39d
	ld a,0c3h		;d39e   ; y en 0x4141, un jp a la interrupcion
	ld (04141h),a		;d3a0
	ld hl,interrupcion		;d3a3
	ld (04142h),hl		;d3a6
	ld a,040h		;d3a9   ; la tabla esta en la pagina 0x40
	ld i,a		;d3ab   ; I = 0x40
	im 2		;d3ad   ; modo 2
	ei			;d3af
	jp cls		;d3b0   ; borra la pantalla y vuelve
sin_ram:
	ld a,00dh		;d3b3   ; un salto de linea
	call 000a2h		;d3b5   ; BIOS CHPUT - Displays one character
	ld hl,0d230h		;d3b8   ; Insuficiente Ram+:
sin_ram_letra:
	ld a,(hl)			;d3bb
	cp 02bh		;d3bc   ; hasta el +
	jr z,sin_ram_fin		;d3be
	call 000a2h		;d3c0   ; BIOS CHPUT - Displays one character
	inc hl			;d3c3
	jr sin_ram_letra		;d3c4
sin_ram_fin:
	ld a,0ffh		;d3c6   ; espera y reinicia el MSX
	call pausa		;d3c8
	rst 0			;d3cb   ; rst 0: arranque en frio
ranura_de_pagina:
	call 00138h		;d3cc   ; BIOS RSLREG - Reads the primary slot register | RSLREG: las cuatro ranuras primarias
	inc b			;d3cf
	push bc			;d3d0
ranura_de_pagina_corre:
	dec b			;d3d1   ; dos bits por pagina
	jr z,ranura_de_pagina_2		;d3d2
	rrca			;d3d4
	rrca			;d3d5   ; la pagina siguiente
	jr ranura_de_pagina_corre		;d3d6
ranura_de_pagina_2:
	and 003h		;d3d8
	ld e,a			;d3da
	ld d,000h		;d3db
	ld hl,0fcc1h		;d3dd   ; EXPTBL: esta ampliada?
	add hl,de			;d3e0
	ld e,a			;d3e1
	ld a,(hl)			;d3e2
	and 080h		;d3e3   ; bit 7: ampliada
	or e			;d3e5   ; ranura, con su bit 7
	ld e,a			;d3e6
	inc hl			;d3e7   ; y la ranura secundaria, en la copia de cuatro bytes mas alla
	inc hl			;d3e8
	inc hl			;d3e9
	inc hl			;d3ea
	ld a,(hl)			;d3eb
	pop bc			;d3ec
ranura_secundaria:
	dec b			;d3ed
	jr z,ranura_secundaria_2		;d3ee
	rrca			;d3f0
	rrca			;d3f1
	jr ranura_secundaria		;d3f2
ranura_secundaria_2:
	rlca			;d3f4
	rlca			;d3f5
	and 00ch		;d3f6   ; bits 2 y 3: la secundaria
	or e			;d3f8
	ret			;d3f9
busca_ram:
	xor a			;d3fa   ; desde la ranura 0
busca_ram_ranura:
	ld (0d223h),a		;d3fb
	ld e,a			;d3fe
	ld d,000h		;d3ff
	ld hl,0fcc1h		;d401
	add hl,de			;d404   ; su sitio en EXPTBL
	bit 7,(hl)		;d405   ; si esta ampliada, mira sus cuatro
	jr nz,busca_ram_ampliada		;d407   ; si
	ld a,(0d225h)		;d409
	ld h,a			;d40c
	ld a,(0d223h)		;d40d
	ld (0d226h),a		;d410
	call 00024h		;d413   ; BIOS ENASLT - Switches to specified slot and page definitively | ENASLT: la pone en la pagina
	call es_ram		;d416   ; es RAM?
	jr nz,busca_ram_siguiente		;d419   ; no
	xor a			;d41b   ; carry a cero: encontrada
	ret			;d41c
busca_ram_siguiente:
	ld a,(0d223h)		;d41d
	inc a			;d420
	cp 004h		;d421
	jr c,busca_ram_ranura		;d423   ; las cuatro
	scf			;d425   ; carry: no hay
	ret			;d426
busca_ram_ampliada:
	xor a			;d427
busca_ram_secundaria:
	ld (0d224h),a		;d428
	rlca			;d42b
	rlca			;d42c
	and 00ch		;d42d   ; la secundaria, en los bits 2 y 3
	set 7,a		;d42f   ; bit 7: ranura ampliada
	ld e,a			;d431
	ld a,(0d223h)		;d432
	or e			;d435   ; mas la primaria
	ld e,a			;d436
	ld a,(0d225h)		;d437
	ld h,a			;d43a
	ld a,e			;d43b
	ld (0d226h),a		;d43c
	call 00024h		;d43f   ; BIOS ENASLT - Switches to specified slot and page definitively | ENASLT
	call es_ram		;d442   ; es RAM?
	jr nz,busca_ram_sig_secundaria		;d445
	xor a			;d447
	ret			;d448
busca_ram_sig_secundaria:
	ld a,(0d224h)		;d449
	inc a			;d44c
	cp 004h		;d44d
	jr c,busca_ram_secundaria		;d44f   ; las cuatro
	jr busca_ram_siguiente		;d451

; ----------------------------------------------------------------------
; Escribe DiNaMiC al principio de la pagina y mira si se queda escrito
; ----------------------------------------------------------------------
es_ram:
	ld a,(0d225h)		;d453
	ld d,a			;d456   ; DE = 0x4000
	ld e,000h		;d457
	ld hl,0d229h		;d459   ; los siete bytes de 0xD229
	push de			;d45c
	push hl			;d45d
	ld bc,00007h		;d45e
	ldir		;d461   ; escribe la firma
	pop hl			;d463
	pop de			;d464
	ld b,007h		;d465
es_ram_compara:
	ld a,(de)			;d467
	cp (hl)			;d468
	ret nz			;d469   ; no se ha quedado: no es RAM
	inc de			;d46a
	inc hl			;d46b
	djnz es_ram_compara		;d46c   ; los siete
	ret			;d46e

; ----------------------------------------------------------------------
; Quita el gancho, vuelve al modo 1, repone la ROM del BASIC y la pantalla de texto. Tambien sale con la tecla de codigo 0x64
; ----------------------------------------------------------------------
vuelve_al_basic:
	di			;d46f
	ld a,0c9h		;d470   ; un ret en el gancho
	ld (0fee4h),a		;d472
	im 1		;d475   ; modo 1, el de la BIOS
	ld h,040h		;d477   ; pagina 0x40
	ld a,(0d221h)		;d479   ; la ranura del BASIC
	call 00024h		;d47c   ; BIOS ENASLT - Switches to specified slot and page definitively
	call 0006ch		;d47f   ; BIOS INITXT - Switches to SCREEN 0 (text screen with 40*24 characters) | INITXT
	ei			;d482   ; y las interrupciones de la BIOS
	ld sp,(0d227h)		;d483   ; la pila de antes
	ret			;d487
v_409b:
	jp 0409bh		;d488   ; jp 0x409B, un sitio de la RAM donde el programa no pone nada. Nadie entra por aqui

; ----------------------------------------------------------------------
; ===== LA INTERRUPCION ===== Una vez por cuadro: musica o efecto, reloj y teclado
; ----------------------------------------------------------------------
interrupcion:
	di			;d48b   ; no a medias
	push af			;d48c
	in a,(099h)		;d48d   ; el VDP avisa con el bit 7
	and a			;d48f
	jp p,interrupcion_fin		;d490   ; no era el
	push bc			;d493
	push hl			;d494
	push de			;d495
	push ix		;d496
	push iy		;d498   ; todos los registros que se usan
	call nada_de_musica		;d49a   ; la musica o el efecto: la direccion la escribe 0xBAC0. En la cinta, un ret
	call reloj		;d49d   ; el reloj
	call mira_teclado		;d4a0   ; el teclado
	pop iy		;d4a3
	pop ix		;d4a5
	pop de			;d4a7
	pop hl			;d4a8
	pop bc			;d4a9
interrupcion_fin:
	pop af			;d4aa
	ei			;d4ab   ; otra vez
nada_de_musica:
	ret			;d4ac
reloj:
	ld hl,(04111h)		;d4ad   ; cuadros desde el arranque
	inc hl			;d4b0
	ld (04111h),hl		;d4b1   ; a cuadros
	ld a,h			;d4b4
	or l			;d4b5
	jr nz,reloj_azar		;d4b6   ; no ha dado la vuelta
	ld hl,04113h		;d4b8   ; el tercer byte
	inc (hl)			;d4bb
reloj_azar:
	ld hl,(04114h)		;d4bc   ; y la semilla del azar cambia tambien en cada cuadro
	inc hl			;d4bf
	ld (04114h),hl		;d4c0   ; a la semilla
	ret			;d4c3
mira_teclado:
	call lee_filas		;d4c4
	jp que_tecla		;d4c7
cls:
	call apaga_pantalla		;d4ca   ; la pantalla, apagada
	ld hl,00000h		;d4cd   ; el cursor, arriba a la izquierda
	ld (04102h),hl		;d4d0   ; a fila del cursor
	ld bc,01800h		;d4d3   ; patrones a cero
	xor a			;d4d6
	call llena_vram		;d4d7
	ld hl,02000h		;d4da   ; colores al de 0xD1BC
	ld bc,01800h		;d4dd
	ld a,(0d1bch)		;d4e0   ; colorLetras
	call llena_vram		;d4e3   ; 0x1800 bytes
	ld hl,01800h		;d4e6   ; nombres 0-255 tres veces
	ld bc,00300h		;d4e9
	xor a			;d4ec
	call cuenta_en_vram		;d4ed   ; 768 nombres
enciende_pantalla:
	ld hl,0d1c5h		;d4f0
	set 6,(hl)		;d4f3   ; bit 6: pantalla encendida
registro_1:
	ld b,(hl)			;d4f5
	ld c,001h		;d4f6
escribe_registro:
	ld a,b			;d4f8   ; el valor en B y el registro en C
	out (099h),a		;d4f9
	ld a,c			;d4fb
	or 080h		;d4fc   ; bit 7: es un registro
	out (099h),a		;d4fe
	ret			;d500
apaga_pantalla:
	ld hl,0d1c5h		;d501
	res 6,(hl)		;d504   ; bit 6 a cero: apagada
	jr registro_1		;d506
pone_registros:
	ld hl,0d1cbh		;d508   ; del 7 al 0
	ld c,007h		;d50b
pone_registro:
	ld b,(hl)			;d50d
	call escribe_registro		;d50e
	dec hl			;d511
	dec c			;d512
	jp p,pone_registro		;d513   ; los ocho
	ret			;d516
llena_vram:
	ld e,a			;d517
	ld a,l			;d518   ; direccion de escritura
	out (099h),a		;d519
	ld a,h			;d51b
	or 040h		;d51c
	out (099h),a		;d51e   ; direccion
llena_vram_byte:
	ld a,e			;d520
	out (098h),a		;d521   ; un byte
	dec bc			;d523
	ld a,b			;d524
	or c			;d525
	jr nz,llena_vram_byte		;d526   ; todos
	ret			;d528
cuenta_en_vram:
	ld e,a			;d529
	ld a,l			;d52a   ; direccion de escritura
	out (099h),a		;d52b
	ld a,h			;d52d
	or 040h		;d52e
	out (099h),a		;d530
cuenta_en_vram_byte:
	ld a,e			;d532
	out (098h),a		;d533   ; el nombre
	inc e			;d535   ; 0, 1, 2... 255 y vuelta a empezar
	dec bc			;d536
	ld a,b			;d537
	or c			;d538
	jr nz,cuenta_en_vram_byte		;d539   ; todos
	ret			;d53b

; ----------------------------------------------------------------------
; Llena con el byte de 0xD53D, que el programa cambia antes con un POKE
; ----------------------------------------------------------------------
llena:
	ld (hl),000h		;d53c   ; el byte
	push hl			;d53e   ; y se copia hacia delante
	pop de			;d53f
	inc de			;d540
	dec bc			;d541
	ldir		;d542   ; el byte se va copiando a si mismo
	ret			;d544
borde:
	ld (0d1cbh),a		;d545
	ld b,a			;d548
	ld c,007h		;d549   ; registro 7 del VDP
	jr escribe_registro		;d54b
papel:
	ld b,a			;d54d   ; cambia los cuatro bits de abajo del color
	ld a,(0d1bch)		;d54e   ; colorLetras
	and 0f0h		;d551   ; se queda con la tinta
	jr junta_color		;d553
tinta:
	rlca			;d555   ; y los de arriba
	rlca			;d556
	rlca			;d557
	rlca			;d558   ; a los cuatro bits de arriba
	ld b,a			;d559
	ld a,(0d1bch)		;d55a   ; colorLetras
	and 00fh		;d55d
junta_color:
	or b			;d55f   ; y los dos juntos
	ld (0d1bch),a		;d560   ; a colorLetras
	ret			;d563
lee_teclado:
	di			;d564
	call lee_filas		;d565
	ei			;d568
	ret			;d569
lee_filas:
	ld hl,04104h		;d56a   ; a 0x4104: nueve filas de teclas y dos de palanca
	xor a			;d56d
lee_fila:
	push af			;d56e
	call 00141h		;d56f   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix | SNSMAT
	di			;d572
	ld (hl),a			;d573   ; su fila
	inc hl			;d574
	pop af			;d575
	inc a			;d576
	cp 009h		;d577
	jr c,lee_fila		;d579   ; nueve filas
	ld a,001h		;d57b   ; los dos mandos: su palanca y su boton
	ld (04121h),a		;d57d   ; a que mando
	call lee_mando		;d580
	ld a,003h		;d583   ; mando 2
	ld (04121h),a		;d585   ; a que mando
	dec a			;d588   ; y su puerto
lee_mando:
	push hl			;d589
	call 000d5h		;d58a   ; BIOS GTSTCK - Returns the joystick status | GTSTCK
	di			;d58d
	ld hl,0d218h		;d58e   ; el bit que toca
	ld e,a			;d591
	ld d,000h		;d592
	add hl,de			;d594
	ld a,(hl)			;d595   ; el dibujo de bits de esa direccion
	pop hl			;d596
	ld (hl),a			;d597
	push hl			;d598
	ld a,(04121h)		;d599   ; que mando
	call 000d8h		;d59c   ; BIOS GTTRIG - Returns current trigger status | GTTRIG
	di			;d59f
	pop hl			;d5a0
	cp 0ffh		;d5a1   ; no pulsado
	jr nz,lee_mando_fin		;d5a3
	res 0,(hl)		;d5a5   ; con el boton, el bit 0
lee_mando_fin:
	inc hl			;d5a7
	ret			;d5a8

; ----------------------------------------------------------------------
; Busca la primera tecla pulsada; deja su numero en 0x410F y su letra en 0x4110
; ----------------------------------------------------------------------
que_tecla:
	ld hl,04104h		;d5a9   ; las filas del teclado
	ld b,00ah		;d5ac
que_tecla_fila:
	ld a,(hl)			;d5ae
	cp 0ffh		;d5af
	jr z,que_tecla_siguiente		;d5b1   ; nada en esta fila
	ld c,000h		;d5b3
que_tecla_bit:
	rrca			;d5b5
	jr nc,que_tecla_numero		;d5b6   ; aqui esta
	inc c			;d5b8
	jr que_tecla_bit		;d5b9
que_tecla_numero:
	ld a,00ah		;d5bb
	sub b			;d5bd   ; fila = 10 - las que quedan
	rlca			;d5be   ; fila x 8 + bit
	rlca			;d5bf
	rlca			;d5c0
	add a,c			;d5c1
	ld (0410fh),a		;d5c2   ; a numero de la tecla
	ld e,a			;d5c5
	ld d,000h		;d5c6
	ld hl,(0d1ceh)		;d5c8   ; su letra
	add hl,de			;d5cb
	ld a,(hl)			;d5cc
	cp 064h		;d5cd   ; el codigo 0x64 vuelve al BASIC. No esta en la tabla
	jp z,vuelve_al_basic		;d5cf   ; adios
que_tecla_guarda:
	ld (04110h),a		;d5d2   ; a su letra
	ret			;d5d5
que_tecla_siguiente:
	inc hl			;d5d6
	djnz que_tecla_fila		;d5d7   ; las diez filas
	ld (0410fh),a		;d5d9   ; 0xFF: ninguna
	jr que_tecla_guarda		;d5dc
mira_tecla:
	ld l,a			;d5de
	srl l		;d5df   ; numero / 8, la fila
	srl l		;d5e1
	srl l		;d5e3   ; / 8
	ld bc,04104h		;d5e5   ; las filas del teclado
	ld h,000h		;d5e8
	add hl,bc			;d5ea
	and 007h		;d5eb   ; numero mod 8, el bit
	rlca			;d5ed
	rlca			;d5ee
	rlca			;d5ef
	or 046h		;d5f0   ; 0x46 + 8 x bit: el segundo byte de bit n,(hl)
	ld (0d5f6h),a		;d5f2   ; el bit, escrito dentro del propio bit n,(hl)
	bit 0,(hl)		;d5f5   ; bit n: 0 si esta pulsada
	ret			;d5f7
inkey:
	call mira_tecla		;d5f8
	ld h,000h		;d5fb
	jr z,inkey_si		;d5fd   ; pulsada
	ld a,0ffh		;d5ff   ; 0xFF si no esta pulsada
	ld l,a			;d601
	ret			;d602
inkey_si:
	xor a			;d603   ; 0 si lo esta
	ld l,a			;d604
	ret			;d605

; ----------------------------------------------------------------------
; RND: la semilla por 41 (sumas y desplazamientos), sin el bit 15
; ----------------------------------------------------------------------
azar:
	push de			;d606
	ld hl,(04114h)		;d607   ; la semilla
	ld d,h			;d60a
	ld e,l			;d60b
	add hl,hl			;d60c
	add hl,hl			;d60d   ; x 4
	add hl,de			;d60e   ; x 5
	add hl,hl			;d60f
	add hl,hl			;d610
	add hl,hl			;d611   ; x 40
	add hl,de			;d612   ; x 41
	res 7,h		;d613   ; sin signo
	ld (04114h),hl		;d615   ; a la semilla
	ld a,l			;d618   ; el byte bajo, para quien quiera un byte
	pop de			;d619
	ret			;d61a
azar_entre:
	ld de,(0d098h)		;d61b   ; los dos limites
	ld hl,(0d09ah)		;d61f   ; el puntero
	push de			;d622
	xor a			;d623
	sbc hl,de		;d624   ; lo que va de uno a otro
	push hl			;d626
	pop bc			;d627
	ld hl,07fffh		;d628
	call divide		;d62b   ; paso
	push hl			;d62e
	call azar		;d62f   ; el azar, a escala
	pop bc			;d632
	call divide		;d633   ; azar / paso
	pop de			;d636
	add hl,de			;d637   ; mas el primero
	ld (0d098h),hl		;d638   ; a parametros
	ret			;d63b
doke:
	ex de,hl			;d63c
	ld (hl),e			;d63d   ; la palabra
	inc hl			;d63e
	ld (hl),d			;d63f
	inc hl			;d640
	ex de,hl			;d641
	ret			;d642

; ----------------------------------------------------------------------
; ===== INPUT ===== Que letras se admiten: aqui 0-9 y A-F
; ----------------------------------------------------------------------
letra_hexa:
	cp 030h		;d643
	jr c,input_tecla		;d645   ; menor que el 0
	cp 03ah		;d647
	jr c,cifra		;d649   ; 0 a 9
	cp 041h		;d64b
	jr c,input_tecla		;d64d   ; entre el 9 y la A
	cp 047h		;d64f
	jr nc,input_tecla		;d651   ; mayor que la F
	rst 18h			;d653   ; la pinta
	sub 037h		;d654   ; A = 10
	jr input_guarda		;d656
letra_decimal:
	cp 026h		;d658   ; un & cambia a hexadecimal
	jr nz,letra_decimal_2		;d65a   ; no lo es
	rst 18h			;d65c
	jr input_hexa		;d65d
letra_decimal_2:
	cp 030h		;d65f
	jr c,input_tecla		;d661   ; no es cifra: otra tecla
	cp 03ah		;d663
	jr nc,input_tecla		;d665   ; tampoco
cifra:
	rst 18h			;d667   ; la pinta y la pasa a numero
	sub 030h		;d668   ; 0 a 9
	jr input_guarda		;d66a
input_numero:
	ld bc,0000ah		;d66c   ; base 10, cinco cifras
	ld a,005h		;d66f
	ld de,letra_decimal		;d671
	jr input		;d674
input_hexa:
	ld bc,00010h		;d676   ; base 16, cuatro cifras
	ld a,004h		;d679
	ld de,letra_hexa		;d67b
	jr input		;d67e
input_texto:
	ld bc,00000h		;d680   ; base 0: letras sin convertir
	ld a,(0d098h)		;d683   ; parametros
	ld de,input_pinta		;d686
input:
	ld (0411ch),de		;d689   ; a la rutina que decide
	ld (0411eh),a		;d68d   ; a cifras que caben, o 0xC9 al imprimir
	ld (0411fh),bc		;d690   ; a la base
	ld de,04146h		;d694   ; las cifras tecleadas
	ld b,000h		;d697

; ----------------------------------------------------------------------
; El cursor es un guion; en la otra cara, un subrayado: es el unico byte distinto de la biblioteca
; ----------------------------------------------------------------------
input_cursor:
	ld a,02dh		;d699   ; el cursor: lo pinta y vuelve atras
	rst 18h			;d69b
	ld a,008h		;d69c
	rst 18h			;d69e   ; y atras: el cursor se queda encima
	ld a,0ffh		;d69f
	ld (de),a			;d6a1   ; fin de lo tecleado
input_tecla:
	call espera_tecla_lib		;d6a2
	cp 02dh		;d6a5   ; el menos no cuenta como cifra, y vale en cualquier sitio
	jr nz,input_tecla_2		;d6a7
	dec b			;d6a9   ; no gasta sitio
	jr input_pinta		;d6aa
input_tecla_2:
	cp 00dh		;d6ac   ; RETURN acaba
	jr z,input_fin		;d6ae
	cp 07fh		;d6b0
	jr nc,input_fin		;d6b2   ; DEL y los simbolos tambien acaban
	cp 010h		;d6b4   ; borrar
	jr z,input_borra		;d6b6
	ld hl,(0411ch)		;d6b8   ; a la rutina que mira si la letra vale: 0xD643, 0xD658 o 0xD6BC
	jp (hl)			;d6bb
input_pinta:
	rst 18h			;d6bc   ; la pinta
input_guarda:
	ld (de),a			;d6bd   ; y la guarda
	inc de			;d6be
	ld a,0ffh		;d6bf
	ld (de),a			;d6c1
	inc b			;d6c2   ; una mas
	ld a,b			;d6c3
	ld hl,0411eh		;d6c4   ; cifras que caben, o 0xC9 al imprimir
	cp (hl)			;d6c7   ; con todas las cifras acaba solo, sin RETURN
	jr c,input_cursor		;d6c8   ; caben mas
input_fin:
	ld (04123h),a		;d6ca   ; con que tecla ha acabado
	ld a,020h		;d6cd   ; borra el cursor
	rst 18h			;d6cf
	ld a,(0411fh)		;d6d0   ; base 0: solo interesa el largo
	or a			;d6d3
	jr nz,input_convierte		;d6d4
	ld a,b			;d6d6   ; cuantas
	ld (0d098h),a		;d6d7   ; a parametros
	ret			;d6da
input_convierte:
	ld de,04146h		;d6db   ; las cifras tecleadas
	ld hl,00000h		;d6de
	xor a			;d6e1
	ld (04122h),a		;d6e2   ; a hay signo menos
input_convierte_una:
	ld a,(de)			;d6e5   ; cada cifra
	cp 02dh		;d6e6   ; hay un menos: el resultado cambiara de signo
	jr nz,input_convierte_cifra		;d6e8
	ld a,001h		;d6ea
	ld (04122h),a		;d6ec   ; a hay signo menos
	jr input_convierte_sig		;d6ef
input_convierte_cifra:
	cp 0ffh		;d6f1
	jr z,input_signo		;d6f3   ; fin de lo tecleado
	push af			;d6f5
	ld bc,(0411fh)		;d6f6   ; lo que hay por la base, mas la cifra, sin mirar si se pasa de 16 bits
	call multiplica		;d6fa   ; por la base
	pop af			;d6fd
	ld c,a			;d6fe
	ld b,000h		;d6ff
	add hl,bc			;d701   ; mas la cifra
input_convierte_sig:
	inc de			;d702
	jr input_convierte_una		;d703
input_signo:
	ld a,(04122h)		;d705   ; hay signo menos
	or a			;d708
	ret z			;d709   ; no lo habia
cambia_signo:
	ld a,h			;d70a   ; complemento a dos
	cpl			;d70b
	ld h,a			;d70c
	ld a,l			;d70d
	cpl			;d70e
	ld l,a			;d70f
	inc hl			;d710   ; y uno mas
	ret			;d711
input_borra:
	ld a,b			;d712
	or a			;d713
	jr z,input_cursor		;d714   ; nada que borrar
	dec de			;d716
	dec b			;d717   ; una cifra menos
	ld a,020h		;d718
	rst 18h			;d71a   ; borra el cursor
	ld a,008h		;d71b
	rst 18h			;d71d   ; y dos atras
	ld a,010h		;d71e
input_borra_2:
	rst 18h			;d720
	jp input_cursor		;d721
multiplica:
	push de			;d724
	ld de,00000h		;d725
	ex de,hl			;d728
	ld a,010h		;d729   ; dieciseis bits
multiplica_bit:
	srl b		;d72b
	rr c		;d72d   ; el bit que toca del segundo
	jr nc,multiplica_dobla		;d72f
	add hl,de			;d731   ; suma
multiplica_dobla:
	sla e		;d732   ; el primero, por dos
	rl d		;d734
	dec a			;d736
	jr nz,multiplica_bit		;d737   ; los dieciseis
	pop de			;d739
	ret			;d73a
divide:
	push de			;d73b
	ld de,00000h		;d73c
	ex de,hl			;d73f
	ld a,010h		;d740
divide_bit:
	rl e		;d742   ; baja el bit siguiente
	rl d		;d744
	adc hl,hl		;d746
	sbc hl,bc		;d748   ; cabe?
	jr nc,divide_guarda		;d74a
	add hl,bc			;d74c   ; no: se repone
divide_guarda:
	ccf			;d74d
	dec a			;d74e
	jr nz,divide_bit		;d74f   ; los dieciseis
	rl e		;d751
	rl d		;d753
	ld (0411ah),hl		;d755   ; el resto, a 0x411A
	ex de,hl			;d758   ; HL, el cociente
	pop de			;d759
	ret			;d75a
multiplica_byte:
	ld l,a			;d75b
	ld b,008h		;d75c
	xor a			;d75e
multiplica_byte_bit:
	srl c		;d75f
	jr nc,multiplica_byte_dobla		;d761
	add a,l			;d763   ; suma
multiplica_byte_dobla:
	sla l		;d764
	djnz multiplica_byte_bit		;d766   ; ocho bits
	ret			;d768
divide_byte:
	ld l,a			;d769
	xor a			;d76a
	ld b,008h		;d76b
divide_byte_bit:
	rl l		;d76d
	adc a,a			;d76f
	sbc a,c			;d770   ; cabe?
	jr nc,divide_byte_guarda		;d771
	add a,c			;d773   ; no: se repone
divide_byte_guarda:
	ccf			;d774
	djnz divide_byte_bit		;d775   ; ocho bits
	rl l		;d777
	ld (0411ah),a		;d779   ; a el resto
	ld a,l			;d77c
	ret			;d77d

; ----------------------------------------------------------------------
; Con la columna en E y la linea en A: HL = bufer de patrones + linea x ancho + columna; 0xD1BA = lo mismo en el de colores, con linea / 8
; ----------------------------------------------------------------------
direccion:
	ld d,000h		;d77e
	push de			;d780
	ld e,a			;d781
	push de			;d782
	ld hl,00000h		;d783
	ld ix,00000h		;d786
	ld a,(0d1b5h)		;d78a   ; ancho del bufer
	ld b,006h		;d78d
direccion_bit:
	rrca			;d78f
	jr nc,direccion_dobla		;d790   ; ese bit del ancho no esta
	add hl,de			;d792   ; suma
direccion_dobla:
	sla e		;d793
	rl d		;d795   ; columna, por dos
	djnz direccion_bit		;d797   ; seis bits: el ancho es menor de 64
	pop de			;d799
	srl e		;d79a   ; linea / 8
	srl e		;d79c
	srl e		;d79e
	ld a,(0d1b5h)		;d7a0   ; anchoBufer
	ld b,006h		;d7a3
direccion_color_bit:
	rrca			;d7a5
	jr nc,direccion_color_dobla		;d7a6
	add ix,de		;d7a8   ; suma
direccion_color_dobla:
	sla e		;d7aa
	rl d		;d7ac
	djnz direccion_color_bit		;d7ae   ; seis bits
	pop bc			;d7b0
	ld de,(0d1b8h)		;d7b1   ; mas el principio del bufer de colores
	add ix,de		;d7b5
	add ix,bc		;d7b7   ; y la columna
	ld (0d1bah),ix		;d7b9   ; a pColorAqui
	ld de,(0d1b6h)		;d7bd   ; y el de patrones
	add hl,de			;d7c1
	add hl,bc			;d7c2   ; y la columna
	ret			;d7c3
pausa:
	or a			;d7c4   ; PAUSE 0 espera una tecla
	jr nz,pausa_veces		;d7c5
espera_tecla_lib:
	push hl			;d7c7
	push bc			;d7c8
	push de			;d7c9
espera_soltar:
	call espera_y_lee		;d7ca
	ld a,(04110h)		;d7cd   ; su letra
	cp 0ffh		;d7d0
	jr nz,espera_soltar		;d7d2   ; primero, que se suelte la que hubiera
espera_pulsar:
	call espera_y_lee		;d7d4
	ld a,(04110h)		;d7d7   ; su letra
	cp 0ffh		;d7da
	jr z,espera_pulsar		;d7dc   ; y luego, que se pulse otra
	pop de			;d7de
	pop bc			;d7df
	pop hl			;d7e0
	ret			;d7e1
pausa_veces:
	ld b,a			;d7e2
pausa_vuelta:
	ld hl,00362h		;d7e3   ; 866 vueltas
pausa_bucle:
	dec hl			;d7e6
	ld a,h			;d7e7
	or l			;d7e8
	jr nz,pausa_bucle		;d7e9   ; unos 27 milisegundos
	djnz pausa_vuelta		;d7eb   ; tantas veces como diga A
	ret			;d7ed
espera_y_lee:
	ld a,005h		;d7ee   ; una pausa corta, contra los rebotes
	call pausa_veces		;d7f0
	call lee_teclado		;d7f3
	jp que_tecla		;d7f6
imprime_byte:
	ld l,a			;d7f9
	ld h,000h		;d7fa

; ----------------------------------------------------------------------
; Los numeros son enteros con signo: del 32768 en adelante salen como negativos
; ----------------------------------------------------------------------
imprime_numero:
	xor a			;d7fc
	ld (04122h),a		;d7fd   ; a hay signo menos
	bit 7,h		;d800   ; negativo?
	jr z,imprime_modo		;d802   ; los dos programas cambian este salto por un jr sin condicion (0x18) para que los puntos salgan sin signo
	ld a,02dh		;d804   ; un menos
	ld (04122h),a		;d806   ; a hay signo menos
	call cambia_signo		;d809   ; y el numero, en positivo
imprime_modo:
	ld a,(0d1b1h)		;d80c   ; como se tratan los ceros de delante
	cp 001h		;d80f
	jr c,imprime_modo_0		;d811   ; modo 0
	jr z,imprime_modo_1		;d813   ; modo 1
	ld bc,cero_es_espacio		;d815
	xor a			;d818
	jr imprime_base		;d819
imprime_modo_0:
	call imprime_menos		;d81b
	ld bc,cero_se_salta		;d81e
	ld a,0c9h		;d821   ; un ret: el signo ya ha salido
	jr imprime_base		;d823
imprime_modo_1:
	ld bc,cero_se_imprime		;d825
	xor a			;d828
imprime_base:
	ld (0411ch),bc		;d829   ; a la rutina que decide
	ld (0411eh),a		;d82d   ; a cifras que caben, o 0xC9 al imprimir
	ld a,(0d1b2h)		;d830   ; en hexadecimal?
	or a			;d833
	jr z,imprime_decimal		;d834   ; no
	ld a,h			;d836
	call nibble_alto		;d837   ; cuatro cifras hexadecimales
	call imprime_cifra		;d83a
	ld a,h			;d83d
	call nibble_bajo		;d83e
	call imprime_cifra		;d841
	ld a,l			;d844
	call nibble_alto		;d845
	call imprime_cifra		;d848
	ld a,l			;d84b
	call nibble_bajo		;d84c
	jr imprime_unidades		;d84f
imprime_decimal:
	ld de,0d8f0h		;d851   ; restando 10000, 1000, 100 y 10
	call cifra_decimal		;d854
	ld de,0fc18h		;d857
	call cifra_decimal		;d85a
	ld de,0ff9ch		;d85d
	call cifra_decimal		;d860
	ld de,0fff6h		;d863
	call cifra_decimal		;d866
	ld a,l			;d869   ; las unidades
	add a,030h		;d86a
imprime_unidades:
	rst 18h			;d86c   ; la ultima cifra sale siempre
	ld a,(0411eh)		;d86d   ; cifras que caben, o 0xC9 al imprimir
	or a			;d870
	ret nz			;d871   ; el signo ya ha salido
imprime_menos:
	ld a,(04122h)		;d872   ; hay signo menos
	or a			;d875
	ret z			;d876   ; no hay signo
	rst 18h			;d877
	ret			;d878
cifra_decimal:
	ld c,02fh		;d879   ; una antes del 0
cifra_decimal_resta:
	inc c			;d87b
	add hl,de			;d87c   ; resta
	jr c,cifra_decimal_resta		;d87d   ; cabe otra vez
	ex de,hl			;d87f
	ld a,d			;d880
	call cambia_signo		;d881
	cpl			;d884
	add hl,de			;d885   ; repone lo restado de mas
	ld d,a			;d886
	ld a,c			;d887   ; la cifra
imprime_cifra:
	push hl			;d888
	ld hl,(0411ch)		;d889   ; la rutina que decide
	jp (hl)			;d88c   ; a 0xD88D, 0xD89A o 0xD89D, segun lo que haya que hacer con los ceros
cero_se_salta:
	pop hl			;d88d
	cp 030h		;d88e
	ret z			;d890   ; un cero de delante: nada
primera_cifra:
	ld bc,cero_se_imprime		;d891   ; desde ahora se imprimen todas
	ld (0411ch),bc		;d894   ; a la rutina que decide
	rst 18h			;d898
	ret			;d899
cero_se_imprime:
	pop hl			;d89a
	rst 18h			;d89b
	ret			;d89c
cero_es_espacio:
	pop hl			;d89d
	cp 030h		;d89e
	jr nz,primera_cifra		;d8a0   ; cifra distinta de cero
	ld a,020h		;d8a2
	rst 18h			;d8a4
	ret			;d8a5
nibble_alto:
	and 0f0h		;d8a6
	rra			;d8a8
	rra			;d8a9
	rra			;d8aa
	rra			;d8ab
nibble_a_letra:
	add a,030h		;d8ac
	cp 03ah		;d8ae
	ret c			;d8b0   ; 0 a 9
	add a,007h		;d8b1   ; A a F
	ret			;d8b3
nibble_bajo:
	and 00fh		;d8b4
	jr nibble_a_letra		;d8b6
imprime_texto:
	pop hl			;d8b8   ; el texto va detras del call
	ld a,(hl)			;d8b9
	inc hl			;d8ba
	push hl			;d8bb   ; la direccion de vuelta, detras del texto
	or a			;d8bc   ; el 0 lo acaba y se sigue por ahi
	ret z			;d8bd   ; se acabo el texto
	rst 18h			;d8be   ; letra a letra
	jr imprime_texto		;d8bf
color_de_letra_vram:
	ld a,l			;d8c1
	di			;d8c2
	out (099h),a		;d8c3
	ld a,h			;d8c5
	add a,020h		;d8c6   ; 0x2000 mas arriba, los colores
	out (099h),a		;d8c8   ; direccion
	ei			;d8ca
	ld de,0d1bch		;d8cb   ; colorLetras
	ld b,008h		;d8ce
color_de_letra_linea:
	ld a,(de)			;d8d0
	out (098h),a		;d8d1   ; ocho veces
	nop			;d8d3
	djnz color_de_letra_linea		;d8d4
	ret			;d8d6
color_de_letra_bufer:
	ld hl,(0d1bah)		;d8d7   ; pColorAqui
	ld a,(0d1bch)		;d8da   ; colorLetras
	ld (hl),a			;d8dd
	ret			;d8de

; ----------------------------------------------------------------------
; ===== PINTAR UNA LETRA ===== Aqui llega el rst 0x18 por el gancho de la BIOS (0xFEE4)
; ----------------------------------------------------------------------
gancho_de_letra:
	push bc			;d8df
	push de			;d8e0
	push hl			;d8e1
	call pinta_letra		;d8e2   ; la pinta
	pop hl			;d8e5
	pop de			;d8e6
	pop bc			;d8e7
	pop af			;d8e8   ; tira las dos direcciones de la BIOS y no vuelve a ella
	pop af			;d8e9
	ret			;d8ea
pinta_letra:
	cp 020h		;d8eb   ; los codigos de control
	jr nc,pinta_letra_normal		;d8ed   ; no es de control
	cp 00dh		;d8ef
	jp z,linea_nueva		;d8f1   ; 13: linea nueva
	cp 008h		;d8f4
	jp z,atras		;d8f6   ; 8: atras
	cp 009h		;d8f9
	jp z,tabulador		;d8fb   ; 9: tabulador
	cp 010h		;d8fe
	jp z,borra_letra		;d900   ; 16: borra
pinta_letra_normal:
	ld l,a			;d903
	ld h,000h		;d904
	add hl,hl			;d906   ; ocho bytes por letra
	add hl,hl			;d907
	add hl,hl			;d908
	ld de,(0d1cch)		;d909   ; pLetras
	add hl,de			;d90d   ; HL, su dibujo
	ld a,(0d1b4h)		;d90e   ; a la pantalla o al bufer?
	or a			;d911
	jr nz,pinta_letra_bufer		;d912   ; al bufer
	ex de,hl			;d914
	ld a,(04103h)		;d915   ; columna x 8
	rlca			;d918
	rlca			;d919
	rlca			;d91a
	ld l,a			;d91b
	di			;d91c
	out (099h),a		;d91d
	ld a,(04102h)		;d91f   ; la fila es el byte alto
	or 040h		;d922   ; bit 6: escribir
	ld h,a			;d924
	out (099h),a		;d925
	ei			;d927
	ld b,008h		;d928
pinta_letra_vram:
	ld a,(de)			;d92a
	out (098h),a		;d92b   ; ocho lineas
	inc de			;d92d
	djnz pinta_letra_vram		;d92e
	call color_de_letra_vram		;d930   ; y su color
	jr avanza_cursor		;d933
pinta_letra_bufer:
	push hl			;d935
	ld a,(04103h)		;d936   ; columna del cursor
	ld e,a			;d939
	ld a,(04102h)		;d93a   ; fila del cursor
	rlca			;d93d
	rlca			;d93e
	rlca			;d93f
	call direccion		;d940   ; HL, su sitio en el bufer
	ld a,(0d1b5h)		;d943   ; anchoBufer
	ld e,a			;d946
	ld d,000h		;d947
	pop ix		;d949
	ld b,008h		;d94b
pinta_letra_linea:
	ld a,(ix+000h)		;d94d   ; una linea
	nop			;d950
	ld (hl),a			;d951
	inc ix		;d952
	add hl,de			;d954   ; a la linea de abajo
	djnz pinta_letra_linea		;d955
	call color_de_letra_bufer		;d957   ; y su color
avanza_cursor:
	ld a,(04103h)		;d95a   ; columna del cursor
	inc a			;d95d
	ld hl,0d1b5h		;d95e   ; pasa de la ultima columna?
	cp (hl)			;d961
	jr c,pone_columna		;d962   ; no
linea_nueva:
	xor a			;d964
	ld (04103h),a		;d965   ; a columna del cursor
	ld a,(04102h)		;d968   ; fila del cursor
	inc a			;d96b
	cp 018h		;d96c
	jr c,pone_fila		;d96e   ; no ha llegado abajo
	xor a			;d970   ; vuelve arriba del todo
pone_fila:
	ld (04102h),a		;d971   ; a fila del cursor
	ret			;d974
pone_columna:
	ld (04103h),a		;d975   ; a columna del cursor
	ret			;d978
atras:
	ld a,(04103h)		;d979   ; columna del cursor
	or a			;d97c
	jr nz,atras_una		;d97d   ; dentro de la linea
	ld a,(0d1b5h)		;d97f   ; anchoBufer
	dec a			;d982
	ld (04103h),a		;d983   ; a columna del cursor
	ld a,(04102h)		;d986   ; fila del cursor
	or a			;d989
	jr nz,sube_una		;d98a   ; hay linea encima
	ld a,017h		;d98c   ; la ultima
	jr pone_fila		;d98e
atras_una:
	dec a			;d990
	jr pone_columna		;d991
sube_una:
	dec a			;d993
	jr pone_fila		;d994
tabulador:
	ld a,(04103h)		;d996   ; columna del cursor
	or a			;d999
	ret z			;d99a
	ld b,a			;d99b
	ld a,(0d1b3h)		;d99c   ; anchoTab
	ld c,a			;d99f
tabulador_salta:
	cp b			;d9a0
	jr nc,pone_columna		;d9a1   ; el siguiente multiplo
	add a,c			;d9a3
	ld hl,0d1b5h		;d9a4   ; anchoBufer
	cp (hl)			;d9a7
	jr c,tabulador_salta		;d9a8
	jr linea_nueva		;d9aa
borra_letra:
	call atras		;d9ac   ; atras
	ld a,020h		;d9af
	call pinta_letra		;d9b1   ; un espacio encima
	jr atras		;d9b4   ; y atras otra vez

; ----------------------------------------------------------------------
; DATOS resto_d9b6: Un byte a 0xFF
;   0xd9b6..0xd9b7  (1 bytes)
DATA_resto_d9b6:
	defb 0ffh	; d9b6

; ----------------------------------------------------------------------
; DATOS cargador_serie: Restos de otro programa, sin camino de llegada: un
;   cargador que recibe ficheros por el puerto serie. Busca el RS-232 con la
;   BIOS extendida (call 0xFFCA con D = 8) y lee de el octetos: direccion,
;   largo y datos
;   0xd9b7..0xdaca  (275 bytes)
DATA_cargador_serie:
	defb 0c3h,0d3h,0d9h,000h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,038h	; d9b7  ...............8
	defb 04eh,031h,04eh,048h,04eh,04eh,04eh,080h,025h,080h,025h,000h,0edh,073h,0bdh,0d9h	; d9c7  N1NHNNN.%.%..s..
	defb 0afh,032h,0bch,0d9h,0cdh,027h,0dah,0cdh,01eh,0dah,0b1h,028h,021h,0c5h,0cdh,01eh	; d9d7  .2...'.....(!...
	defb 0dah,0c5h,0e1h,0c1h,03ah,0bch,0d9h,0b7h,020h,008h,03eh,001h,032h,0bch,0d9h,022h	; d9e7  ....:... .>.2.."
	defb 0bfh,0d9h,0cdh,0b0h,0dah,077h,023h,00bh,078h,0b1h,020h,0f6h,018h,0d9h,0ddh,021h	; d9f7  .....w#.x. ....!
	defb 012h,000h,0cdh,0b4h,0dah,03ah,0bch,0d9h,047h,03ah,0bbh,0d9h,0a0h,028h,056h,0edh	; da07  .....:..G:...(V.
	defb 07bh,0bdh,0d9h,02ah,0bfh,0d9h,0e9h,0cdh,0b0h,0dah,04fh,0cdh,0b0h,0dah,047h,0c9h	; da17  {..*......O...G.
	defb 021h,0c3h,0d9h,07ch,007h,007h,0e6h,003h,047h,0cdh,082h,0dah,032h,0c1h,0d9h,047h	; da27  !..|....G...2..G
	defb 021h,0c2h,0d9h,016h,008h,01eh,000h,0e5h,0cdh,0cah,0ffh,0d1h,0afh,0edh,052h,020h	; da37  !.............R 
	defb 004h,03eh,001h,018h,018h,0cdh,053h,0dah,0cdh,06fh,0dah,0c9h,021h,0c6h,0d9h,03ah	; da47  .>....S..o..!..:
	defb 0c1h,0d9h,047h,0ddh,021h,003h,000h,0cdh,0b4h,0dah,0d0h,03eh,002h,032h,016h,041h	; da57  ..G.!......>.2.A
	defb 0edh,07bh,0bdh,0d9h,0c9h,0afh,018h,0f5h,021h,075h,0f9h,00eh,0a0h,01eh,004h,0ddh	; da67  .{......!u......
	defb 021h,006h,000h,0cdh,0b4h,0dah,0d0h,03eh,003h,018h,0e2h,0cdh,038h,001h,004h,0c5h	; da77  !......>....8...
	defb 005h,028h,004h,00fh,00fh,018h,0f9h,0e6h,003h,05fh,016h,000h,021h,0c1h,0fch,019h	; da87  .(......._..!...
	defb 05fh,07eh,0e6h,080h,0b3h,05fh,023h,023h,023h,023h,07eh,0c1h,005h,028h,004h,00fh	; da97  _~..._####~..(..
	defb 00fh,018h,0f9h,007h,007h,0e6h,00ch,0b3h,0c9h,0ddh,021h,00ch,000h,0f5h,0d5h,03ah	; daa7  ..........!....:
	defb 0c2h,0d9h,0f5h,0fdh,0e1h,0edh,05bh,0c3h,0d9h,0ddh,019h,0d1h,0f1h,0cdh,01ch,000h	; dab7  ......[.........
	defb 0fbh,0c9h,0bbh	; dac7

; ----------------------------------------------------------------------
; DATOS cancionLista: La cancion, en trozos de cuatro palabras: las melodias
;   de los tres canales y los volumenes; 0xFFFF acaba. El canal B va siempre
;   vacio: es el de los efectos
;   0xdaca..0xdb6a  (160 bytes)
DATA_cancionLista:
	defw 0dbe5h,00000h,0dc90h,0dd14h	; daca  -> 0xdbe5 0x0000 0xdc90 DATA_cancionVolumenes
	defw 0dbe5h,00000h,0dcb1h,0dd14h	; dad2  -> 0xdbe5 0x0000 0xdcb1 DATA_cancionVolumenes
	defw 0dbe5h,00000h,0dcd2h,0dd14h	; dada  -> 0xdbe5 0x0000 0xdcd2 DATA_cancionVolumenes
	defw 0db6ah,00000h,0dc06h,0dd14h	; dae2  -> DATA_cancionMelodias 0x0000 0xdc06 DATA_cancionVolumenes
	defw 0db6ah,00000h,0dc06h,0dd14h	; daea  -> DATA_cancionMelodias 0x0000 0xdc06 DATA_cancionVolumenes
	defw 0db6ah,00000h,0dc06h,0dd14h	; daf2  -> DATA_cancionMelodias 0x0000 0xdc06 DATA_cancionVolumenes
	defw 0db6ah,00000h,0dc06h,0dd14h	; dafa  -> DATA_cancionMelodias 0x0000 0xdc06 DATA_cancionVolumenes
	defw 0db8bh,00000h,0dc27h,0dd14h	; db02  -> 0xdb8b 0x0000 0xdc27 DATA_cancionVolumenes
	defw 0db8bh,00000h,0dc27h,0dd14h	; db0a  -> 0xdb8b 0x0000 0xdc27 DATA_cancionVolumenes
	defw 0db8bh,00000h,0dc27h,0dd14h	; db12  -> 0xdb8b 0x0000 0xdc27 DATA_cancionVolumenes
	defw 0dbach,00000h,0dc48h,0dd14h	; db1a  -> 0xdbac 0x0000 0xdc48 DATA_cancionVolumenes
	defw 0db6ah,00000h,0dc06h,0dd14h	; db22  -> DATA_cancionMelodias 0x0000 0xdc06 DATA_cancionVolumenes
	defw 0db6ah,00000h,0dc06h,0dd14h	; db2a  -> DATA_cancionMelodias 0x0000 0xdc06 DATA_cancionVolumenes
	defw 0db6ah,00000h,0dc06h,0dd14h	; db32  -> DATA_cancionMelodias 0x0000 0xdc06 DATA_cancionVolumenes
	defw 0db6ah,00000h,0dc06h,0dd14h	; db3a  -> DATA_cancionMelodias 0x0000 0xdc06 DATA_cancionVolumenes
	defw 0db8bh,00000h,0dc27h,0dd14h	; db42  -> 0xdb8b 0x0000 0xdc27 DATA_cancionVolumenes
	defw 0db8bh,00000h,0dc27h,0dd14h	; db4a  -> 0xdb8b 0x0000 0xdc27 DATA_cancionVolumenes
	defw 0db8bh,00000h,0dc27h,0dd14h	; db52  -> 0xdb8b 0x0000 0xdc27 DATA_cancionVolumenes
	defw 0dbach,00000h,0dc48h,0dd14h	; db5a  -> 0xdbac 0x0000 0xdc48 DATA_cancionVolumenes
	defw 0ffffh,0ffffh,0ffffh,0ffffh	; db62

; ----------------------------------------------------------------------
; DATOS cancionMelodias: Las melodias: periodo (dos bytes) y cuadros de cada
;   nota; 0xFF acaba
;   0xdb6a..0xdd14  (426 bytes)
DATA_cancionMelodias:
	defb 00ch,08eh,000h	; db6a
	defb 006h,08eh,000h	; db6d
	defb 00ch,08eh,000h	; db70
	defb 006h,08eh,000h	; db73
	defb 00ch,08eh,000h	; db76
	defb 006h,08eh,000h	; db79
	defb 006h,077h,000h	; db7c
	defb 006h,07fh,000h	; db7f
	defb 006h,086h,000h	; db82
	defb 006h,000h,000h	; db85
	defb 0ffh,000h,000h	; db88
	defb 00ch,0d5h,000h	; db8b
	defb 006h,0d5h,000h	; db8e
	defb 00ch,0d5h,000h	; db91
	defb 006h,0d5h,000h	; db94
	defb 00ch,0d5h,000h	; db97
	defb 006h,0d5h,000h	; db9a
	defb 006h,0d5h,000h	; db9d
	defb 006h,0d5h,000h	; dba0
	defb 006h,0d5h,000h	; dba3
	defb 006h,000h,000h	; dba6
	defb 0ffh,000h,000h	; dba9
	defb 006h,04bh,000h	; dbac
	defb 006h,050h,000h	; dbaf
	defb 006h,054h,000h	; dbb2
	defb 006h,059h,000h	; dbb5
	defb 006h,054h,000h	; dbb8
	defb 006h,050h,000h	; dbbb
	defb 006h,000h,000h	; dbbe
	defb 0ffh,000h,000h	; dbc1
	defb 006h,012h,000h	; dbc4
	defb 006h,012h,000h	; dbc7
	defb 006h,012h,000h	; dbca
	defb 00ch,012h,000h	; dbcd
	defb 00ch,012h,000h	; dbd0
	defb 00ch,012h,000h	; dbd3
	defb 006h,012h,000h	; dbd6
	defb 006h,012h,000h	; dbd9
	defb 006h,012h,000h	; dbdc
	defb 006h,000h,000h	; dbdf
	defb 0ffh,000h,000h	; dbe2
	defb 006h,024h,000h	; dbe5
	defb 006h,024h,000h	; dbe8
	defb 006h,024h,000h	; dbeb
	defb 00ch,024h,000h	; dbee
	defb 00ch,024h,000h	; dbf1
	defb 00ch,024h,000h	; dbf4
	defb 006h,024h,000h	; dbf7
	defb 006h,024h,000h	; dbfa
	defb 006h,024h,000h	; dbfd
	defb 006h,000h,000h	; dc00
	defb 0ffh,000h,000h	; dc03
	defb 00ch,047h,000h	; dc06
	defb 006h,047h,000h	; dc09
	defb 00ch,047h,000h	; dc0c
	defb 006h,047h,000h	; dc0f
	defb 00ch,047h,000h	; dc12
	defb 006h,047h,000h	; dc15
	defb 006h,047h,000h	; dc18
	defb 006h,047h,000h	; dc1b
	defb 006h,047h,000h	; dc1e
	defb 006h,000h,000h	; dc21
	defb 0ffh,000h,000h	; dc24
	defb 00ch,06ah,000h	; dc27
	defb 006h,06ah,000h	; dc2a
	defb 00ch,06ah,000h	; dc2d
	defb 006h,06ah,000h	; dc30
	defb 00ch,06ah,000h	; dc33
	defb 006h,06ah,000h	; dc36
	defb 006h,059h,000h	; dc39
	defb 006h,05fh,000h	; dc3c
	defb 006h,064h,000h	; dc3f
	defb 006h,000h,000h	; dc42
	defb 0ffh,000h,000h	; dc45
	defb 006h,000h,000h	; dc48
	defb 006h,000h,000h	; dc4b
	defb 006h,000h,000h	; dc4e
	defb 006h,000h,000h	; dc51
	defb 006h,000h,000h	; dc54
	defb 006h,000h,000h	; dc57
	defb 006h,000h,000h	; dc5a
	defb 006h,000h,000h	; dc5d
	defb 006h,000h,000h	; dc60
	defb 006h,000h,000h	; dc63
	defb 006h,000h,000h	; dc66
	defb 006h,000h,000h	; dc69
	defb 0ffh,000h,000h	; dc6c
	defb 006h,047h,000h	; dc6f
	defb 006h,047h,000h	; dc72
	defb 006h,047h,000h	; dc75
	defb 00ch,047h,000h	; dc78
	defb 00ch,047h,000h	; dc7b
	defb 00ch,047h,000h	; dc7e
	defb 006h,047h,000h	; dc81
	defb 006h,047h,000h	; dc84
	defb 006h,047h,000h	; dc87
	defb 006h,000h,000h	; dc8a
	defb 0ffh,000h,000h	; dc8d
	defb 006h,050h,000h	; dc90
	defb 006h,050h,000h	; dc93
	defb 006h,050h,000h	; dc96
	defb 00ch,050h,000h	; dc99
	defb 00ch,050h,000h	; dc9c
	defb 00ch,050h,000h	; dc9f
	defb 006h,050h,000h	; dca2
	defb 006h,050h,000h	; dca5
	defb 006h,050h,000h	; dca8
	defb 006h,000h,000h	; dcab
	defb 0ffh,000h,000h	; dcae
	defb 006h,059h,000h	; dcb1
	defb 006h,059h,000h	; dcb4
	defb 006h,059h,000h	; dcb7
	defb 00ch,059h,000h	; dcba
	defb 00ch,059h,000h	; dcbd
	defb 00ch,059h,000h	; dcc0
	defb 006h,059h,000h	; dcc3
	defb 006h,059h,000h	; dcc6
	defb 006h,059h,000h	; dcc9
	defb 006h,000h,000h	; dccc
	defb 0ffh,000h,000h	; dccf
	defb 006h,05fh,000h	; dcd2
	defb 006h,05fh,000h	; dcd5
	defb 006h,05fh,000h	; dcd8
	defb 00ch,05fh,000h	; dcdb
	defb 00ch,05fh,000h	; dcde
	defb 00ch,05fh,000h	; dce1
	defb 006h,05fh,000h	; dce4
	defb 006h,05fh,000h	; dce7
	defb 006h,05fh,000h	; dcea
	defb 006h,000h,000h	; dced
	defb 0ffh,000h,000h	; dcf0
	defb 006h,000h,000h	; dcf3
	defb 006h,000h,000h	; dcf6
	defb 006h,000h,000h	; dcf9
	defb 00ch,000h,000h	; dcfc
	defb 00ch,000h,000h	; dcff
	defb 00ch,000h,000h	; dd02
	defb 006h,000h,000h	; dd05
	defb 006h,000h,000h	; dd08
	defb 006h,000h,000h	; dd0b
	defb 006h,000h,000h	; dd0e
	defb 0ffh,000h,000h	; dd11

; ----------------------------------------------------------------------
; DATOS cancionVolumenes: Las envolventes de volumen de los tres canales, diez
;   bytes cada una; lo que sobra, a cero
;   0xdd14..0xdd36  (34 bytes)
DATA_cancionVolumenes:
	defb 00fh,008h,00eh,008h,00dh,008h,00ch,008h,00bh,008h	; dd14  ..........
	defb 00fh,009h,00eh,008h,00dh,007h,00ch,006h,00bh,005h	; dd1e  ..........
	defb 00fh,00eh,00dh,00ch,00bh,00ah,009h,008h,007h,006h	; dd28  ..........
	defb 000h,000h,000h,000h	; dd32

; ----------------------------------------------------------------------
; DATOS efectosDatos: Diez efectos: cuadros de espera por paso y, en cada
;   paso, volumen, ruido y periodo; 0xFF acaba. Los de 0xDD84 y 0xDD8E no los
;   pide nadie
;   0xdd36..0xddee  (184 bytes)
DATA_efectosDatos:
	defb 001h,0a0h,067h,0a0h,067h,090h,068h,090h,068h,080h,069h,080h,069h,070h,06ah,070h	; dd36  ..g.g.h.h.i.ipjp
	defb 06ah,060h,06bh,060h,06bh,050h,06ch,050h,06ch,040h,06dh,040h,06dh,030h,06eh,030h	; dd46  j`k`kPlPl@m@m0n0
	defb 06eh,0ffh,001h,0f4h,000h,0a4h,000h,0ffh,003h,0a5h,02ch,0f5h,02ch,0f5h,02ch,0f5h	; dd56  n.........,.,.,.
	defb 02ch,0c5h,05eh,095h,090h,065h,0c2h,035h,0f4h,006h,026h,0ffh,002h,0f4h,03ch,0d4h	; dd66  ,.^..e.5..&...<.
	defb 037h,0b4h,032h,094h,02dh,074h,028h,054h,023h,034h,01eh,014h,019h,0ffh,002h,0f4h	; dd76  7.2.-t(T#4......
	defb 03ch,0f4h,037h,0f4h,032h,0f4h,02dh,0ffh,000h,0c4h,001h,0ffh,000h,0f0h,064h,0c0h	; dd86  <.7.2.-.......d.
	defb 064h,090h,064h,060h,064h,090h,064h,0c0h,064h,090h,064h,060h,064h,030h,064h,060h	; dd96  d.d`d.d.d.d`d0d`
	defb 064h,090h,064h,060h,064h,030h,064h,000h,064h,030h,064h,060h,064h,030h,064h,000h	; dda6  d.d`d0d.d0d`d0d.
	defb 064h,030h,064h,000h,064h,0ffh,001h,0c0h,01bh,090h,01ch,060h,01eh,0ffh,001h,054h	; ddb6  d0d.d......`...T
	defb 0c8h,084h,0e6h,0b5h,004h,0e5h,022h,0e5h,040h,0e5h,05eh,0b5h,040h,085h,022h,055h	; ddc6  ......".@.^.@."U
	defb 004h,0ffh,002h,0e5h,090h,0f5h,0f4h,0e5h,0d6h,0d5h,0b8h,0c5h,09ah,0b5h,07ch,0a5h	; ddd6  ..............|.
	defb 05eh,095h,040h,085h,022h,075h,06ch,0ffh	; dde6  ^.@."ul.

; ----------------------------------------------------------------------
; DATOS resto_ddee: Restos del cargador serie de 0xD9B7: la funcion de la
;   ranura, repetida
;   0xddee..0xde12  (36 bytes)
DATA_resto_ddee:
	defb 028h,004h,00fh,00fh,018h,0f9h,0e6h,003h,05fh,016h,000h,021h,0c1h,0fch,019h,05fh	; ddee  (......._..!..._
	defb 07eh,0e6h,080h,0b3h,05fh,023h,023h,023h,023h,07eh,0c1h,005h,028h,004h,00fh,00fh	; ddfe  ~..._####~..(...
	defb 018h,0f9h,007h,007h	; de0e

; ----------------------------------------------------------------------
; DATOS resto_de12: Un byte sin uso: las teclas se leen con indice de 1 a 8
;   0xde12..0xde13  (1 bytes)
DATA_resto_de12:
	defb 025h	; de12

; ----------------------------------------------------------------------
; DATOS teclasDatos: Las ocho teclas (fila x 8 + bit): derecha, izquierda,
;   arriba, fuego 1, abajo, fuego 2, reiniciar y pausa
;   0xde13..0xde1b  (8 bytes)
DATA_teclasDatos:
	defb 025h,024h,026h,033h,016h,040h,009h,000h	; de13  %$&3.@..

; ----------------------------------------------------------------------
; DATOS resto_de1b: El final del fichero
;   0xde1b..0xde1d  (2 bytes)
DATA_resto_de1b:
	defb 0b0h,0c3h	; de1b
