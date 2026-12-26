; ==========================================================================
; ARMY MOVES - MSX (Dinamic) - lleva los datos a la RAM de la pagina 1 (fichero grppe, igual en las dos caras)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x09024


; ======================================================================
; CODIGO 0x9024..0x9027  (3 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== DE LA CINTA A LA RAM DE LA PAGINA 1 =====
; Otro programa del mismo compilador, de una sola linea: copia lo que lleva detras (0x9088-0xCF36) a 0x4150-0x7FFE. La biblioteca
; que llama (0xD358, 0xD178) es la que trajo la pantalla de carga. La pagina 1 vuelve luego a ser el BASIC, pero la RAM guarda lo copiado.
; ----------------------------------------------------------------------
inicio:
	jp copia_datos		;9024   ; BLOAD"cas:",R entra por aqui

; ----------------------------------------------------------------------
; DATOS entrada_basic: Seis bytes que deja el compilador: call 0x9088 / jp
;   0xD178. No los ejecuta nadie
;   0x9027..0x902d  (6 bytes)
DATA_entrada_basic:
	defb 0cdh,088h,090h,0c3h,078h,0d1h	; 9027

; ======================================================================
; CODIGO 0x902d..0x903f  (18 bytes)
; ======================================================================


copia_datos:
	call 0d358h		;902d   ; busca la RAM, la pone en la pagina 1 y arranca la interrupcion. Antes, el cargador ha puesto un ret en 0xD4CA para que no borre la pantalla
	ld hl,04150h		;9030   ; el destino
	ex de,hl			;9033
	ld hl,09088h		;9034   ; los datos, detras de este programa
	ld bc,03eafh		;9037   ; 16.047 bytes: hasta 0x7FFE
	ldir		;903a   ; los copia
	jp 0d178h		;903c   ; devuelve la ROM del BASIC y vuelve al cargador

; ----------------------------------------------------------------------
; DATOS salida_basic: Otro jp 0xD178, el del final del programa
;   0x903f..0x9042  (3 bytes)
DATA_salida_basic:
	defb 0c3h,078h,0d1h	; 903f

; ----------------------------------------------------------------------
; DATOS relleno: Setenta ceros
;   0x9042..0x9088  (70 bytes)
DATA_relleno:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9042  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9052  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9062  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh	; 9072  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9082
