; ==========================================================================
; ARMY MOVES - MSX (Dinamic) - la pantalla de carga (fichero screen, igual en las dos caras)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0b3b0


; ----------------------------------------------------------------------
; DATOS dibujo: 6.144 bytes: los 256 x 192 puntos, ya en el orden de la VRAM
;   (ocho bytes por caracter)
;   0xb3b0..0xcbb0  (6144 bytes)

; ----------------------------------------------------------------------
; ===== LA PANTALLA DE CARGA =====
; ----------------------------------------------------------------------
DATA_dibujo:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b3b0  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b3b8  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b3c0  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b3c8  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b3d0  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b3d8  ........
	defb 0ffh,0fch,0fbh,0f7h,0efh,0cdh,0cfh,09fh	; b3e0  ........
	defb 0ffh,03fh,09fh,09fh,05fh,08fh,08fh,0cfh	; b3e8  .?.._...
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b3f0  ........
	defb 0ffh,0ffh,0ffh,0ffh,0feh,0feh,0feh,0fch	; b3f8  ........
	defb 09ch,03ch,038h,038h,07dh,07fh,073h,0f2h	; b400  .<88}.s.
	defb 047h,08fh,08fh,09fh,01fh,0dfh,0bfh,03fh	; b408  G......?
	defb 0ffh,0feh,0f9h,0f3h,0e7h,0e6h,0ceh,0ceh	; b410  ........
	defb 0ffh,01fh,01fh,00fh,00fh,00fh,00fh,00fh	; b418  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b420  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b428  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b430  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b438  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b440  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b448  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b450  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b458  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b460  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b468  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b470  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b478  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b480  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b488  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b490  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b498  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b4a0  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b4a8  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b4b0  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b4b8  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b4c0  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b4c8  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b4d0  ........
	defb 0ffh,0ffh,0ffh,0ffh,0feh,0feh,0feh,0fch	; b4d8  ........
	defb 09fh,03eh,03ch,03ah,074h,078h,070h,0e9h	; b4e0  .><:txp.
	defb 07fh,02fh,04fh,05fh,0dfh,09fh,09fh,0bfh	; b4e8  ./O_....
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b4f0  ........
	defb 0fch,0fch,0f9h,0f9h,0f9h,0f3h,0f3h,0f3h	; b4f8  ........
	defb 0e2h,0e2h,0e4h,0c4h,0c4h,0c8h,088h,089h	; b500  ........
	defb 03fh,07fh,07fh,07fh,0ffh,0ffh,0ffh,0feh	; b508  ?.......
	defb 0cfh,09fh,09fh,09ch,038h,038h,032h,072h	; b510  ....882r
	defb 00fh,0afh,0dfh,01fh,03fh,03fh,03fh,07fh	; b518  ....???.
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b520  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b528  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b530  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b538  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b540  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b548  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b550  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b558  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b560  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b568  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b570  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b578  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b580  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b588  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b590  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b598  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b5a0  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b5a8  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b5b0  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b5b8  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b5c0  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b5c8  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b5d0  ........
	defb 0fch,0fch,0f9h,0f9h,0f9h,0f3h,0f3h,0f3h	; b5d8  ........
	defb 0f1h,0e9h,0d3h,0e2h,0d2h,0a6h,0c4h,0a4h	; b5e0  ........
	defb 03fh,03fh,07fh,07fh,07fh,0ffh,0ffh,0ffh	; b5e8  ??......
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b5f0  ........
	defb 0ffh,0efh,0efh,0efh,0dfh,0cfh,08fh,097h	; b5f8  ........
	defb 091h,011h,093h,003h,083h,007h,087h,08fh	; b600  ........
	defb 0feh,0feh,0fch,0fch,0fch,0f9h,0f9h,0f9h	; b608  ........
	defb 064h,064h,0e4h,0c8h,0c8h,0c9h,091h,091h	; b610  dd......
	defb 07fh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b618  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b620  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b628  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0d3h	; b630  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b638  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b640  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b648  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b650  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b658  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b660  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b668  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b670  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b678  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b680  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b688  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b690  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b698  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b6a0  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b6a8  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b6b0  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b6b8  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b6c0  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b6c8  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b6d0  ........
	defb 0efh,0efh,0efh,0dfh,0cfh,0c7h,08bh,095h	; b6d8  ........
	defb 04dh,089h,059h,08bh,043h,083h,007h,087h	; b6e0  M.Y.C...
	defb 0ffh,0ffh,0ffh,0fch,0fbh,0f6h,0f6h,0edh	; b6e8  ........
	defb 0ffh,0ffh,00fh,0f7h,00bh,005h,002h,0e2h	; b6f0  ........
	defb 08ch,014h,028h,018h,028h,050h,030h,050h	; b6f8  ..(.(P0P
	defb 077h,007h,00fh,00dh,00ah,03ah,012h,05ah	; b700  w....:.Z
	defb 0f9h,0f3h,0f3h,0f3h,0e7h,0e7h,0f3h,0f9h	; b708  ........
	defb 093h,023h,023h,006h,0c5h,0e5h,0cbh,0cbh	; b710  .##.....
	defb 08fh,0f7h,00bh,005h,0e2h,0f2h,0fah,0fah	; b718  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b720  ........
	defb 0feh,0f4h,0efh,0f7h,0d9h,0a7h,0c7h,0dch	; b728  ........
	defb 011h,008h,088h,0dbh,0ffh,0e2h,000h,01ch	; b730  ........
	defb 03fh,09fh,0dfh,0efh,0b7h,08bh,047h,041h	; b738  ?.....GA
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b740  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b748  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b750  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b758  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b760  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b768  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b770  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b778  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b780  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b788  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b790  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b798  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b7a0  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b7a8  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b7b0  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b7b8  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b7c0  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b7c8  ........
	defb 0ffh,0ffh,0ffh,0ffh,0feh,0feh,0feh,0feh	; b7d0  ........
	defb 0b8h,03ch,02ah,070h,07ch,054h,038h,058h	; b7d8  .<*p|T8X
	defb 07fh,00fh,00fh,00fh,01fh,03fh,05fh,0bfh	; b7e0  .....?_.
	defb 0efh,0e7h,0c7h,0d9h,0cdh,09eh,0bdh,09ch	; b7e8  ........
	defb 0f9h,0fdh,0fdh,0fdh,0f9h,063h,08dh,073h	; b7f0  .....c.s
	defb 0a0h,061h,0a4h,043h,080h,001h,080h,001h	; b7f8  .a.C....
	defb 0feh,0feh,0feh,0f9h,087h,0f9h,0c1h,0e3h	; b800  ........
	defb 0cfh,0c1h,0c1h,082h,081h,080h,001h,080h	; b808  ........
	defb 0fah,0f2h,0f1h,0f2h,0e5h,0e2h,0f5h,0fah	; b810  ........
	defb 0f5h,075h,00bh,0f3h,047h,087h,00fh,03fh	; b818  .u..G..?
	defb 0ffh,0ffh,0ffh,0ffh,07fh,01fh,04fh,0efh	; b820  ......O.
	defb 0f8h,0f3h,037h,06eh,0ech,07dh,07ch,07bh	; b828  ..7n.}|{
	defb 07fh,0fdh,03ch,070h,063h,08fh,03eh,0ffh	; b830  ..<pc.>.
	defb 045h,0ech,0e9h,0b1h,06ch,066h,0cfh,0deh	; b838  E...lf..
	defb 0ffh,0ffh,0ffh,07fh,07fh,03fh,03fh,0bfh	; b840  .....??.
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b848  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b850  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b858  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b860  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b868  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b870  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b878  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b880  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b888  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b890  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b898  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b8a0  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b8a8  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b8b0  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b8b8  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b8c0  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b8c8  ........
	defb 0fch,0fdh,0fdh,0f9h,0fah,0f3h,0eeh,0d5h	; b8d0  ........
	defb 0e1h,060h,0b1h,0d1h,0e1h,060h,081h,043h	; b8d8  .`...`.C
	defb 0efh,0f7h,0efh,0c6h,0e2h,0f4h,0f5h,0f4h	; b8e0  ........
	defb 03ah,07ch,039h,075h,0f9h,073h,0eah,0f5h	; b8e8  :|9u.s..
	defb 087h,0c7h,08fh,04fh,09fh,01fh,09fh,03fh	; b8f0  ...O...?
	defb 082h,001h,081h,001h,0c3h,03bh,0a7h,037h	; b8f8  .....;.7
	defb 0c3h,087h,0c7h,08fh,04fh,08fh,01fh,0dfh	; b900  ....O...
	defb 061h,09fh,043h,083h,003h,083h,07ch,080h	; b908  a.C...|.
	defb 0c7h,0b0h,00dh,003h,03ch,0c0h,002h,055h	; b910  ....<..U
	defb 0cdh,09dh,03eh,0dfh,07fh,0e1h,095h,0aeh	; b918  ..>.....
	defb 0bfh,0b7h,0f7h,0ffh,04dh,04dh,09bh,01bh	; b920  ....MM..
	defb 076h,0b5h,0b5h,055h,0ddh,0efh,0efh,0d6h	; b928  v..U....
	defb 0c0h,080h,01ch,022h,0a2h,0ffh,090h,006h	; b930  ..."....
	defb 07eh,03dh,02dh,02bh,017h,097h,0f6h,06ch	; b938  ~=-+...l
	defb 0bfh,0bfh,0bfh,07fh,07fh,07fh,0ffh,0ffh	; b940  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b948  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b950  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b958  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b960  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b968  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b970  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b978  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b980  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b988  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b990  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b998  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b9a0  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b9a8  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b9b0  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b9b8  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b9c0  ........
	defb 0ffh,0ffh,0feh,0fdh,0fdh,0fbh,0ffh,0f7h	; b9c8  ........
	defb 0a6h,0afh,04bh,0c5h,09ah,054h,04ah,026h	; b9d0  ..K..TJ&
	defb 081h,042h,081h,072h,03fh,039h,079h,01bh	; b9d8  .B.r?9y.
	defb 0f9h,0fah,0fbh,0f2h,0f5h,0f6h,0e5h,0efh	; b9e0  ........
	defb 0c6h,0bbh,00fh,088h,008h,017h,078h,080h	; b9e8  ......x.
	defb 0feh,0fch,0fch,0ffh,0f8h,080h,002h,05fh	; b9f0  ......._
	defb 067h,05fh,078h,080h,00ah,05fh,0ffh,0ffh	; b9f8  g_x.._..
	defb 0f8h,080h,00ah,057h,0ffh,0f8h,0f0h,0f8h	; ba00  ...W....
	defb 002h,017h,0bfh,0ffh,0c3h,007h,00fh,03fh	; ba08  .......?
	defb 0ffh,0feh,0fdh,0fch,0ffh,0d5h,0aah,05dh	; ba10  .......]
	defb 07ch,0c7h,0fdh,0f1h,083h,0ffh,080h,03fh	; ba18  |......?
	defb 0dfh,0f6h,0e8h,0e8h,0d5h,0d5h,0f4h,0e8h	; ba20  ........
	defb 0f7h,00fh,001h,080h,060h,060h,0c0h,040h	; ba28  ....``.@
	defb 0e1h,0fch,0ffh,03fh,01fh,000h,000h,000h	; ba30  ...?....
	defb 04eh,05dh,093h,0afh,0dfh,0e7h,079h,07fh	; ba38  N]....y.
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba40  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba48  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba50  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba58  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,08fh	; ba60  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba68  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba70  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba78  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba80  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba88  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba90  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba98  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; baa0  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; baa8  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bab0  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bab8  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bac0  ........
	defb 0ebh,0ebh,0dbh,0cah,0dah,09ah,09bh,0abh	; bac8  ........
	defb 021h,090h,090h,08fh,0feh,0dch,03ch,039h	; bad0  !.....<9
	defb 0c3h,037h,079h,0d4h,082h,013h,00ch,05eh	; bad8  .7y....^
	defb 0f8h,080h,04ah,0afh,0ffh,090h,06ch,0ffh	; bae0  ..J...l.
	defb 002h,05fh,0ffh,0f1h,001h,007h,01fh,0ffh	; bae8  ._......
	defb 0fbh,0e4h,0bah,0d4h,0e8h,07fh,058h,06dh	; baf0  ......Xm
	defb 0d4h,02ch,059h,0adh,079h,08bh,093h,093h	; baf8  .,Y.y...
	defb 0fah,0deh,08dh,085h,0c5h,049h,04bh,02bh	; bb00  .....IK+
	defb 0eah,0d5h,0a8h,0dfh,0b8h,0f1h,0a1h,063h	; bb08  .......c
	defb 0e3h,08fh,0fch,0e0h,0a9h,0d1h,0edh,0dbh	; bb10  ........
	defb 0ffh,0feh,0fch,0f3h,0e4h,0c9h,093h,094h	; bb18  ........
	defb 088h,038h,0c8h,00bh,075h,0ffh,0ffh,07fh	; bb20  .8..u...
	defb 042h,044h,084h,014h,028h,0d5h,0ffh,0f3h	; bb28  BD..(...
	defb 010h,060h,0e3h,057h,0efh,0fdh,0d0h,0f3h	; bb30  .`.W....
	defb 071h,0c1h,001h,022h,0a4h,058h,0e0h,087h	; bb38  q..".X..
	defb 0ffh,02fh,017h,017h,037h,05fh,0a0h,0a7h	; bb40  ./..7_..
	defb 0ffh,0ffh,0ffh,0ffh,0f8h,087h,07fh,0ffh	; bb48  ........
	defb 0ffh,0ffh,0f8h,087h,07fh,0ffh,0fch,0fdh	; bb50  ........
	defb 0f8h,087h,07fh,0ffh,0fch,0c3h,03fh,0ffh	; bb58  ......?.
	defb 07bh,0fdh,0fdh,0c3h,03fh,0ffh,0ffh,0ffh	; bb60  {...?...
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb68  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb70  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb78  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb80  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb88  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb90  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb98  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bba0  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bba8  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbb0  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbb8  ........
	defb 0ffh,0ffh,0ffh,0feh,0feh,0feh,0ffh,0ffh	; bbc0  ........
	defb 03bh,02ah,05ah,04ah,055h,0adh,035h,0bah	; bbc8  ;*ZJU.5.
	defb 07ah,079h,0feh,0f8h,0f0h,0f0h,0f0h,0beh	; bbd0  zy......
	defb 0bfh,0cfh,0afh,057h,027h,057h,027h,013h	; bbd8  ...W'W'.
	defb 01fh,088h,09fh,07ch,038h,037h,02ah,056h	; bbe0  ...|87*V
	defb 00eh,0c6h,0e5h,07fh,0f3h,013h,063h,027h	; bbe8  ......c'
	defb 0ffh,0ffh,0ffh,0ffh,0f5h,0dah,0d4h,0f9h	; bbf0  ........
	defb 0ffh,0ffh,0ffh,0abh,054h,082h,055h,0aah	; bbf8  ....T.U.
	defb 013h,093h,0d1h,0ebh,0ebh,0efh,0ffh,0ffh	; bc00  ........
	defb 0a1h,061h,0c1h,041h,0c1h,07ch,0a0h,0d8h	; bc08  .a.A.|..
	defb 09dh,0b7h,037h,03bh,01eh,0beh,0aeh,036h	; bc10  ..7;...6
	defb 0a5h,02ah,025h,04bh,05fh,05fh,09fh,09fh	; bc18  .*%K__..
	defb 01fh,082h,070h,0feh,09fh,07fh,0fch,0c3h	; bc20  ..p.....
	defb 0cfh,0bfh,07fh,00fh,03ch,0c3h,03fh,0ffh	; bc28  ....<.?.
	defb 0fch,0ffh,0f8h,087h,07fh,0ffh,0ffh,0ffh	; bc30  ........
	defb 078h,087h,07fh,0ffh,0feh,0feh,0fch,0fdh	; bc38  x.......
	defb 07fh,0ffh,0ffh,0d7h,097h,097h,0afh,03eh	; bc40  .......>
	defb 0fch,0fdh,0fbh,0fbh,0f5h,0feh,0e0h,00fh	; bc48  ........
	defb 07bh,07bh,07dh,07eh,0e0h,00fh,0f7h,07dh	; bc50  {{}~...}
	defb 0ffh,0ffh,0f0h,00fh,0fdh,079h,093h,027h	; bc58  .....y.'
	defb 0f1h,00fh,0feh,0c2h,0bfh,0ffh,0e0h,0a0h	; bc60  ........
	defb 0ffh,0ffh,07fh,03fh,09fh,067h,0dfh,0b7h	; bc68  ...?.g..
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc70  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc78  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc80  ........
	defb 0ffh,0ffh,0f8h,0e0h,0e0h,0e0h,0e0h,0f0h	; bc88  ........
	defb 0ffh,0fdh,07eh,00eh,003h,000h,000h,000h	; bc90  ..~.....
	defb 0ffh,0ffh,07fh,03fh,03fh,01fh,01fh,03fh	; bc98  ...??..?
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bca0  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bca8  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bcb0  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bcb8  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bcc0  ........
	defb 0e2h,0eah,0e5h,0c5h,0d5h,08ah,0abh,0d1h	; bcc8  ........
	defb 0bah,0b9h,039h,079h,07dh,07eh,08ch,0f1h	; bcd0  ..9y}~..
	defb 023h,013h,023h,013h,02ah,013h,01ch,07bh	; bcd8  #.#.*..{
	defb 06ch,054h,0ach,0d8h,0a9h,0d8h,0ffh,0bfh	; bce0  lT......
	defb 067h,0c7h,04fh,0cfh,08fh,0ffh,0ffh,0ffh	; bce8  g.O.....
	defb 0d2h,087h,080h,097h,0ffh,0ffh,0ffh,0fch	; bcf0  ........
	defb 0d0h,00fh,07fh,0ffh,0ffh,0fch,0c0h,000h	; bcf8  ........
	defb 0ffh,0ffh,0ffh,0feh,0e1h,000h,001h,007h	; bd00  ........
	defb 0efh,0f5h,0e9h,0dfh,0fch,0e3h,01fh,0ffh	; bd08  ........
	defb 0eah,0d7h,0fch,093h,03fh,0ffh,0ffh,0ffh	; bd10  ....?...
	defb 0fch,0c3h,03fh,0ffh,0ffh,0ffh,0cfh,007h	; bd18  ..?.....
	defb 03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd20  ?.......
	defb 0feh,0e1h,0c2h,084h,0c8h,0cfh,0f0h,00fh	; bd28  ........
	defb 01fh,0beh,067h,00eh,0f0h,00fh,0f7h,0f9h	; bd30  ..g.....
	defb 089h,03eh,0e0h,00fh,0f7h,07dh,0aah,055h	; bd38  .>...}.U
	defb 0e0h,00fh,0f7h,07dh,0aah,055h,0b1h,079h	; bd40  ...}.U.y
	defb 0f7h,07dh,0aah,055h,08eh,0cfh,0cfh,0cfh	; bd48  .}.U....
	defb 0aah,055h,0b1h,039h,039h,039h,039h,038h	; bd50  .U.99998
	defb 0e7h,0cfh,0cdh,0cdh,0cdh,0cdh,0ech,0ech	; bd58  ........
	defb 021h,03ah,065h,0abh,016h,02ch,058h,0b0h	; bd60  !:e..,X.
	defb 077h,0f3h,09bh,01ah,019h,03ah,0d2h,033h	; bd68  w....:.3
	defb 0ffh,0ffh,0c1h,03dh,0c1h,00fh,07fh,0ffh	; bd70  ...=....
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fdh	; bd78  ........
	defb 0ffh,0ffh,0ffh,0feh,0fch,0e0h,0c0h,000h	; bd80  ........
	defb 0f0h,0e0h,0c0h,000h,003h,00eh,015h,028h	; bd88  .......(
	defb 000h,001h,003h,007h,0c7h,033h,058h,0a8h	; bd90  .....3X.
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0fbh,0c3h,001h	; bd98  ........
	defb 0ffh,0ffh,0ffh,0ffh,0f3h,0f1h,0ffh,0ffh	; bda0  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bda8  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bdb0  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bdb8  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bdc0  ........
	defb 0f2h,0ffh,0ffh,0feh,0feh,0feh,0fch,0fbh	; bdc8  ........
	defb 056h,05ch,04ch,08ch,098h,058h,0d8h,071h	; bdd0  V\L..X.q
	defb 047h,0cbh,0c5h,0ebh,0e5h,0a3h,0a5h,063h	; bdd8  G......c
	defb 00fh,003h,071h,078h,07eh,07eh,07eh,076h	; bde0  ..qx~~~v
	defb 0ffh,0fch,0c0h,080h,060h,050h,061h,043h	; bde8  ....`PaC
	defb 0c0h,00fh,03eh,075h,0eah,0d5h,0aah,050h	; bdf0  ..>u...P
	defb 000h,083h,0c7h,047h,08fh,04fh,08fh,00fh	; bdf8  ...G.O..
	defb 0ffh,0ffh,0feh,0e6h,006h,006h,00ch,03dh	; be00  .......=
	defb 0feh,0eeh,08eh,09ch,098h,0bbh,0fch,0c0h	; be08  ........
	defb 011h,061h,073h,0c7h,0bch,0c0h,000h,001h	; be10  .as.....
	defb 087h,084h,0f8h,0c1h,001h,003h,003h,047h	; be18  .......G
	defb 0f0h,0c7h,08fh,099h,01eh,033h,033h,032h	; be20  .....332
	defb 0ffh,0f2h,00dh,0b3h,063h,01ch,0c8h,0e4h	; be28  ....c...
	defb 0ffh,03fh,00fh,0c7h,0f3h,019h,01dh,0e2h	; be30  .?......
	defb 0a2h,0c7h,0e7h,0e7h,0e7h,0e7h,0e7h,0f3h	; be38  ........
	defb 079h,079h,038h,03ch,03ch,03ch,0bch,09ch	; be40  yy8<<<..
	defb 0cfh,0cfh,0e7h,0e7h,0e7h,0e7h,0f7h,073h	; be48  .......s
	defb 03ch,01ch,09ch,09ch,09ch,09eh,08eh,0ceh	; be50  <.......
	defb 0efh,0ffh,0e7h,0f7h,07fh,077h,07bh,077h	; be58  .....w{w
	defb 0e0h,0c2h,092h,014h,025h,02fh,0fch,0c0h	; be60  ....%/..
	defb 0a7h,067h,06fh,0cfh,09fh,03fh,07fh,07fh	; be68  .go..?..
	defb 0ffh,0feh,0feh,0f8h,0f8h,0e2h,081h,000h	; be70  ........
	defb 0c1h,000h,000h,020h,020h,000h,080h,014h	; be78  ...  ...
	defb 000h,080h,061h,010h,010h,028h,0deh,03fh	; be80  ..a..(.?
	defb 055h,0aah,050h,080h,000h,004h,00eh,01fh	; be88  U.P.....
	defb 058h,028h,050h,028h,030h,078h,0fch,0feh	; be90  X(P(0x..
	defb 001h,003h,001h,003h,001h,001h,000h,000h	; be98  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07fh	; bea0  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bea8  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; beb0  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ech	; beb8  ........
	defb 0ffh,0ffh,0ffh,0feh,0fch,0feh,0ffh,079h	; bec0  .......y
	defb 0f4h,0f5h,0f6h,0f6h,0e2h,0e2h,0e5h,0cbh	; bec8  ........
	defb 071h,0b9h,03dh,039h,059h,058h,08ch,0ceh	; bed0  q.=9YX..
	defb 061h,062h,061h,060h,070h,0b8h,09ch,0feh	; bed8  aba`p...
	defb 0ffh,0ffh,07fh,0bfh,05fh,0bfh,01fh,02fh	; bee0  ...._../
	defb 062h,043h,066h,035h,022h,011h,08ah,0c6h	; bee8  bCf5"...
	defb 080h,000h,080h,000h,000h,000h,001h,003h	; bef0  ........
	defb 00fh,007h,007h,007h,047h,0a7h,043h,0cfh	; bef8  ....G.C.
	defb 0deh,020h,040h,080h,090h,090h,090h,089h	; bf00  . @.....
	defb 000h,001h,00bh,05ch,0e0h,083h,03ch,0c7h	; bf08  ...\..<.
	defb 02bh,07ch,0c0h,000h,03eh,0c7h,07fh,0f8h	; bf10  +|..>...
	defb 0e7h,007h,007h,03fh,0ffh,0f1h,081h,01eh	; bf18  ...?....
	defb 064h,067h,067h,068h,068h,078h,0bch,0bch	; bf20  dgghhx..
	defb 052h,0c9h,0c5h,0a3h,091h,08eh,0b4h,042h	; bf28  R......B
	defb 0e1h,011h,08dh,0d8h,0e0h,0f2h,07ah,03ch	; bf30  ......z<
	defb 0f3h,0f3h,073h,0f3h,0f9h,0f9h,0f9h,0f9h	; bf38  ..s.....
	defb 09eh,09eh,09eh,0ceh,0ceh,0cfh,0cfh,0c7h	; bf40  ........
	defb 073h,073h,073h,07bh,039h,039h,039h,03dh	; bf48  sss{999=
	defb 0ceh,0ceh,0cfh,0e7h,0e7h,0e7h,0e7h,0e7h	; bf50  ........
	defb 07bh,039h,038h,039h,038h,038h,01ch,01dh	; bf58  {98988..
	defb 0feh,0f5h,00bh,075h,0f3h,053h,097h,0f7h	; bf60  ...u.S..
	defb 0fch,0e0h,0c0h,0c1h,0c7h,08fh,03ch,0f0h	; bf68  ......<.
	defb 040h,047h,0ffh,0ffh,0f0h,08fh,03fh,07fh	; bf70  @G....?.
	defb 03fh,0ffh,0ffh,0fch,0e0h,000h,0f8h,0ffh	; bf78  ?.......
	defb 0ffh,0f7h,0a1h,040h,083h,07ch,00fh,0ffh	; bf80  ...@.|..
	defb 0ffh,0ffh,0feh,04ch,080h,000h,0c0h,0ffh	; bf88  ...L....
	defb 0ffh,0ffh,0ffh,077h,022h,000h,000h,000h	; bf90  ...w"...
	defb 081h,0d7h,0ffh,0ffh,0fbh,053h,001h,001h	; bf98  .....S..
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfa0  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfa8  ........
	defb 0ffh,0ffh,0e1h,080h,000h,000h,028h,055h	; bfb0  ......(U
	defb 0f0h,0fch,0feh,0feh,03ch,01ch,000h,004h	; bfb8  ....<...
	defb 021h,003h,003h,003h,001h,003h,007h,00fh	; bfc0  !.......
	defb 0c5h,0cah,096h,088h,094h,0a8h,0d0h,0e0h	; bfc8  ........
	defb 03fh,029h,037h,06bh,057h,06eh,0d6h,0aeh	; bfd0  ?)7kWn..
	defb 00fh,083h,0f3h,07fh,02fh,023h,047h,04bh	; bfd8  ..../#GK
	defb 01fh,02fh,01fh,02fh,01fh,00fh,017h,01fh	; bfe0  ././....
	defb 0e4h,0e6h,063h,072h,033h,0b2h,0bbh,09fh	; bfe8  ..cr3...
	defb 007h,02bh,057h,0a1h,04eh,091h,027h,09fh	; bff0  .+W.N.'.
	defb 0fch,07ch,03eh,09eh,0dfh,0dfh,0deh,09eh	; bff8  .|>.....
	defb 046h,047h,03fh,038h,003h,03ch,020h,043h	; c000  FG?8.< C
	defb 07fh,0f8h,083h,03ch,0c0h,003h,03fh,0feh	; c008  ...<..?.
	defb 081h,03eh,0c0h,003h,03fh,0fdh,0ebh,0d7h	; c010  .>..?...
	defb 0e0h,003h,03fh,0ffh,0fah,0f7h,0ffh,0ffh	; c018  ..?.....
	defb 05fh,0cfh,0e7h,0f3h,0f9h,0fch,0fch,0feh	; c020  _.......
	defb 0c1h,0a3h,011h,0cch,0e3h,0f8h,0ffh,0ffh	; c028  ........
	defb 09fh,08fh,0f6h,025h,09bh,01fh,0ffh,0ffh	; c030  ...%....
	defb 0b9h,07ch,0bch,07ch,09ch,0dch,09eh,05eh	; c038  .|.|...^
	defb 0e7h,0e7h,0e7h,0e3h,0f3h,073h,073h,07ch	; c040  .....ss|
	defb 01ch,01dh,01eh,0b5h,0f8h,0fch,0dfh,00fh	; c048  ........
	defb 0f3h,0f3h,0b7h,04fh,006h,078h,0e0h,00ah	; c050  ...O.x..
	defb 09eh,0f8h,0ffh,0c0h,001h,00ah,057h,0ffh	; c058  ......W.
	defb 01fh,0ffh,007h,007h,053h,0fbh,0fbh,08fh	; c060  ....S...
	defb 0c0h,003h,00fh,0bbh,0f7h,0c7h,0cfh,0dfh	; c068  ........
	defb 0ffh,0ffh,0ffh,0ffh,0fch,0cch,0b2h,02fh	; c070  ......./
	defb 0ffh,0ffh,0ffh,08eh,008h,007h,07eh,0a7h	; c078  ......~.
	defb 0ffh,0ffh,0ffh,040h,0dch,0a0h,0cdh,07eh	; c080  ...@...~
	defb 0ffh,0ffh,0ffh,03fh,007h,019h,0e0h,001h	; c088  ...?....
	defb 090h,0eeh,0f9h,0fch,0fch,0ffh,0ffh,0ffh	; c090  ........
	defb 000h,000h,000h,080h,000h,000h,0a8h,0fdh	; c098  ........
	defb 0ffh,07fh,03fh,01fh,00fh,00fh,027h,023h	; c0a0  ..?...'#
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c0a8  ........
	defb 00ah,015h,020h,050h,020h,000h,040h,0a0h	; c0b0  .. P .@.
	defb 08ah,054h,0a0h,040h,030h,068h,0d8h,0ach	; c0b8  .T.@0h..
	defb 00fh,00fh,00fh,037h,0cfh,003h,001h,060h	; c0c0  ...7...`
	defb 0f8h,0fdh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c0c8  ........
	defb 0dch,0ech,0fch,0f8h,0f8h,0ffh,0ffh,0fah	; c0d0  ........
	defb 04fh,04bh,097h,093h,0fch,0f0h,080h,030h	; c0d8  OK.....0
	defb 0ffh,0d7h,0ebh,035h,03eh,01fh,00eh,0c7h	; c0e0  ...5>...
	defb 0ffh,0ffh,0ffh,0ffh,0f8h,0e7h,0c8h,0f7h	; c0e8  ........
	defb 078h,0e0h,0c1h,0f9h,007h,0f3h,02dh,081h	; c0f0  x.....-.
	defb 0beh,0bch,0bch,07ch,019h,0f9h,002h,0f2h	; c0f8  ...|....
	defb 04fh,08fh,09fh,09fh,03fh,03fh,07fh,07fh	; c100  O...??..
	defb 0ffh,0fdh,0fah,0fdh,0fah,0f5h,0eah,0f7h	; c108  ........
	defb 0afh,057h,0aeh,055h,0aah,057h,0afh,0ffh	; c110  .W.U.W..
	defb 0ffh,0d5h,0abh,05fh,0ffh,0ffh,0ffh,0ffh	; c118  ..._....
	defb 0ffh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c120  ........
	defb 003h,081h,0fch,0feh,0ffh,0ffh,0ffh,0ffh	; c128  ........
	defb 0c6h,0c3h,0f3h,063h,03fh,024h,094h,09ah	; c130  ...c?$..
	defb 09eh,04eh,0aeh,0cfh,0efh,0cfh,0e7h,077h	; c138  .N.....w
	defb 060h,04eh,03fh,019h,003h,03fh,07ch,000h	; c140  `N?..?|.
	defb 001h,02ah,057h,0ffh,0feh,084h,084h,03fh	; c148  .*W....?
	defb 057h,0ffh,0f8h,0e0h,07fh,0f9h,0ffh,0feh	; c150  W.......
	defb 0f8h,081h,00fh,0f2h,03fh,0ffh,0f0h,00fh	; c158  ....?...
	defb 01fh,0f9h,07fh,0feh,0e1h,01fh,0ffh,0ffh	; c160  ........
	defb 0dfh,0feh,0e1h,01fh,0ffh,0ffh,0fdh,0e8h	; c168  ........
	defb 0f1h,01fh,0ffh,0ffh,0fdh,0ebh,00ch,000h	; c170  ........
	defb 03ah,013h,08fh,0c6h,0f0h,0afh,000h,000h	; c178  :.......
	defb 03dh,031h,02bh,023h,0c3h,001h,00fh,0f0h	; c180  =1+#....
	defb 00eh,014h,0b9h,09fh,0ceh,0f4h,078h,030h	; c188  ......x0
	defb 08fh,03fh,0f9h,0d0h,083h,01ch,060h,000h	; c190  .?....`.
	defb 0ffh,0ffh,0ffh,0ffh,07fh,01fh,00fh,077h	; c198  .......w
	defb 083h,097h,0ffh,07fh,01dh,002h,080h,080h	; c1a0  ........
	defb 0ffh,0ffh,0ffh,0ffh,07fh,0ffh,05fh,03fh	; c1a8  ......_?
	defb 050h,0a0h,0d5h,0feh,07fh,023h,001h,03ch	; c1b0  P....#.<
	defb 0d4h,0abh,045h,000h,000h,0c0h,0f8h,0bch	; c1b8  ..E.....
	defb 0d0h,0b0h,059h,028h,014h,008h,007h,03dh	; c1c0  ..Y(...=
	defb 03dh,007h,081h,0e0h,038h,000h,0a6h,0f8h	; c1c8  =...8...
	defb 0d0h,0a2h,0c8h,0a0h,0c0h,080h,0c1h,083h	; c1d0  ........
	defb 085h,020h,000h,000h,038h,0e0h,0dch,0beh	; c1d8  . ..8...
	defb 003h,001h,080h,000h,000h,000h,000h,000h	; c1e0  ........
	defb 0afh,0d7h,0ebh,075h,03ah,01dh,007h,000h	; c1e8  ...u:...
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,078h,089h,002h	; c1f0  .....x..
	defb 0e4h,0e4h,0c9h,089h,003h,067h,09fh,01fh	; c1f8  .....g..
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0fah,097h,0feh	; c200  ........
	defb 0ffh,0ffh,0ffh,0fah,055h,0bah,0d5h,0eah	; c208  ....U...
	defb 0ffh,0eah,055h,0aah,055h,0aah,055h,0aah	; c210  ..U.U.U.
	defb 055h,0aah,055h,0aeh,055h,0aah,055h,0fah	; c218  U.U.U.U.
	defb 0ffh,0bfh,0ffh,0afh,057h,0abh,05dh,0eah	; c220  ....W.].
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c228  ........
	defb 092h,09ah,0cdh,0c9h,0cch,0e7h,0e7h,0ech	; c230  ........
	defb 067h,077h,0a3h,003h,0ffh,0f8h,083h,03fh	; c238  gw.....?
	defb 09ch,0a3h,061h,0f3h,091h,07bh,0f9h,0fbh	; c240  ..a..{..
	defb 04fh,0e4h,0adh,027h,0efh,0f7h,0f3h,0f5h	; c248  O..'....
	defb 0e1h,01fh,0ffh,0ffh,0fdh,0e8h,040h,000h	; c250  ......@.
	defb 0ffh,0ffh,0fdh,0e8h,000h,000h,000h,000h	; c258  ........
	defb 0fdh,0e8h,040h,000h,000h,000h,00fh,0f0h	; c260  ..@.....
	defb 040h,000h,000h,000h,00fh,0f0h,005h,0afh	; c268  @.......
	defb 000h,000h,00fh,0f0h,005h,02fh,0ffh,0f4h	; c270  ...../..
	defb 00fh,0f0h,005h,02fh,0ffh,0c7h,007h,03fh	; c278  .../...?
	defb 004h,0afh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c280  ........
	defb 0f8h,0f1h,07fh,095h,0ffh,0ffh,0abh,0d5h	; c288  ........
	defb 089h,0ffh,077h,055h,0ffh,05fh,0bah,0ddh	; c290  ..wU._..
	defb 0ffh,057h,0fdh,05fh,0aah,0f5h,0ffh,07fh	; c298  .W._....
	defb 080h,0c0h,0c0h,0c2h,0f1h,0fch,0feh,0ffh	; c2a0  ........
	defb 0cfh,0afh,055h,002h,004h,002h,004h,008h	; c2a8  ..U.....
	defb 07fh,0e3h,080h,000h,03ch,0c3h,000h,014h	; c2b0  ....<...
	defb 047h,0a3h,015h,01ah,061h,080h,086h,09fh	; c2b8  G...a...
	defb 0feh,0c2h,020h,083h,050h,029h,009h,004h	; c2c0  .. .P)..
	defb 099h,09bh,0a7h,027h,0afh,0dbh,0ebh,0c9h	; c2c8  ...'....
	defb 083h,087h,00fh,0b7h,0c7h,08fh,0b3h,0c3h	; c2d0  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0c9h	; c2d8  ........
	defb 007h,03fh,0feh,0feh,0ffh,0ffh,0cfh,0e7h	; c2e0  .?......
	defb 000h,000h,003h,01fh,07fh,0ffh,0ffh,0ffh	; c2e8  ........
	defb 002h,003h,0c3h,0f3h,0ffh,0ffh,0ffh,0ffh	; c2f0  ........
	defb 0e0h,0f3h,06ch,096h,0abh,03dh,06eh,0d6h	; c2f8  ..l..=n.
	defb 070h,087h,03fh,0f8h,000h,001h,08fh,05eh	; c300  p.?....^
	defb 07fh,0c5h,002h,001h,060h,0f1h,0a0h,01eh	; c308  ....`...
	defb 057h,0eah,07dh,00fh,082h,00dh,020h,010h	; c310  W.}... .
	defb 055h,0aah,055h,0aah,075h,01ah,087h,041h	; c318  U.U.u..A
	defb 057h,0aeh,055h,0bah,055h,0bah,075h,0aeh	; c320  W.U.U.u.
	defb 07fh,0ffh,07fh,0bfh,05fh,0afh,0ffh,0abh	; c328  ...._...
	defb 0ebh,0e5h,0e6h,0e2h,0f3h,0f7h,0ffh,0ffh	; c330  ........
	defb 0ffh,0ffh,0feh,0fdh,068h,040h,040h,0a0h	; c338  ....h@@.
	defb 0f9h,0f9h,0ach,00fh,007h,000h,00fh,0f0h	; c340  ........
	defb 0f1h,062h,002h,00ch,0ffh,0f0h,001h,0afh	; c348  .b......
	defb 000h,000h,00fh,0f0h,005h,02fh,0ffh,0ffh	; c350  ...../..
	defb 00fh,0f0h,005h,0afh,0ffh,0ffh,0ffh,0bbh	; c358  ........
	defb 005h,02fh,0ffh,0fch,0feh,09dh,09eh,09dh	; c360  ./......
	defb 0ffh,0ffh,0cfh,0cfh,0ceh,0cch,0cbh,094h	; c368  ........
	defb 0a0h,0c0h,095h,02ah,057h,0bfh,07fh,0ffh	; c370  ...*W...
	defb 0e5h,0feh,0fbh,0ffh,0ffh,0ffh,0ffh,0ffh	; c378  ........
	defb 0fbh,0f5h,07bh,0bfh,056h,0eah,07dh,0aeh	; c380  ..{.V.}.
	defb 0abh,07fh,0feh,0b5h,07fh,0a0h,010h,020h	; c388  ....... 
	defb 0aeh,05dh,0beh,057h,0fch,000h,000h,007h	; c390  .].W....
	defb 0eah,0d5h,0abh,0feh,010h,000h,000h,0e0h	; c398  ........
	defb 09fh,04fh,0ffh,027h,003h,003h,00fh,071h	; c3a0  .O.'...q
	defb 010h,008h,090h,0a0h,0d0h,0e9h,0f1h,0fbh	; c3a8  ........
	defb 02ah,055h,06ah,035h,06bh,075h,0aeh,056h	; c3b0  *Uj5ku.V
	defb 039h,060h,0c6h,08fh,01fh,03fh,03fh,07fh	; c3b8  9`...??.
	defb 084h,062h,01dh,0bch,0c0h,08fh,0feh,0feh	; c3c0  .b......
	defb 064h,044h,064h,0b2h,099h,054h,0cbh,0a5h	; c3c8  dDd..T..
	defb 0feh,0f4h,0e9h,0fbh,0d3h,0d6h,097h,098h	; c3d0  ........
	defb 09eh,0fbh,0e3h,007h,01fh,03bh,0a1h,061h	; c3d8  .....;.a
	defb 0e7h,0f3h,0f3h,0f0h,0f8h,0f8h,0f8h,0feh	; c3e0  ........
	defb 0c1h,0e0h,0f1h,003h,005h,002h,005h,002h	; c3e8  ........
	defb 0fdh,0f9h,0fah,0fbh,0fah,0f9h,0fah,0f5h	; c3f0  ........
	defb 0abh,005h,08ah,005h,082h,000h,000h,000h	; c3f8  ........
	defb 0b0h,0e3h,0b4h,058h,0a8h,064h,0bah,056h	; c400  ...X.d.V
	defb 0e1h,010h,020h,010h,009h,01fh,07eh,070h	; c408  .. ...~p
	defb 008h,088h,050h,0d3h,09fh,00ch,000h,070h	; c410  ..P....p
	defb 040h,080h,040h,0e0h,0c0h,004h,002h,0c1h	; c418  @.@.....
	defb 075h,00ah,007h,003h,003h,031h,018h,031h	; c420  u....1.1
	defb 055h,0aah,055h,0aah,0d5h,02eh,09dh,006h	; c428  U.U.....
	defb 0ffh,0ffh,0ffh,07fh,0ffh,0bfh,05fh,0bfh	; c430  ......_.
	defb 0afh,0b0h,065h,0ffh,073h,03fh,0bfh,09fh	; c438  ..e.s?..
	defb 005h,02fh,0ffh,0ffh,0fdh,0eah,0f7h,0fch	; c440  ./......
	defb 0ffh,0ffh,0fbh,0b7h,05fh,0bbh,0feh,00eh	; c448  ...._...
	defb 0ffh,0bfh,07fh,0bbh,07fh,0f6h,04eh,0deh	; c450  ......N.
	defb 03dh,03bh,037h,07bh,077h,06bh,057h,06bh	; c458  =;7{wkWk
	defb 09ah,097h,0a9h,037h,02fh,037h,02fh,057h	; c460  ...7/7/W
	defb 09ah,095h,09ah,094h,02ah,032h,022h,022h	; c468  ....*2""
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0dfh,0bbh,0d5h	; c470  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07fh	; c478  ........
	defb 0bch,0e6h,0dah,0f1h,0fbh,0f5h,0fbh,0edh	; c480  ........
	defb 057h,078h,090h,008h,005h,00fh,01fh,09ah	; c488  Wx......
	defb 004h,0c2h,061h,030h,0f0h,0e1h,002h,002h	; c490  ..a0....
	defb 010h,010h,009h,089h,090h,030h,060h,0e0h	; c498  .....0`.
	defb 011h,000h,000h,080h,0c0h,0efh,07fh,078h	; c4a0  .......x
	defb 0ffh,0ffh,0ffh,0ffh,07fh,07fh,07fh,07fh	; c4a8  ........
	defb 02eh,056h,0a6h,076h,023h,04bh,09bh,09fh	; c4b0  .V.v#K..
	defb 07fh,0ffh,07fh,0ffh,07eh,0adh,05eh,0a9h	; c4b8  ....~.^.
	defb 0fch,0e1h,0d6h,020h,0dch,03ah,0a5h,042h	; c4c0  ... .:.B
	defb 0a3h,023h,023h,033h,037h,0b7h,057h,037h	; c4c8  .##37.W7
	defb 020h,040h,040h,080h,080h,080h,083h,007h	; c4d0   @@.....
	defb 027h,01ch,008h,009h,006h,002h,083h,041h	; c4d8  '......A
	defb 02fh,05fh,02fh,0f7h,007h,01bh,0ffh,070h	; c4e0  /_/....p
	defb 005h,082h,081h,0c2h,0fch,0ffh,0ffh,0ffh	; c4e8  ........
	defb 0fah,0f4h,0fah,0f4h,0f8h,0f0h,0f8h,0f0h	; c4f0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,001h	; c4f8  ........
	defb 02bh,01dh,00eh,015h,00ah,007h,003h,0c5h	; c500  +.......
	defb 0cbh,09ch,0a2h,0c1h,082h,045h,0cfh,06eh	; c508  .....E.n
	defb 088h,000h,000h,000h,03dh,0f9h,0c0h,000h	; c510  ....=...
	defb 062h,0c4h,0c2h,084h,002h,003h,0cfh,07ch	; c518  b......|
	defb 022h,021h,033h,01fh,000h,000h,003h,00ch	; c520  "!3.....
	defb 003h,00dh,081h,000h,004h,083h,040h,020h	; c528  ......@ 
	defb 0dfh,0afh,05fh,0afh,07fh,0efh,037h,01bh	; c530  .._...7.
	defb 0dfh,0ceh,0e0h,0ffh,0ffh,0ffh,0ffh,0ffh	; c538  ........
	defb 080h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c540  ........
	defb 00fh,08eh,097h,09eh,01dh,01eh,02dh,02fh	; c548  ......-/
	defb 04eh,0dch,0bch,09ch,0bch,0cdh,0b9h,079h	; c550  N......y
	defb 0d6h,0aeh,0d6h,0aeh,0dch,0ach,05ch,0ach	; c558  ......\.
	defb 06fh,056h,06eh,0deh,0a6h,0deh,09ch,08ch	; c560  oVn.....
	defb 065h,045h,045h,045h,045h,0cbh,08bh,08bh	; c568  eEEEE...
	defb 0bfh,05dh,0feh,07fh,0ebh,0d7h,0a5h,04fh	; c570  .].....O
	defb 0bfh,0ffh,0bfh,0f7h,0b7h,05bh,0ebh,0c2h	; c578  .....[..
	defb 0cah,0ech,0d6h,09dh,0beh,0cbh,016h,00bh	; c580  ........
	defb 081h,040h,0c3h,042h,061h,060h,0a8h,016h	; c588  .@.Ba`..
	defb 007h,0e0h,014h,002h,001h,083h,087h,07eh	; c590  .......~
	defb 000h,01ch,062h,032h,033h,091h,022h,023h	; c598  ..b23."#
	defb 002h,005h,00ah,005h,08ah,005h,0afh,055h	; c5a0  .......U
	defb 03fh,03fh,0bfh,05fh,09fh,0dfh,09fh,05fh	; c5a8  ??._..._
	defb 09fh,09fh,0bah,072h,050h,041h,059h,020h	; c5b0  ...rPAY 
	defb 054h,0a4h,0d5h,0e2h,047h,06dh,033h,083h	; c5b8  T...Gm3.
	defb 015h,02ah,055h,0fah,0f5h,0f2h,0f9h,0feh	; c5c0  .*U.....
	defb 04fh,08fh,04fh,0efh,0f7h,0efh,0f7h,0fbh	; c5c8  O.O.....
	defb 00eh,00fh,01eh,01eh,03ch,03ch,03ch,03ch	; c5d0  ....<<<<
	defb 0a0h,060h,050h,050h,030h,068h,0f8h,0f4h	; c5d8  .`PP0h..
	defb 080h,080h,07ch,040h,047h,07fh,03ch,020h	; c5e0  ..|@G.< 
	defb 01fh,02fh,0d7h,02bh,0e1h,0c6h,003h,044h	; c5e8  ./.+...D
	defb 0fch,0f2h,0f4h,0fah,0f4h,0fah,07ch,0fah	; c5f0  ......|.
	defb 007h,00fh,01fh,01fh,03fh,03fh,03fh,03fh	; c5f8  ....????
	defb 0d0h,0d9h,0b8h,0bch,0bch,0beh,0beh,0bfh	; c600  ........
	defb 0bah,091h,0e8h,059h,028h,074h,03ch,014h	; c608  ...Y(t<.
	defb 000h,01ch,0e0h,040h,020h,041h,03fh,07eh	; c610  ...@ A?~
	defb 033h,00ch,000h,000h,020h,0e0h,0e0h,011h	; c618  3... ...
	defb 004h,082h,04ch,04ch,098h,098h,0b0h,033h	; c620  ..LL...3
	defb 010h,020h,020h,040h,040h,085h,08ah,010h	; c628  .  @@...
	defb 017h,00bh,005h,007h,003h,043h,0a3h,041h	; c630  .....C.A
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c638  ........
	defb 0ffh,0feh,0feh,0feh,0feh,0feh,0fch,0fch	; c640  ........
	defb 03dh,039h,03fh,059h,05bh,076h,07bh,0b6h	; c648  =9?Y[v{.
	defb 099h,079h,0dbh,0b2h,073h,032h,073h,036h	; c650  .y..s2s6
	defb 05dh,0b9h,059h,0b9h,059h,09bh,032h,033h	; c658  ].Y.Y.23
	defb 08ch,00ch,01dh,01dh,099h,019h,099h,03bh	; c660  .......;
	defb 08bh,08bh,097h,017h,017h,017h,017h,02fh	; c668  ......./
	defb 071h,0a1h,0f3h,0fdh,0ffh,0fah,0e7h,0dfh	; c670  q.......
	defb 003h,03dh,0fdh,0c6h,002h,042h,0aah,0fdh	; c678  .=...B..
	defb 006h,00bh,007h,0cfh,0afh,09fh,08dh,092h	; c680  ........
	defb 0bbh,05bh,088h,059h,08eh,059h,0aah,0dch	; c688  .[.Y.Y..
	defb 0fch,0f0h,000h,000h,000h,000h,000h,020h	; c690  ....... 
	defb 046h,04dh,07ah,005h,00ah,005h,03eh,075h	; c698  FMz...>u
	defb 08ah,055h,0aah,045h,0afh,055h,0aah,057h	; c6a0  .U.E.U.W
	defb 0bfh,05fh,0bfh,0dfh,09fh,05fh,0bfh,05fh	; c6a8  ._..._._
	defb 048h,05ch,01ch,01eh,027h,021h,00ch,03eh	; c6b0  H\..'!.>
	defb 0c1h,0c1h,0e0h,060h,070h,0b8h,05dh,00dh	; c6b8  ...`p.].
	defb 0f5h,0fah,0fdh,03eh,00fh,003h,080h,0f0h	; c6c0  ...>....
	defb 077h,0bbh,051h,0abh,04dh,02bh,0d1h,033h	; c6c8  w.Q.M+.3
	defb 02dh,035h,02dh,035h,02dh,055h,06dh,055h	; c6d0  -5-5-UmU
	defb 0f4h,0fch,03ah,0ceh,03dh,00dh,01fh,07eh	; c6d8  ..:.=..~
	defb 020h,011h,010h,039h,050h,00dh,038h,0c9h	; c6e0   ..9P.8.
	defb 082h,011h,08ah,006h,089h,005h,0c3h,024h	; c6e8  .......$
	defb 07dh,03ah,0ddh,07ah,03dh,06eh,02dh,09eh	; c6f0  }:.z=n-.
	defb 03eh,03eh,03eh,03eh,01dh,01ah,015h,09ah	; c6f8  >>>>....
	defb 0ffh,0ffh,0ffh,0ffh,0c7h,0c0h,0c0h,0c7h	; c700  ........
	defb 03ah,09eh,08ah,0deh,0cbh,0c5h,04fh,0e5h	; c708  :.....O.
	defb 060h,010h,008h,005h,00eh,018h,008h,004h	; c710  `.......
	defb 000h,000h,039h,0c4h,002h,002h,004h,03ch	; c718  ..9....<
	defb 03fh,03ch,0c0h,001h,000h,001h,000h,001h	; c720  ?<......
	defb 008h,004h,008h,004h,089h,011h,08ah,015h	; c728  ........
	defb 022h,047h,02bh,017h,0a1h,043h,086h,0c7h	; c730  "G+..C..
	defb 0ffh,07fh,07fh,07fh,07fh,07fh,07fh,0ffh	; c738  ........
	defb 0fch,0fch,0fch,0f8h,0f8h,0f8h,0f9h,0f9h	; c740  ........
	defb 0bah,0b4h,0ech,0f4h,0edh,0f4h,069h,0d8h	; c748  ......i.
	defb 065h,0e6h,065h,0e6h,06ch,0cah,0cch,0cbh	; c750  e.e.l...
	defb 032h,033h,036h,065h,066h,065h,067h,0ffh	; c758  236efeg.
	defb 0b2h,032h,0b2h,073h,0b3h,0ffh,0ffh,0ffh	; c760  .2.s....
	defb 02fh,02fh,01fh,03fh,0ffh,0ffh,0ffh,0ffh	; c768  //.?....
	defb 0afh,055h,0aeh,056h,0e3h,061h,0e8h,071h	; c770  .U.V.a.q
	defb 03fh,005h,005h,08dh,0dah,0eeh,07eh,075h	; c778  ?.....~u
	defb 0a5h,042h,001h,002h,001h,002h,005h,04bh	; c780  .B.....K
	defb 088h,0d9h,088h,0d8h,0a8h,0d0h,0beh,057h	; c788  .......W
	defb 07ah,0b5h,040h,031h,06ah,067h,0dah,0e5h	; c790  z.@1jg..
	defb 0aah,057h,0ebh,075h,0abh,056h,0eah,07ch	; c798  .W.u.V.|
	defb 0adh,05ah,095h,01bh,017h,0aeh,075h,0aah	; c7a0  .Z....u.
	defb 0bfh,0dfh,03fh,09fh,07fh,0bfh,07fh,0ffh	; c7a8  ..?.....
	defb 05fh,0e7h,08ah,03dh,0ffh,0ffh,0ffh,0f1h	; c7b0  _..=....
	defb 000h,0f0h,0f8h,07ch,0bdh,0d4h,0ebh,0fdh	; c7b8  ...|....
	defb 0fch,07fh,00fh,082h,051h,02ah,085h,0f0h	; c7c0  ....Q*..
	defb 00fh,063h,0fdh,0dfh,0fdh,01fh,081h,0edh	; c7c8  .c......
	defb 06dh,054h,06ah,032h,00eh,027h,09bh,086h	; c7d0  mTj2.'..
	defb 0ffh,0dfh,08fh,0c7h,0b7h,0cfh,0ffh,0ffh	; c7d8  ........
	defb 08fh,085h,004h,087h,035h,085h,084h,0f5h	; c7e0  ....5...
	defb 0e2h,014h,02ah,0dch,0e6h,023h,0a2h,015h	; c7e8  ..*..#..
	defb 08dh,05eh,04dh,056h,027h,0eeh,07fh,0ffh	; c7f0  .^MV'...
	defb 015h,08ah,00dh,08ah,04ch,086h,044h,084h	; c7f8  ....L.D.
	defb 07fh,03fh,038h,023h,02fh,01bh,019h,019h	; c800  .?8#/...
	defb 0e6h,027h,062h,097h,052h,0b3h,053h,0b5h	; c808  .'b.R.S.
	defb 089h,087h,08eh,090h,08ah,045h,0c2h,044h	; c810  .....E.D
	defb 0f8h,0c1h,002h,004h,008h,005h,028h,075h	; c818  ......(u
	defb 082h,045h,02ah,047h,0d6h,0abh,057h,0abh	; c820  .E*G..W.
	defb 00ah,055h,0a2h,00dh,007h,017h,0adh,072h	; c828  .U.....r
	defb 08bh,046h,0edh,052h,0e5h,0cah,0d5h,0aeh	; c830  .F.R....
	defb 0ffh,09fh,05fh,0dfh,0dfh,06fh,0afh,06fh	; c838  .._..o.o
	defb 0f1h,0f1h,0f2h,0f2h,0f3h,0ffh,0ffh,0ffh	; c840  ........
	defb 0c9h,0d8h,0cbh,0dfh,0ffh,0ffh,0ffh,0ffh	; c848  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0ebh,07bh	; c850  .......{
	defb 0fah,0fdh,0feh,0fdh,0feh,0ffh,0feh,0ffh	; c858  ........
	defb 0bbh,0ffh,0efh,0fdh,0eah,054h,0aah,054h	; c860  .....T.T
	defb 0eeh,0f7h,0a9h,010h,008h,010h,020h,040h	; c868  ...... @
	defb 09ah,0cdh,0a7h,0cah,03dh,05fh,020h,050h	; c870  ....=_ P
	defb 0aah,05ch,098h,071h,0e8h,044h,022h,041h	; c878  .\.q.D"A
	defb 0a5h,055h,08bh,002h,082h,045h,026h,015h	; c880  .U...E&.
	defb 0beh,057h,0a9h,075h,0a3h,075h,05eh,081h	; c888  .W.u.u^.
	defb 0efh,0dah,085h,09ah,02dh,0f6h,0adh,05ah	; c890  ....-..Z
	defb 0a8h,0d9h,076h,0eeh,01bh,0e4h,075h,0bah	; c898  ..v...u.
	defb 0d5h,0aah,057h,0aah,075h,0aah,054h,0aah	; c8a0  ..W.u.T.
	defb 07fh,0ffh,03fh,0ffh,07fh,07fh,0ffh,0ffh	; c8a8  ..?.....
	defb 0ceh,03fh,0ffh,0ffh,0feh,0f9h,0e0h,080h	; c8b0  .?......
	defb 07eh,0bfh,0dfh,0ffh,0ceh,055h,022h,001h	; c8b8  ~....U".
	defb 0feh,05dh,0abh,0f4h,03fh,0ffh,0ffh,01fh	; c8c0  .]..?...
	defb 05bh,04eh,0bdh,0c7h,02ch,0c7h,071h,0ffh	; c8c8  [N..,.q.
	defb 099h,097h,08ch,0c3h,0c7h,0e0h,0f6h,0fdh	; c8d0  ........
	defb 0ceh,032h,0c5h,035h,005h,0c5h,00ah,08ah	; c8d8  .2.5....
	defb 086h,089h,00ah,00dh,008h,009h,013h,016h	; c8e0  ........
	defb 038h,09fh,05ah,06ch,0cbh,0e5h,067h,07fh	; c8e8  8.Zl..g.
	defb 0edh,0c1h,0cbh,0adh,0a6h,013h,089h,042h	; c8f0  .......B
	defb 042h,0a1h,0c1h,0a0h,0d0h,0e0h,0d0h,0e8h	; c8f8  B.......
	defb 00ch,00ch,00ch,086h,086h,0c3h,043h,0a1h	; c900  ......C.
	defb 0cbh,069h,07ah,029h,01ah,019h,01ah,099h	; c908  .iz)....
	defb 0c2h,044h,0a2h,0e5h,0a2h,0e5h,0aah,035h	; c910  .D.....5
	defb 0abh,071h,0bbh,051h,0bbh,017h,0afh,05fh	; c918  .q.Q..._
	defb 0d5h,0bah,0d5h,0aeh,0dfh,0eeh,0f5h,0fah	; c920  ........
	defb 0f5h,0ebh,057h,0bah,075h,0eah,0d5h,0aah	; c928  ..W.u...
	defb 05dh,0eah,0d5h,0abh,057h,0aah,0d5h,0eeh	; c930  ]...W...
	defb 02fh,02fh,09fh,02fh,03fh,0afh,0ffh,0ffh	; c938  //./?...
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c940  ........
	defb 0f9h,0e3h,08eh,014h,0f9h,0e3h,007h,08bh	; c948  ........
	defb 0aeh,07fh,04bh,096h,0bdh,0beh,0ffh,0ffh	; c950  ..K.....
	defb 0ffh,0ffh,0dfh,0ffh,0ffh,0ffh,0ffh,0ffh	; c958  ........
	defb 0a8h,0d4h,0e8h,0d1h,0e0h,0d1h,0e3h,0feh	; c960  ........
	defb 020h,041h,080h,008h,094h,03eh,07fh,0ffh	; c968   A...>..
	defb 0a2h,042h,0a4h,04eh,09dh,07fh,0deh,0bfh	; c970  .B.N....
	defb 022h,049h,02ah,05dh,03eh,01eh,0bfh,0ffh	; c978  "I*]>...
	defb 00ah,01dh,039h,016h,02ch,055h,02ah,0d0h	; c980  ..9.,U*.
	defb 096h,02ah,015h,02fh,0dfh,03eh,07fh,0ffh	; c988  .*./.>..
	defb 097h,02dh,057h,0feh,0afh,0ffh,0ffh,0ffh	; c990  .-W.....
	defb 057h,0eah,0bdh,0dah,0ffh,0ffh,0ffh,0ffh	; c998  W.......
	defb 065h,0edh,05bh,0b3h,0ffh,07fh,0cfh,05fh	; c9a0  e.[...._
	defb 0ffh,0d4h,02ah,057h,0ffh,0ffh,0c7h,039h	; c9a8  ..*W...9
	defb 006h,01fh,03fh,07fh,0ffh,0ffh,0ffh,0ffh	; c9b0  ..?.....
	defb 000h,080h,0c4h,0ffh,0ffh,0ffh,0ffh,0ffh	; c9b8  ........
	defb 007h,001h,000h,010h,0bch,0feh,0ffh,0ffh	; c9c0  ........
	defb 0ffh,0ffh,0ffh,035h,00fh,000h,0c0h,0f1h	; c9c8  ...5....
	defb 0dfh,0ffh,0ffh,0ffh,0efh,01fh,003h,01bh	; c9d0  ........
	defb 064h,018h,080h,0c0h,080h,040h,0a1h,0feh	; c9d8  d....@..
	defb 013h,023h,029h,057h,04bh,0c7h,03fh,03fh	; c9e0  .#)WK.??
	defb 07eh,059h,0bfh,0ffh,0ffh,0ffh,0ffh,0e7h	; c9e8  ~Y......
	defb 022h,09ah,071h,0cdh,0f3h,0f9h,0fch,0feh	; c9f0  ".q.....
	defb 0f4h,0e8h,0f5h,0fah,0f5h,0fah,0fdh,0ffh	; c9f8  ........
	defb 050h,090h,008h,006h,005h,088h,0d2h,0f7h	; ca00  P.......
	defb 0dbh,0feh,07ah,036h,0cch,020h,041h,071h	; ca08  ..z6. Aq
	defb 06ah,055h,06bh,0d7h,0abh,0d7h,02dh,05fh	; ca10  jUk...-_
	defb 0afh,056h,0adh,0d3h,0d5h,0bfh,0ffh,0bbh	; ca18  .V......
	defb 075h,0bah,059h,0b4h,069h,0d1h,0e3h,0a7h	; ca20  u.Y.i...
	defb 057h,0beh,07dh,0aah,057h,0feh,0ffh,0ffh	; ca28  W.}.W...
	defb 05dh,0bah,075h,0bbh,07fh,0ffh,07fh,0ffh	; ca30  ].u.....
	defb 0ffh,0ffh,0ffh,0feh,0fch,0fch,0ffh,0ffh	; ca38  ........
	defb 0ffh,0f3h,0c7h,00fh,01fh,03eh,0f9h,0e7h	; ca40  .....>..
	defb 097h,0afh,0deh,0efh,0c7h,04fh,0ffh,0fdh	; ca48  .....O..
	defb 0fbh,0dfh,0ffh,0ffh,09fh,00fh,01fh,0bfh	; ca50  ........
	defb 0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ca58  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ca60  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ca68  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ca70  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ca78  ........
	defb 0a1h,047h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ca80  .G......
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07fh,09fh	; ca88  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ca90  ........
	defb 0ffh,0ffh,0ffh,0ffh,0f8h,0e7h,0ffh,0ffh	; ca98  ........
	defb 0f3h,0cfh,0feh,081h,07fh,0ffh,0ffh,0ffh	; caa0  ........
	defb 0ffh,0ffh,007h,0ffh,0ffh,0ffh,0ffh,0ffh	; caa8  ........
	defb 0ffh,0f0h,0feh,0feh,0f6h,0f0h,0ffh,0ffh	; cab0  ........
	defb 0ffh,0f1h,0efh,0efh,0efh,0b1h,0ffh,0ffh	; cab8  ........
	defb 0ffh,068h,06bh,068h,06bh,098h,0ffh,0ffh	; cac0  .hkhk...
	defb 0ffh,0c2h,05eh,0ceh,05eh,0c2h,0ffh,0ffh	; cac8  ..^.^...
	defb 0ffh,039h,0d6h,0d6h,0d6h,039h,0ffh,0ffh	; cad0  .9...9..
	defb 008h,0ddh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cad8  ........
	defb 0bfh,0ffh,0feh,0ffh,0cfh,0f1h,0feh,0ffh	; cae0  ........
	defb 0f9h,0feh,07fh,08fh,0f1h,0feh,03fh,0c3h	; cae8  ......?.
	defb 0ffh,07fh,0bfh,0feh,0fch,03fh,0dfh,0ffh	; caf0  .....?..
	defb 0feh,0ffh,0ffh,07eh,0bfh,0ffh,0ffh,0ffh	; caf8  ...~....
	defb 0feh,0fch,03ch,0feh,0ffh,0ffh,0ffh,0ffh	; cb00  ..<.....
	defb 0fbh,07fh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh	; cb08  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cb10  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cb18  ........
	defb 0dfh,0ffh,0dfh,09fh,0bfh,0ffh,0ffh,0ffh	; cb20  ........
	defb 0ffh,0f7h,0c7h,03fh,0feh,0ffh,0ffh,0ffh	; cb28  ...?....
	defb 09fh,09fh,0b9h,0c7h,03fh,0ffh,0ffh,0ffh	; cb30  ....?...
	defb 0ffh,0feh,0f9h,0ffh,0ffh,0ffh,0ffh,0ffh	; cb38  ........
	defb 01fh,0ffh,0f8h,0ffh,0ffh,0ffh,0ffh,0ffh	; cb40  ........
	defb 0e3h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cb48  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cb50  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cb58  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cb60  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cb68  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cb70  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cb78  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cb80  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cb88  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cb90  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cb98  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cba0  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cba8  ........

; ----------------------------------------------------------------------
; DATOS colores: 768 bytes: un color por caracter, como en el Spectrum. El
;   programa lo repite en sus ocho lineas
;   0xcbb0..0xceb0  (768 bytes)
DATA_colores:
	defb 01ah,01ah,01ah,01ah,01ah,016h,016h,016h,016h,016h,016h,016h,016h,016h,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh	; cbb0  ................................
	defb 01ah,01ah,01ah,01ah,01ah,016h,016h,016h,01ah,016h,016h,016h,016h,016h,01eh,01eh,01eh,01eh,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah	; cbd0  ................................
	defb 01ah,01ah,01ah,01ah,01ah,016h,016h,016h,017h,017h,016h,016h,016h,016h,01eh,01eh,01eh,014h,01eh,01ah,01ah,01ah,012h,017h,01dh,014h,012h,012h,01ah,01ah,01ah,01eh	; cbf0  ................................
	defb 01ah,01ah,01ah,01ah,016h,017h,016h,012h,012h,017h,017h,016h,016h,012h,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01ah,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh	; cc10  ................................
	defb 01ah,01ah,01ah,01ah,017h,017h,017h,012h,012h,017h,012h,017h,012h,012h,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh	; cc30  ................................
	defb 01ah,01ah,01ah,01ah,017h,017h,012h,012h,012h,017h,012h,017h,017h,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh	; cc50  ................................
	defb 01ah,01ah,012h,012h,017h,017h,012h,012h,017h,017h,017h,017h,01eh,01eh,01eh,01eh,01eh,01eh,014h,014h,012h,012h,012h,01ah,01ah,01ah,01eh,01eh,01eh,01eh,01eh,01eh	; cc70  ................................
	defb 01ah,01eh,012h,012h,017h,017h,017h,017h,012h,012h,012h,01eh,01eh,012h,012h,01eh,01eh,01eh,01eh,012h,012h,012h,012h,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah	; cc90  ................................
	defb 01ah,01ah,012h,012h,017h,017h,012h,012h,016h,016h,012h,01eh,01eh,012h,012h,012h,012h,012h,012h,012h,012h,012h,017h,017h,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah	; ccb0  ................................
	defb 01ah,01ah,01eh,012h,017h,017h,012h,012h,016h,016h,016h,012h,012h,012h,012h,012h,012h,012h,012h,012h,012h,017h,017h,017h,012h,01ah,01ah,01ah,01ah,01ah,01ah,01ah	; ccd0  ................................
	defb 01ah,01ah,01eh,012h,012h,017h,016h,016h,016h,016h,016h,012h,012h,012h,017h,017h,017h,012h,012h,012h,012h,012h,017h,017h,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah	; ccf0  ................................
	defb 01ah,01ah,01ah,012h,012h,017h,017h,016h,016h,016h,012h,012h,012h,012h,017h,017h,017h,012h,012h,012h,012h,012h,012h,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah	; cd10  ................................
	defb 01ah,01ah,01ah,012h,012h,012h,017h,016h,016h,012h,012h,012h,012h,012h,012h,017h,017h,012h,012h,012h,012h,012h,012h,01ah,014h,014h,014h,014h,01ah,01ah,01ah,01ah	; cd30  ................................
	defb 01ah,01ah,01ah,012h,012h,012h,012h,016h,016h,012h,012h,012h,012h,012h,012h,012h,012h,012h,012h,012h,012h,012h,012h,012h,012h,012h,012h,014h,014h,014h,01ah,01ah	; cd50  ................................
	defb 01ah,01ah,01ah,01ah,012h,012h,012h,012h,012h,012h,014h,014h,014h,014h,014h,01eh,012h,012h,012h,012h,012h,012h,012h,012h,012h,012h,012h,014h,014h,014h,01ah,01ah	; cd70  ................................
	defb 01ah,01ah,01ah,01ah,012h,014h,012h,012h,012h,014h,014h,014h,014h,014h,014h,014h,012h,012h,012h,012h,012h,012h,012h,012h,012h,014h,014h,014h,014h,014h,014h,01ah	; cd90  ................................
	defb 01ah,01ah,01ah,01ah,014h,014h,012h,012h,014h,014h,014h,014h,014h,014h,014h,014h,014h,012h,012h,012h,012h,012h,012h,012h,014h,014h,014h,014h,014h,014h,014h,014h	; cdb0  ................................
	defb 01ah,01ah,01ah,01ah,014h,014h,014h,012h,014h,014h,014h,014h,014h,014h,014h,014h,014h,012h,012h,012h,012h,012h,012h,012h,014h,014h,014h,014h,014h,014h,014h,014h	; cdd0  ................................
	defb 01ah,01ah,01ah,01ah,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h,01eh,012h,012h,012h,012h,012h,012h,014h,014h,014h,014h,014h,014h,014h,014h	; cdf0  ................................
	defb 01ah,01ah,01ah,01ah,014h,014h,014h,014h,014h,014h,017h,014h,014h,014h,014h,014h,014h,014h,012h,012h,012h,012h,012h,012h,014h,014h,014h,014h,014h,014h,014h,014h	; ce10  ................................
	defb 01ah,01ah,01ah,01ah,014h,017h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h,012h,012h,01ah,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h	; ce30  ................................
	defb 01ah,01ah,01ah,01ah,014h,014h,014h,014h,01ah,014h,014h,014h,014h,014h,014h,014h,014h,014h,01eh,01ah,01ah,01ah,014h,014h,014h,014h,014h,014h,014h,014h,014h,01ah	; ce50  ................................
	defb 01ah,01ah,01ah,01ah,01ah,014h,014h,01ah,01ah,014h,014h,014h,014h,014h,014h,014h,014h,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,014h,01ah,01ah,01ah,01ah,01ah	; ce70  ................................
	defb 01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,014h,014h,014h,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah	; ce90  ................................

; ----------------------------------------------------------------------
; DATOS relleno_ceb0: Relleno a 0xFF
;   0xceb0..0xcf08  (88 bytes)
DATA_relleno_ceb0:
	defb 000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ceb0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cec0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ced0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cee0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cef0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cf00  ........

; ======================================================================
; CODIGO 0xcf08..0xcf0b  (3 bytes)
; ======================================================================


inicio:
	jp pinta_carga		;cf08   ; BLOAD"cas:",R entra por aqui

; ----------------------------------------------------------------------
; DATOS entrada_basic: Seis bytes que deja el compilador: call 0x9088 / jp
;   0xD178. No los ejecuta nadie
;   0xcf0b..0xcf11  (6 bytes)
DATA_entrada_basic:
	defb 0cdh,088h,090h,0c3h,078h,0d1h	; cf0b

; ======================================================================
; CODIGO 0xcf11..0xcfb8  (167 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Un programa en BASIC compilado: dos FOR que escriben byte a byte con VPOKE y con la pantalla apagada
; ----------------------------------------------------------------------
pinta_carga:
	call arranca		;cf11   ; arranca la biblioteca: SCREEN 2 e interrupcion propia
	ld hl,0d1bch		;cf14   ; 0xD1BC, el color
	ex de,hl			;cf17
	ld a,001h		;cf18
	ld (de),a			;cf1a
	call apaga_pantalla		;cf1b   ; apaga la pantalla
	di			;cf1e   ; y nada de interrupciones
	ld hl,00000h		;cf1f   ; FOR i = 0 TO 6144
	ld (0d09ah),hl		;cf22   ; a el puntero
	ld hl,01800h		;cf25
	inc hl			;cf28
	ld (0d0ceh),hl		;cf29
pinta_patron:
	ld hl,0b3b0h		;cf2c   ; los patrones, desde 0xB3B0
	ld bc,(0d09ah)		;cf2f   ; el puntero
	add hl,bc			;cf33   ; 0xB3B0 + i
	ld l,(hl)			;cf34   ; PEEK
	ld h,000h		;cf35
	ld (0d098h),hl		;cf37   ; el valor para VPOKE
	call vpoke		;cf3a   ; VPOKE i, valor
	ld hl,(0d09ah)		;cf3d   ; el puntero
	inc hl			;cf40   ; NEXT
	ld (0d09ah),hl		;cf41   ; a el puntero
	ld de,(0d0ceh)		;cf44
	xor a			;cf48
	sbc hl,de		;cf49   ; falta i
	jp c,pinta_patron		;cf4b
	ld hl,02000h		;cf4e   ; los colores, desde 0x2000
	ld (0d09ch),hl		;cf51   ; a 0xFFFF: ninguna
	ld hl,0cbb0h		;cf54   ; FOR p = 0xCBB0 TO 0xCEAF
	ld (0d0b2h),hl		;cf57
	ld hl,0ceafh		;cf5a
	inc hl			;cf5d
	ld (0d0e6h),hl		;cf5e
pinta_color:
	ld hl,(0d0b2h)		;cf61
	ld l,(hl)			;cf64   ; PEEK(p)
	ld h,000h		;cf65
	ld (0d098h),hl		;cf67   ; el valor para VPOKE
	ld hl,00000h		;cf6a   ; FOR j = 0 TO 7: las ocho lineas del caracter
	ld (0d0b0h),hl		;cf6d
	ld hl,00007h		;cf70
	inc hl			;cf73
	ld (0d0e4h),hl		;cf74
pinta_color_linea:
	ld hl,(0d09ch)		;cf77   ; 0xFFFF: ninguna
	ld bc,(0d0b0h)		;cf7a
	add hl,bc			;cf7e   ; direccion + j
	ld (0d09ah),hl		;cf7f   ; a el puntero
	call vpoke		;cf82   ; VPOKE
	ld hl,(0d0b0h)		;cf85
	inc hl			;cf88   ; NEXT j
	ld (0d0b0h),hl		;cf89
	ld de,(0d0e4h)		;cf8c
	xor a			;cf90
	sbc hl,de		;cf91
	jp c,pinta_color_linea		;cf93   ; faltan
	ld hl,(0d09ch)		;cf96   ; 0xFFFF: ninguna
	ld bc,00008h		;cf99   ; el caracter siguiente
	add hl,bc			;cf9c
	ld (0d09ch),hl		;cf9d   ; a 0xFFFF: ninguna
	ld hl,(0d0b2h)		;cfa0
	inc hl			;cfa3   ; NEXT p
	ld (0d0b2h),hl		;cfa4
	ld de,(0d0e6h)		;cfa7
	xor a			;cfab
	sbc hl,de		;cfac
	jp c,pinta_color		;cfae   ; faltan
	ei			;cfb1   ; ya se pueden atender
	call enciende_pantalla		;cfb2   ; enciende la pantalla: aparece de golpe
	jp v_vuelve_al_basic		;cfb5   ; y vuelve al BASIC, que carga el fichero siguiente

; ----------------------------------------------------------------------
; DATOS resto_cfb8: Restos de otra version: jp 0xD178, dos bytes y otro jp
;   0xD178
;   0xcfb8..0xcfc0  (8 bytes)
DATA_resto_cfb8:
	defb 0c3h,078h,0d1h,078h,0d1h,0c3h,078h,0d1h	; cfb8  .x.x..x.

; ----------------------------------------------------------------------
; DATOS relleno_cfc0: Relleno
;   0xcfc0..0xd098  (216 bytes)
DATA_relleno_cfc0:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cfc0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cfd0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cfe0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cff0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d000  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d010  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d020  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d030  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d040  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d050  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d060  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d070  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; d080  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; d090  ........

; ----------------------------------------------------------------------
; DATOS parametros: Parametros del motor y contadores de los FOR del programa.
;   En la cinta, casi todo a 0xFF
;   0xd098..0xd100  (104 bytes)
DATA_parametros:
	defb 01ah,000h,0ffh,037h,000h,038h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; d098  ...7.8..........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,008h,000h,0b0h,0ceh,0ffh,0ffh,0ffh,0ffh	; d0a8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; d0b8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,001h,018h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; d0c8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,008h,000h,0b0h,0ceh	; d0d8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; d0e8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; d0f8  ........

; ----------------------------------------------------------------------
; DATOS nombresTeclas: Los ocho rotulos de definir las teclas, de nueve
;   letras: DERECHA, IZQUIERDA, ARRIBA, FUEGO-1, ABAJO, FUEGO-2, REINICIAR y
;   PAUSA
;   0xd100..0xd148  (72 bytes)
DATA_nombresTeclas:
	defb 020h,020h,052h,049h,047h,048h,054h,020h,020h	; d100    RIGHT  
	defb 020h,020h,04ch,045h,046h,054h,020h,020h,020h	; d109    LEFT   
	defb 020h,020h,020h,055h,050h,020h,020h,020h,020h	; d112     UP    
	defb 020h,046h,049h,052h,045h,02dh,031h,020h,020h	; d11b   FIRE-1  
	defb 020h,020h,044h,04fh,057h,04eh,020h,020h,020h	; d124    DOWN   
	defb 020h,046h,049h,052h,045h,02dh,032h,020h,020h	; d12d   FIRE-2  
	defb 020h,020h,041h,042h,04fh,052h,054h,020h,020h	; d136    ABORT  
	defb 020h,020h,050h,041h,055h,053h,045h,020h,020h	; d13f    PAUSE  

; ----------------------------------------------------------------------
; DATOS resto_d148: Veintisiete bytes que no se leen
;   0xd148..0xd163  (27 bytes)
DATA_resto_d148:
	defb 0b3h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d148  ................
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
	defb 001h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; d1bc  ........

; ----------------------------------------------------------------------
; DATOS registrosVDP: Los ocho registros del VDP: SCREEN 2
;   0xd1c4..0xd1cc  (8 bytes)
DATA_registrosVDP:
	defb 002h,0e0h,006h,0ffh,003h,036h,007h,001h	; d1c4  .....6..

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
	defb 000h,08bh,003h,002h,040h,08bh,0aeh,089h	; d221  ....@...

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
	nop			;d47f   ; INITXT
	nop			;d480
	nop			;d481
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
	cp 005h		;d5cd   ; el codigo 0x64 vuelve al BASIC. No esta en la tabla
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
input_cursor:
	ld a,05fh		;d699   ; el cursor: lo pinta y vuelve atras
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
; DATOS resto_d9b6: El ultimo byte del fichero
;   0xd9b6..0xd9b7  (1 bytes)
DATA_resto_d9b6:
	defb 0ffh	; d9b6
