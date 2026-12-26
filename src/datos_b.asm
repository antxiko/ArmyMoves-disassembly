; ==========================================================================
; ARMY MOVES - MSX (Dinamic) - los datos de la segunda parte, donde el juego los lee (fichero grppe, cara B)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x04150


; ----------------------------------------------------------------------
; DATOS pieza_2: Pieza 0, 1 y 2: la bandera del despacho. 56 lineas x 2
;   caracteres
;   0x4150..0x41c2  (114 bytes)

; ----------------------------------------------------------------------
; ===== LAS PIEZAS DE LAS SALAS =====
; Alto en lineas, ancho en caracteres y sus lineas, sin mascara
; ----------------------------------------------------------------------
DATA_pieza_2:
	defb 038h,002h	; 4150
	defb 000h,000h	; 4152
	defb 001h,000h	; 4154
	defb 000h,000h	; 4156
	defb 003h,080h	; 4158
	defb 001h,000h	; 415a
	defb 000h,000h	; 415c
	defb 001h,000h	; 415e
	defb 001h,000h	; 4160
	defb 001h,040h	; 4162
	defb 001h,0a0h	; 4164
	defb 001h,070h	; 4166
	defb 002h,030h	; 4168
	defb 002h,070h	; 416a
	defb 002h,018h	; 416c
	defb 001h,058h	; 416e
	defb 001h,0bch	; 4170
	defb 001h,06ch	; 4172
	defb 001h,0b6h	; 4174
	defb 002h,06ah	; 4176
	defb 002h,0b2h	; 4178
	defb 002h,01bh	; 417a
	defb 001h,0b7h	; 417c
	defb 001h,05fh	; 417e
	defb 001h,01eh	; 4180
	defb 001h,0b6h	; 4182
	defb 000h,068h	; 4184
	defb 002h,0f4h	; 4186
	defb 005h,0e8h	; 4188
	defb 00ah,0d0h	; 418a
	defb 005h,0a0h	; 418c
	defb 00bh,0c0h	; 418e
	defb 017h,080h	; 4190
	defb 00bh,080h	; 4192
	defb 036h,080h	; 4194
	defb 02ch,080h	; 4196
	defb 01ch,080h	; 4198
	defb 02ch,080h	; 419a
	defb 01ch,080h	; 419c
	defb 02ch,080h	; 419e
	defb 01ch,080h	; 41a0
	defb 00eh,080h	; 41a2
	defb 014h,080h	; 41a4
	defb 00ah,080h	; 41a6
	defb 005h,080h	; 41a8
	defb 002h,080h	; 41aa
	defb 003h,080h	; 41ac
	defb 001h,080h	; 41ae
	defb 001h,080h	; 41b0
	defb 000h,080h	; 41b2
	defb 001h,080h	; 41b4
	defb 000h,080h	; 41b6
	defb 001h,080h	; 41b8
	defb 001h,080h	; 41ba
	defb 003h,0c0h	; 41bc
	defb 00ah,0a0h	; 41be
	defb 03dh,054h	; 41c0

; ----------------------------------------------------------------------
; DATOS pieza_3: Pieza 3: la mesa. 16 lineas x 3 caracteres
;   0x41c2..0x41f4  (50 bytes)
DATA_pieza_3:
	defb 010h,003h	; 41c2
	defb 0ffh,0ffh,0ffh	; 41c4
	defb 0ffh,0ffh,0ffh	; 41c7
	defb 0ffh,0ffh,0ffh	; 41ca
	defb 000h,010h,000h	; 41cd
	defb 000h,038h,000h	; 41d0
	defb 000h,06ch,000h	; 41d3
	defb 000h,074h,000h	; 41d6
	defb 000h,074h,000h	; 41d9
	defb 000h,038h,000h	; 41dc
	defb 000h,010h,000h	; 41df
	defb 000h,038h,000h	; 41e2
	defb 01eh,038h,0f0h	; 41e5
	defb 03fh,0e7h,0fch	; 41e8
	defb 063h,0ffh,086h	; 41eb
	defb 0f0h,010h,00fh	; 41ee
	defb 060h,000h,006h	; 41f1

; ----------------------------------------------------------------------
; DATOS pieza_4: Pieza 4: la mesa, con el borde de la derecha. 16 lineas x 3
;   caracteres
;   0x41f4..0x4226  (50 bytes)
DATA_pieza_4:
	defb 010h,003h	; 41f4
	defb 0ffh,0ffh,0ffh	; 41f6
	defb 0fah,0aah,0aah	; 41f9
	defb 0fdh,055h,055h	; 41fc
	defb 000h,010h,000h	; 41ff
	defb 000h,038h,000h	; 4202
	defb 000h,06ch,000h	; 4205
	defb 000h,074h,000h	; 4208
	defb 000h,074h,000h	; 420b
	defb 000h,038h,000h	; 420e
	defb 000h,010h,000h	; 4211
	defb 000h,038h,000h	; 4214
	defb 01eh,038h,0f0h	; 4217
	defb 03fh,0e7h,0fch	; 421a
	defb 063h,0ffh,086h	; 421d
	defb 0f0h,010h,00fh	; 4220
	defb 060h,000h,006h	; 4223

; ----------------------------------------------------------------------
; DATOS pieza_5: Pieza 5: la caja fuerte. 24 lineas x 3 caracteres
;   0x4226..0x4270  (74 bytes)
DATA_pieza_5:
	defb 018h,003h	; 4226
	defb 01fh,0ffh,0f8h	; 4228
	defb 030h,000h,00ch	; 422b
	defb 022h,0afh,0e4h	; 422e
	defb 065h,0ffh,0e6h	; 4231
	defb 06bh,0e7h,0f6h	; 4234
	defb 067h,0d3h,0f6h	; 4237
	defb 06bh,0cbh,0f6h	; 423a
	defb 067h,0e7h,0f6h	; 423d
	defb 06bh,0ffh,0f6h	; 4240
	defb 067h,0feh,036h	; 4243
	defb 06ah,03dh,096h	; 4246
	defb 065h,05eh,056h	; 4249
	defb 06ah,02fh,096h	; 424c
	defb 068h,08fh,0f6h	; 424f
	defb 06ah,02fh,0f6h	; 4252
	defb 065h,05fh,0f6h	; 4255
	defb 06ah,03fh,0f6h	; 4258
	defb 065h,0dfh,0e6h	; 425b
	defb 022h,0abh,0e4h	; 425e
	defb 030h,000h,00ch	; 4261
	defb 01fh,0ffh,0f0h	; 4264
	defb 000h,000h,000h	; 4267
	defb 00bh,000h,0f0h	; 426a
	defb 00fh,000h,0f0h	; 426d

; ----------------------------------------------------------------------
; DATOS pieza_6: Pieza 6: el estandarte. 48 lineas x 4 caracteres
;   0x4270..0x4332  (194 bytes)
DATA_pieza_6:
	defb 030h,004h	; 4270
	defb 000h,000h,000h,000h	; 4272
	defb 000h,000h,000h,000h	; 4276
	defb 000h,000h,000h,000h	; 427a
	defb 000h,000h,000h,000h	; 427e
	defb 020h,008h,008h,004h	; 4282
	defb 060h,008h,008h,006h	; 4286
	defb 0ffh,0f7h,0f7h,0ffh	; 428a
	defb 060h,000h,000h,006h	; 428e
	defb 028h,018h,018h,014h	; 4292
	defb 00eh,07eh,07eh,070h	; 4296
	defb 00fh,0bfh,07fh,070h	; 429a
	defb 00fh,07eh,0beh,0a0h	; 429e
	defb 00eh,0bfh,07fh,050h	; 42a2
	defb 00fh,07fh,0beh,0a0h	; 42a6
	defb 00fh,0bfh,07fh,0d0h	; 42aa
	defb 00eh,000h,000h,060h	; 42ae
	defb 00eh,000h,000h,050h	; 42b2
	defb 00eh,01fh,0f8h,060h	; 42b6
	defb 00eh,00fh,0f0h,050h	; 42ba
	defb 00eh,047h,0e2h,060h	; 42be
	defb 00eh,063h,0c6h,050h	; 42c2
	defb 00eh,073h,0ceh,060h	; 42c6
	defb 00eh,07dh,0beh,050h	; 42ca
	defb 00eh,07fh,0feh,060h	; 42ce
	defb 00ah,07fh,0feh,070h	; 42d2
	defb 006h,07dh,0beh,060h	; 42d6
	defb 00ah,073h,0ceh,070h	; 42da
	defb 006h,063h,0c6h,050h	; 42de
	defb 00ah,047h,0e2h,060h	; 42e2
	defb 006h,00fh,0f0h,050h	; 42e6
	defb 00eh,01fh,0f8h,060h	; 42ea
	defb 006h,000h,000h,050h	; 42ee
	defb 00ah,000h,000h,060h	; 42f2
	defb 007h,0ffh,0bfh,0d0h	; 42f6
	defb 00bh,0dfh,07eh,0a0h	; 42fa
	defb 00fh,0afh,0bdh,050h	; 42fe
	defb 007h,057h,07eh,0a0h	; 4302
	defb 00bh,0abh,0bdh,050h	; 4306
	defb 009h,0d7h,07ah,090h	; 430a
	defb 00ah,0abh,0b5h,050h	; 430e
	defb 002h,055h,07ah,040h	; 4312
	defb 002h,0abh,0b5h,040h	; 4316
	defb 000h,095h,069h,000h	; 431a
	defb 000h,0abh,0b5h,000h	; 431e
	defb 000h,025h,064h,000h	; 4322
	defb 000h,02bh,094h,000h	; 4326
	defb 000h,008h,010h,000h	; 432a
	defb 000h,002h,040h,000h	; 432e

; ----------------------------------------------------------------------
; DATOS pieza_7: Pieza 7: el mapamundi. 40 lineas x 8 caracteres
;   0x4332..0x4474  (322 bytes)
DATA_pieza_7:
	defb 028h,008h	; 4332
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4334  ........
	defb 082h,0a0h,000h,0aah,000h,00ah,0aah,001h	; 433c  ........
	defb 085h,055h,041h,005h,000h,054h,005h,001h	; 4344  .UA..T..
	defb 088h,00ah,0a2h,070h,080h,021h,0e0h,0a1h	; 434c  ...p.!..
	defb 09bh,0e0h,015h,07eh,041h,04eh,0fch,051h	; 4354  ...~AN.Q
	defb 093h,0f9h,088h,07eh,080h,09dh,0feh,009h	; 435c  ...~....
	defb 08bh,0ffh,0c2h,039h,042h,05bh,0ffh,0d1h	; 4364  ...9B[..
	defb 093h,0ffh,0cch,0b2h,090h,091h,0ffh,0c9h	; 436c  ........
	defb 088h,0ffh,08dh,005h,005h,047h,0ffh,085h	; 4374  .....G..
	defb 094h,0ffh,09ch,0a8h,00ah,007h,0ffh,0e5h	; 437c  ........
	defb 08ah,0ffh,0feh,050h,050h,04fh,0ffh,0f3h	; 4384  ...PPO..
	defb 084h,0ffh,0feh,0a0h,024h,0ffh,0ffh,0f5h	; 438c  ....$...
	defb 088h,0ffh,0deh,048h,044h,0ffh,0afh,0f3h	; 4394  ...HD...
	defb 0a5h,0feh,0bch,0a0h,028h,03fh,057h,0e5h	; 439c  ....(?W.
	defb 089h,0fdh,07dh,000h,041h,0ffh,0ffh,0ebh	; 43a4  ..}.A...
	defb 095h,0ffh,0f8h,0a0h,0a3h,0ffh,0ffh,065h	; 43ac  .......e
	defb 0a9h,07fh,0c1h,040h,04fh,0ffh,0fdh,0e9h	; 43b4  ...@O...
	defb 084h,03fh,08ah,002h,02eh,07ch,0fch,0e5h	; 43bc  .?...|..
	defb 08ah,08fh,015h,020h,046h,01ch,078h,0ebh	; 43c4  ... F.x.
	defb 085h,04ch,04ah,080h,0a0h,019h,078h,045h	; 43cc  .LJ...xE
	defb 082h,0ach,041h,001h,046h,00ah,032h,009h	; 43d4  ..A.F.2.
	defb 081h,046h,012h,042h,01fh,0d9h,005h,051h	; 43dc  .F.B...Q
	defb 082h,01fh,081h,001h,07fh,0c2h,0aah,0a1h	; 43e4  ........
	defb 084h,07fh,0f2h,002h,07fh,0e1h,050h,001h	; 43ec  ......P.
	defb 088h,0ffh,0f4h,084h,0ffh,0fah,003h,049h	; 43f4  .......I
	defb 085h,0dfh,0e2h,002h,0ffh,0f9h,00ch,021h	; 43fc  .......!
	defb 089h,0bfh,0e4h,084h,0ffh,0f2h,011h,011h	; 4404  ........
	defb 085h,0dfh,08ah,002h,03fh,0f1h,023h,081h	; 440c  ....?.#.
	defb 088h,0efh,094h,002h,083h,0f2h,04fh,0d1h	; 4414  ......O.
	defb 084h,07eh,029h,005h,053h,0f5h,09fh,0c9h	; 441c  .~).S...
	defb 0a2h,03ch,054h,000h,0abh,0f2h,04ch,0d1h	; 4424  .<T...L.
	defb 089h,03ch,0a0h,040h,053h,0f5h,020h,049h	; 442c  .<.@S. I
	defb 080h,0bdh,008h,040h,009h,0e2h,095h,011h	; 4434  ...@....
	defb 085h,038h,0a0h,0e0h,004h,0e4h,002h,0a1h	; 443c  .8......
	defb 088h,0b1h,003h,0b8h,002h,009h,020h,051h	; 4444  ...... Q
	defb 081h,032h,040h,0e2h,0a1h,054h,001h,001h	; 444c  .2@..T..
	defb 094h,094h,080h,041h,050h,0a8h,010h,001h	; 4454  ...AP...
	defb 080h,042h,000h,040h,000h,000h,000h,001h	; 445c  .B.@....
	defb 080h,02ch,000h,000h,000h,000h,000h,001h	; 4464  .,......
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 446c  ........

; ----------------------------------------------------------------------
; DATOS pieza_8: Pieza 8: el suelo de baldosas. 8 lineas x 1 caracteres
;   0x4474..0x447e  (10 bytes)
DATA_pieza_8:
	defb 008h,001h	; 4474
	defb 00fh	; 4476
	defb 0f0h	; 4477
	defb 0f0h	; 4478
	defb 00fh	; 4479
	defb 00fh	; 447a
	defb 0f0h	; 447b
	defb 0f0h	; 447c
	defb 0f0h	; 447d

; ----------------------------------------------------------------------
; DATOS pieza_9: Pieza 9: el aguila. 24 lineas x 5 caracteres
;   0x447e..0x44f8  (122 bytes)
DATA_pieza_9:
	defb 018h,005h	; 447e
	defb 000h,000h,000h,000h,000h	; 4480
	defb 000h,000h,03ch,000h,000h	; 4485
	defb 000h,000h,063h,000h,000h	; 448a
	defb 000h,000h,07fh,080h,000h	; 448f
	defb 000h,000h,02ch,080h,000h	; 4494
	defb 000h,000h,010h,000h,000h	; 4499
	defb 000h,000h,02ch,000h,000h	; 449e
	defb 0ffh,0f0h,014h,00fh,0ffh	; 44a3
	defb 000h,00fh,0a9h,0f0h,000h	; 44a8
	defb 03fh,05fh,05eh,0fah,0fch	; 44ad
	defb 000h,001h,03eh,080h,000h	; 44b2
	defb 00fh,0d5h,05ch,0abh,0f0h	; 44b7
	defb 000h,00fh,03eh,0f0h,000h	; 44bc
	defb 003h,0f0h,05dh,00fh,0c0h	; 44c1
	defb 000h,000h,03eh,000h,000h	; 44c6
	defb 000h,000h,056h,000h,000h	; 44cb
	defb 000h,000h,014h,000h,000h	; 44d0
	defb 000h,001h,0abh,000h,000h	; 44d5
	defb 000h,003h,055h,080h,000h	; 44da
	defb 000h,006h,06ch,0c0h,000h	; 44df
	defb 000h,006h,0c6h,0c0h,000h	; 44e4
	defb 000h,00ch,0eeh,060h,000h	; 44e9
	defb 000h,008h,0c6h,020h,000h	; 44ee
	defb 000h,000h,082h,000h,000h	; 44f3

; ----------------------------------------------------------------------
; DATOS pieza_10: Pieza 10: el cordon de la lampara. 8 lineas x 1 caracteres
;   0x44f8..0x4502  (10 bytes)
DATA_pieza_10:
	defb 008h,001h	; 44f8
	defb 00ch	; 44fa
	defb 004h	; 44fb
	defb 008h	; 44fc
	defb 00ch	; 44fd
	defb 004h	; 44fe
	defb 008h	; 44ff
	defb 00ch	; 4500
	defb 004h	; 4501

; ----------------------------------------------------------------------
; DATOS pieza_11: Pieza 11: la lampara. 8 lineas x 3 caracteres
;   0x4502..0x451c  (26 bytes)
DATA_pieza_11:
	defb 008h,003h	; 4502
	defb 000h,057h,000h	; 4504
	defb 000h,007h,000h	; 4507
	defb 001h,0afh,0c0h	; 450a
	defb 005h,05fh,0f0h	; 450d
	defb 00ah,0ffh,0f8h	; 4510
	defb 015h,07fh,0fch	; 4513
	defb 000h,000h,0fch	; 4516
	defb 03fh,0ffh,0feh	; 4519

; ----------------------------------------------------------------------
; DATOS pieza_12: Pieza 12: el suelo de tarima. 8 lineas x 1 caracteres
;   0x451c..0x4526  (10 bytes)
DATA_pieza_12:
	defb 008h,001h	; 451c
	defb 0ffh	; 451e
	defb 0aah	; 451f
	defb 000h	; 4520
	defb 0ffh	; 4521
	defb 000h	; 4522
	defb 0ffh	; 4523
	defb 0ffh	; 4524
	defb 000h	; 4525

; ----------------------------------------------------------------------
; DATOS pieza_13: Pieza 13: el suelo de alfombra. 8 lineas x 1 caracteres
;   0x4526..0x4530  (10 bytes)
DATA_pieza_13:
	defb 008h,001h	; 4526
	defb 0ffh	; 4528
	defb 0ffh	; 4529
	defb 000h	; 452a
	defb 0aah	; 452b
	defb 000h	; 452c
	defb 0aah	; 452d
	defb 055h	; 452e
	defb 000h	; 452f

; ----------------------------------------------------------------------
; DATOS pieza_14: Pieza 14: el archivador. 8 lineas x 2 caracteres
;   0x4530..0x4542  (18 bytes)
DATA_pieza_14:
	defb 008h,002h	; 4530
	defb 000h,000h	; 4532
	defb 07fh,0feh	; 4534
	defb 07fh,0feh	; 4536
	defb 07ch,03eh	; 4538
	defb 07fh,0feh	; 453a
	defb 07fh,0feh	; 453c
	defb 07fh,0feh	; 453e
	defb 000h,000h	; 4540

; ----------------------------------------------------------------------
; DATOS pieza_15: Pieza 15: la torre de vigilancia. 56 lineas x 4 caracteres
;   0x4542..0x4624  (226 bytes)
DATA_pieza_15:
	defb 038h,004h	; 4542
	defb 000h,003h,0c0h,000h	; 4544
	defb 000h,005h,0a0h,000h	; 4548
	defb 000h,019h,098h,000h	; 454c
	defb 000h,027h,0e4h,000h	; 4550
	defb 000h,0ddh,0bbh,000h	; 4554
	defb 001h,033h,0cch,080h	; 4558
	defb 006h,0efh,0f7h,060h	; 455c
	defb 009h,099h,099h,090h	; 4560
	defb 000h,000h,000h,000h	; 4564
	defb 000h,000h,000h,000h	; 4568
	defb 000h,000h,000h,000h	; 456c
	defb 000h,000h,000h,000h	; 4570
	defb 000h,000h,000h,000h	; 4574
	defb 000h,000h,000h,000h	; 4578
	defb 000h,000h,000h,000h	; 457c
	defb 000h,000h,000h,000h	; 4580
	defb 001h,079h,09eh,080h	; 4584
	defb 007h,0a5h,0a5h,0e0h	; 4588
	defb 019h,07fh,0feh,098h	; 458c
	defb 00dh,0e1h,087h,0b0h	; 4590
	defb 006h,01dh,0b8h,060h	; 4594
	defb 001h,0e3h,047h,080h	; 4598
	defb 000h,0c3h,043h,000h	; 459c
	defb 000h,0d3h,08bh,000h	; 45a0
	defb 001h,08bh,051h,080h	; 45a4
	defb 001h,083h,081h,080h	; 45a8
	defb 001h,08fh,071h,080h	; 45ac
	defb 003h,037h,0ach,0c0h	; 45b0
	defb 003h,0d3h,04bh,0c0h	; 45b4
	defb 003h,083h,081h,0c0h	; 45b8
	defb 002h,043h,042h,040h	; 45bc
	defb 006h,0b3h,08dh,060h	; 45c0
	defb 006h,02fh,074h,060h	; 45c4
	defb 006h,003h,080h,060h	; 45c8
	defb 004h,00fh,070h,020h	; 45cc
	defb 00ch,037h,0ach,030h	; 45d0
	defb 00ch,0d3h,04bh,030h	; 45d4
	defb 00fh,043h,082h,0f0h	; 45d8
	defb 00ch,003h,040h,030h	; 45dc
	defb 01fh,003h,080h,0f8h	; 45e0
	defb 01ah,0c3h,043h,058h	; 45e4
	defb 018h,0b3h,08dh,018h	; 45e8
	defb 018h,02fh,074h,018h	; 45ec
	defb 030h,003h,080h,00ch	; 45f0
	defb 030h,00fh,070h,00ch	; 45f4
	defb 030h,037h,0ach,00ch	; 45f8
	defb 030h,0d3h,04bh,00ch	; 45fc
	defb 073h,043h,082h,0ceh	; 4600
	defb 06dh,003h,040h,0b6h	; 4604
	defb 070h,003h,080h,00eh	; 4608
	defb 0ech,003h,040h,037h	; 460c
	defb 0cbh,003h,080h,0d3h	; 4610
	defb 0c2h,0c3h,043h,043h	; 4614
	defb 0c0h,0b3h,08dh,003h	; 4618
	defb 0c0h,02fh,074h,003h	; 461c
	defb 0c0h,00bh,090h,003h	; 4620

; ----------------------------------------------------------------------
; DATOS pieza_16: Pieza 16: el candelabro. 24 lineas x 2 caracteres
;   0x4624..0x4656  (50 bytes)
DATA_pieza_16:
	defb 018h,002h	; 4624
	defb 000h,000h	; 4626
	defb 000h,000h	; 4628
	defb 000h,000h	; 462a
	defb 000h,000h	; 462c
	defb 002h,000h	; 462e
	defb 041h,004h	; 4630
	defb 082h,008h	; 4632
	defb 040h,004h	; 4634
	defb 003h,000h	; 4636
	defb 0c3h,00ch	; 4638
	defb 0c3h,00ch	; 463a
	defb 0c3h,00ch	; 463c
	defb 0c3h,00ch	; 463e
	defb 0c3h,00ch	; 4640
	defb 0c3h,00ch	; 4642
	defb 000h,000h	; 4644
	defb 0e3h,01ch	; 4646
	defb 064h,098h	; 4648
	defb 01bh,0e0h	; 464a
	defb 007h,080h	; 464c
	defb 003h,000h	; 464e
	defb 005h,080h	; 4650
	defb 00ah,0c0h	; 4652
	defb 035h,0f0h	; 4654

; ----------------------------------------------------------------------
; DATOS pieza_17: Pieza 17: el sillon. 24 lineas x 3 caracteres
;   0x4656..0x46a0  (74 bytes)
DATA_pieza_17:
	defb 018h,003h	; 4656
	defb 03ch,07ch,03eh	; 4658
	defb 0ffh,0d6h,0d5h	; 465b
	defb 0ech,0afh,02bh	; 465e
	defb 0ddh,05fh,09fh	; 4661
	defb 06ch,0bfh,0aeh	; 4664
	defb 03dh,07fh,09ch	; 4667
	defb 03ch,0bfh,0ach	; 466a
	defb 00dh,07fh,090h	; 466d
	defb 00ch,0bfh,0a0h	; 4670
	defb 034h,05fh,01ch	; 4673
	defb 07eh,0afh,02eh	; 4676
	defb 0f6h,000h,057h	; 4679
	defb 0ech,0bfh,09bh	; 467c
	defb 0f9h,07fh,0d5h	; 467f
	defb 06ah,0bfh,0eah	; 4682
	defb 035h,057h,0e4h	; 4685
	defb 008h,000h,018h	; 4688
	defb 015h,0ffh,0f0h	; 468b
	defb 00fh,0ffh,0e8h	; 468e
	defb 017h,0ffh,0f0h	; 4691
	defb 00ah,0aah,0a8h	; 4694
	defb 001h,000h,010h	; 4697
	defb 00fh,000h,0f0h	; 469a
	defb 00fh,000h,0f0h	; 469d

; ----------------------------------------------------------------------
; DATOS pieza_18: Pieza 18: la cabeza de ciervo. 32 lineas x 3 caracteres
;   0x46a0..0x4702  (98 bytes)
DATA_pieza_18:
	defb 020h,003h	; 46a0
	defb 083h,000h,0c1h	; 46a2
	defb 08ch,000h,031h	; 46a5
	defb 04ch,000h,032h	; 46a8
	defb 030h,000h,00ch	; 46ab
	defb 030h,000h,00ch	; 46ae
	defb 0f0h,000h,00fh	; 46b1
	defb 033h,000h,0cch	; 46b4
	defb 03ch,0c3h,008h	; 46b7
	defb 01eh,003h,038h	; 46ba
	defb 003h,000h,0c0h	; 46bd
	defb 000h,0f0h,040h	; 46c0
	defb 000h,09eh,0e0h	; 46c3
	defb 001h,07fh,0e0h	; 46c6
	defb 000h,0bah,0c0h	; 46c9
	defb 000h,071h,000h	; 46cc
	defb 000h,072h,080h	; 46cf
	defb 000h,0ffh,038h	; 46d2
	defb 001h,0feh,09ch	; 46d5
	defb 003h,0ffh,04ch	; 46d8
	defb 007h,0feh,0e4h	; 46db
	defb 002h,0d5h,0ech	; 46de
	defb 007h,0a3h,0ech	; 46e1
	defb 003h,047h,0ech	; 46e4
	defb 000h,00bh,0cch	; 46e7
	defb 000h,0c7h,0bch	; 46ea
	defb 000h,0cbh,098h	; 46ed
	defb 000h,0e5h,038h	; 46f0
	defb 000h,0eah,078h	; 46f3
	defb 000h,074h,0f0h	; 46f6
	defb 000h,071h,0e0h	; 46f9
	defb 000h,03bh,0c0h	; 46fc
	defb 000h,01fh,080h	; 46ff

; ----------------------------------------------------------------------
; DATOS pieza_19: Pieza 19: el mapa pequeno. 24 lineas x 4 caracteres
;   0x4702..0x4764  (98 bytes)
DATA_pieza_19:
	defb 018h,004h	; 4702
	defb 0ffh,0ffh,0ffh,0ffh	; 4704
	defb 0c0h,000h,000h,003h	; 4708
	defb 0c0h,054h,01fh,0fbh	; 470c
	defb 0c0h,021h,0ffh,0fbh	; 4710
	defb 0c1h,04eh,0ffh,0fbh	; 4714
	defb 0c0h,09dh,0ffh,07bh	; 4718
	defb 0c2h,05bh,0feh,03bh	; 471c
	defb 0d0h,091h,0fdh,05bh	; 4720
	defb 0c5h,047h,0f8h,00bh	; 4724
	defb 0cah,007h,0fdh,05bh	; 4728
	defb 0d0h,04fh,0feh,03bh	; 472c
	defb 0c4h,0ffh,0ffh,07bh	; 4730
	defb 0c4h,0ffh,0ffh,0fbh	; 4734
	defb 0c8h,03fh,0ffh,0fbh	; 4738
	defb 0c1h,0ffh,0ffh,0fbh	; 473c
	defb 0c7h,0ffh,0ffh,0fbh	; 4740
	defb 0c7h,0ffh,0fdh,0fbh	; 4744
	defb 0ceh,07ch,0fch,0fbh	; 4748
	defb 0d9h,01ch,078h,0fbh	; 474c
	defb 0c0h,019h,078h,043h	; 4750
	defb 0c6h,00ah,032h,003h	; 4754
	defb 0dfh,0d9h,005h,043h	; 4758
	defb 0c0h,000h,000h,003h	; 475c
	defb 0ffh,0ffh,0ffh,0ffh	; 4760

; ----------------------------------------------------------------------
; DATOS pieza_20: Pieza 20: el retrato del oficial. 48 lineas x 6 caracteres
;   0x4764..0x4886  (290 bytes)
DATA_pieza_20:
	defb 030h,006h	; 4764
	defb 000h,000h,000h,000h,000h,000h	; 4766
	defb 000h,000h,000h,000h,000h,000h	; 476c
	defb 007h,0ffh,0ffh,0ffh,0ffh,0e0h	; 4772
	defb 019h,0ffh,0ffh,0ffh,0ffh,098h	; 4778
	defb 01eh,0ffh,0ffh,0ffh,0ffh,078h	; 477e
	defb 01eh,000h,000h,000h,000h,078h	; 4784
	defb 01eh,000h,000h,000h,000h,078h	; 478a
	defb 01eh,000h,000h,000h,000h,078h	; 4790
	defb 01eh,000h,003h,080h,000h,078h	; 4796
	defb 01eh,000h,00fh,0e0h,000h,078h	; 479c
	defb 01eh,000h,01eh,0f0h,000h,078h	; 47a2
	defb 01eh,000h,0deh,076h,000h,078h	; 47a8
	defb 01eh,001h,0bdh,07bh,000h,078h	; 47ae
	defb 01eh,001h,0ffh,0ffh,000h,078h	; 47b4
	defb 01eh,000h,0f0h,03eh,000h,078h	; 47ba
	defb 01eh,000h,00fh,0c0h,000h,078h	; 47c0
	defb 01eh,000h,07fh,0fch,000h,078h	; 47c6
	defb 01eh,000h,09fh,0e0h,000h,078h	; 47cc
	defb 01eh,000h,0e7h,09ch,000h,078h	; 47d2
	defb 01eh,000h,0c0h,00ch,000h,078h	; 47d8
	defb 01eh,000h,0f7h,0bch,000h,078h	; 47de
	defb 01eh,000h,07fh,0f8h,000h,078h	; 47e4
	defb 01eh,000h,07fh,0f8h,000h,078h	; 47ea
	defb 01eh,000h,038h,073h,000h,078h	; 47f0
	defb 01eh,00ch,030h,030h,0c0h,078h	; 47f6
	defb 01eh,033h,037h,0b3h,030h,078h	; 47fc
	defb 01eh,00ch,03fh,0f0h,0cch,078h	; 4802
	defb 01eh,030h,09fh,0e4h,030h,038h	; 4808
	defb 01ch,003h,0dfh,0eeh,00ch,078h	; 480e
	defb 01eh,00dh,0e0h,01eh,080h,038h	; 4814
	defb 01ch,016h,0f4h,05eh,0e0h,078h	; 481a
	defb 01eh,03eh,0f2h,09dh,0f8h,038h	; 4820
	defb 01ch,03fh,045h,045h,0fch,078h	; 4826
	defb 01eh,03fh,0aah,0abh,0fch,038h	; 482c
	defb 01ch,03fh,0d9h,037h,07ch,058h	; 4832
	defb 01eh,03ah,0dah,0b5h,07ch,038h	; 4838
	defb 01ch,03dh,06dh,06ch,07ch,058h	; 483e
	defb 01ah,03fh,0ech,06eh,0f4h,038h	; 4844
	defb 01ch,03fh,0f5h,05eh,0cch,058h	; 484a
	defb 00ah,02fh,0f4h,05fh,0f4h,038h	; 4850
	defb 014h,000h,000h,000h,000h,058h	; 4856
	defb 00ah,000h,000h,000h,000h,028h	; 485c
	defb 014h,000h,000h,000h,000h,050h	; 4862
	defb 00ah,02ah,0aah,0aah,0a8h,0a8h	; 4868
	defb 01ch,0d5h,000h,003h,0f5h,018h	; 486e
	defb 007h,0feh,0bfh,0fbh,0fah,0a0h	; 4874
	defb 000h,001h,080h,003h,000h,000h	; 487a
	defb 000h,000h,0ffh,0feh,000h,000h	; 4880

; ----------------------------------------------------------------------
; DATOS pieza_21: Pieza 21: la piedra del edificio de la entrada. 32 lineas x
;   3 caracteres
;   0x4886..0x48e8  (98 bytes)
DATA_pieza_21:
	defb 020h,003h	; 4886
	defb 0fch,0cfh,0f3h	; 4888
	defb 0f2h,0a3h,0cfh	; 488b
	defb 0f1h,054h,00fh	; 488e
	defb 0f2h,0a8h,0cfh	; 4891
	defb 0cdh,0dch,0a3h	; 4894
	defb 02bh,0f3h,05ch	; 4897
	defb 057h,0c2h,0bfh	; 489a
	defb 0afh,0c5h,0ffh	; 489d
	defb 015h,0cbh,0f0h	; 48a0
	defb 0cah,034h,0c3h	; 48a3
	defb 0c0h,004h,00ah	; 48a6
	defb 0f0h,0aah,035h	; 48a9
	defb 0f3h,05dh,0cfh	; 48ac
	defb 0cah,0ffh,0c3h	; 48af
	defb 0cdh,07fh,0f0h	; 48b2
	defb 002h,0bfh,0fch	; 48b5
	defb 0a0h,07fh,0c3h	; 48b8
	defb 057h,03fh,03ah	; 48bb
	defb 0e8h,000h,015h	; 48be
	defb 0f4h,0f0h,0abh	; 48c1
	defb 0e1h,07ch,055h	; 48c4
	defb 0d2h,0f2h,0bah	; 48c7
	defb 0c5h,0cfh,07fh	; 48ca
	defb 0cah,0feh,0fch	; 48cd
	defb 035h,057h,0f0h	; 48d0
	defb 0cah,02ch,0c3h	; 48d3
	defb 0f0h,002h,00fh	; 48d6
	defb 0f0h,0efh,03fh	; 48d9
	defb 0c3h,0ffh,04fh	; 48dc
	defb 004h,0fch,083h	; 48df
	defb 0cbh,033h,070h	; 48e2
	defb 037h,0c2h,0fch	; 48e5

; ----------------------------------------------------------------------
; DATOS pieza_22: Pieza 22: la valla. 48 lineas x 1 caracteres
;   0x48e8..0x491a  (50 bytes)
DATA_pieza_22:
	defb 030h,001h	; 48e8
	defb 000h	; 48ea
	defb 030h	; 48eb
	defb 0ffh	; 48ec
	defb 003h	; 48ed
	defb 000h	; 48ee
	defb 0ffh	; 48ef
	defb 003h	; 48f0
	defb 0ffh	; 48f1
	defb 055h	; 48f2
	defb 022h	; 48f3
	defb 055h	; 48f4
	defb 088h	; 48f5
	defb 055h	; 48f6
	defb 022h	; 48f7
	defb 055h	; 48f8
	defb 088h	; 48f9
	defb 055h	; 48fa
	defb 022h	; 48fb
	defb 055h	; 48fc
	defb 088h	; 48fd
	defb 055h	; 48fe
	defb 022h	; 48ff
	defb 055h	; 4900
	defb 088h	; 4901
	defb 055h	; 4902
	defb 022h	; 4903
	defb 055h	; 4904
	defb 088h	; 4905
	defb 055h	; 4906
	defb 022h	; 4907
	defb 055h	; 4908
	defb 088h	; 4909
	defb 055h	; 490a
	defb 022h	; 490b
	defb 055h	; 490c
	defb 088h	; 490d
	defb 055h	; 490e
	defb 022h	; 490f
	defb 055h	; 4910
	defb 088h	; 4911
	defb 055h	; 4912
	defb 022h	; 4913
	defb 055h	; 4914
	defb 088h	; 4915
	defb 055h	; 4916
	defb 022h	; 4917
	defb 055h	; 4918
	defb 0ffh	; 4919

; ----------------------------------------------------------------------
; DATOS pieza_23: Pieza 23: el poste de la valla. 48 lineas x 1 caracteres
;   0x491a..0x494c  (50 bytes)
DATA_pieza_23:
	defb 030h,001h	; 491a
	defb 0e0h	; 491c
	defb 030h	; 491d
	defb 0fbh	; 491e
	defb 00ch	; 491f
	defb 006h	; 4920
	defb 0feh	; 4921
	defb 006h	; 4922
	defb 0feh	; 4923
	defb 056h	; 4924
	defb 026h	; 4925
	defb 056h	; 4926
	defb 08eh	; 4927
	defb 056h	; 4928
	defb 026h	; 4929
	defb 056h	; 492a
	defb 08eh	; 492b
	defb 056h	; 492c
	defb 026h	; 492d
	defb 056h	; 492e
	defb 08eh	; 492f
	defb 056h	; 4930
	defb 026h	; 4931
	defb 056h	; 4932
	defb 08eh	; 4933
	defb 056h	; 4934
	defb 026h	; 4935
	defb 056h	; 4936
	defb 08eh	; 4937
	defb 056h	; 4938
	defb 026h	; 4939
	defb 056h	; 493a
	defb 08eh	; 493b
	defb 056h	; 493c
	defb 026h	; 493d
	defb 056h	; 493e
	defb 08eh	; 493f
	defb 056h	; 4940
	defb 026h	; 4941
	defb 056h	; 4942
	defb 08eh	; 4943
	defb 056h	; 4944
	defb 026h	; 4945
	defb 056h	; 4946
	defb 08eh	; 4947
	defb 056h	; 4948
	defb 026h	; 4949
	defb 056h	; 494a
	defb 0feh	; 494b

; ----------------------------------------------------------------------
; DATOS pieza_24: Pieza 24: el ladrillo claro. 8 lineas x 1 caracteres
;   0x494c..0x4956  (10 bytes)
DATA_pieza_24:
	defb 008h,001h	; 494c
	defb 000h	; 494e
	defb 0aah	; 494f
	defb 0ffh	; 4950
	defb 0ffh	; 4951
	defb 000h	; 4952
	defb 055h	; 4953
	defb 0ffh	; 4954
	defb 0ffh	; 4955

; ----------------------------------------------------------------------
; DATOS pieza_25: Pieza 25: las tejas. 8 lineas x 1 caracteres
;   0x4956..0x4960  (10 bytes)
DATA_pieza_25:
	defb 008h,001h	; 4956
	defb 000h	; 4958
	defb 0feh	; 4959
	defb 0aah	; 495a
	defb 054h	; 495b
	defb 000h	; 495c
	defb 0feh	; 495d
	defb 0aah	; 495e
	defb 054h	; 495f

; ----------------------------------------------------------------------
; DATOS pieza_26: Pieza 26: la pared. 8 lineas x 1 caracteres
;   0x4960..0x496a  (10 bytes)
DATA_pieza_26:
	defb 008h,001h	; 4960
	defb 000h	; 4962
	defb 0f5h	; 4963
	defb 0e9h	; 4964
	defb 055h	; 4965
	defb 000h	; 4966
	defb 0afh	; 4967
	defb 04fh	; 4968
	defb 0afh	; 4969

; ----------------------------------------------------------------------
; DATOS pieza_27: Pieza 27: la ventana. 16 lineas x 3 caracteres
;   0x496a..0x499c  (50 bytes)
DATA_pieza_27:
	defb 010h,003h	; 496a
	defb 000h,000h,000h	; 496c
	defb 07fh,0ffh,0feh	; 496f
	defb 060h,018h,006h	; 4972
	defb 06ch,0dbh,032h	; 4975
	defb 064h,078h,006h	; 4978
	defb 066h,058h,00eh	; 497b
	defb 062h,0b8h,03eh	; 497e
	defb 06ah,010h,016h	; 4981
	defb 060h,01ah,006h	; 4984
	defb 064h,00bh,026h	; 4987
	defb 06ch,01ah,036h	; 498a
	defb 069h,03ah,036h	; 498d
	defb 063h,058h,0ceh	; 4990
	defb 06eh,09bh,0e2h	; 4993
	defb 06ah,03ah,0b6h	; 4996
	defb 07fh,0ffh,0feh	; 4999

; ----------------------------------------------------------------------
; DATOS pieza_28: Pieza 28: la otra ventana. 16 lineas x 3 caracteres
;   0x499c..0x49ce  (50 bytes)
DATA_pieza_28:
	defb 010h,003h	; 499c
	defb 000h,000h,000h	; 499e
	defb 07fh,0ffh,0feh	; 49a1
	defb 060h,018h,006h	; 49a4
	defb 06ch,0fbh,0b6h	; 49a7
	defb 065h,0bbh,086h	; 49aa
	defb 06eh,01bh,006h	; 49ad
	defb 06ch,019h,03eh	; 49b0
	defb 06ah,070h,096h	; 49b3
	defb 062h,01ah,006h	; 49b6
	defb 065h,08bh,026h	; 49b9
	defb 06ch,01ah,036h	; 49bc
	defb 069h,03ah,036h	; 49bf
	defb 063h,058h,0ceh	; 49c2
	defb 06eh,09bh,0f6h	; 49c5
	defb 06bh,0fah,0a6h	; 49c8
	defb 07fh,0ffh,0feh	; 49cb

; ----------------------------------------------------------------------
; DATOS pieza_29: Pieza 29: la reja. 16 lineas x 3 caracteres
;   0x49ce..0x4a00  (50 bytes)
DATA_pieza_29:
	defb 010h,003h	; 49ce
	defb 0ffh,0ffh,0ffh	; 49d0
	defb 0aah,000h,055h	; 49d3
	defb 0feh,000h,07fh	; 49d6
	defb 0ffh,081h,0ffh	; 49d9
	defb 0f9h,081h,09fh	; 49dc
	defb 0a9h,0e7h,095h	; 49df
	defb 0f8h,066h,01fh	; 49e2
	defb 0f8h,018h,01fh	; 49e5
	defb 0f8h,018h,01fh	; 49e8
	defb 0a8h,066h,015h	; 49eb
	defb 0f9h,0e7h,09fh	; 49ee
	defb 0f9h,081h,09fh	; 49f1
	defb 0ffh,081h,0ffh	; 49f4
	defb 0aah,000h,055h	; 49f7
	defb 0feh,000h,07fh	; 49fa
	defb 0ffh,0ffh,0ffh	; 49fd

; ----------------------------------------------------------------------
; DATOS pieza_30: Pieza 30: el bidon. 16 lineas x 2 caracteres
;   0x4a00..0x4a22  (34 bytes)
DATA_pieza_30:
	defb 010h,002h	; 4a00
	defb 055h,07eh	; 4a02
	defb 03fh,0fch	; 4a04
	defb 000h,000h	; 4a06
	defb 02fh,0fch	; 4a08
	defb 015h,0fch	; 4a0a
	defb 02ah,0bch	; 4a0c
	defb 000h,000h	; 4a0e
	defb 055h,07ch	; 4a10
	defb 03fh,0feh	; 4a12
	defb 000h,000h	; 4a14
	defb 02fh,0fch	; 4a16
	defb 015h,0fch	; 4a18
	defb 02ah,0bch	; 4a1a
	defb 000h,000h	; 4a1c
	defb 03fh,0fch	; 4a1e
	defb 055h,07eh	; 4a20

; ----------------------------------------------------------------------
; DATOS pieza_31: Pieza 31: la caja. 16 lineas x 3 caracteres
;   0x4a22..0x4a54  (50 bytes)
DATA_pieza_31:
	defb 010h,003h	; 4a22
	defb 01ch,000h,038h	; 4a24
	defb 03ch,0ffh,07ah	; 4a27
	defb 03dh,07eh,0fah	; 4a2a
	defb 01ch,000h,038h	; 4a2d
	defb 03dh,0bdh,0fah	; 4a30
	defb 03dh,0dbh,0fah	; 4a33
	defb 01ch,000h,038h	; 4a36
	defb 03dh,0e7h,0fah	; 4a39
	defb 03dh,0e7h,0fah	; 4a3c
	defb 01ch,000h,038h	; 4a3f
	defb 03dh,0dbh,0fah	; 4a42
	defb 03dh,0bdh,0fah	; 4a45
	defb 01ch,000h,038h	; 4a48
	defb 03dh,07eh,0fah	; 4a4b
	defb 03ch,0ffh,07ah	; 4a4e
	defb 01ch,000h,038h	; 4a51

; ----------------------------------------------------------------------
; DATOS pieza_32: Pieza 32: la palmera de arriba. 32 lineas x 5 caracteres
;   0x4a54..0x4af6  (162 bytes)
DATA_pieza_32:
	defb 020h,005h	; 4a54
	defb 000h,000h,000h,000h,000h	; 4a56
	defb 000h,000h,000h,000h,000h	; 4a5b
	defb 000h,000h,000h,00fh,000h	; 4a60
	defb 000h,000h,000h,038h,080h	; 4a65
	defb 000h,000h,001h,0e5h,040h	; 4a6a
	defb 001h,000h,003h,08ah,000h	; 4a6f
	defb 002h,0e0h,007h,050h,000h	; 4a74
	defb 003h,03ch,006h,020h,000h	; 4a79
	defb 000h,0c7h,00eh,050h,000h	; 4a7e
	defb 000h,0f9h,0cch,0a0h,0a0h	; 4a83
	defb 000h,03eh,0eah,0c7h,0f8h	; 4a88
	defb 000h,01fh,07dh,03ch,01ch	; 4a8d
	defb 000h,00fh,091h,0c2h,0a6h	; 4a92
	defb 000h,003h,0cbh,0b5h,052h	; 4a97
	defb 003h,0f1h,0d4h,02ah,0a9h	; 4a9c
	defb 00fh,0fch,063h,050h,015h	; 4aa1
	defb 01eh,00fh,034h,080h,003h	; 4aa6
	defb 019h,0e3h,091h,000h,001h	; 4aab
	defb 037h,0fdh,058h,0c0h,000h	; 4ab0
	defb 02fh,0e0h,0a5h,070h,000h	; 4ab5
	defb 02eh,00fh,0c4h,0feh,000h	; 4aba
	defb 038h,03dh,0b7h,019h,080h	; 4abf
	defb 010h,074h,0ceh,064h,0c0h	; 4ac4
	defb 000h,0f3h,0d4h,0afh,060h	; 4ac9
	defb 000h,0cfh,0cfh,015h,020h	; 4ace
	defb 001h,0bfh,095h,02ah,0b0h	; 4ad3
	defb 001h,07fh,02fh,085h,030h	; 4ad8
	defb 003h,07ch,0b5h,0a2h,090h	; 4add
	defb 002h,0f1h,04fh,0a0h,050h	; 4ae2
	defb 002h,0c0h,024h,0a0h,030h	; 4ae7
	defb 002h,0c0h,056h,0c0h,010h	; 4aec
	defb 001h,000h,02dh,080h,000h	; 4af1

; ----------------------------------------------------------------------
; DATOS pieza_33: Pieza 33: la hoja grande, que es suelo firme. 16 lineas x 4
;   caracteres
;   0x4af6..0x4b38  (66 bytes)
DATA_pieza_33:
	defb 010h,004h	; 4af6
	defb 000h,000h,000h,000h	; 4af8
	defb 000h,01fh,0f8h,000h	; 4afc
	defb 003h,0efh,0ffh,0c0h	; 4b00
	defb 01dh,03fh,04fh,0f8h	; 4b04
	defb 06ch,0f3h,0d5h,01eh	; 4b08
	defb 0f7h,0aah,0a2h,0afh	; 4b0c
	defb 06ch,025h,04ch,05dh	; 4b10
	defb 01ch,0b9h,0b7h,02ah	; 4b14
	defb 041h,000h,000h,045h	; 4b18
	defb 073h,01ch,032h,097h	; 4b1c
	defb 0bdh,0bch,0bfh,067h	; 4b20
	defb 07dh,077h,03fh,0d4h	; 4b24
	defb 022h,0beh,0bfh,0a2h	; 4b28
	defb 01dh,03dh,05dh,05ch	; 4b2c
	defb 006h,0abh,0aah,0a0h	; 4b30
	defb 000h,01fh,01ch,000h	; 4b34

; ----------------------------------------------------------------------
; DATOS pieza_34: Pieza 34: la liana. 16 lineas x 1 caracteres
;   0x4b38..0x4b4a  (18 bytes)
DATA_pieza_34:
	defb 010h,001h	; 4b38
	defb 060h	; 4b3a
	defb 0f0h	; 4b3b
	defb 0a8h	; 4b3c
	defb 070h	; 4b3d
	defb 028h	; 4b3e
	defb 034h	; 4b3f
	defb 018h	; 4b40
	defb 014h	; 4b41
	defb 018h	; 4b42
	defb 014h	; 4b43
	defb 038h	; 4b44
	defb 070h	; 4b45
	defb 028h	; 4b46
	defb 090h	; 4b47
	defb 0e0h	; 4b48
	defb 050h	; 4b49

; ----------------------------------------------------------------------
; DATOS pieza_35: Pieza 35: la orilla con plantas. 24 lineas x 5 caracteres
;   0x4b4a..0x4bc4  (122 bytes)
DATA_pieza_35:
	defb 018h,005h	; 4b4a
	defb 000h,000h,000h,000h,000h	; 4b4c
	defb 000h,000h,000h,000h,000h	; 4b51
	defb 000h,000h,000h,00fh,080h	; 4b56
	defb 000h,003h,080h,038h,0c0h	; 4b5b
	defb 000h,005h,060h,077h,020h	; 4b60
	defb 001h,0f0h,0b8h,0efh,0d0h	; 4b65
	defb 002h,07eh,0ddh,09ch,030h	; 4b6a
	defb 007h,08eh,06bh,0f0h,010h	; 4b6f
	defb 004h,073h,02bh,050h,000h	; 4b74
	defb 000h,03ch,0deh,0a1h,0e0h	; 4b79
	defb 00fh,01eh,065h,087h,0f8h	; 4b7e
	defb 031h,0ebh,02bh,03ch,01ch	; 4b83
	defb 06eh,005h,095h,0d3h,0e4h	; 4b88
	defb 05fh,0dah,0d3h,0bfh,0fah	; 4b8d
	defb 0f0h,0f1h,05ch,07eh,00eh	; 4b92
	defb 080h,00fh,077h,080h,002h	; 4b97
	defb 008h,081h,0e1h,08ch,000h	; 4b9c
	defb 046h,0b8h,09ch,021h,055h	; 4ba1
	defb 000h,007h,001h,004h,002h	; 4ba6
	defb 050h,0d1h,070h,06ch,060h	; 4bab
	defb 004h,006h,003h,001h,000h	; 4bb0
	defb 010h,028h,0bch,050h,000h	; 4bb5
	defb 000h,000h,000h,000h,000h	; 4bba
	defb 000h,000h,000h,000h,000h	; 4bbf

; ----------------------------------------------------------------------
; DATOS pieza_36: Pieza 36: los cocos. 8 lineas x 1 caracteres
;   0x4bc4..0x4bce  (10 bytes)
DATA_pieza_36:
	defb 008h,001h	; 4bc4
	defb 07ch	; 4bc6
	defb 0aah	; 4bc7
	defb 0fch	; 4bc8
	defb 0aah	; 4bc9
	defb 0fch	; 4bca
	defb 0aah	; 4bcb
	defb 07ch	; 4bcc
	defb 028h	; 4bcd

; ----------------------------------------------------------------------
; DATOS pieza_37: Pieza 37: el tronco con hojas. 16 lineas x 5 caracteres
;   0x4bce..0x4c20  (82 bytes)
DATA_pieza_37:
	defb 010h,005h	; 4bce
	defb 000h,000h,05fh,000h,000h	; 4bd0
	defb 000h,000h,0ebh,000h,000h	; 4bd5
	defb 000h,000h,058h,0d0h,000h	; 4bda
	defb 000h,000h,0b3h,03ch,000h	; 4bdf
	defb 000h,00ah,09eh,047h,000h	; 4be4
	defb 000h,035h,02fh,0f9h,080h	; 4be9
	defb 000h,02ch,04eh,0aeh,0c0h	; 4bee
	defb 000h,0f3h,0ach,056h,0e0h	; 4bf3
	defb 000h,0cfh,01fh,02bh,060h	; 4bf8
	defb 001h,0beh,0bfh,00dh,0b0h	; 4bfd
	defb 003h,078h,05fh,002h,0b0h	; 4c02
	defb 002h,0f0h,0afh,000h,0f0h	; 4c07
	defb 005h,0c0h,05bh,000h,030h	; 4c0c
	defb 006h,000h,0aeh,000h,010h	; 4c11
	defb 004h,000h,05ch,000h,000h	; 4c16
	defb 000h,000h,0bbh,000h,000h	; 4c1b

; ----------------------------------------------------------------------
; DATOS pieza_38: Pieza 38: la escala. 8 lineas x 2 caracteres
;   0x4c20..0x4c32  (18 bytes)
DATA_pieza_38:
	defb 008h,002h	; 4c20
	defb 060h,006h	; 4c22
	defb 040h,004h	; 4c24
	defb 060h,006h	; 4c26
	defb 05fh,0f4h	; 4c28
	defb 06fh,0f6h	; 4c2a
	defb 040h,004h	; 4c2c
	defb 060h,006h	; 4c2e
	defb 040h,004h	; 4c30

; ----------------------------------------------------------------------
; DATOS pieza_39: Pieza 39: la maceta. 16 lineas x 3 caracteres
;   0x4c32..0x4c64  (50 bytes)
DATA_pieza_39:
	defb 010h,003h	; 4c32
	defb 041h,099h,010h	; 4c34
	defb 0a6h,0a4h,0a8h	; 4c37
	defb 058h,018h,090h	; 4c3a
	defb 013h,06eh,020h	; 4c3d
	defb 036h,0b3h,072h	; 4c40
	defb 027h,055h,01ah	; 4c43
	defb 05ch,028h,008h	; 4c46
	defb 073h,0cfh,05fh	; 4c49
	defb 08bh,0efh,05fh	; 4c4c
	defb 0f5h,0ffh,0afh	; 4c4f
	defb 004h,000h,020h	; 4c52
	defb 055h,07fh,0eah	; 4c55
	defb 06ch,0bfh,0eeh	; 4c58
	defb 035h,055h,0ach	; 4c5b
	defb 004h,000h,020h	; 4c5e
	defb 000h,000h,000h	; 4c61

; ----------------------------------------------------------------------
; DATOS pieza_40: Pieza 40: una rama. 8 lineas x 3 caracteres
;   0x4c64..0x4c7e  (26 bytes)
DATA_pieza_40:
	defb 008h,003h	; 4c64
	defb 003h,0eeh,000h	; 4c66
	defb 00eh,05bh,0c0h	; 4c69
	defb 019h,0ech,0e0h	; 4c6c
	defb 017h,01fh,070h	; 4c6f
	defb 02ch,0ebh,098h	; 4c72
	defb 028h,071h,0e4h	; 4c75
	defb 011h,0a0h,034h	; 4c78
	defb 021h,080h,00ch	; 4c7b

; ----------------------------------------------------------------------
; DATOS pieza_41: Pieza 41: las lianas del fondo. 32 lineas x 3 caracteres
;   0x4c7e..0x4ce0  (98 bytes)
DATA_pieza_41:
	defb 020h,003h	; 4c7e
	defb 001h,0a2h,000h	; 4c80
	defb 003h,0a3h,000h	; 4c83
	defb 003h,025h,000h	; 4c86
	defb 000h,0adh,000h	; 4c89
	defb 073h,0b3h,000h	; 4c8c
	defb 08ch,0c7h,000h	; 4c8f
	defb 0f3h,01eh,000h	; 4c92
	defb 08dh,0b8h,000h	; 4c95
	defb 003h,0a0h,000h	; 4c98
	defb 000h,080h,000h	; 4c9b
	defb 001h,0c1h,0e0h	; 4c9e
	defb 001h,0a7h,0f8h	; 4ca1
	defb 001h,0bch,00eh	; 4ca4
	defb 000h,0a3h,0f3h	; 4ca7
	defb 00dh,0aeh,0bdh	; 4caa
	defb 03fh,085h,07dh	; 4cad
	defb 07ch,023h,0c2h	; 4cb0
	defb 0e3h,020h,000h	; 4cb3
	defb 0deh,080h,000h	; 4cb6
	defb 0bdh,034h,000h	; 4cb9
	defb 0a4h,0cfh,000h	; 4cbc
	defb 083h,0f3h,080h	; 4cbf
	defb 003h,024h,0c0h	; 4cc2
	defb 00ch,0efh,060h	; 4cc5
	defb 00bh,0c7h,060h	; 4cc8
	defb 017h,0a3h,0b0h	; 4ccb
	defb 017h,083h,0b0h	; 4cce
	defb 037h,020h,0d0h	; 4cd1
	defb 02fh,060h,050h	; 4cd4
	defb 02ch,080h,020h	; 4cd7
	defb 038h,0e0h,000h	; 4cda
	defb 020h,070h,000h	; 4cdd

; ----------------------------------------------------------------------
; DATOS pieza_42: Pieza 42: otra rama. 8 lineas x 3 caracteres
;   0x4ce0..0x4cfa  (26 bytes)
DATA_pieza_42:
	defb 008h,003h	; 4ce0
	defb 000h,058h,000h	; 4ce2
	defb 030h,060h,03ch	; 4ce5
	defb 028h,0d0h,0e2h	; 4ce8
	defb 034h,0e7h,01dh	; 4ceb
	defb 015h,00ch,0e3h	; 4cee
	defb 01bh,0ebh,080h	; 4cf1
	defb 00dh,0c7h,080h	; 4cf4
	defb 002h,0ech,000h	; 4cf7

; ----------------------------------------------------------------------
; DATOS pieza_43: Pieza 43: el borde del agua. 8 lineas x 1 caracteres
;   0x4cfa..0x4d04  (10 bytes)
DATA_pieza_43:
	defb 008h,001h	; 4cfa
	defb 08ch	; 4cfc
	defb 081h	; 4cfd
	defb 030h	; 4cfe
	defb 000h	; 4cff
	defb 004h	; 4d00
	defb 000h	; 4d01
	defb 000h	; 4d02
	defb 000h	; 4d03

; ----------------------------------------------------------------------
; DATOS pieza_44: Pieza 44: el borde del agua, el otro. 8 lineas x 1
;   caracteres
;   0x4d04..0x4d0e  (10 bytes)
DATA_pieza_44:
	defb 008h,001h	; 4d04
	defb 021h	; 4d06
	defb 0c1h	; 4d07
	defb 00ch	; 4d08
	defb 000h	; 4d09
	defb 020h	; 4d0a
	defb 000h	; 4d0b
	defb 000h	; 4d0c
	defb 000h	; 4d0d

; ----------------------------------------------------------------------
; DATOS pieza_45: Pieza 45: el tronco. 8 lineas x 1 caracteres
;   0x4d0e..0x4d18  (10 bytes)
DATA_pieza_45:
	defb 008h,001h	; 4d0e
	defb 06dh	; 4d10
	defb 0bfh	; 4d11
	defb 067h	; 4d12
	defb 0afh	; 4d13
	defb 076h	; 4d14
	defb 0bfh	; 4d15
	defb 077h	; 4d16
	defb 0b3h	; 4d17

; ----------------------------------------------------------------------
; DATOS pieza_46: Pieza 46: los destellos del agua. 8 lineas x 4 caracteres
;   0x4d18..0x4d3a  (34 bytes)
DATA_pieza_46:
	defb 008h,004h	; 4d18
	defb 000h,000h,000h,000h	; 4d1a
	defb 000h,000h,000h,000h	; 4d1e
	defb 000h,000h,000h,000h	; 4d22
	defb 021h,0e0h,024h,0a0h	; 4d26
	defb 000h,081h,081h,0c4h	; 4d2a
	defb 000h,000h,000h,000h	; 4d2e
	defb 000h,000h,000h,000h	; 4d32
	defb 000h,000h,000h,000h	; 4d36

; ----------------------------------------------------------------------
; DATOS pieza_47: Pieza 47: un hueco negro. 8 lineas x 1 caracteres
;   0x4d3a..0x4d44  (10 bytes)
DATA_pieza_47:
	defb 008h,001h	; 4d3a
	defb 000h	; 4d3c
	defb 000h	; 4d3d
	defb 000h	; 4d3e
	defb 000h	; 4d3f
	defb 000h	; 4d40
	defb 000h	; 4d41
	defb 000h	; 4d42
	defb 000h	; 4d43

; ----------------------------------------------------------------------
; DATOS tablaPiezas: Desplazamiento de cada pieza desde 0x4150
;   0x4d44..0x4da4  (96 bytes)
DATA_tablaPiezas:
	defw 00000h,00000h,00000h,00072h,000a4h,000d6h,00120h,001e2h	; 4d44
	defw 00324h,0032eh,003a8h,003b2h,003cch,003d6h,003e0h,003f2h	; 4d54
	defw 004d4h,00506h,00550h,005b2h,00614h,00736h,00798h,007cah	; 4d64
	defw 007fch,00806h,00810h,0081ah,0084ch,0087eh,008b0h,008d2h	; 4d74
	defw 00904h,009a6h,009e8h,009fah,00a74h,00a7eh,00ad0h,00ae2h	; 4d84
	defw 00b14h,00b2eh,00b90h,00baah,00bb4h,00bbeh,00bc8h,00beah	; 4d94

; ----------------------------------------------------------------------
; DATOS puerta_1: Dibujo 0: la puerta cerrada. 40 lineas x 6
;   0x4da4..0x4e96  (242 bytes)

; ----------------------------------------------------------------------
; ===== LOS DIBUJOS DE LA SEGUNDA PARTE ===== Alto en lineas, ancho en medios caracteres y sus lineas: dibujo y mascara. Los numeros son pares
; ----------------------------------------------------------------------
DATA_puerta_1:
	defb 028h,006h	; 4da4
	defb 000h,000h,000h,000h,000h,000h	; 4da6
	defb 0ffh,0ffh,0ffh,000h,000h,000h	; 4dac
	defb 0ffh,0ffh,0ffh,000h,000h,000h	; 4db2
	defb 0c0h,000h,003h,000h,000h,000h	; 4db8
	defb 0dfh,0ffh,0ebh,000h,000h,000h	; 4dbe
	defb 0dfh,0ffh,0f3h,000h,000h,000h	; 4dc4
	defb 0d8h,000h,01bh,000h,000h,000h	; 4dca
	defb 0dbh,0ffh,0d3h,000h,000h,000h	; 4dd0
	defb 0dbh,0ffh,0dbh,000h,000h,000h	; 4dd6
	defb 0dbh,0ffh,0d3h,000h,000h,000h	; 4ddc
	defb 0dbh,0ffh,0dbh,000h,000h,000h	; 4de2
	defb 0dbh,0ffh,0d3h,000h,000h,000h	; 4de8
	defb 0dbh,0ffh,0dbh,000h,000h,000h	; 4dee
	defb 0dbh,0ffh,053h,000h,000h,000h	; 4df4
	defb 0dbh,0ffh,09bh,000h,000h,000h	; 4dfa
	defb 0dbh,0ffh,053h,000h,000h,000h	; 4e00
	defb 0dbh,0ffh,09bh,000h,000h,000h	; 4e06
	defb 0dbh,0ffh,053h,000h,000h,000h	; 4e0c
	defb 0dbh,0ffh,09bh,000h,000h,000h	; 4e12
	defb 0dbh,0ffh,053h,000h,000h,000h	; 4e18
	defb 0dbh,0feh,09bh,000h,000h,000h	; 4e1e
	defb 0dbh,0ffh,053h,000h,000h,000h	; 4e24
	defb 0c3h,0feh,09bh,000h,000h,000h	; 4e2a
	defb 0cbh,0ffh,053h,000h,000h,000h	; 4e30
	defb 0dbh,0fah,09bh,000h,000h,000h	; 4e36
	defb 0cbh,0d5h,053h,000h,000h,000h	; 4e3c
	defb 0d2h,0aah,09bh,000h,000h,000h	; 4e42
	defb 0d9h,055h,053h,000h,000h,000h	; 4e48
	defb 0d8h,000h,01bh,000h,000h,000h	; 4e4e
	defb 0dfh,0ffh,0f3h,000h,000h,000h	; 4e54
	defb 0dfh,0ffh,0fbh,000h,000h,000h	; 4e5a
	defb 0d8h,000h,013h,000h,000h,000h	; 4e60
	defb 0dbh,0ffh,05bh,000h,000h,000h	; 4e66
	defb 0dbh,0feh,093h,000h,000h,000h	; 4e6c
	defb 0dbh,0d5h,05bh,000h,000h,000h	; 4e72
	defb 0dbh,0aah,093h,000h,000h,000h	; 4e78
	defb 0c8h,000h,01bh,000h,000h,000h	; 4e7e
	defb 0dfh,0ffh,0f3h,000h,000h,000h	; 4e84
	defb 0cbh,0ffh,0abh,000h,000h,000h	; 4e8a
	defb 0d5h,0ffh,0d3h,000h,000h,000h	; 4e90

; ----------------------------------------------------------------------
; DATOS puerta_2: Dibujo 2: la puerta a medio abrir. 40 lineas x 6
;   0x4e96..0x4f88  (242 bytes)
DATA_puerta_2:
	defb 028h,006h	; 4e96
	defb 000h,000h,000h,000h,000h,000h	; 4e98
	defb 0ffh,0ffh,0ffh,000h,000h,000h	; 4e9e
	defb 0ffh,0a0h,07fh,03fh,0c0h,000h	; 4ea4
	defb 0c0h,02fh,083h,03fh,0c0h,000h	; 4eaa
	defb 0c0h,02fh,0fbh,03fh,0c0h,000h	; 4eb0
	defb 0c0h,02fh,0f3h,03fh,0c0h,000h	; 4eb6
	defb 0c0h,028h,01bh,03fh,0c0h,000h	; 4ebc
	defb 0c0h,029h,053h,03fh,0c0h,000h	; 4ec2
	defb 0c0h,02ah,09bh,03fh,0c0h,000h	; 4ec8
	defb 0c0h,02bh,053h,03fh,0c0h,000h	; 4ece
	defb 0c0h,02bh,09bh,03fh,0c0h,000h	; 4ed4
	defb 0c0h,02bh,053h,03fh,0c0h,000h	; 4eda
	defb 0c0h,02ah,09bh,03fh,0c0h,000h	; 4ee0
	defb 0c0h,02bh,053h,03fh,0c0h,000h	; 4ee6
	defb 0c0h,02ah,09bh,03fh,0c0h,000h	; 4eec
	defb 0c0h,02bh,053h,03fh,0c0h,000h	; 4ef2
	defb 0c0h,02ah,09bh,03fh,0c0h,000h	; 4ef8
	defb 0c0h,029h,053h,03fh,0c0h,000h	; 4efe
	defb 0c0h,02ah,09bh,03fh,0c0h,000h	; 4f04
	defb 0c0h,029h,053h,03fh,0c0h,000h	; 4f0a
	defb 0c0h,02ah,09bh,03fh,0c0h,000h	; 4f10
	defb 0c0h,021h,053h,03fh,0c0h,000h	; 4f16
	defb 0c0h,02ah,09bh,03fh,0c0h,000h	; 4f1c
	defb 0c0h,02bh,053h,03fh,0c0h,000h	; 4f22
	defb 0c0h,02ah,09bh,03fh,0c0h,000h	; 4f28
	defb 0c0h,029h,053h,03fh,0c0h,000h	; 4f2e
	defb 0c0h,02ah,09bh,03fh,0c0h,000h	; 4f34
	defb 0c0h,029h,013h,03fh,0c0h,000h	; 4f3a
	defb 0c0h,028h,0fbh,03fh,0c0h,000h	; 4f40
	defb 0c0h,02fh,0f3h,03fh,0c0h,000h	; 4f46
	defb 0c0h,02fh,01bh,03fh,0c0h,000h	; 4f4c
	defb 0c0h,028h,0d3h,03fh,0c0h,000h	; 4f52
	defb 0c0h,02bh,05bh,03fh,0c0h,000h	; 4f58
	defb 0c0h,02ah,093h,03fh,0c0h,000h	; 4f5e
	defb 0c0h,029h,05bh,03fh,0c0h,000h	; 4f64
	defb 0c0h,02ah,093h,03fh,0c0h,000h	; 4f6a
	defb 0c0h,028h,0fbh,03fh,0c0h,000h	; 4f70
	defb 0c0h,02fh,0f3h,03fh,0c0h,000h	; 4f76
	defb 0c0h,02fh,0abh,03fh,0c0h,000h	; 4f7c
	defb 0c0h,02ch,003h,03fh,0c0h,000h	; 4f82

; ----------------------------------------------------------------------
; DATOS puerta_3: Dibujo 4: la puerta abierta. 40 lineas x 6
;   0x4f88..0x507a  (242 bytes)
DATA_puerta_3:
	defb 028h,006h	; 4f88
	defb 000h,000h,000h,000h,000h,000h	; 4f8a
	defb 0ffh,0ffh,0ffh,000h,000h,000h	; 4f90
	defb 0ffh,0ffh,0ffh,000h,000h,000h	; 4f96
	defb 0c0h,000h,00bh,03fh,0ffh,0f0h	; 4f9c
	defb 0c0h,000h,00bh,03fh,0ffh,0f0h	; 4fa2
	defb 0c0h,000h,00bh,03fh,0ffh,0f0h	; 4fa8
	defb 0c0h,000h,00bh,03fh,0ffh,0f0h	; 4fae
	defb 0c0h,000h,00bh,03fh,0ffh,0f0h	; 4fb4
	defb 0c0h,000h,00bh,03fh,0ffh,0f0h	; 4fba
	defb 0c0h,000h,00bh,03fh,0ffh,0f0h	; 4fc0
	defb 0c0h,000h,00bh,03fh,0ffh,0f0h	; 4fc6
	defb 0c0h,000h,00bh,03fh,0ffh,0f0h	; 4fcc
	defb 0c0h,000h,00bh,03fh,0ffh,0f0h	; 4fd2
	defb 0c0h,000h,00bh,03fh,0ffh,0f0h	; 4fd8
	defb 0c0h,000h,00bh,03fh,0ffh,0f0h	; 4fde
	defb 0c0h,000h,00bh,03fh,0ffh,0f0h	; 4fe4
	defb 0c0h,000h,00bh,03fh,0ffh,0f0h	; 4fea
	defb 0c0h,000h,00bh,03fh,0ffh,0f0h	; 4ff0
	defb 0c0h,000h,00bh,03fh,0ffh,0f0h	; 4ff6
	defb 0c0h,000h,00bh,03fh,0ffh,0f0h	; 4ffc
	defb 0c0h,000h,00bh,03fh,0ffh,0f0h	; 5002
	defb 0c0h,000h,00bh,03fh,0ffh,0f0h	; 5008
	defb 0c0h,000h,00bh,03fh,0ffh,0f0h	; 500e
	defb 0c0h,000h,00bh,03fh,0ffh,0f0h	; 5014
	defb 0c0h,000h,00bh,03fh,0ffh,0f0h	; 501a
	defb 0c0h,000h,00bh,03fh,0ffh,0f0h	; 5020
	defb 0c0h,000h,00bh,03fh,0ffh,0f0h	; 5026
	defb 0c0h,000h,00bh,03fh,0ffh,0f0h	; 502c
	defb 0c0h,000h,00bh,03fh,0ffh,0f0h	; 5032
	defb 0c0h,000h,00bh,03fh,0ffh,0f0h	; 5038
	defb 0c0h,000h,00bh,03fh,0ffh,0f0h	; 503e
	defb 0c0h,000h,00bh,03fh,0ffh,0f0h	; 5044
	defb 0c0h,000h,00bh,03fh,0ffh,0f0h	; 504a
	defb 0c0h,000h,00bh,03fh,0ffh,0f0h	; 5050
	defb 0c0h,000h,00bh,03fh,0ffh,0f0h	; 5056
	defb 0c0h,000h,00bh,03fh,0ffh,0f0h	; 505c
	defb 0c0h,000h,00bh,03fh,0ffh,0f0h	; 5062
	defb 0c0h,000h,00bh,03fh,0ffh,0f0h	; 5068
	defb 0c0h,000h,00bh,03fh,0ffh,0f0h	; 506e
	defb 0c0h,000h,00bh,03fh,0ffh,0f0h	; 5074

; ----------------------------------------------------------------------
; DATOS vigia_1: Dibujo 6: el vigia de la torre. 8 lineas x 8
;   0x507a..0x50bc  (66 bytes)
DATA_vigia_1:
	defb 008h,008h	; 507a
	defb 01fh,071h,08eh,0f8h,0c0h,000h,001h,003h	; 507c  .q......
	defb 007h,0cdh,0b3h,0e0h,0e0h,000h,000h,007h	; 5084  ........
	defb 001h,09dh,0b9h,080h,0f8h,000h,000h,01fh	; 508c  ........
	defb 000h,091h,089h,000h,0feh,004h,000h,07fh	; 5094  ........
	defb 000h,0b9h,09dh,000h,0feh,000h,000h,07fh	; 509c  ........
	defb 000h,091h,089h,000h,0feh,024h,020h,07fh	; 50a4  .....$ .
	defb 001h,001h,080h,080h,0fch,060h,006h,03fh	; 50ac  .....`.?
	defb 001h,00fh,0f0h,080h,0fch,060h,006h,03fh	; 50b4  .....`.?

; ----------------------------------------------------------------------
; DATOS vigia_2: Dibujo 8: el vigia, segundo paso. 8 lineas x 8
;   0x50bc..0x50fe  (66 bytes)
DATA_vigia_2:
	defb 008h,008h	; 50bc
	defb 01fh,071h,08eh,0f8h,0c0h,000h,000h,003h	; 50be  .q......
	defb 007h,0cdh,0b3h,0e0h,0e0h,000h,000h,007h	; 50c6  ........
	defb 001h,09dh,0b9h,080h,0f8h,000h,000h,01fh	; 50ce  ........
	defb 000h,0a5h,0a5h,000h,0feh,008h,010h,07fh	; 50d6  ........
	defb 000h,0f5h,0aeh,000h,0feh,000h,000h,0ffh	; 50de  ........
	defb 000h,0a9h,095h,000h,0feh,004h,000h,07fh	; 50e6  ........
	defb 001h,001h,080h,080h,0fch,050h,002h,03fh	; 50ee  .....P.?
	defb 001h,00fh,0f0h,080h,0fch,060h,006h,03fh	; 50f6  .....`.?

; ----------------------------------------------------------------------
; DATOS vigia_3: Dibujo 10: el vigia, tercer paso. 8 lineas x 8
;   0x50fe..0x5140  (66 bytes)
DATA_vigia_3:
	defb 008h,008h	; 50fe
	defb 01fh,071h,08eh,0f8h,0c0h,000h,000h,003h	; 5100  .q......
	defb 007h,0cdh,0b3h,0e0h,0e0h,000h,000h,007h	; 5108  ........
	defb 001h,01dh,0b9h,080h,0f8h,020h,000h,01fh	; 5110  ..... ..
	defb 000h,095h,0a8h,000h,0feh,020h,000h,07fh	; 5118  ..... ..
	defb 001h,0c5h,095h,000h,0fch,010h,000h,07fh	; 5120  ........
	defb 000h,0a9h,093h,080h,0feh,000h,000h,03fh	; 5128  .......?
	defb 001h,011h,089h,000h,0fch,040h,004h,07fh	; 5130  .....@..
	defb 001h,00fh,0f0h,080h,0fch,060h,006h,03fh	; 5138  .....`.?

; ----------------------------------------------------------------------
; DATOS granada_1: Dibujo 12: la granada. 8 lineas x 2
;   0x5140..0x5152  (18 bytes)
DATA_granada_1:
	defb 008h,002h	; 5140
	defb 00ch,0e1h	; 5142
	defb 010h,0c1h	; 5144
	defb 00eh,0e0h	; 5146
	defb 01bh,0c0h	; 5148
	defb 015h,0c0h	; 514a
	defb 01bh,0c0h	; 514c
	defb 00eh,0e0h	; 514e
	defb 000h,0f1h	; 5150

; ----------------------------------------------------------------------
; DATOS granada_2: Dibujo 14: la granada, otra copia, que no pide nadie. 8
;   lineas x 2
;   0x5152..0x5164  (18 bytes)
DATA_granada_2:
	defb 008h,002h	; 5152
	defb 00ch,0e1h	; 5154
	defb 010h,0c1h	; 5156
	defb 00eh,0e0h	; 5158
	defb 01bh,0c0h	; 515a
	defb 015h,0c0h	; 515c
	defb 01bh,0c0h	; 515e
	defb 00eh,0e0h	; 5160
	defb 000h,0f1h	; 5162

; ----------------------------------------------------------------------
; DATOS bandera_1: Dibujo 16: la bandera de la ventana. 16 lineas x 8
;   0x5164..0x51e6  (130 bytes)
DATA_bandera_1:
	defb 010h,008h	; 5164
	defb 007h,000h,000h,000h,0f0h,03fh,0ffh,0ffh	; 5166  .....?..
	defb 003h,0c0h,000h,000h,0f8h,00fh,0ffh,0ffh	; 516e  ........
	defb 001h,0f0h,000h,000h,0fch,003h,0ffh,0ffh	; 5176  ........
	defb 001h,03ch,000h,000h,0fch,000h,0ffh,0ffh	; 517e  .<......
	defb 000h,0cfh,000h,000h,0feh,000h,03fh,0ffh	; 5186  ......?.
	defb 000h,0f3h,0c0h,000h,0feh,000h,00fh,0ffh	; 518e  ........
	defb 000h,079h,0f0h,000h,0ffh,000h,003h,0ffh	; 5196  .y......
	defb 000h,05dh,03ch,000h,0ffh,000h,000h,0ffh	; 519e  .]<.....
	defb 000h,0dfh,00fh,000h,0feh,000h,040h,03fh	; 51a6  ......@?
	defb 000h,0efh,003h,0c0h,0feh,000h,070h,00ch	; 51ae  ......p.
	defb 000h,0c2h,000h,0f3h,0feh,000h,0fch,000h	; 51b6  ........
	defb 000h,0eeh,000h,03fh,0feh,000h,0ffh,000h	; 51be  ...?....
	defb 000h,076h,000h,00fh,0ffh,000h,0ffh,0c0h	; 51c6  .v......
	defb 000h,076h,000h,00fh,0ffh,000h,0ffh,0e0h	; 51ce  .v......
	defb 000h,03fh,000h,00fh,0ffh,080h,07fh,0e0h	; 51d6  .?......
	defb 000h,00fh,000h,003h,0ffh,0c0h,07fh,0f0h	; 51de  ........

; ----------------------------------------------------------------------
; DATOS bandera_2: Dibujo 18: la bandera, segundo paso. 16 lineas x 8
;   0x51e6..0x5268  (130 bytes)
DATA_bandera_2:
	defb 010h,008h	; 51e6
	defb 007h,000h,000h,000h,0f0h,03fh,0ffh,0ffh	; 51e8  .....?..
	defb 003h,0c0h,000h,000h,0f8h,00fh,0ffh,0ffh	; 51f0  ........
	defb 001h,0f0h,000h,000h,0fch,003h,0ffh,0ffh	; 51f8  ........
	defb 001h,03ch,000h,000h,0fch,000h,0ffh,0ffh	; 5200  .<......
	defb 001h,0cfh,000h,000h,0fch,000h,03fh,0ffh	; 5208  ......?.
	defb 001h,0f3h,0c0h,000h,0fch,000h,00fh,0ffh	; 5210  ........
	defb 000h,0f9h,0f0h,000h,0feh,000h,003h,0ffh	; 5218  ........
	defb 000h,0dfh,03ch,000h,0feh,000h,000h,0ffh	; 5220  ..<.....
	defb 001h,0dfh,00fh,000h,0fch,000h,040h,03fh	; 5228  ......@?
	defb 001h,027h,003h,0c0h,0fch,000h,070h,00ch	; 5230  .'....p.
	defb 001h,0dch,000h,0f3h,0fch,000h,0fch,000h	; 5238  ........
	defb 001h,0dch,000h,03fh,0fch,001h,0ffh,000h	; 5240  ...?....
	defb 000h,0dch,000h,00fh,0feh,001h,0ffh,0c0h	; 5248  ........
	defb 000h,0fch,000h,00fh,0feh,001h,0ffh,0e0h	; 5250  ........
	defb 000h,0fch,000h,00fh,0feh,001h,0ffh,0e0h	; 5258  ........
	defb 000h,020h,000h,003h,0ffh,003h,0ffh,0f0h	; 5260  . ......

; ----------------------------------------------------------------------
; DATOS bandera_3: Dibujo 20: la bandera, tercer paso. 16 lineas x 8
;   0x5268..0x52ea  (130 bytes)
DATA_bandera_3:
	defb 010h,008h	; 5268
	defb 007h,000h,000h,000h,0f0h,03fh,0ffh,0ffh	; 526a  .....?..
	defb 003h,0c0h,000h,000h,0f8h,00fh,0ffh,0ffh	; 5272  ........
	defb 001h,0f0h,000h,000h,0fch,003h,0ffh,0ffh	; 527a  ........
	defb 003h,03ch,000h,000h,0f8h,000h,0ffh,0ffh	; 5282  .<......
	defb 003h,0cfh,000h,000h,0f8h,000h,03fh,0ffh	; 528a  ......?.
	defb 003h,0f3h,0c0h,000h,0f8h,000h,00fh,0ffh	; 5292  ........
	defb 001h,0d9h,0f0h,000h,0fch,000h,003h,0ffh	; 529a  ........
	defb 001h,0dfh,03ch,000h,0fch,000h,000h,0ffh	; 52a2  ..<.....
	defb 003h,09fh,00fh,000h,0f8h,000h,040h,03fh	; 52aa  ......@?
	defb 002h,03eh,003h,0c0h,0f8h,000h,0f0h,00ch	; 52b2  .>......
	defb 003h,048h,000h,0f3h,0f8h,001h,0fch,000h	; 52ba  .H......
	defb 003h,078h,000h,03fh,0f8h,003h,0ffh,000h	; 52c2  .x.?....
	defb 001h,078h,000h,00fh,0fch,003h,0ffh,0c0h	; 52ca  .x......
	defb 001h,0f8h,000h,00fh,0fch,003h,0ffh,0e0h	; 52d2  ........
	defb 001h,0f0h,000h,00fh,0fch,007h,0ffh,0e0h	; 52da  ........
	defb 003h,0c0h,000h,003h,0f8h,00fh,0ffh,0f0h	; 52e2  ........

; ----------------------------------------------------------------------
; DATOS estallido: Dibujo 22: el estallido de la granada. 24 lineas x 6
;   0x52ea..0x537c  (146 bytes)
DATA_estallido:
	defb 018h,006h	; 52ea
	defb 000h,004h,000h,0ffh,0f1h,0dfh	; 52ec
	defb 000h,004h,020h,0ffh,0f1h,08fh	; 52f2
	defb 000h,004h,020h,0feh,0f1h,08fh	; 52f8
	defb 001h,004h,020h,0dch,071h,08fh	; 52fe
	defb 020h,004h,000h,08ah,080h,059h	; 5304
	defb 004h,025h,080h,0d1h,080h,008h	; 530a
	defb 000h,02dh,0b4h,0f0h,000h,000h	; 5310
	defb 005h,0edh,0b4h,0f0h,000h,000h	; 5316
	defb 004h,0cfh,0b1h,071h,000h,002h	; 531c
	defb 081h,02fh,0e1h,03ah,000h,002h	; 5322
	defb 00fh,037h,084h,070h,000h,010h	; 5328
	defb 003h,03fh,080h,09ch,000h,00ah	; 532e
	defb 020h,0f5h,0e6h,087h,000h,008h	; 5334
	defb 019h,0bfh,0e4h,0c0h,000h,008h	; 533a
	defb 00fh,0fdh,088h,0c0h,000h,000h	; 5340
	defb 023h,0ffh,0e9h,080h,000h,000h	; 5346
	defb 001h,07fh,02dh,0c0h,000h,010h	; 534c
	defb 013h,07fh,006h,0c0h,000h,018h	; 5352
	defb 004h,0bfh,002h,0c0h,000h,03ch	; 5358
	defb 025h,03dh,085h,080h,000h,038h	; 535e
	defb 026h,03fh,085h,080h,000h,018h	; 5364
	defb 007h,00dh,0a4h,080h,000h,008h	; 536a
	defb 013h,0edh,0e2h,0c0h,000h,00ch	; 5370
	defb 001h,084h,026h,0e8h,000h,008h	; 5376

; ----------------------------------------------------------------------
; DATOS fuego_1: Dibujo 24: el fuego de la chimenea. 16 lineas x 4
;   0x537c..0x53be  (66 bytes)
DATA_fuego_1:
	defb 010h,004h	; 537c
	defb 000h,000h,0ffh,0ffh	; 537e
	defb 000h,000h,0ffh,0ffh	; 5382
	defb 000h,000h,0feh,0dfh	; 5386
	defb 001h,020h,0fch,00fh	; 538a
	defb 000h,020h,0fah,00fh	; 538e
	defb 004h,080h,070h,01fh	; 5392
	defb 080h,080h,030h,03bh	; 5396
	defb 08ch,004h,020h,061h	; 539a
	defb 02fh,018h,040h,003h	; 539e
	defb 023h,0e0h,040h,006h	; 53a2
	defb 0b5h,021h,000h,00ch	; 53a6
	defb 087h,0c4h,010h,00ah	; 53aa
	defb 005h,0f4h,070h,003h	; 53ae
	defb 003h,084h,0d8h,00bh	; 53b2
	defb 028h,020h,080h,05fh	; 53b6
	defb 026h,000h,080h,0ffh	; 53ba

; ----------------------------------------------------------------------
; DATOS fuego_2: Dibujo 26: el fuego de la chimenea, segundo paso. 16 lineas x
;   4
;   0x53be..0x5400  (66 bytes)
DATA_fuego_2:
	defb 010h,004h	; 53be
	defb 000h,000h,0ffh,0ffh	; 53c0
	defb 000h,000h,0ffh,0ffh	; 53c4
	defb 000h,000h,0ffh,0ffh	; 53c8
	defb 000h,000h,0ffh,0ffh	; 53cc
	defb 000h,000h,0ffh,05fh	; 53d0
	defb 000h,0a0h,0fch,00fh	; 53d4
	defb 002h,0a0h,0d8h,007h	; 53d8
	defb 024h,008h,088h,003h	; 53dc
	defb 02bh,048h,080h,003h	; 53e0
	defb 011h,090h,0c0h,004h	; 53e4
	defb 015h,012h,080h,000h	; 53e8
	defb 043h,0c2h,000h,028h	; 53ec
	defb 026h,0f4h,080h,001h	; 53f0
	defb 02bh,084h,080h,061h	; 53f4
	defb 004h,010h,0c2h,043h	; 53f8
	defb 011h,0c0h,0e4h,007h	; 53fc

; ----------------------------------------------------------------------
; DATOS telefono_1: Dibujo 28: el telefono. 8 lineas x 4
;   0x5400..0x5422  (34 bytes)
DATA_telefono_1:
	defb 008h,004h	; 5400
	defb 000h,0f8h,0f8h,003h	; 5402
	defb 007h,0dch,0f0h,001h	; 5406
	defb 00eh,00ch,0e0h,001h	; 540a
	defb 00dh,020h,0e0h,003h	; 540e
	defb 002h,0d0h,0f0h,007h	; 5412
	defb 007h,038h,0f0h,003h	; 5416
	defb 00fh,0f4h,0e0h,001h	; 541a
	defb 006h,0a8h,0f0h,003h	; 541e

; ----------------------------------------------------------------------
; DATOS telefono_2: Dibujo 30: el telefono que suena, a un lado. 8 lineas x 4
;   0x5422..0x5444  (34 bytes)
DATA_telefono_2:
	defb 008h,004h	; 5422
	defb 007h,0c0h,0f0h,007h	; 5424
	defb 00eh,0f8h,0e0h,003h	; 5428
	defb 00ch,01ch,0e0h,001h	; 542c
	defb 001h,02ch,0f0h,001h	; 5430
	defb 002h,0d0h,0f8h,003h	; 5434
	defb 007h,038h,0f0h,003h	; 5438
	defb 00fh,0f4h,0e0h,001h	; 543c
	defb 006h,0a8h,0f0h,003h	; 5440

; ----------------------------------------------------------------------
; DATOS telefono_3: Dibujo 32: el telefono que suena, al otro. 8 lineas x 4
;   0x5444..0x5466  (34 bytes)
DATA_telefono_3:
	defb 008h,004h	; 5444
	defb 000h,0f8h,0f0h,007h	; 5446
	defb 007h,0dch,0e0h,003h	; 544a
	defb 00eh,00ch,0e0h,001h	; 544e
	defb 00dh,020h,0f0h,001h	; 5452
	defb 002h,0d0h,0f8h,003h	; 5456
	defb 007h,038h,0f0h,003h	; 545a
	defb 00fh,0f4h,0e0h,001h	; 545e
	defb 006h,0a8h,0f0h,003h	; 5462

; ----------------------------------------------------------------------
; DATOS pajaro_1: Dibujo 34: el pajaro, con las alas abajo. 24 lineas x 8
;   0x5466..0x5528  (194 bytes)
DATA_pajaro_1:
	defb 018h,008h	; 5466
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh	; 5468  ........
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh	; 5470  ........
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh	; 5478  ........
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh	; 5480  ........
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh	; 5488  ........
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh	; 5490  ........
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh	; 5498  ........
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh	; 54a0  ........
	defb 000h,000h,000h,000h,0ffh,0f0h,0ffh,0ffh	; 54a8  ........
	defb 000h,000h,000h,000h,0f0h,000h,02fh,0ffh	; 54b0  ....../.
	defb 000h,007h,080h,000h,0c0h,000h,003h,0ffh	; 54b8  ........
	defb 00eh,0a8h,068h,000h,080h,000h,001h,0ffh	; 54c0  ..h.....
	defb 03dh,043h,016h,000h,000h,000h,000h,07fh	; 54c8  =C......
	defb 03fh,0a2h,005h,000h,000h,000h,000h,01fh	; 54d0  ?.......
	defb 060h,000h,000h,0c0h,000h,000h,000h,007h	; 54d8  `.......
	defb 04fh,0e4h,008h,0b0h,000h,000h,000h,001h	; 54e0  O.......
	defb 042h,0b8h,014h,08ch,000h,000h,000h,000h	; 54e8  B.......
	defb 000h,00ch,092h,042h,010h,000h,000h,000h	; 54f0  ...B....
	defb 000h,013h,054h,085h,0fch,000h,000h,000h	; 54f8  ..T.....
	defb 000h,010h,0a9h,052h,0ffh,080h,000h,000h	; 5500  ...R....
	defb 000h,011h,019h,0ach,0ffh,000h,000h,000h	; 5508  ........
	defb 000h,022h,08ah,0c0h,0ffh,000h,000h,000h	; 5510  ."......
	defb 000h,02bh,054h,0a0h,0ffh,000h,000h,007h	; 5518  .+T.....
	defb 000h,014h,095h,040h,0ffh,080h,000h,01fh	; 5520  ...@....

; ----------------------------------------------------------------------
; DATOS pajaro_2: Dibujo 36: segundo paso. 24 lineas x 8
;   0x5528..0x55ea  (194 bytes)
DATA_pajaro_2:
	defb 018h,008h	; 5528
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh	; 552a  ........
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh	; 5532  ........
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh	; 553a  ........
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh	; 5542  ........
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh	; 554a  ........
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh	; 5552  ........
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh	; 555a  ........
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh	; 5562  ........
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh	; 556a  ........
	defb 000h,000h,000h,000h,0ffh,0f8h,07fh,0ffh	; 5572  ........
	defb 000h,000h,000h,000h,0f0h,000h,017h,0ffh	; 557a  ........
	defb 000h,007h,080h,000h,0c0h,000h,001h,0ffh	; 5582  ........
	defb 00eh,0a8h,068h,000h,080h,000h,000h,0ffh	; 558a  ..h.....
	defb 03dh,043h,016h,000h,000h,000h,000h,03fh	; 5592  =C.....?
	defb 03fh,0a2h,005h,000h,000h,000h,000h,00fh	; 559a  ?.......
	defb 060h,000h,000h,0c0h,000h,000h,000h,003h	; 55a2  `.......
	defb 04fh,0f0h,008h,0b0h,000h,000h,000h,000h	; 55aa  O.......
	defb 042h,0ach,008h,04ch,000h,000h,000h,000h	; 55b2  B..L....
	defb 000h,004h,0a5h,042h,010h,000h,000h,000h	; 55ba  ...B....
	defb 001h,007h,054h,0a5h,038h,000h,000h,000h	; 55c2  ..T.8...
	defb 002h,044h,0a2h,032h,0f0h,000h,000h,000h	; 55ca  .D.2....
	defb 001h,0a8h,01dh,00ch,0f8h,000h,000h,000h	; 55d2  ........
	defb 001h,068h,005h,064h,0f8h,001h,040h,000h	; 55da  .h.d..@.
	defb 000h,090h,002h,098h,0fch,003h,0e0h,000h	; 55e2  ........

; ----------------------------------------------------------------------
; DATOS pajaro_3: Dibujo 38: tercer paso. 24 lineas x 8
;   0x55ea..0x56ac  (194 bytes)
DATA_pajaro_3:
	defb 018h,008h	; 55ea
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh	; 55ec  ........
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh	; 55f4  ........
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh	; 55fc  ........
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh	; 5604  ........
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh	; 560c  ........
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh	; 5614  ........
	defb 000h,000h,000h,000h,0fch,0ffh,0ffh,0ffh	; 561c  ........
	defb 000h,000h,000h,000h,0f8h,05fh,0ffh,0ffh	; 5624  ....._..
	defb 003h,000h,000h,000h,0f0h,00fh,0ffh,0ffh	; 562c  ........
	defb 002h,0a0h,000h,000h,0f0h,007h,0ffh,0ebh	; 5634  ........
	defb 003h,050h,000h,000h,0f0h,000h,07fh,0c0h	; 563c  .P......
	defb 002h,090h,000h,014h,0f0h,000h,013h,080h	; 5644  ........
	defb 000h,007h,080h,02ah,0c0h,000h,001h,000h	; 564c  ...*....
	defb 00eh,0a8h,06ch,055h,080h,000h,000h,000h	; 5654  ..lU....
	defb 03dh,043h,012h,095h,000h,000h,000h,000h	; 565c  =C......
	defb 03fh,0a2h,005h,029h,000h,000h,000h,000h	; 5664  ?..)....
	defb 060h,000h,000h,042h,000h,000h,000h,000h	; 566c  `..B....
	defb 04fh,0f0h,003h,094h,000h,000h,000h,000h	; 5674  O.......
	defb 042h,0a8h,000h,07ah,000h,000h,000h,000h	; 567c  B..z....
	defb 000h,004h,0a0h,004h,010h,000h,000h,000h	; 5684  ........
	defb 000h,003h,055h,0f8h,03ch,000h,000h,000h	; 568c  ..U.<...
	defb 000h,000h,0aah,000h,0ffh,0f8h,000h,003h	; 5694  ........
	defb 000h,000h,000h,000h,0ffh,0fch,000h,007h	; 569c  ........
	defb 000h,000h,000h,000h,0ffh,0ffh,001h,0ffh	; 56a4  ........

; ----------------------------------------------------------------------
; DATOS pajaro_4: Dibujo 40: cuarto paso. 24 lineas x 8
;   0x56ac..0x576e  (194 bytes)
DATA_pajaro_4:
	defb 018h,008h	; 56ac
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh	; 56ae  ........
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh	; 56b6  ........
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh	; 56be  ........
	defb 000h,000h,000h,000h,0ffh,0dfh,0ffh,0ffh	; 56c6  ........
	defb 000h,000h,000h,000h,0ffh,087h,0ffh,0ffh	; 56ce  ........
	defb 000h,020h,000h,000h,0ffh,001h,0ffh,0d3h	; 56d6  . ......
	defb 000h,058h,000h,000h,0feh,000h,0ffh,080h	; 56de  .X......
	defb 000h,0b6h,000h,02ch,0fch,000h,07fh,000h	; 56e6  ...,....
	defb 000h,0adh,000h,052h,0fch,000h,03eh,000h	; 56ee  ...R..>.
	defb 000h,095h,000h,094h,0fch,000h,03ch,000h	; 56f6  ......<.
	defb 000h,042h,000h,0b2h,0feh,000h,03ch,000h	; 56fe  .B....<.
	defb 000h,029h,081h,06dh,0ffh,000h,018h,000h	; 5706  .).m....
	defb 000h,004h,042h,0dah,0f0h,000h,000h,000h	; 570e  ..B.....
	defb 000h,007h,0a3h,054h,0c0h,000h,000h,000h	; 5716  ...T....
	defb 00eh,0a8h,06ch,004h,080h,000h,000h,000h	; 571e  ..l.....
	defb 03dh,043h,011h,018h,000h,000h,000h,000h	; 5726  =C......
	defb 03fh,0a2h,004h,020h,000h,000h,000h,003h	; 572e  ?.. ....
	defb 060h,000h,000h,040h,000h,000h,000h,003h	; 5736  `..@....
	defb 04fh,0f0h,002h,0b0h,000h,000h,000h,000h	; 573e  O.......
	defb 042h,0a8h,000h,04ch,000h,000h,000h,000h	; 5746  B..L....
	defb 000h,004h,0a0h,0a2h,010h,000h,000h,000h	; 574e  ........
	defb 000h,003h,055h,0d5h,0bch,010h,000h,000h	; 5756  ..U.....
	defb 000h,000h,0aah,02ah,0ffh,0f8h,000h,000h	; 575e  ...*....
	defb 000h,000h,000h,000h,0ffh,0fch,000h,000h	; 5766  ........

; ----------------------------------------------------------------------
; DATOS pajaro_5: Dibujo 42: con las alas arriba. 24 lineas x 8
;   0x576e..0x5830  (194 bytes)
DATA_pajaro_5:
	defb 018h,008h	; 576e
	defb 000h,000h,000h,000h,0ffh,0fah,0feh,007h	; 5770  ........
	defb 000h,000h,000h,090h,0ffh,0f0h,03ch,003h	; 5778  ......<.
	defb 000h,005h,001h,068h,0ffh,0e0h,018h,000h	; 5780  ...h....
	defb 000h,00ah,0c2h,0c8h,0ffh,0c0h,000h,000h	; 5788  ........
	defb 000h,015h,0a4h,090h,0ffh,080h,000h,003h	; 5790  ........
	defb 000h,015h,025h,038h,0ffh,080h,000h,000h	; 5798  ..%8....
	defb 000h,015h,049h,064h,0ffh,080h,000h,000h	; 57a0  ..Id....
	defb 000h,014h,049h,048h,0ffh,080h,000h,000h	; 57a8  ..IH....
	defb 000h,010h,089h,058h,0ffh,080h,000h,000h	; 57b0  ...X....
	defb 000h,009h,04bh,054h,0ffh,0c0h,000h,000h	; 57b8  ..KT....
	defb 000h,008h,088h,0d4h,0ffh,0c0h,000h,000h	; 57c0  ........
	defb 000h,008h,045h,014h,0ffh,0c0h,000h,000h	; 57c8  ..E.....
	defb 000h,004h,0a4h,0a8h,0ffh,0e0h,000h,000h	; 57d0  ........
	defb 000h,004h,044h,050h,0f0h,000h,000h,003h	; 57d8  ..DP....
	defb 000h,007h,0a2h,090h,0c0h,000h,000h,003h	; 57e0  ........
	defb 00eh,0a8h,06dh,020h,080h,000h,000h,007h	; 57e8  ..m ....
	defb 03dh,043h,012h,010h,000h,000h,000h,003h	; 57f0  =C......
	defb 03fh,0a2h,005h,020h,000h,000h,000h,007h	; 57f8  ?.. ....
	defb 060h,000h,000h,040h,000h,000h,000h,003h	; 5800  `..@....
	defb 04fh,0f0h,003h,0b0h,000h,000h,000h,000h	; 5808  O.......
	defb 042h,0a8h,000h,04ch,000h,000h,000h,000h	; 5810  B..L....
	defb 000h,004h,0a0h,0a2h,018h,000h,000h,000h	; 5818  ........
	defb 000h,003h,055h,074h,0bch,000h,000h,000h	; 5820  ..Ut....
	defb 000h,000h,0aeh,00ah,0ffh,0f8h,000h,000h	; 5828  ........

; ----------------------------------------------------------------------
; DATOS agachado_izq: Dibujo 44: el soldado agachado, hacia la izquierda. 24
;   lineas x 6
;   0x5830..0x58c2  (146 bytes)
DATA_agachado_izq:
	defb 018h,006h	; 5830
	defb 000h,038h,000h,0ffh,003h,0efh	; 5832
	defb 000h,0fch,010h,0feh,001h,0c7h	; 5838
	defb 000h,01ch,028h,0ffh,001h,003h	; 583e
	defb 000h,040h,0c4h,0ffh,000h,001h	; 5844
	defb 000h,06ch,0ech,0ffh,000h,001h	; 584a
	defb 000h,063h,038h,0ffh,000h,003h	; 5850
	defb 000h,00fh,0ach,0ffh,080h,001h	; 5856
	defb 000h,017h,09ch,03fh,0c0h,001h	; 585c
	defb 0c0h,00fh,02ch,000h,040h,001h	; 5862
	defb 0ffh,09eh,098h,000h,000h,003h	; 5868
	defb 004h,07dh,0b0h,000h,000h,007h	; 586e
	defb 007h,0f3h,040h,0f0h,000h,00fh	; 5874
	defb 00ch,0c7h,080h,0e0h,000h,01fh	; 587a
	defb 000h,01ch,040h,0f0h,000h,01fh	; 5880
	defb 003h,0e3h,080h,0f8h,000h,01fh	; 5886
	defb 004h,078h,040h,0f0h,000h,01fh	; 588c
	defb 005h,09dh,000h,0f0h,000h,03fh	; 5892
	defb 005h,0edh,080h,0f0h,000h,017h	; 5898
	defb 002h,073h,0a8h,0f8h,000h,003h	; 589e
	defb 000h,0bfh,038h,0fch,000h,003h	; 58a4
	defb 001h,0cfh,078h,0fch,000h,003h	; 58aa
	defb 002h,0c0h,058h,0f0h,010h,003h	; 58b0
	defb 00dh,083h,098h,0e0h,038h,023h	; 58b6
	defb 01fh,0c0h,030h,0c0h,01ch,047h	; 58bc

; ----------------------------------------------------------------------
; DATOS agachado_der: Dibujo 46: el soldado agachado, hacia la derecha. 24
;   lineas x 6
;   0x58c2..0x5954  (146 bytes)
DATA_agachado_der:
	defb 018h,006h	; 58c2
	defb 000h,01ch,000h,0f7h,0c0h,0ffh	; 58c4
	defb 008h,03fh,000h,0e3h,080h,07fh	; 58ca
	defb 014h,038h,000h,0c0h,080h,0ffh	; 58d0
	defb 023h,002h,000h,080h,000h,0ffh	; 58d6
	defb 037h,036h,000h,080h,000h,0ffh	; 58dc
	defb 01ch,0c6h,000h,0c0h,000h,0ffh	; 58e2
	defb 035h,0f0h,000h,080h,001h,0ffh	; 58e8
	defb 039h,0e8h,000h,080h,003h,0fch	; 58ee
	defb 034h,0f0h,003h,080h,002h,000h	; 58f4
	defb 019h,079h,0ffh,0c0h,000h,000h	; 58fa
	defb 00dh,0beh,020h,0e0h,000h,000h	; 5900
	defb 002h,0cfh,0e0h,0f0h,000h,00fh	; 5906
	defb 001h,0e3h,030h,0f8h,000h,007h	; 590c
	defb 002h,038h,000h,0f8h,000h,00fh	; 5912
	defb 001h,0c7h,0c0h,0f8h,000h,01fh	; 5918
	defb 002h,01eh,020h,0f8h,000h,00fh	; 591e
	defb 000h,0b9h,0a0h,0fch,000h,00fh	; 5924
	defb 001h,0b7h,0a0h,0e8h,000h,00fh	; 592a
	defb 015h,0ceh,040h,0c0h,000h,01fh	; 5930
	defb 01ch,0fdh,000h,0c0h,000h,03fh	; 5936
	defb 01eh,0f3h,080h,0c0h,000h,03fh	; 593c
	defb 01ah,003h,040h,0c0h,008h,00fh	; 5942
	defb 019h,0c1h,0b0h,0c4h,01ch,007h	; 5948
	defb 00ch,003h,0f8h,0e2h,038h,003h	; 594e

; ----------------------------------------------------------------------
; DATOS columna_agua: Dibujo 48: la columna de agua. 40 lineas x 6
;   0x5954..0x5a46  (242 bytes)
DATA_columna_agua:
	defb 028h,006h	; 5954
	defb 000h,000h,000h,0cfh,0ffh,0ffh	; 5956
	defb 030h,000h,000h,087h,0fch,0ffh	; 595c
	defb 000h,003h,000h,0cfh,078h,07fh	; 5962
	defb 000h,080h,000h,0f2h,004h,0ffh	; 5968
	defb 00ch,030h,000h,0e1h,003h,0cfh	; 596e
	defb 000h,004h,030h,0f3h,041h,007h	; 5974
	defb 000h,0b0h,0c0h,0deh,008h,00fh	; 597a
	defb 020h,083h,000h,08ch,018h,03fh	; 5980
	defb 003h,020h,000h,018h,00ch,03fh	; 5986
	defb 0c3h,020h,0c0h,008h,000h,01fh	; 598c
	defb 034h,004h,000h,000h,0d1h,00fh	; 5992
	defb 00ch,004h,030h,0c1h,0f1h,003h	; 5998
	defb 00ch,004h,0cch,0e1h,0f0h,001h	; 599e
	defb 00ch,004h,0c0h,0e1h,0f0h,013h	; 59a4
	defb 00ch,004h,0c0h,0e1h,0f0h,01fh	; 59aa
	defb 00ch,003h,000h,0e1h,0f8h,03fh	; 59b0
	defb 00ch,003h,000h,0f0h,0f8h,07fh	; 59b6
	defb 003h,003h,000h,0f8h,070h,03fh	; 59bc
	defb 003h,00ch,0c0h,0f8h,060h,01fh	; 59c2
	defb 007h,00ch,0c0h,0f0h,060h,01fh	; 59c8
	defb 003h,001h,0c0h,0f8h,030h,01fh	; 59ce
	defb 000h,0c1h,0c0h,0feh,01ch,01fh	; 59d4
	defb 000h,0c1h,000h,08eh,01ch,03fh	; 59da
	defb 030h,031h,000h,086h,00ch,07fh	; 59e0
	defb 000h,0b3h,000h,08eh,008h,07fh	; 59e6
	defb 020h,0b3h,000h,08ah,008h,07fh	; 59ec
	defb 004h,0a3h,000h,0d0h,018h,07fh	; 59f2
	defb 0c4h,007h,000h,030h,030h,07fh	; 59f8
	defb 031h,00ch,080h,008h,060h,03fh	; 59fe
	defb 00dh,004h,080h,0c0h,050h,03fh	; 5a04
	defb 00dh,020h,080h,0e0h,00ah,00fh	; 5a0a
	defb 00dh,001h,0f0h,0e0h,05ch,003h	; 5a10
	defb 003h,003h,00ch,0f0h,078h,001h	; 5a16
	defb 003h,003h,000h,0f8h,070h,073h	; 5a1c
	defb 003h,08ch,000h,0f8h,000h,0ffh	; 5a22
	defb 003h,0b0h,000h,0f0h,000h,0ffh	; 5a28
	defb 00fh,08fh,000h,0c0h,000h,03fh	; 5a2e
	defb 035h,005h,080h,080h,010h,01fh	; 5a34
	defb 020h,000h,020h,08ah,07ch,00fh	; 5a3a
	defb 001h,085h,000h,0dch,038h,01fh	; 5a40

; ----------------------------------------------------------------------
; DATOS salpicadura: Dibujo 50: la salpicadura. 16 lineas x 6
;   0x5a46..0x5aa8  (98 bytes)
DATA_salpicadura:
	defb 010h,006h	; 5a46
	defb 000h,010h,000h,0ffh,047h,0ffh	; 5a48
	defb 000h,080h,000h,0f6h,023h,0efh	; 5a4e
	defb 008h,00ch,010h,0e3h,061h,0c7h	; 5a54
	defb 000h,040h,000h,0f7h,0a3h,0efh	; 5a5a
	defb 000h,054h,000h,0fbh,001h,0bfh	; 5a60
	defb 004h,080h,040h,0f0h,003h,01fh	; 5a66
	defb 000h,030h,000h,038h,000h,0b3h	; 5a6c
	defb 0c3h,00bh,00ch,008h,000h,040h	; 5a72
	defb 031h,041h,033h,004h,000h,000h	; 5a78
	defb 000h,0b4h,000h,0cch,000h,04ch	; 5a7e
	defb 003h,0b7h,000h,0f0h,000h,03fh	; 5a84
	defb 00eh,0cdh,0c0h,0c0h,000h,00fh	; 5a8a
	defb 030h,030h,030h,001h,002h,003h	; 5a90
	defb 0c0h,030h,00ch,00fh,087h,0c1h	; 5a96
	defb 000h,000h,000h,03fh,0cfh,0f3h	; 5a9c
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5aa2

; ----------------------------------------------------------------------
; DATOS onda: Dibujo 52: la onda del agua. 16 lineas x 6
;   0x5aa8..0x5b0a  (98 bytes)
DATA_onda:
	defb 010h,006h	; 5aa8
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5aaa
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5ab0
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5ab6
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5abc
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5ac2
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5ac8
	defb 000h,000h,000h,0ffh,0c3h,0ffh	; 5ace
	defb 000h,03ch,000h,0cch,000h,033h	; 5ad4
	defb 033h,0c3h,0cch,000h,000h,000h	; 5ada
	defb 0c0h,03ch,003h,000h,000h,000h	; 5ae0
	defb 0cch,0c3h,033h,000h,000h,000h	; 5ae6
	defb 000h,03ch,000h,000h,000h,000h	; 5aec
	defb 0cch,000h,033h,000h,000h,000h	; 5af2
	defb 0c3h,0c3h,0c3h,000h,000h,000h	; 5af8
	defb 030h,03ch,00ch,000h,000h,000h	; 5afe
	defb 000h,000h,000h,0cfh,0c3h,0f3h	; 5b04

; ----------------------------------------------------------------------
; DATOS ojos_1: Dibujo 54: los ojos entre la maleza. 8 lineas x 4
;   0x5b0a..0x5b2c  (34 bytes)
DATA_ojos_1:
	defb 008h,004h	; 5b0a
	defb 000h,000h,0ffh,0ffh	; 5b0c
	defb 000h,000h,0ffh,0ffh	; 5b10
	defb 000h,000h,0ffh,0ffh	; 5b14
	defb 000h,000h,0ffh,0ffh	; 5b18
	defb 000h,000h,0cfh,0cfh	; 5b1c
	defb 030h,030h,083h,007h	; 5b20
	defb 034h,0b0h,080h,007h	; 5b24
	defb 00ch,0c0h,0c0h,00fh	; 5b28

; ----------------------------------------------------------------------
; DATOS ojos_2: Dibujo 56: los ojos, a medio cerrar. 8 lineas x 4
;   0x5b2c..0x5b4e  (34 bytes)
DATA_ojos_2:
	defb 008h,004h	; 5b2c
	defb 000h,000h,0ffh,0ffh	; 5b2e
	defb 000h,000h,0ffh,0ffh	; 5b32
	defb 000h,000h,0ffh,0ffh	; 5b36
	defb 000h,000h,0ffh,0ffh	; 5b3a
	defb 000h,000h,0ffh,0ffh	; 5b3e
	defb 000h,000h,0cbh,04fh	; 5b42
	defb 034h,0b0h,080h,007h	; 5b46
	defb 00ch,0c0h,0c0h,00fh	; 5b4a

; ----------------------------------------------------------------------
; DATOS ojos_3: Dibujo 58: los ojos cerrados: un dibujo vacio, que sirve
;   tambien para que el estallido parpadee. 8 lineas x 4
;   0x5b4e..0x5b70  (34 bytes)
DATA_ojos_3:
	defb 008h,004h	; 5b4e
	defb 000h,000h,0ffh,0ffh	; 5b50
	defb 000h,000h,0ffh,0ffh	; 5b54
	defb 000h,000h,0ffh,0ffh	; 5b58
	defb 000h,000h,0ffh,0ffh	; 5b5c
	defb 000h,000h,0ffh,0ffh	; 5b60
	defb 000h,000h,0ffh,0ffh	; 5b64
	defb 000h,000h,0ffh,0ffh	; 5b68
	defb 000h,000h,0ffh,0ffh	; 5b6c

; ----------------------------------------------------------------------
; DATOS soldado_izq_1: Dibujo 60: el soldado que anda hacia la izquierda. 32
;   lineas x 6
;   0x5b70..0x5c32  (194 bytes)
DATA_soldado_izq_1:
	defb 020h,006h	; 5b70
	defb 000h,038h,000h,0ffh,003h,0efh	; 5b72
	defb 000h,0fch,010h,0feh,001h,0c7h	; 5b78
	defb 000h,01ch,028h,0ffh,000h,003h	; 5b7e
	defb 000h,040h,0c4h,0ffh,000h,001h	; 5b84
	defb 000h,06ch,0ech,0ffh,000h,001h	; 5b8a
	defb 000h,063h,078h,0ffh,000h,003h	; 5b90
	defb 000h,00fh,0ach,0ffh,000h,001h	; 5b96
	defb 000h,017h,09ch,03fh,0c0h,001h	; 5b9c
	defb 0c0h,00fh,02ch,000h,000h,001h	; 5ba2
	defb 0ffh,0feh,098h,000h,000h,003h	; 5ba8
	defb 004h,07dh,0b0h,000h,000h,007h	; 5bae
	defb 00dh,0f3h,000h,0e0h,000h,00fh	; 5bb4
	defb 00dh,0ceh,0c0h,0e0h,000h,01fh	; 5bba
	defb 000h,010h,000h,0f0h,000h,03fh	; 5bc0
	defb 000h,00fh,080h,0ffh,0e0h,03fh	; 5bc6
	defb 000h,000h,000h,0ffh,0e0h,03fh	; 5bcc
	defb 000h,00ah,080h,0ffh,0e0h,03fh	; 5bd2
	defb 000h,017h,080h,0ffh,0c0h,03fh	; 5bd8
	defb 000h,02fh,000h,0ffh,080h,03fh	; 5bde
	defb 000h,05fh,040h,0ffh,000h,01fh	; 5be4
	defb 000h,05ch,0a0h,0ffh,000h,00fh	; 5bea
	defb 000h,0b9h,040h,0feh,000h,000h	; 5bf0
	defb 000h,0b2h,0ddh,0feh,000h,000h	; 5bf6
	defb 001h,060h,0fdh,0fch,000h,000h	; 5bfc
	defb 001h,060h,076h,0fch,00fh,000h	; 5c02
	defb 001h,060h,003h,0fch,00fh,088h	; 5c08
	defb 000h,000h,003h,0fch,00fh,0f8h	; 5c0e
	defb 003h,0e0h,001h,0f8h,00fh,0fch	; 5c14
	defb 001h,0c0h,001h,0fch,01fh,0fch	; 5c1a
	defb 001h,0c0h,000h,0f8h,01fh,0feh	; 5c20
	defb 007h,080h,000h,0e0h,03fh,0ffh	; 5c26
	defb 01fh,080h,000h,0c0h,03fh,0ffh	; 5c2c

; ----------------------------------------------------------------------
; DATOS soldado_izq_2: Dibujo 62: segundo paso. 32 lineas x 6
;   0x5c32..0x5cf4  (194 bytes)
DATA_soldado_izq_2:
	defb 020h,006h	; 5c32
	defb 000h,000h,000h,0ffh,0c7h,0ffh	; 5c34
	defb 000h,038h,000h,0ffh,003h,0efh	; 5c3a
	defb 000h,0fch,010h,0feh,001h,0c7h	; 5c40
	defb 000h,01ch,028h,0ffh,001h,003h	; 5c46
	defb 000h,040h,0c4h,0ffh,000h,001h	; 5c4c
	defb 000h,06ch,0ech,0ffh,000h,001h	; 5c52
	defb 000h,063h,078h,0ffh,000h,003h	; 5c58
	defb 000h,00fh,0ach,0ffh,000h,001h	; 5c5e
	defb 000h,017h,09ch,03fh,0c0h,001h	; 5c64
	defb 0c0h,00fh,02ch,000h,000h,001h	; 5c6a
	defb 0ffh,0feh,098h,000h,000h,003h	; 5c70
	defb 004h,07dh,0b0h,000h,000h,007h	; 5c76
	defb 00dh,0f3h,000h,0e0h,000h,00fh	; 5c7c
	defb 00dh,0ceh,0c0h,0e0h,000h,01fh	; 5c82
	defb 000h,010h,000h,0f0h,000h,03fh	; 5c88
	defb 000h,00fh,080h,0ffh,0e0h,03fh	; 5c8e
	defb 000h,000h,000h,0ffh,0e0h,03fh	; 5c94
	defb 000h,00bh,080h,0ffh,0e0h,03fh	; 5c9a
	defb 000h,017h,080h,0ffh,0c0h,03fh	; 5ca0
	defb 000h,02fh,000h,0ffh,080h,03fh	; 5ca6
	defb 000h,02eh,000h,0ffh,080h,03fh	; 5cac
	defb 000h,05ch,080h,0ffh,000h,03fh	; 5cb2
	defb 000h,051h,000h,0ffh,000h,03fh	; 5cb8
	defb 000h,05fh,0c0h,0ffh,000h,00bh	; 5cbe
	defb 000h,045h,034h,0ffh,000h,001h	; 5cc4
	defb 000h,03fh,0bch,0ffh,080h,001h	; 5cca
	defb 000h,000h,038h,0ffh,0c0h,003h	; 5cd0
	defb 000h,002h,08ch,0ffh,0f8h,001h	; 5cd6
	defb 000h,007h,08ch,0ffh,0f0h,021h	; 5cdc
	defb 000h,003h,004h,0ffh,0f0h,071h	; 5ce2
	defb 000h,00fh,084h,0ffh,0c0h,031h	; 5ce8
	defb 000h,03eh,000h,0ffh,080h,03bh	; 5cee

; ----------------------------------------------------------------------
; DATOS soldado_izq_3: Dibujo 64: tercer paso. 32 lineas x 6
;   0x5cf4..0x5db6  (194 bytes)
DATA_soldado_izq_3:
	defb 020h,006h	; 5cf4
	defb 000h,038h,000h,0ffh,003h,0efh	; 5cf6
	defb 000h,0fch,010h,0feh,001h,0c7h	; 5cfc
	defb 000h,01ch,028h,0ffh,001h,003h	; 5d02
	defb 000h,040h,0c4h,0ffh,000h,001h	; 5d08
	defb 000h,06ch,0ech,0ffh,000h,001h	; 5d0e
	defb 000h,063h,078h,0ffh,000h,003h	; 5d14
	defb 000h,00fh,0ach,0ffh,080h,001h	; 5d1a
	defb 000h,017h,09ch,03fh,0c0h,001h	; 5d20
	defb 0c0h,00fh,02ch,000h,000h,001h	; 5d26
	defb 0ffh,0feh,098h,000h,000h,003h	; 5d2c
	defb 004h,07dh,0b0h,000h,000h,007h	; 5d32
	defb 00dh,0f3h,000h,0e0h,000h,00fh	; 5d38
	defb 00dh,0ceh,0c0h,0e0h,000h,01fh	; 5d3e
	defb 000h,010h,000h,0f0h,000h,03fh	; 5d44
	defb 000h,00fh,080h,0ffh,0c0h,03fh	; 5d4a
	defb 000h,010h,000h,0ffh,0c0h,03fh	; 5d50
	defb 000h,02bh,080h,0ffh,080h,03fh	; 5d56
	defb 000h,06bh,0c0h,0ffh,000h,01fh	; 5d5c
	defb 000h,0d5h,0c0h,0feh,000h,01fh	; 5d62
	defb 001h,0a5h,0e0h,0fch,000h,00fh	; 5d68
	defb 003h,052h,0d0h,0f8h,000h,007h	; 5d6e
	defb 006h,0a1h,070h,0f0h,00ch,007h	; 5d74
	defb 007h,040h,0b8h,0f0h,01eh,003h	; 5d7a
	defb 00eh,000h,04ch,0e0h,03fh,001h	; 5d80
	defb 00fh,000h,036h,0e0h,07fh,080h	; 5d86
	defb 004h,080h,008h,0f0h,01fh,0c0h	; 5d8c
	defb 001h,0e0h,001h,0f8h,00fh,0e0h	; 5d92
	defb 000h,0e0h,007h,0feh,00fh,0f0h	; 5d98
	defb 000h,0c0h,007h,0feh,01fh,0f0h	; 5d9e
	defb 001h,0c0h,006h,0fch,01fh,0f0h	; 5da4
	defb 001h,080h,00fh,0fch,03fh,0c0h	; 5daa
	defb 003h,000h,03ch,0f8h,07fh,080h	; 5db0

; ----------------------------------------------------------------------
; DATOS soldado_der_1: Dibujo 66: el soldado que anda hacia la derecha. 32
;   lineas x 6
;   0x5db6..0x5e78  (194 bytes)
DATA_soldado_der_1:
	defb 020h,006h	; 5db6
	defb 000h,01ch,000h,0f7h,0c0h,0ffh	; 5db8
	defb 008h,03fh,000h,0e3h,080h,07fh	; 5dbe
	defb 014h,038h,000h,0c0h,000h,0ffh	; 5dc4
	defb 023h,002h,000h,080h,000h,0ffh	; 5dca
	defb 037h,036h,000h,080h,000h,0ffh	; 5dd0
	defb 01eh,0c6h,000h,0c0h,000h,0ffh	; 5dd6
	defb 035h,0f0h,000h,080h,000h,0ffh	; 5ddc
	defb 039h,0e8h,000h,080h,003h,0fch	; 5de2
	defb 034h,0f0h,003h,080h,000h,000h	; 5de8
	defb 019h,07fh,0ffh,0c0h,000h,000h	; 5dee
	defb 00dh,0beh,020h,0e0h,000h,000h	; 5df4
	defb 000h,0cfh,0b0h,0f0h,000h,007h	; 5dfa
	defb 003h,073h,0b0h,0f8h,000h,007h	; 5e00
	defb 000h,008h,000h,0fch,000h,00fh	; 5e06
	defb 001h,0f0h,000h,0fch,007h,0ffh	; 5e0c
	defb 000h,000h,000h,0fch,007h,0ffh	; 5e12
	defb 001h,050h,000h,0fch,007h,0ffh	; 5e18
	defb 001h,0e8h,000h,0fch,003h,0ffh	; 5e1e
	defb 000h,0f4h,000h,0fch,001h,0ffh	; 5e24
	defb 002h,0fah,000h,0f8h,000h,0ffh	; 5e2a
	defb 005h,03ah,000h,0f0h,000h,0ffh	; 5e30
	defb 002h,09dh,000h,000h,000h,07fh	; 5e36
	defb 0bbh,04dh,000h,000h,000h,07fh	; 5e3c
	defb 0bfh,006h,080h,000h,000h,03fh	; 5e42
	defb 06eh,006h,080h,000h,0f0h,03fh	; 5e48
	defb 0c0h,006h,080h,011h,0f0h,03fh	; 5e4e
	defb 0c0h,000h,000h,01fh,0f0h,03fh	; 5e54
	defb 080h,007h,0c0h,03fh,0f0h,01fh	; 5e5a
	defb 080h,003h,080h,03fh,0f8h,03fh	; 5e60
	defb 000h,003h,080h,07fh,0f8h,01fh	; 5e66
	defb 000h,001h,0e0h,0ffh,0fch,007h	; 5e6c
	defb 000h,001h,0f8h,0ffh,0fch,003h	; 5e72

; ----------------------------------------------------------------------
; DATOS soldado_der_2: Dibujo 68: segundo paso. 32 lineas x 6
;   0x5e78..0x5f3a  (194 bytes)
DATA_soldado_der_2:
	defb 020h,006h	; 5e78
	defb 000h,000h,000h,0ffh,0e3h,0ffh	; 5e7a
	defb 000h,01ch,000h,0f7h,0c0h,0ffh	; 5e80
	defb 008h,03fh,000h,0e3h,080h,07fh	; 5e86
	defb 014h,038h,000h,0c0h,080h,0ffh	; 5e8c
	defb 023h,002h,000h,080h,000h,0ffh	; 5e92
	defb 037h,036h,000h,080h,000h,0ffh	; 5e98
	defb 01eh,0c6h,000h,0c0h,000h,0ffh	; 5e9e
	defb 035h,0f0h,000h,080h,000h,0ffh	; 5ea4
	defb 039h,0e8h,000h,080h,003h,0fch	; 5eaa
	defb 034h,0f0h,003h,080h,000h,000h	; 5eb0
	defb 019h,07fh,0ffh,0c0h,000h,000h	; 5eb6
	defb 00dh,0beh,020h,0e0h,000h,000h	; 5ebc
	defb 000h,0cfh,0b0h,0f0h,000h,007h	; 5ec2
	defb 003h,073h,0b0h,0f8h,000h,007h	; 5ec8
	defb 000h,008h,000h,0fch,000h,00fh	; 5ece
	defb 001h,0f0h,000h,0fch,007h,0ffh	; 5ed4
	defb 000h,000h,000h,0fch,007h,0ffh	; 5eda
	defb 001h,0d0h,000h,0fch,007h,0ffh	; 5ee0
	defb 001h,0e8h,000h,0fch,003h,0ffh	; 5ee6
	defb 000h,0f4h,000h,0fch,001h,0ffh	; 5eec
	defb 000h,074h,000h,0fch,001h,0ffh	; 5ef2
	defb 001h,03ah,000h,0fch,000h,0ffh	; 5ef8
	defb 000h,08ah,000h,0fch,000h,0ffh	; 5efe
	defb 003h,0fah,000h,0d0h,000h,0ffh	; 5f04
	defb 02ch,0a2h,000h,080h,000h,0ffh	; 5f0a
	defb 03dh,0fch,000h,080h,001h,0ffh	; 5f10
	defb 01ch,000h,000h,0c0h,003h,0ffh	; 5f16
	defb 031h,040h,000h,080h,01fh,0ffh	; 5f1c
	defb 031h,0e0h,000h,084h,00fh,0ffh	; 5f22
	defb 020h,0c0h,000h,08eh,00fh,0ffh	; 5f28
	defb 021h,0f0h,000h,08ch,003h,0ffh	; 5f2e
	defb 000h,07ch,000h,0dch,001h,0ffh	; 5f34

; ----------------------------------------------------------------------
; DATOS soldado_der_3: Dibujo 70: tercer paso. 32 lineas x 6
;   0x5f3a..0x5ffc  (194 bytes)
DATA_soldado_der_3:
	defb 020h,006h	; 5f3a
	defb 000h,01ch,000h,0f7h,0c0h,0ffh	; 5f3c
	defb 008h,03fh,000h,0e3h,080h,07fh	; 5f42
	defb 014h,038h,000h,0c0h,080h,0ffh	; 5f48
	defb 023h,002h,000h,080h,000h,0ffh	; 5f4e
	defb 037h,036h,000h,080h,000h,0ffh	; 5f54
	defb 01eh,0c6h,000h,0c0h,000h,0ffh	; 5f5a
	defb 035h,0f0h,000h,080h,001h,0ffh	; 5f60
	defb 039h,0e8h,000h,080h,003h,0fch	; 5f66
	defb 034h,0f0h,003h,080h,000h,000h	; 5f6c
	defb 019h,07fh,0ffh,0c0h,000h,000h	; 5f72
	defb 00dh,0beh,020h,0e0h,000h,000h	; 5f78
	defb 000h,0cfh,0b0h,0f0h,000h,007h	; 5f7e
	defb 003h,073h,0b0h,0f8h,000h,007h	; 5f84
	defb 000h,008h,000h,0fch,000h,00fh	; 5f8a
	defb 001h,0f0h,000h,0fch,003h,0ffh	; 5f90
	defb 000h,008h,000h,0fch,003h,0ffh	; 5f96
	defb 001h,0d4h,000h,0fch,001h,0ffh	; 5f9c
	defb 003h,0d6h,000h,0f8h,000h,0ffh	; 5fa2
	defb 003h,0abh,000h,0f8h,000h,07fh	; 5fa8
	defb 007h,0a5h,080h,0f0h,000h,03fh	; 5fae
	defb 00bh,04ah,0c0h,0e0h,000h,01fh	; 5fb4
	defb 00eh,085h,060h,0e0h,030h,00fh	; 5fba
	defb 01dh,002h,0e0h,0c0h,078h,00fh	; 5fc0
	defb 032h,000h,070h,080h,0fch,007h	; 5fc6
	defb 06ch,000h,0f0h,001h,0feh,007h	; 5fcc
	defb 010h,001h,020h,003h,0f8h,00fh	; 5fd2
	defb 080h,007h,080h,007h,0f0h,01fh	; 5fd8
	defb 0e0h,007h,000h,00fh,0f0h,07fh	; 5fde
	defb 0e0h,003h,000h,00fh,0f8h,07fh	; 5fe4
	defb 060h,003h,080h,00fh,0f8h,03fh	; 5fea
	defb 0f0h,001h,080h,003h,0fch,03fh	; 5ff0
	defb 03ch,000h,0c0h,001h,0feh,01fh	; 5ff6

; ----------------------------------------------------------------------
; DATOS escala_1: Dibujo 72: el soldado en la escala. 32 lineas x 6
;   0x5ffc..0x60be  (194 bytes)
DATA_escala_1:
	defb 020h,006h	; 5ffc
	defb 000h,078h,000h,0ffh,003h,0cfh	; 5ffe
	defb 000h,0fch,030h,0feh,001h,087h	; 6004
	defb 000h,0fch,038h,0feh,001h,083h	; 600a
	defb 000h,028h,028h,0ffh,003h,083h	; 6010
	defb 000h,06ch,028h,0f3h,001h,083h	; 6016
	defb 00ch,07eh,058h,0e0h,000h,003h	; 601c
	defb 00dh,02dh,0d0h,0e0h,000h,007h	; 6022
	defb 010h,056h,030h,0c0h,000h,007h	; 6028
	defb 01eh,0b6h,0e0h,0c0h,000h,00fh	; 602e
	defb 01fh,056h,080h,0c0h,000h,01fh	; 6034
	defb 00fh,077h,000h,0c0h,000h,07fh	; 603a
	defb 000h,02ch,000h,0e0h,000h,07fh	; 6040
	defb 000h,082h,000h,0f2h,000h,07fh	; 6046
	defb 000h,0feh,000h,0fch,000h,0ffh	; 604c
	defb 001h,050h,000h,0fch,000h,0ffh	; 6052
	defb 000h,00eh,000h,0fch,000h,0ffh	; 6058
	defb 001h,07fh,000h,0fch,000h,07fh	; 605e
	defb 001h,0f7h,000h,0fch,000h,07fh	; 6064
	defb 003h,0f4h,000h,0f8h,000h,07fh	; 606a
	defb 003h,0efh,000h,0f8h,000h,07fh	; 6070
	defb 001h,04fh,000h,0fch,000h,07fh	; 6076
	defb 000h,0c0h,000h,0fch,010h,07fh	; 607c
	defb 001h,007h,000h,0fch,010h,07fh	; 6082
	defb 001h,0c7h,080h,0fch,010h,03fh	; 6088
	defb 001h,0c0h,080h,0fch,010h,03fh	; 608e
	defb 003h,0c7h,000h,0f8h,010h,07fh	; 6094
	defb 002h,047h,000h,0f8h,010h,07fh	; 609a
	defb 001h,082h,000h,0fch,018h,0ffh	; 60a0
	defb 001h,0c0h,000h,0fch,01dh,0ffh	; 60a6
	defb 001h,0c0h,000h,0fch,01fh,0ffh	; 60ac
	defb 000h,040h,000h,0fch,01fh,0ffh	; 60b2
	defb 001h,0c0h,000h,0fch,01fh,0ffh	; 60b8

; ----------------------------------------------------------------------
; DATOS escala_2: Dibujo 74: la otra mano. 32 lineas x 6
;   0x60be..0x6180  (194 bytes)
DATA_escala_2:
	defb 020h,006h	; 60be
	defb 000h,01eh,000h,0f3h,0c0h,0ffh	; 60c0
	defb 00ch,03fh,000h,0e1h,080h,07fh	; 60c6
	defb 01ch,03fh,000h,0c1h,080h,07fh	; 60cc
	defb 014h,014h,000h,0c1h,0c0h,0ffh	; 60d2
	defb 014h,036h,000h,0c1h,080h,0cfh	; 60d8
	defb 01ah,07eh,030h,0c0h,000h,007h	; 60de
	defb 00bh,0b4h,0f0h,0e0h,000h,007h	; 60e4
	defb 00ch,06bh,048h,0e0h,000h,003h	; 60ea
	defb 007h,06dh,078h,0f0h,000h,003h	; 60f0
	defb 001h,06ah,0f8h,0f8h,000h,003h	; 60f6
	defb 000h,0eeh,0f8h,0feh,000h,003h	; 60fc
	defb 000h,0b6h,030h,0feh,000h,007h	; 6102
	defb 000h,0a1h,000h,0feh,000h,04fh	; 6108
	defb 000h,07fh,080h,0ffh,000h,03fh	; 610e
	defb 000h,00fh,080h,0ffh,000h,03fh	; 6114
	defb 000h,070h,000h,0ffh,000h,03fh	; 611a
	defb 000h,0feh,080h,0feh,000h,03fh	; 6120
	defb 000h,0efh,080h,0feh,000h,03fh	; 6126
	defb 000h,02fh,0c0h,0feh,000h,01fh	; 612c
	defb 000h,0f7h,0c0h,0feh,000h,01fh	; 6132
	defb 000h,0f2h,080h,0feh,000h,03fh	; 6138
	defb 000h,003h,000h,0feh,008h,03fh	; 613e
	defb 000h,0e0h,080h,0feh,008h,03fh	; 6144
	defb 001h,0e3h,080h,0fch,008h,03fh	; 614a
	defb 001h,003h,080h,0fch,008h,03fh	; 6150
	defb 000h,0e3h,0c0h,0feh,008h,01fh	; 6156
	defb 000h,0e2h,040h,0feh,008h,01fh	; 615c
	defb 000h,041h,080h,0ffh,018h,03fh	; 6162
	defb 000h,003h,080h,0ffh,0b8h,03fh	; 6168
	defb 000h,003h,080h,0ffh,0f8h,03fh	; 616e
	defb 000h,002h,000h,0ffh,0f8h,03fh	; 6174
	defb 000h,003h,080h,0ffh,0f8h,03fh	; 617a

; ----------------------------------------------------------------------
; DATOS salto_der: Dibujo 76: el salto hacia la derecha. 24 lineas x 8
;   0x6180..0x6242  (194 bytes)
DATA_salto_der:
	defb 018h,008h	; 6180
	defb 000h,000h,00eh,000h,0ffh,0f0h,0e0h,07fh	; 6182  ........
	defb 000h,006h,01fh,080h,0ffh,0e0h,040h,03fh	; 618a  ......@?
	defb 000h,00dh,01ch,000h,0ffh,0e0h,040h,07fh	; 6192  ......@.
	defb 000h,008h,081h,000h,0ffh,0c0h,000h,07fh	; 619a  ........
	defb 000h,01dh,03bh,000h,0ffh,080h,000h,07fh	; 61a2  ..;.....
	defb 000h,02eh,0cbh,000h,0ffh,000h,000h,07fh	; 61aa  ........
	defb 000h,056h,0f0h,000h,0ffh,000h,000h,0f3h	; 61b2  .V......
	defb 000h,06eh,0fch,00ch,0ffh,000h,000h,001h	; 61ba  .n......
	defb 000h,02fh,03fh,0fch,0ffh,000h,000h,001h	; 61c2  ./?.....
	defb 000h,034h,087h,0a0h,0ffh,080h,000h,003h	; 61ca  .4......
	defb 000h,01bh,0f0h,0c0h,0ffh,080h,000h,01fh	; 61d2  ........
	defb 000h,007h,036h,000h,0ffh,0c0h,000h,07fh	; 61da  ..6.....
	defb 000h,028h,019h,080h,0fch,000h,0c0h,03fh	; 61e2  .(.....?
	defb 003h,0f4h,00eh,0c0h,0f0h,001h,0e0h,01fh	; 61ea  ........
	defb 00eh,0a8h,003h,000h,040h,003h,0f0h,01fh	; 61f2  ....@...
	defb 0adh,040h,000h,020h,000h,00fh,0fch,00fh	; 61fa  .@. ....
	defb 0e2h,080h,000h,0e0h,000h,01fh,0feh,001h	; 6202  ........
	defb 074h,000h,000h,07eh,000h,07fh,0ffh,000h	; 620a  t..~....
	defb 0f0h,000h,000h,07ch,001h,0ffh,0ffh,001h	; 6212  ...|....
	defb 0c0h,000h,000h,030h,00fh,0ffh,0ffh,083h	; 621a  ...0....
	defb 0c0h,000h,000h,000h,01fh,0ffh,0ffh,0cfh	; 6222  ........
	defb 080h,000h,000h,000h,03fh,0ffh,0ffh,0ffh	; 622a  ....?...
	defb 000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh	; 6232  ........
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh	; 623a  ........

; ----------------------------------------------------------------------
; DATOS salto_izq: Dibujo 78: el salto hacia la izquierda. 24 lineas x 8
;   0x6242..0x6304  (194 bytes)
DATA_salto_izq:
	defb 018h,008h	; 6242
	defb 000h,070h,000h,000h,0feh,007h,00fh,0ffh	; 6244  .p......
	defb 001h,0f8h,060h,000h,0fch,002h,007h,0ffh	; 624c  ..`.....
	defb 000h,038h,0b0h,000h,0feh,002h,007h,0ffh	; 6254  .8......
	defb 000h,081h,010h,000h,0feh,000h,003h,0ffh	; 625c  ........
	defb 000h,0dch,0b8h,000h,0feh,000h,001h,0ffh	; 6264  ........
	defb 000h,0d3h,074h,000h,0feh,000h,000h,0ffh	; 626c  ..t.....
	defb 000h,00fh,06ah,000h,0cfh,000h,000h,0ffh	; 6274  ..j.....
	defb 030h,03fh,076h,000h,080h,000h,000h,0ffh	; 627c  0?v.....
	defb 03fh,0fch,0f4h,000h,080h,000h,000h,0ffh	; 6284  ?.......
	defb 005h,0e1h,02ch,000h,0c0h,000h,001h,0ffh	; 628c  ..,.....
	defb 003h,00fh,0d8h,000h,0f8h,000h,001h,0ffh	; 6294  ........
	defb 000h,06ch,0e0h,000h,0feh,000h,003h,0ffh	; 629c  .l......
	defb 001h,098h,014h,000h,0fch,003h,000h,03fh	; 62a4  .......?
	defb 003h,070h,02fh,0c0h,0f8h,007h,080h,00fh	; 62ac  .p/.....
	defb 000h,0c0h,015h,070h,0f8h,00fh,0c0h,002h	; 62b4  ...p....
	defb 004h,000h,002h,0b5h,0f0h,03fh,0f0h,000h	; 62bc  .....?..
	defb 007h,000h,001h,047h,080h,07fh,0f8h,000h	; 62c4  ...G....
	defb 07eh,000h,000h,02eh,000h,0ffh,0feh,000h	; 62cc  ~.......
	defb 03eh,000h,000h,00fh,080h,0ffh,0ffh,080h	; 62d4  >.......
	defb 00ch,000h,000h,003h,0c1h,0ffh,0ffh,0f0h	; 62dc  ........
	defb 000h,000h,000h,003h,0f3h,0ffh,0ffh,0f8h	; 62e4  ........
	defb 000h,000h,000h,001h,0ffh,0ffh,0ffh,0fch	; 62ec  ........
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0feh	; 62f4  ........
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh	; 62fc  ........

; ----------------------------------------------------------------------
; DATOS lanza_izq_1: Dibujo 80: el soldado que lanza la granada hacia la
;   izquierda. 32 lineas x 6
;   0x6304..0x63c6  (194 bytes)
DATA_lanza_izq_1:
	defb 020h,006h	; 6304
	defb 000h,000h,003h,0ffh,0ffh,0f8h	; 6306
	defb 000h,000h,000h,0ffh,0fch,078h	; 630c
	defb 000h,003h,003h,0ffh,0f0h,010h	; 6312
	defb 000h,00fh,0c6h,0ffh,0e0h,000h	; 6318
	defb 000h,003h,0ceh,0ffh,0f0h,000h	; 631e
	defb 000h,004h,02ch,0ffh,0f0h,000h	; 6324
	defb 000h,005h,0f4h,0ffh,0f0h,001h	; 632a
	defb 000h,007h,058h,0ffh,0f0h,001h	; 6330
	defb 000h,002h,088h,03fh,0f0h,003h	; 6336
	defb 0c0h,00fh,058h,00fh,0c0h,003h	; 633c
	defb 0f0h,03eh,0a0h,000h,000h,007h	; 6342
	defb 02fh,0fdh,030h,000h,000h,007h	; 6348
	defb 02fh,0f2h,070h,080h,000h,007h	; 634e
	defb 033h,0cah,0e0h,080h,000h,00fh	; 6354
	defb 000h,00dh,040h,0cch,020h,01fh	; 635a
	defb 000h,01ch,000h,0ffh,0c0h,01fh	; 6360
	defb 000h,011h,040h,0ffh,0c0h,01fh	; 6366
	defb 000h,00fh,080h,0ffh,0c0h,03fh	; 636c
	defb 000h,02fh,0c0h,0ffh,000h,01fh	; 6372
	defb 000h,0dfh,020h,0feh,000h,00fh	; 6378
	defb 001h,03ch,0a0h,0fch,000h,00fh	; 637e
	defb 002h,0f1h,060h,0f8h,000h,00fh	; 6384
	defb 005h,0c0h,0b0h,0f0h,00eh,003h	; 638a
	defb 005h,0c0h,070h,0f0h,01fh,001h	; 6390
	defb 00bh,000h,06ch,0e0h,03fh,001h	; 6396
	defb 00bh,000h,038h,0e0h,07fh,080h	; 639c
	defb 008h,000h,000h,0e0h,07fh,0c0h	; 63a2
	defb 003h,080h,01ch,0f0h,03fh,0c0h	; 63a8
	defb 007h,000h,00eh,0f0h,07fh,0e0h	; 63ae
	defb 007h,000h,00ch,0e0h,07fh,0e0h	; 63b4
	defb 01eh,000h,01eh,080h,07fh,080h	; 63ba
	defb 07bh,000h,07eh,000h,07fh,000h	; 63c0

; ----------------------------------------------------------------------
; DATOS lanza_izq_2: Dibujo 82: y la suelta. 32 lineas x 6
;   0x63c6..0x6488  (194 bytes)
DATA_lanza_izq_2:
	defb 020h,006h	; 63c6
	defb 000h,0c0h,000h,03fh,00fh,0efh	; 63c8
	defb 083h,0f0h,010h,03ch,007h,0c7h	; 63ce
	defb 0b0h,0f0h,028h,00ch,004h,003h	; 63d4
	defb 03dh,002h,0c4h,000h,000h,001h	; 63da
	defb 00dh,0ach,0ech,0c0h,000h,001h	; 63e0
	defb 00dh,0afh,078h,0e0h,000h,003h	; 63e6
	defb 003h,00fh,0ach,0f0h,000h,001h	; 63ec
	defb 000h,0ffh,09ch,0fch,000h,001h	; 63f2
	defb 000h,02fh,02ch,0cfh,000h,001h	; 63f8
	defb 030h,00eh,0d8h,080h,000h,003h	; 63fe
	defb 03fh,0feh,0b0h,080h,000h,007h	; 6404
	defb 001h,01ch,040h,0c0h,000h,00fh	; 640a
	defb 001h,0fdh,080h,0fch,000h,03fh	; 6410
	defb 003h,033h,0c0h,0f8h,000h,01fh	; 6416
	defb 000h,00ch,000h,0fch,0c0h,03fh	; 641c
	defb 000h,01fh,080h,0ffh,0c0h,03fh	; 6422
	defb 000h,010h,000h,0ffh,0c0h,03fh	; 6428
	defb 000h,00bh,080h,0ffh,0e0h,03fh	; 642e
	defb 000h,017h,080h,0ffh,0c0h,03fh	; 6434
	defb 000h,02fh,000h,0ffh,080h,03fh	; 643a
	defb 000h,02eh,000h,0ffh,080h,03fh	; 6440
	defb 000h,05ch,080h,0ffh,000h,03fh	; 6446
	defb 000h,051h,000h,0ffh,000h,03fh	; 644c
	defb 000h,05fh,0c0h,0ffh,000h,00bh	; 6452
	defb 000h,045h,034h,0ffh,000h,001h	; 6458
	defb 000h,03fh,0bch,0ffh,080h,001h	; 645e
	defb 000h,000h,038h,0ffh,0c0h,001h	; 6464
	defb 000h,002h,08ch,0ffh,0f8h,001h	; 646a
	defb 000h,007h,08ch,0ffh,0f0h,021h	; 6470
	defb 000h,003h,004h,0ffh,0f0h,071h	; 6476
	defb 000h,00fh,084h,0ffh,0c0h,031h	; 647c
	defb 000h,03eh,000h,0ffh,080h,07bh	; 6482

; ----------------------------------------------------------------------
; DATOS humo_3: Dibujo 84: el humo que queda al morir. 32 lineas x 6
;   0x6488..0x654a  (194 bytes)
DATA_humo_3:
	defb 020h,006h	; 6488
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 648a
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 6490
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 6496
	defb 000h,000h,000h,0feh,07ch,07fh	; 649c
	defb 001h,083h,080h,0f8h,038h,03fh	; 64a2
	defb 006h,0c7h,0c0h,0f0h,010h,01fh	; 64a8
	defb 007h,0a7h,0a0h,0f0h,008h,00fh	; 64ae
	defb 007h,043h,050h,0f0h,018h,007h	; 64b4
	defb 002h,080h,0a0h,0f8h,07eh,00fh	; 64ba
	defb 000h,000h,000h,0fch,007h,01fh	; 64c0
	defb 000h,068h,000h,0ffh,003h,0ffh	; 64c6
	defb 000h,0f0h,000h,0feh,003h,0ffh	; 64cc
	defb 000h,0e8h,000h,0feh,003h,0ffh	; 64d2
	defb 000h,050h,000h,0ffh,006h,01fh	; 64d8
	defb 000h,001h,0e0h,0ffh,088h,00fh	; 64de
	defb 000h,007h,0f0h,0ffh,0f0h,007h	; 64e4
	defb 000h,00fh,0d0h,0ffh,0e0h,003h	; 64ea
	defb 000h,00eh,0a8h,0ffh,0e0h,003h	; 64f0
	defb 000h,005h,050h,0feh,0f0h,007h	; 64f6
	defb 001h,002h,0a0h,0fch,038h,00fh	; 64fc
	defb 003h,0c0h,000h,0f8h,01ch,01fh	; 6502
	defb 001h,0c0h,000h,0f8h,01fh,0ffh	; 6508
	defb 002h,0a0h,000h,0f8h,01fh,0ffh	; 650e
	defb 001h,040h,000h,0fch,038h,0ffh	; 6514
	defb 000h,007h,000h,0feh,0f0h,07fh	; 651a
	defb 000h,00eh,080h,0ffh,0e0h,03fh	; 6520
	defb 000h,005h,000h,0ffh,0f0h,07fh	; 6526
	defb 000h,000h,000h,0ffh,0f8h,0ffh	; 652c
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 6532
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 6538
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 653e
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 6544

; ----------------------------------------------------------------------
; DATOS lanza_der_1: Dibujo 86: el soldado que lanza la granada hacia la
;   derecha. 32 lineas x 6
;   0x654a..0x660c  (194 bytes)
DATA_lanza_der_1:
	defb 020h,006h	; 654a
	defb 0c0h,000h,000h,01fh,0ffh,0ffh	; 654c
	defb 000h,000h,000h,01eh,03fh,0ffh	; 6552
	defb 0c0h,0c0h,000h,008h,00fh,0ffh	; 6558
	defb 063h,0f0h,000h,000h,007h,0ffh	; 655e
	defb 073h,0c0h,000h,000h,00fh,0ffh	; 6564
	defb 034h,020h,000h,000h,00fh,0ffh	; 656a
	defb 02fh,0a0h,000h,080h,00fh,0ffh	; 6570
	defb 01ah,0e0h,000h,080h,00fh,0ffh	; 6576
	defb 011h,040h,000h,0c0h,00fh,0fch	; 657c
	defb 01ah,0f0h,003h,0c0h,003h,0f0h	; 6582
	defb 005h,07ch,00fh,0e0h,000h,000h	; 6588
	defb 00ch,0bfh,0f4h,0e0h,000h,000h	; 658e
	defb 00eh,04fh,0f4h,0e0h,000h,001h	; 6594
	defb 007h,053h,0cch,0f0h,000h,001h	; 659a
	defb 002h,0b0h,000h,0f8h,004h,033h	; 65a0
	defb 000h,038h,000h,0f8h,003h,0ffh	; 65a6
	defb 002h,088h,000h,0f8h,003h,0ffh	; 65ac
	defb 001h,0f0h,000h,0fch,003h,0ffh	; 65b2
	defb 003h,0f4h,000h,0f8h,000h,0ffh	; 65b8
	defb 004h,0fbh,000h,0f0h,000h,07fh	; 65be
	defb 005h,03ch,080h,0f0h,000h,03fh	; 65c4
	defb 006h,08fh,040h,0f0h,000h,01fh	; 65ca
	defb 00dh,003h,0a0h,0c0h,070h,00fh	; 65d0
	defb 00eh,003h,0a0h,080h,0f8h,00fh	; 65d6
	defb 036h,000h,0d0h,080h,0fch,007h	; 65dc
	defb 01ch,000h,0d0h,001h,0feh,007h	; 65e2
	defb 000h,000h,010h,003h,0feh,007h	; 65e8
	defb 038h,001h,0c0h,003h,0fch,00fh	; 65ee
	defb 070h,000h,0e0h,007h,0feh,00fh	; 65f4
	defb 030h,000h,0e0h,007h,0feh,007h	; 65fa
	defb 078h,000h,078h,001h,0feh,001h	; 6600
	defb 07eh,000h,0deh,000h,0feh,000h	; 6606

; ----------------------------------------------------------------------
; DATOS lanza_der_2: Dibujo 88: y la suelta. 32 lineas x 6
;   0x660c..0x66ce  (194 bytes)
DATA_lanza_der_2:
	defb 020h,006h	; 660c
	defb 000h,003h,000h,0f7h,0f0h,0fch	; 660e
	defb 008h,00fh,0c1h,0e3h,0e0h,03ch	; 6614
	defb 014h,00fh,00dh,0c0h,020h,030h	; 661a
	defb 023h,040h,0bch,080h,000h,000h	; 6620
	defb 037h,035h,0b0h,080h,000h,003h	; 6626
	defb 01eh,0f5h,0b0h,0c0h,000h,007h	; 662c
	defb 035h,0f0h,0c0h,080h,000h,00fh	; 6632
	defb 039h,0ffh,000h,080h,000h,03fh	; 6638
	defb 034h,0f4h,000h,080h,000h,0f3h	; 663e
	defb 01bh,070h,00ch,0c0h,000h,001h	; 6644
	defb 00dh,07fh,0fch,0e0h,000h,001h	; 664a
	defb 002h,038h,080h,0f0h,000h,003h	; 6650
	defb 001h,0bfh,080h,0fch,000h,03fh	; 6656
	defb 003h,0cch,0c0h,0f8h,000h,01fh	; 665c
	defb 000h,030h,000h,0fch,003h,03fh	; 6662
	defb 001h,0f8h,000h,0fch,003h,0ffh	; 6668
	defb 000h,008h,000h,0fch,003h,0ffh	; 666e
	defb 001h,0d0h,000h,0fch,007h,0ffh	; 6674
	defb 001h,0e8h,000h,0fch,003h,0ffh	; 667a
	defb 000h,0f4h,000h,0fch,001h,0ffh	; 6680
	defb 000h,074h,000h,0fch,001h,0ffh	; 6686
	defb 001h,03ah,000h,0fch,000h,0ffh	; 668c
	defb 000h,08ah,000h,0fch,000h,0ffh	; 6692
	defb 003h,0fah,000h,0d0h,000h,0ffh	; 6698
	defb 02ch,0a2h,000h,080h,000h,0ffh	; 669e
	defb 03dh,0fch,000h,080h,001h,0ffh	; 66a4
	defb 01ch,000h,000h,080h,003h,0ffh	; 66aa
	defb 031h,040h,000h,080h,01fh,0ffh	; 66b0
	defb 031h,0e0h,000h,084h,00fh,0ffh	; 66b6
	defb 020h,0c0h,000h,08eh,00fh,0ffh	; 66bc
	defb 021h,0f0h,000h,08ch,003h,0ffh	; 66c2
	defb 000h,07ch,000h,0deh,001h,0ffh	; 66c8

; ----------------------------------------------------------------------
; DATOS enemigo_izq_1: Dibujo 90: el soldado enemigo hacia la izquierda. 32
;   lineas x 6
;   0x66ce..0x6790  (194 bytes)
DATA_enemigo_izq_1:
	defb 020h,006h	; 66ce
	defb 000h,038h,000h,0ffh,003h,0ffh	; 66d0
	defb 000h,0fch,000h,0feh,001h,0ffh	; 66d6
	defb 000h,01ch,000h,0ffh,001h,0ffh	; 66dc
	defb 000h,040h,000h,0ffh,001h,0ffh	; 66e2
	defb 000h,06ch,000h,0ffh,000h,0ffh	; 66e8
	defb 000h,063h,000h,0ffh,000h,07fh	; 66ee
	defb 000h,00fh,000h,0ffh,080h,07fh	; 66f4
	defb 000h,017h,080h,03fh,0e0h,03fh	; 66fa
	defb 0c0h,00fh,080h,000h,000h,03fh	; 6700
	defb 0ffh,0feh,080h,000h,000h,03fh	; 6706
	defb 004h,07dh,080h,000h,000h,03fh	; 670c
	defb 00dh,0f3h,080h,0e0h,000h,03fh	; 6712
	defb 00dh,0c5h,080h,0e0h,000h,03fh	; 6718
	defb 000h,018h,000h,0f3h,0e0h,03fh	; 671e
	defb 000h,00fh,0c0h,0ffh,0e0h,01fh	; 6724
	defb 000h,000h,000h,0ffh,0e0h,03fh	; 672a
	defb 000h,00ah,080h,0ffh,0e0h,03fh	; 6730
	defb 000h,017h,080h,0ffh,0c0h,03fh	; 6736
	defb 000h,02fh,000h,0ffh,080h,03fh	; 673c
	defb 000h,05fh,040h,0ffh,000h,01fh	; 6742
	defb 000h,05ch,0a0h,0ffh,000h,00fh	; 6748
	defb 000h,0b9h,040h,0feh,000h,000h	; 674e
	defb 000h,0b2h,0ddh,0feh,000h,000h	; 6754
	defb 001h,060h,0fdh,0fch,00ch,000h	; 675a
	defb 001h,060h,076h,0fch,00fh,000h	; 6760
	defb 001h,060h,003h,0fch,00fh,088h	; 6766
	defb 000h,000h,003h,0fch,00fh,0f8h	; 676c
	defb 003h,0e0h,001h,0f8h,00fh,0fch	; 6772
	defb 001h,0c0h,001h,0fch,01fh,0fch	; 6778
	defb 001h,0c0h,000h,0f8h,01fh,0feh	; 677e
	defb 007h,080h,000h,0e0h,03fh,0feh	; 6784
	defb 01fh,080h,000h,0c0h,03fh,0ffh	; 678a

; ----------------------------------------------------------------------
; DATOS enemigo_izq_2: Dibujo 92: segundo paso. 32 lineas x 6
;   0x6790..0x6852  (194 bytes)
DATA_enemigo_izq_2:
	defb 020h,006h	; 6790
	defb 000h,000h,000h,0ffh,0c7h,0ffh	; 6792
	defb 000h,038h,000h,0ffh,003h,0ffh	; 6798
	defb 000h,0fch,000h,0feh,001h,0ffh	; 679e
	defb 000h,01ch,000h,0ffh,001h,0ffh	; 67a4
	defb 000h,040h,000h,0ffh,001h,0ffh	; 67aa
	defb 000h,06ch,000h,0ffh,000h,0ffh	; 67b0
	defb 000h,063h,000h,0ffh,000h,07fh	; 67b6
	defb 000h,00fh,000h,0ffh,080h,07fh	; 67bc
	defb 000h,017h,080h,03fh,0c0h,03fh	; 67c2
	defb 0c0h,00fh,080h,000h,000h,03fh	; 67c8
	defb 0ffh,0feh,080h,000h,000h,03fh	; 67ce
	defb 004h,07dh,080h,000h,000h,03fh	; 67d4
	defb 00dh,0f3h,080h,0f0h,000h,03fh	; 67da
	defb 00dh,0c5h,080h,0f0h,000h,03fh	; 67e0
	defb 000h,008h,000h,0ffh,0e0h,03fh	; 67e6
	defb 000h,00fh,0c0h,0ffh,0e0h,01fh	; 67ec
	defb 000h,000h,000h,0ffh,0e0h,03fh	; 67f2
	defb 000h,00bh,080h,0ffh,0e0h,03fh	; 67f8
	defb 000h,017h,080h,0ffh,0c0h,03fh	; 67fe
	defb 000h,02fh,000h,0ffh,080h,03fh	; 6804
	defb 000h,02eh,000h,0ffh,080h,03fh	; 680a
	defb 000h,05ch,080h,0ffh,000h,03fh	; 6810
	defb 000h,051h,000h,0ffh,000h,03fh	; 6816
	defb 000h,05fh,0c0h,0ffh,000h,003h	; 681c
	defb 000h,045h,034h,0ffh,000h,001h	; 6822
	defb 000h,03fh,0bch,0ffh,080h,001h	; 6828
	defb 000h,000h,038h,0ffh,0c0h,001h	; 682e
	defb 000h,002h,08ch,0ffh,0f8h,001h	; 6834
	defb 000h,007h,08ch,0ffh,0f0h,021h	; 683a
	defb 000h,003h,004h,0ffh,0f0h,031h	; 6840
	defb 000h,00fh,084h,0ffh,0c0h,031h	; 6846
	defb 000h,03eh,000h,0ffh,080h,07bh	; 684c

; ----------------------------------------------------------------------
; DATOS enemigo_izq_3: Dibujo 94: tercer paso. 32 lineas x 6
;   0x6852..0x6914  (194 bytes)
DATA_enemigo_izq_3:
	defb 020h,006h	; 6852
	defb 000h,038h,000h,0ffh,003h,0ffh	; 6854
	defb 000h,0fch,000h,0feh,001h,0ffh	; 685a
	defb 000h,01ch,000h,0ffh,001h,0ffh	; 6860
	defb 000h,040h,000h,0ffh,001h,0ffh	; 6866
	defb 000h,06ch,000h,0ffh,000h,0ffh	; 686c
	defb 000h,063h,000h,0ffh,000h,07fh	; 6872
	defb 000h,00fh,000h,0ffh,080h,07fh	; 6878
	defb 000h,03fh,080h,03fh,0c0h,03fh	; 687e
	defb 0c0h,00fh,080h,000h,000h,03fh	; 6884
	defb 0ffh,0feh,080h,000h,000h,03fh	; 688a
	defb 004h,07dh,080h,000h,000h,03fh	; 6890
	defb 00dh,0f3h,080h,0e0h,000h,03fh	; 6896
	defb 00dh,0c5h,080h,0e0h,000h,03fh	; 689c
	defb 000h,018h,000h,0f0h,000h,03fh	; 68a2
	defb 000h,00fh,0c0h,0ffh,0e0h,01fh	; 68a8
	defb 000h,000h,000h,0ffh,0c0h,03fh	; 68ae
	defb 000h,02bh,080h,0ffh,080h,03fh	; 68b4
	defb 000h,06bh,0c0h,0ffh,000h,01fh	; 68ba
	defb 000h,0d5h,0c0h,0feh,000h,01fh	; 68c0
	defb 001h,0a5h,0e0h,0fch,000h,00fh	; 68c6
	defb 003h,052h,0d0h,0f8h,000h,007h	; 68cc
	defb 006h,0a1h,070h,0f0h,000h,007h	; 68d2
	defb 007h,040h,0b8h,0f0h,00ch,003h	; 68d8
	defb 00eh,000h,04ch,0e0h,01eh,001h	; 68de
	defb 00fh,000h,036h,0e0h,03fh,000h	; 68e4
	defb 004h,080h,008h,0f0h,01fh,0c0h	; 68ea
	defb 001h,0e0h,001h,0f8h,00fh,0e0h	; 68f0
	defb 000h,0e0h,007h,0fch,00fh,0e0h	; 68f6
	defb 000h,0c0h,007h,0fch,01fh,0e0h	; 68fc
	defb 001h,0c0h,006h,0f8h,01fh,0e0h	; 6902
	defb 001h,080h,00fh,0f8h,03fh,080h	; 6908
	defb 003h,000h,03ch,0f0h,07fh,000h	; 690e

; ----------------------------------------------------------------------
; DATOS enemigo_der_1: Dibujo 96: el soldado enemigo hacia la derecha. 32
;   lineas x 6
;   0x6914..0x69d6  (194 bytes)
DATA_enemigo_der_1:
	defb 020h,006h	; 6914
	defb 000h,01ch,000h,0ffh,0c0h,0ffh	; 6916
	defb 000h,03fh,000h,0ffh,080h,07fh	; 691c
	defb 000h,038h,000h,0ffh,080h,0ffh	; 6922
	defb 000h,002h,000h,0ffh,080h,0ffh	; 6928
	defb 000h,036h,000h,0ffh,000h,0ffh	; 692e
	defb 000h,0c6h,000h,0feh,000h,0ffh	; 6934
	defb 000h,0f0h,000h,0feh,001h,0ffh	; 693a
	defb 001h,0e8h,000h,0fch,007h,0fch	; 6940
	defb 001h,0f0h,003h,0fch,000h,000h	; 6946
	defb 001h,07fh,0ffh,0fch,000h,000h	; 694c
	defb 001h,0beh,020h,0fch,000h,000h	; 6952
	defb 001h,0cfh,0b0h,0fch,000h,007h	; 6958
	defb 001h,0a3h,0b0h,0fch,000h,007h	; 695e
	defb 000h,018h,000h,0fch,007h,0cfh	; 6964
	defb 003h,0f0h,000h,0f8h,007h,0ffh	; 696a
	defb 000h,000h,000h,0fch,007h,0ffh	; 6970
	defb 001h,050h,000h,0fch,007h,0ffh	; 6976
	defb 001h,0e8h,000h,0fch,003h,0ffh	; 697c
	defb 000h,0f4h,000h,0fch,001h,0ffh	; 6982
	defb 002h,0fah,000h,0f8h,000h,0ffh	; 6988
	defb 005h,03ah,000h,0f0h,000h,0ffh	; 698e
	defb 002h,09dh,000h,000h,000h,07fh	; 6994
	defb 0bbh,04dh,000h,000h,000h,07fh	; 699a
	defb 0bfh,006h,080h,000h,030h,03fh	; 69a0
	defb 06eh,006h,080h,000h,0f0h,03fh	; 69a6
	defb 0c0h,006h,080h,011h,0f0h,03fh	; 69ac
	defb 0c0h,000h,000h,01fh,0f0h,03fh	; 69b2
	defb 080h,007h,0c0h,03fh,0f0h,01fh	; 69b8
	defb 080h,003h,080h,03fh,0f8h,03fh	; 69be
	defb 000h,003h,080h,07fh,0f8h,01fh	; 69c4
	defb 000h,001h,0e0h,07fh,0fch,007h	; 69ca
	defb 000h,001h,0f8h,0ffh,0fch,003h	; 69d0

; ----------------------------------------------------------------------
; DATOS enemigo_der_2: Dibujo 98: segundo paso. 32 lineas x 6
;   0x69d6..0x6a98  (194 bytes)
DATA_enemigo_der_2:
	defb 020h,006h	; 69d6
	defb 000h,000h,000h,0ffh,0e3h,0ffh	; 69d8
	defb 000h,01ch,000h,0ffh,0c0h,0ffh	; 69de
	defb 000h,03fh,000h,0ffh,080h,07fh	; 69e4
	defb 000h,038h,000h,0ffh,080h,0ffh	; 69ea
	defb 000h,002h,000h,0ffh,080h,0ffh	; 69f0
	defb 000h,036h,000h,0ffh,000h,0ffh	; 69f6
	defb 000h,0c6h,000h,0feh,000h,0ffh	; 69fc
	defb 000h,0f0h,000h,0feh,001h,0ffh	; 6a02
	defb 001h,0e8h,000h,0fch,003h,0fch	; 6a08
	defb 001h,0f0h,003h,0fch,000h,000h	; 6a0e
	defb 001h,07fh,0ffh,0fch,000h,000h	; 6a14
	defb 001h,0beh,020h,0fch,000h,000h	; 6a1a
	defb 001h,0cfh,0b0h,0fch,000h,00fh	; 6a20
	defb 001h,0a3h,0b0h,0fch,000h,00fh	; 6a26
	defb 000h,010h,000h,0fch,007h,0ffh	; 6a2c
	defb 003h,0f0h,000h,0f8h,007h,0ffh	; 6a32
	defb 000h,000h,000h,0fch,007h,0ffh	; 6a38
	defb 001h,0d0h,000h,0fch,007h,0ffh	; 6a3e
	defb 001h,0e8h,000h,0fch,003h,0ffh	; 6a44
	defb 000h,0f4h,000h,0fch,001h,0ffh	; 6a4a
	defb 000h,074h,000h,0fch,001h,0ffh	; 6a50
	defb 001h,03ah,000h,0fch,000h,0ffh	; 6a56
	defb 000h,08ah,000h,0fch,000h,0ffh	; 6a5c
	defb 003h,0fah,000h,0c0h,000h,0ffh	; 6a62
	defb 02ch,0a2h,000h,080h,000h,0ffh	; 6a68
	defb 03dh,0fch,000h,080h,001h,0ffh	; 6a6e
	defb 01ch,000h,000h,080h,003h,0ffh	; 6a74
	defb 031h,040h,000h,080h,01fh,0ffh	; 6a7a
	defb 031h,0e0h,000h,084h,00fh,0ffh	; 6a80
	defb 020h,0c0h,000h,08ch,00fh,0ffh	; 6a86
	defb 021h,0f0h,000h,08ch,003h,0ffh	; 6a8c
	defb 000h,07ch,000h,0deh,001h,0ffh	; 6a92

; ----------------------------------------------------------------------
; DATOS enemigo_der_3: Dibujo 100: tercer paso. 32 lineas x 6
;   0x6a98..0x6b5a  (194 bytes)
DATA_enemigo_der_3:
	defb 020h,006h	; 6a98
	defb 000h,01ch,000h,0ffh,0c0h,0ffh	; 6a9a
	defb 000h,03fh,000h,0ffh,080h,07fh	; 6aa0
	defb 000h,038h,000h,0ffh,080h,0ffh	; 6aa6
	defb 000h,002h,000h,0ffh,080h,0ffh	; 6aac
	defb 000h,036h,000h,0ffh,000h,0ffh	; 6ab2
	defb 000h,0c6h,000h,0feh,000h,0ffh	; 6ab8
	defb 000h,0f0h,000h,0feh,001h,0ffh	; 6abe
	defb 001h,0fch,000h,0fch,003h,0fch	; 6ac4
	defb 001h,0f0h,003h,0fch,000h,000h	; 6aca
	defb 001h,07fh,0ffh,0fch,000h,000h	; 6ad0
	defb 001h,0beh,020h,0fch,000h,000h	; 6ad6
	defb 001h,0cfh,0b0h,0fch,000h,007h	; 6adc
	defb 001h,0a3h,0b0h,0fch,000h,007h	; 6ae2
	defb 000h,018h,000h,0fch,000h,00fh	; 6ae8
	defb 003h,0f0h,000h,0f8h,007h,0ffh	; 6aee
	defb 000h,000h,000h,0fch,003h,0ffh	; 6af4
	defb 001h,0d4h,000h,0fch,001h,0ffh	; 6afa
	defb 003h,0d6h,000h,0f8h,000h,0ffh	; 6b00
	defb 003h,0abh,000h,0f8h,000h,07fh	; 6b06
	defb 007h,0a5h,080h,0f0h,000h,03fh	; 6b0c
	defb 00bh,04ah,0c0h,0e0h,000h,01fh	; 6b12
	defb 00eh,085h,060h,0e0h,000h,00fh	; 6b18
	defb 01dh,002h,0e0h,0c0h,030h,00fh	; 6b1e
	defb 032h,000h,070h,080h,078h,007h	; 6b24
	defb 06ch,000h,0f0h,000h,0fch,007h	; 6b2a
	defb 010h,001h,020h,003h,0f8h,00fh	; 6b30
	defb 080h,007h,080h,007h,0f0h,01fh	; 6b36
	defb 0e0h,007h,000h,007h,0f0h,03fh	; 6b3c
	defb 0e0h,003h,000h,007h,0f8h,03fh	; 6b42
	defb 060h,003h,080h,007h,0f8h,01fh	; 6b48
	defb 0f0h,001h,080h,001h,0fch,01fh	; 6b4e
	defb 03ch,000h,0c0h,000h,0feh,00fh	; 6b54

; ----------------------------------------------------------------------
; DATOS humo_2: Dibujo 102: el humo, segundo paso. 32 lineas x 6
;   0x6b5a..0x6c1c  (194 bytes)
DATA_humo_2:
	defb 020h,006h	; 6b5a
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 6b5c
	defb 000h,000h,000h,0fch,03eh,07fh	; 6b62
	defb 003h,041h,080h,0f8h,01ch,03fh	; 6b68
	defb 006h,0a3h,0c0h,0f0h,008h,01fh	; 6b6e
	defb 00fh,057h,0e0h,0e0h,000h,00fh	; 6b74
	defb 01eh,0a7h,0f0h,0c0h,010h,007h	; 6b7a
	defb 01fh,067h,0e8h,0c0h,010h,003h	; 6b80
	defb 00ah,0c3h,050h,0e0h,018h,007h	; 6b86
	defb 005h,000h,0a0h,0f0h,03ch,00fh	; 6b8c
	defb 000h,000h,000h,0f8h,03fh,01fh	; 6b92
	defb 007h,0c0h,000h,0e0h,01fh,0ffh	; 6b98
	defb 01fh,0e0h,000h,0c0h,00fh,08fh	; 6b9e
	defb 03fh,0a0h,070h,080h,006h,007h	; 6ba4
	defb 01fh,051h,0f8h,080h,004h,003h	; 6baa
	defb 02ah,0a3h,0fch,080h,008h,001h	; 6bb0
	defb 015h,047h,0f8h,0c0h,010h,001h	; 6bb6
	defb 00ah,007h,0f4h,0e0h,030h,001h	; 6bbc
	defb 000h,006h,0a8h,0f0h,070h,001h	; 6bc2
	defb 00bh,001h,050h,0e0h,038h,003h	; 6bc8
	defb 017h,0c2h,0a8h,0c0h,01ch,003h	; 6bce
	defb 01fh,0e0h,050h,0c0h,00eh,007h	; 6bd4
	defb 02fh,0e0h,000h,080h,00fh,00fh	; 6bda
	defb 017h,0e0h,000h,0c0h,00eh,07fh	; 6be0
	defb 00fh,0c1h,080h,0c0h,018h,03fh	; 6be6
	defb 017h,007h,0c0h,0c0h,030h,01fh	; 6bec
	defb 00ah,08fh,0c0h,0e0h,060h,01fh	; 6bf2
	defb 000h,01fh,0a0h,0f1h,0c0h,00fh	; 6bf8
	defb 000h,035h,040h,0ffh,080h,01fh	; 6bfe
	defb 000h,01ah,080h,0ffh,0c0h,03fh	; 6c04
	defb 000h,000h,000h,0ffh,0e0h,07fh	; 6c0a
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 6c10
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 6c16

; ----------------------------------------------------------------------
; DATOS humo_1: Dibujo 104: el humo, el mas espeso. 32 lineas x 6
;   0x6c1c..0x6cde  (194 bytes)
DATA_humo_1:
	defb 020h,006h	; 6c1c
	defb 000h,000h,000h,0feh,030h,01fh	; 6c1e
	defb 001h,083h,0c0h,0f8h,000h,01fh	; 6c24
	defb 007h,04fh,0a0h,0f0h,000h,00fh	; 6c2a
	defb 00eh,0bfh,0d0h,0e0h,000h,007h	; 6c30
	defb 01fh,05fh,0a8h,0c0h,000h,003h	; 6c36
	defb 01eh,0bfh,0d4h,0c0h,000h,001h	; 6c3c
	defb 03fh,07fh,0ach,080h,000h,001h	; 6c42
	defb 03eh,0ffh,054h,080h,000h,001h	; 6c48
	defb 01fh,0ffh,0a8h,0c0h,000h,003h	; 6c4e
	defb 00bh,0dfh,050h,0e0h,000h,007h	; 6c54
	defb 017h,0eah,0a0h,0c0h,000h,00fh	; 6c5a
	defb 03fh,0f5h,0f0h,080h,000h,003h	; 6c60
	defb 07fh,0fah,0fch,000h,000h,001h	; 6c66
	defb 07fh,0fdh,0feh,000h,000h,000h	; 6c6c
	defb 03fh,0fbh,0fdh,080h,000h,000h	; 6c72
	defb 017h,0dfh,0fbh,0c0h,000h,000h	; 6c78
	defb 00ah,0bfh,0fdh,0e0h,000h,000h	; 6c7e
	defb 005h,07fh,0fah,0f0h,000h,000h	; 6c84
	defb 00bh,0ffh,0d4h,0e0h,000h,001h	; 6c8a
	defb 017h,0fbh,0aeh,0c0h,000h,000h	; 6c90
	defb 01fh,0fdh,05eh,0c0h,000h,000h	; 6c96
	defb 03fh,0fah,0bch,080h,000h,001h	; 6c9c
	defb 03fh,07dh,07ch,080h,000h,001h	; 6ca2
	defb 03fh,0bfh,0f8h,080h,000h,000h	; 6ca8
	defb 01fh,07fh,0f8h,080h,000h,001h	; 6cae
	defb 01ah,0fbh,0f8h,0c0h,000h,003h	; 6cb4
	defb 005h,077h,0f0h,0e0h,000h,007h	; 6cba
	defb 002h,0fbh,0a0h,0f8h,000h,00fh	; 6cc0
	defb 001h,0f5h,040h,0fch,000h,01fh	; 6cc6
	defb 000h,0d2h,000h,0feh,000h,07fh	; 6ccc
	defb 000h,000h,000h,0ffh,00ch,0ffh	; 6cd2
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 6cd8

; ----------------------------------------------------------------------
; DATOS bala_1: Dibujo 106: la bala hacia la derecha. 8 lineas x 2
;   0x6cde..0x6cf0  (18 bytes)
DATA_bala_1:
	defb 008h,002h	; 6cde
	defb 000h,0ffh	; 6ce0
	defb 000h,0f3h	; 6ce2
	defb 00ch,0e1h	; 6ce4
	defb 01eh,0c0h	; 6ce6
	defb 00ch,0e1h	; 6ce8
	defb 000h,0f3h	; 6cea
	defb 000h,0ffh	; 6cec
	defb 000h,0ffh	; 6cee

; ----------------------------------------------------------------------
; DATOS bala_2: Dibujo 108: la bala hacia la izquierda y la de los enemigos. 8
;   lineas x 2
;   0x6cf0..0x6d02  (18 bytes)
DATA_bala_2:
	defb 008h,002h	; 6cf0
	defb 000h,0ffh	; 6cf2
	defb 000h,0f3h	; 6cf4
	defb 00ch,0e1h	; 6cf6
	defb 01eh,0c0h	; 6cf8
	defb 00ch,0e1h	; 6cfa
	defb 000h,0f3h	; 6cfc
	defb 000h,0ffh	; 6cfe
	defb 000h,0ffh	; 6d00

; ----------------------------------------------------------------------
; DATOS bala_3: Dibujo 110: otra bala, que no pide nadie. 8 lineas x 2
;   0x6d02..0x6d14  (18 bytes)
DATA_bala_3:
	defb 008h,002h	; 6d02
	defb 000h,0f7h	; 6d04
	defb 008h,0e3h	; 6d06
	defb 014h,0c1h	; 6d08
	defb 022h,080h	; 6d0a
	defb 014h,0c1h	; 6d0c
	defb 008h,0e3h	; 6d0e
	defb 000h,0f7h	; 6d10
	defb 000h,0ffh	; 6d12

; ----------------------------------------------------------------------
; DATOS tablaDibujos: Desplazamiento de cada dibujo desde 0x4DA4
;   0x6d14..0x6d84  (112 bytes)
DATA_tablaDibujos:
	defw 00000h,000f2h,001e4h,002d6h,00318h,0035ah,0039ch,003aeh	; 6d14
	defw 003c0h,00442h,004c4h,00546h,005d8h,0061ah,0065ch,0067eh	; 6d24
	defw 006a0h,006c2h,00784h,00846h,00908h,009cah,00a8ch,00b1eh	; 6d34
	defw 00bb0h,00ca2h,00d04h,00d66h,00d88h,00daah,00dcch,00e8eh	; 6d44
	defw 00f50h,01012h,010d4h,01196h,01258h,0131ah,013dch,0149eh	; 6d54
	defw 01560h,01622h,016e4h,017a6h,01868h,0192ah,019ech,01aaeh	; 6d64
	defw 01b70h,01c32h,01cf4h,01db6h,01e78h,01f3ah,01f4ch,01f5eh	; 6d74

; ----------------------------------------------------------------------
; DATOS coloresPieza_2: Los colores de la pieza 0, 1, 2: filas, columnas y un
;   color por caracter
;   0x6d84..0x6d94  (16 bytes)
DATA_coloresPieza_2:
	defb 007h,002h	; 6d84
	defb 071h,071h	; 6d86
	defb 071h,061h	; 6d88
	defb 071h,061h	; 6d8a
	defb 061h,061h	; 6d8c
	defb 061h,071h	; 6d8e
	defb 061h,071h	; 6d90
	defb 071h,071h	; 6d92

; ----------------------------------------------------------------------
; DATOS coloresPieza_3: Los colores de la pieza 3: filas, columnas y un color
;   por caracter
;   0x6d94..0x6d9c  (8 bytes)
DATA_coloresPieza_3:
	defb 002h,003h	; 6d94
	defb 081h,081h,081h	; 6d96
	defb 081h,081h,081h	; 6d99

; ----------------------------------------------------------------------
; DATOS coloresPieza_4: Los colores de la pieza 4: filas, columnas y un color
;   por caracter
;   0x6d9c..0x6da4  (8 bytes)
DATA_coloresPieza_4:
	defb 002h,003h	; 6d9c
	defb 081h,061h,061h	; 6d9e
	defb 081h,061h,061h	; 6da1

; ----------------------------------------------------------------------
; DATOS coloresPieza_5: Los colores de la pieza 5: filas, columnas y un color
;   por caracter
;   0x6da4..0x6daf  (11 bytes)
DATA_coloresPieza_5:
	defb 003h,003h	; 6da4
	defb 041h,041h,041h	; 6da6
	defb 041h,041h,041h	; 6da9
	defb 041h,041h,041h	; 6dac

; ----------------------------------------------------------------------
; DATOS coloresPieza_6: Los colores de la pieza 6: filas, columnas y un color
;   por caracter
;   0x6daf..0x6dc9  (26 bytes)
DATA_coloresPieza_6:
	defb 006h,004h	; 6daf
	defb 0b1h,0b1h,0b1h,0a1h	; 6db1
	defb 061h,061h,061h,061h	; 6db5
	defb 061h,01eh,01eh,061h	; 6db9
	defb 061h,01eh,01eh,061h	; 6dbd
	defb 061h,061h,061h,061h	; 6dc1
	defb 061h,061h,061h,061h	; 6dc5

; ----------------------------------------------------------------------
; DATOS coloresPieza_7: Los colores de la pieza 7: filas, columnas y un color
;   por caracter
;   0x6dc9..0x6df3  (42 bytes)
DATA_coloresPieza_7:
	defb 005h,008h	; 6dc9
	defb 0a4h,0a4h,0a4h,0a4h,0a4h,0a4h,0a4h,0a4h	; 6dcb  ........
	defb 0a4h,0a4h,0a4h,0a4h,0a4h,0a4h,0a4h,0a4h	; 6dd3  ........
	defb 0a4h,0a4h,0a4h,0a4h,0a4h,0a4h,0a4h,0a4h	; 6ddb  ........
	defb 0a4h,0a4h,0a4h,0a4h,0a4h,0a4h,0a4h,0a4h	; 6de3  ........
	defb 0a4h,0a4h,0a4h,0a4h,0a4h,0a4h,0a4h,0a4h	; 6deb  ........

; ----------------------------------------------------------------------
; DATOS coloresPieza_8: Los colores de la pieza 8: filas, columnas y un color
;   por caracter
;   0x6df3..0x6df6  (3 bytes)
DATA_coloresPieza_8:
	defb 001h,001h	; 6df3
	defb 0f5h	; 6df5

; ----------------------------------------------------------------------
; DATOS coloresPieza_9: Los colores de la pieza 9: filas, columnas y un color
;   por caracter
;   0x6df6..0x6e07  (17 bytes)
DATA_coloresPieza_9:
	defb 003h,005h	; 6df6
	defb 0f1h,0f1h,0b1h,0e1h,0e1h	; 6df8
	defb 0f1h,0b1h,0b1h,0a1h,0a1h	; 6dfd
	defb 0e1h,0b1h,0a1h,0a1h,0e1h	; 6e02

; ----------------------------------------------------------------------
; DATOS coloresPieza_10: Los colores de la pieza 10: filas, columnas y un
;   color por caracter
;   0x6e07..0x6e0a  (3 bytes)
DATA_coloresPieza_10:
	defb 001h,001h	; 6e07
	defb 0a1h	; 6e09

; ----------------------------------------------------------------------
; DATOS coloresPieza_11: Los colores de la pieza 11: filas, columnas y un
;   color por caracter
;   0x6e0a..0x6e0f  (5 bytes)
DATA_coloresPieza_11:
	defb 001h,003h	; 6e0a
	defb 021h,021h,021h	; 6e0c

; ----------------------------------------------------------------------
; DATOS coloresPieza_12: Los colores de la pieza 12: filas, columnas y un
;   color por caracter
;   0x6e0f..0x6e12  (3 bytes)
DATA_coloresPieza_12:
	defb 001h,001h	; 6e0f
	defb 0a1h	; 6e11

; ----------------------------------------------------------------------
; DATOS coloresPieza_13: Los colores de la pieza 13: filas, columnas y un
;   color por caracter
;   0x6e12..0x6e15  (3 bytes)
DATA_coloresPieza_13:
	defb 001h,001h	; 6e12
	defb 021h	; 6e14

; ----------------------------------------------------------------------
; DATOS coloresPieza_14: Los colores de la pieza 14: filas, columnas y un
;   color por caracter
;   0x6e15..0x6e19  (4 bytes)
DATA_coloresPieza_14:
	defb 001h,002h	; 6e15
	defb 074h,074h	; 6e17

; ----------------------------------------------------------------------
; DATOS coloresPieza_15: Los colores de la pieza 15: filas, columnas y un
;   color por caracter
;   0x6e19..0x6e37  (30 bytes)
DATA_coloresPieza_15:
	defb 007h,004h	; 6e19
	defb 081h,081h,061h,061h	; 6e1b
	defb 081h,081h,061h,0e1h	; 6e1f
	defb 081h,081h,061h,061h	; 6e23
	defb 081h,081h,061h,061h	; 6e27
	defb 081h,081h,061h,061h	; 6e2b
	defb 081h,081h,061h,061h	; 6e2f
	defb 081h,081h,061h,061h	; 6e33

; ----------------------------------------------------------------------
; DATOS coloresPieza_16: Los colores de la pieza 16: filas, columnas y un
;   color por caracter
;   0x6e37..0x6e3f  (8 bytes)
DATA_coloresPieza_16:
	defb 003h,002h	; 6e37
	defb 061h,061h	; 6e39
	defb 0f1h,0f1h	; 6e3b
	defb 0b1h,0a1h	; 6e3d

; ----------------------------------------------------------------------
; DATOS coloresPieza_17: Los colores de la pieza 17: filas, columnas y un
;   color por caracter
;   0x6e3f..0x6e4a  (11 bytes)
DATA_coloresPieza_17:
	defb 003h,003h	; 6e3f
	defb 071h,071h,071h	; 6e41
	defb 071h,071h,071h	; 6e44
	defb 071h,071h,071h	; 6e47

; ----------------------------------------------------------------------
; DATOS coloresPieza_18: Los colores de la pieza 18: filas, columnas y un
;   color por caracter
;   0x6e4a..0x6e58  (14 bytes)
DATA_coloresPieza_18:
	defb 004h,003h	; 6e4a
	defb 0e1h,0e1h,0e1h	; 6e4c
	defb 0e1h,0a1h,0a1h	; 6e4f
	defb 0a1h,0a1h,0a1h	; 6e52
	defb 0e1h,0a1h,0a1h	; 6e55

; ----------------------------------------------------------------------
; DATOS coloresPieza_19: Los colores de la pieza 19: filas, columnas y un
;   color por caracter
;   0x6e58..0x6e66  (14 bytes)
DATA_coloresPieza_19:
	defb 003h,004h	; 6e58
	defb 0e4h,0e4h,0e4h,0e4h	; 6e5a
	defb 0e4h,0e4h,0e4h,0e4h	; 6e5e
	defb 0e4h,0e4h,0e4h,0e4h	; 6e62

; ----------------------------------------------------------------------
; DATOS coloresPieza_20: Los colores de la pieza 20: filas, columnas y un
;   color por caracter
;   0x6e66..0x6e8c  (38 bytes)
DATA_coloresPieza_20:
	defb 006h,006h	; 6e66
	defb 0b1h,0b1h,0b1h,0b1h,0b1h,0b1h	; 6e68
	defb 0b1h,041h,041h,041h,0e1h,0a1h	; 6e6e
	defb 0b1h,041h,041h,041h,0e1h,0a1h	; 6e74
	defb 0b1h,041h,041h,041h,041h,0a1h	; 6e7a
	defb 0b1h,041h,041h,041h,041h,0a1h	; 6e80
	defb 0b1h,0a1h,0a1h,0a1h,0a1h,0a1h	; 6e86

; ----------------------------------------------------------------------
; DATOS coloresPieza_21: Los colores de la pieza 21: filas, columnas y un
;   color por caracter
;   0x6e8c..0x6e9a  (14 bytes)
DATA_coloresPieza_21:
	defb 004h,003h	; 6e8c
	defb 0a1h,0a1h,0a1h	; 6e8e
	defb 0a1h,0a1h,0a1h	; 6e91
	defb 0a1h,0a1h,0a1h	; 6e94
	defb 0a1h,0a1h,0a1h	; 6e97

; ----------------------------------------------------------------------
; DATOS coloresPieza_22: Los colores de la pieza 22: filas, columnas y un
;   color por caracter
;   0x6e9a..0x6ea2  (8 bytes)
DATA_coloresPieza_22:
	defb 006h,001h	; 6e9a
	defb 0e1h	; 6e9c
	defb 071h	; 6e9d
	defb 071h	; 6e9e
	defb 071h	; 6e9f
	defb 071h	; 6ea0
	defb 071h	; 6ea1

; ----------------------------------------------------------------------
; DATOS coloresPieza_23: Los colores de la pieza 23: filas, columnas y un
;   color por caracter
;   0x6ea2..0x6eaa  (8 bytes)
DATA_coloresPieza_23:
	defb 006h,001h	; 6ea2
	defb 0e1h	; 6ea4
	defb 0e1h	; 6ea5
	defb 0e1h	; 6ea6
	defb 0e1h	; 6ea7
	defb 0e1h	; 6ea8
	defb 0e1h	; 6ea9

; ----------------------------------------------------------------------
; DATOS coloresPieza_24: Los colores de la pieza 24: filas, columnas y un
;   color por caracter
;   0x6eaa..0x6ead  (3 bytes)
DATA_coloresPieza_24:
	defb 001h,001h	; 6eaa
	defb 0e1h	; 6eac

; ----------------------------------------------------------------------
; DATOS coloresPieza_25: Los colores de la pieza 25: filas, columnas y un
;   color por caracter
;   0x6ead..0x6eb0  (3 bytes)
DATA_coloresPieza_25:
	defb 001h,001h	; 6ead
	defb 061h	; 6eaf

; ----------------------------------------------------------------------
; DATOS coloresPieza_26: Los colores de la pieza 26: filas, columnas y un
;   color por caracter
;   0x6eb0..0x6eb3  (3 bytes)
DATA_coloresPieza_26:
	defb 001h,001h	; 6eb0
	defb 0a1h	; 6eb2

; ----------------------------------------------------------------------
; DATOS coloresPieza_27: Los colores de la pieza 27: filas, columnas y un
;   color por caracter
;   0x6eb3..0x6ebb  (8 bytes)
DATA_coloresPieza_27:
	defb 002h,003h	; 6eb3
	defb 071h,071h,071h	; 6eb5
	defb 071h,071h,071h	; 6eb8

; ----------------------------------------------------------------------
; DATOS coloresPieza_28: Los colores de la pieza 28: filas, columnas y un
;   color por caracter
;   0x6ebb..0x6ec3  (8 bytes)
DATA_coloresPieza_28:
	defb 002h,003h	; 6ebb
	defb 071h,071h,071h	; 6ebd
	defb 071h,071h,071h	; 6ec0

; ----------------------------------------------------------------------
; DATOS coloresPieza_29: Los colores de la pieza 29: filas, columnas y un
;   color por caracter
;   0x6ec3..0x6ecb  (8 bytes)
DATA_coloresPieza_29:
	defb 002h,003h	; 6ec3
	defb 0e1h,0e1h,0e1h	; 6ec5
	defb 0e1h,0e1h,0e1h	; 6ec8

; ----------------------------------------------------------------------
; DATOS coloresPieza_30: Los colores de la pieza 30: filas, columnas y un
;   color por caracter
;   0x6ecb..0x6ed1  (6 bytes)
DATA_coloresPieza_30:
	defb 002h,002h	; 6ecb
	defb 0f1h,0e1h	; 6ecd
	defb 081h,061h	; 6ecf

; ----------------------------------------------------------------------
; DATOS coloresPieza_31: Los colores de la pieza 31: filas, columnas y un
;   color por caracter
;   0x6ed1..0x6ed9  (8 bytes)
DATA_coloresPieza_31:
	defb 002h,003h	; 6ed1
	defb 0b1h,0b1h,0a1h	; 6ed3
	defb 0b1h,0a1h,0a1h	; 6ed6

; ----------------------------------------------------------------------
; DATOS coloresPieza_32: Los colores de la pieza 32: filas, columnas y un
;   color por caracter
;   0x6ed9..0x6eef  (22 bytes)
DATA_coloresPieza_32:
	defb 004h,005h	; 6ed9
	defb 031h,031h,031h,031h,021h	; 6edb
	defb 031h,031h,021h,021h,021h	; 6ee0
	defb 031h,031h,021h,021h,021h	; 6ee5
	defb 031h,031h,021h,021h,021h	; 6eea

; ----------------------------------------------------------------------
; DATOS coloresPieza_33: Los colores de la pieza 33: filas, columnas y un
;   color por caracter
;   0x6eef..0x6ef9  (10 bytes)
DATA_coloresPieza_33:
	defb 002h,004h	; 6eef
	defb 061h,061h,061h,061h	; 6ef1
	defb 021h,021h,021h,021h	; 6ef5

; ----------------------------------------------------------------------
; DATOS coloresPieza_34: Los colores de la pieza 34: filas, columnas y un
;   color por caracter
;   0x6ef9..0x6efd  (4 bytes)
DATA_coloresPieza_34:
	defb 002h,001h	; 6ef9
	defb 031h	; 6efb
	defb 031h	; 6efc

; ----------------------------------------------------------------------
; DATOS coloresPieza_35: Los colores de la pieza 35: filas, columnas y un
;   color por caracter
;   0x6efd..0x6f0e  (17 bytes)
DATA_coloresPieza_35:
	defb 003h,005h	; 6efd
	defb 031h,031h,031h,021h,021h	; 6eff
	defb 031h,021h,021h,021h,021h	; 6f04
	defb 071h,071h,071h,071h,071h	; 6f09

; ----------------------------------------------------------------------
; DATOS coloresPieza_36: Los colores de la pieza 36: filas, columnas y un
;   color por caracter
;   0x6f0e..0x6f11  (3 bytes)
DATA_coloresPieza_36:
	defb 001h,001h	; 6f0e
	defb 0a1h	; 6f10

; ----------------------------------------------------------------------
; DATOS coloresPieza_37: Los colores de la pieza 37: filas, columnas y un
;   color por caracter
;   0x6f11..0x6f1d  (12 bytes)
DATA_coloresPieza_37:
	defb 002h,005h	; 6f11
	defb 031h,031h,0a1h,021h,021h	; 6f13
	defb 031h,031h,0a1h,021h,021h	; 6f18

; ----------------------------------------------------------------------
; DATOS coloresPieza_38: Los colores de la pieza 38: filas, columnas y un
;   color por caracter
;   0x6f1d..0x6f21  (4 bytes)
DATA_coloresPieza_38:
	defb 001h,002h	; 6f1d
	defb 0e1h,0e1h	; 6f1f

; ----------------------------------------------------------------------
; DATOS coloresPieza_39: Los colores de la pieza 39: filas, columnas y un
;   color por caracter
;   0x6f21..0x6f29  (8 bytes)
DATA_coloresPieza_39:
	defb 002h,003h	; 6f21
	defb 031h,031h,021h	; 6f23
	defb 0e1h,0e1h,0e1h	; 6f26

; ----------------------------------------------------------------------
; DATOS coloresPieza_40: Los colores de la pieza 40: filas, columnas y un
;   color por caracter
;   0x6f29..0x6f2e  (5 bytes)
DATA_coloresPieza_40:
	defb 001h,003h	; 6f29
	defb 031h,021h,021h	; 6f2b

; ----------------------------------------------------------------------
; DATOS coloresPieza_41: Los colores de la pieza 41: filas, columnas y un
;   color por caracter
;   0x6f2e..0x6f3c  (14 bytes)
DATA_coloresPieza_41:
	defb 004h,003h	; 6f2e
	defb 031h,021h,021h	; 6f30
	defb 031h,021h,021h	; 6f33
	defb 031h,021h,021h	; 6f36
	defb 031h,021h,021h	; 6f39

; ----------------------------------------------------------------------
; DATOS coloresPieza_42: Los colores de la pieza 42: filas, columnas y un
;   color por caracter
;   0x6f3c..0x6f41  (5 bytes)
DATA_coloresPieza_42:
	defb 001h,003h	; 6f3c
	defb 021h,021h,021h	; 6f3e

; ----------------------------------------------------------------------
; DATOS coloresPieza_43: Los colores de la pieza 43: filas, columnas y un
;   color por caracter
;   0x6f41..0x6f44  (3 bytes)
DATA_coloresPieza_43:
	defb 001h,001h	; 6f41
	defb 071h	; 6f43

; ----------------------------------------------------------------------
; DATOS coloresPieza_44: Los colores de la pieza 44: filas, columnas y un
;   color por caracter
;   0x6f44..0x6f47  (3 bytes)
DATA_coloresPieza_44:
	defb 001h,001h	; 6f44
	defb 071h	; 6f46

; ----------------------------------------------------------------------
; DATOS coloresPieza_45: Los colores de la pieza 45: filas, columnas y un
;   color por caracter
;   0x6f47..0x6f4a  (3 bytes)
DATA_coloresPieza_45:
	defb 001h,001h	; 6f47
	defb 0a1h	; 6f49

; ----------------------------------------------------------------------
; DATOS coloresPieza_46: Los colores de la pieza 46: filas, columnas y un
;   color por caracter
;   0x6f4a..0x6f50  (6 bytes)
DATA_coloresPieza_46:
	defb 001h,004h	; 6f4a
	defb 071h,071h,071h,071h	; 6f4c

; ----------------------------------------------------------------------
; DATOS coloresPieza_47: Los colores de la pieza 47: filas, columnas y un
;   color por caracter
;   0x6f50..0x6f53  (3 bytes)
DATA_coloresPieza_47:
	defb 001h,001h	; 6f50
	defb 071h	; 6f52

; ----------------------------------------------------------------------
; DATOS tablaColores: Desplazamiento de cada bloque de colores desde 0x6D84
;   0x6f53..0x6fb3  (96 bytes)
DATA_tablaColores:
	defw 00000h,00000h,00000h,00010h,00018h,00020h,0002bh,00045h	; 6f53
	defw 0006fh,00072h,00083h,00086h,0008bh,0008eh,00091h,00095h	; 6f63
	defw 000b3h,000bbh,000c6h,000d4h,000e2h,00108h,00116h,0011eh	; 6f73
	defw 00126h,00129h,0012ch,0012fh,00137h,0013fh,00147h,0014dh	; 6f83
	defw 00155h,0016bh,00175h,00179h,0018ah,0018dh,00199h,0019dh	; 6f93
	defw 001a5h,001aah,001b8h,001bdh,001c0h,001c3h,001c6h,001cch	; 6fa3

; ----------------------------------------------------------------------
; DATOS sala_0: Sala 0: el largo y ordenes de pieza, columna, linea y clase de
;   choque (252 y 254: repite hacia la derecha o hacia abajo; siguen veces y
;   clase)
;   0x6fb3..0x7064  (177 bytes)
DATA_sala_0:
	defb 0b1h	; 6fb3
	defb 02fh,000h,060h,0fch,00ch,000h,02fh,000h,058h,0fch,00ch,000h,02fh,000h,050h,0fch	; 6fb4  /.`.../.X.../.P.
	defb 00ch,000h,023h,000h,050h,000h,023h,005h,048h,000h,023h,00ah,040h,000h,023h,00fh	; 6fc4  ..#.P.#.H.#.@.#.
	defb 038h,0fch,003h,000h,021h,00ah,058h,001h,021h,012h,050h,001h,021h,01ah,050h,001h	; 6fd4  8...!.X.!.P.!.P.
	defb 02dh,002h,000h,0feh,00bh,000h,02dh,007h,000h,0feh,00ah,000h,02dh,00ch,000h,0feh	; 6fe4  -.....-.....-...
	defb 009h,000h,02dh,011h,000h,0feh,008h,000h,02dh,016h,000h,0feh,008h,000h,02dh,01bh	; 6ff4  ..-.....-.....-.
	defb 000h,0feh,008h,000h,025h,000h,040h,000h,025h,000h,020h,000h,025h,000h,000h,000h	; 7004  ....%.@.%. .%...
	defb 025h,005h,010h,000h,025h,005h,030h,000h,025h,00ah,020h,000h,025h,00ah,000h,000h	; 7014  %...%.0.%. .%...
	defb 025h,00fh,010h,000h,025h,014h,028h,000h,025h,019h,010h,000h,025h,019h,028h,000h	; 7024  %...%.(.%...%.(.
	defb 025h,019h,000h,000h,025h,014h,008h,000h,02ch,005h,060h,000h,02ch,00fh,050h,000h	; 7034  %...%...,.`.,.P.
	defb 02eh,017h,060h,000h,02eh,00eh,058h,000h,024h,003h,048h,000h,024h,006h,018h,000h	; 7044  ..`...X.$.H.$...
	defb 024h,00dh,028h,000h,024h,012h,018h,000h,024h,015h,030h,000h,024h,01ah,018h,000h	; 7054  $.(.$...$.0.$...

; ----------------------------------------------------------------------
; DATOS sala_1: Sala 1: el largo y ordenes de pieza, columna, linea y clase de
;   choque (252 y 254: repite hacia la derecha o hacia abajo; siguen veces y
;   clase)
;   0x7064..0x7119  (181 bytes)
DATA_sala_1:
	defb 0b5h	; 7064
	defb 02fh,000h,060h,0fch,00ch,000h,02fh,000h,058h,0fch,00ch,000h,02fh,000h,050h,0fch	; 7065  /.`.../.X.../.P.
	defb 00ch,000h,023h,000h,038h,0fch,003h,000h,023h,00fh,030h,0fch,003h,000h,02fh,00fh	; 7075  ..#.8...#.0.../.
	defb 048h,0fch,006h,000h,02ch,00fh,048h,000h,021h,000h,050h,001h,021h,01ah,048h,001h	; 7085  H...,.H.!.P.!.H.
	defb 021h,00ah,050h,0fch,003h,001h,02dh,002h,010h,0feh,006h,000h,02dh,007h,010h,0feh	; 7095  !.P...-.....-...
	defb 006h,000h,02dh,00ch,010h,0feh,006h,000h,02dh,011h,008h,0feh,006h,000h,020h,00fh	; 70a5  ..-.....-..... .
	defb 000h,000h,020h,014h,008h,000h,020h,019h,010h,000h,025h,000h,010h,000h,025h,000h	; 70b5  .. ... ...%...%.
	defb 028h,000h,025h,005h,020h,000h,025h,00ah,010h,000h,020h,005h,000h,000h,025h,00ah	; 70c5  (.%. .%... ...%.
	defb 028h,000h,025h,00ah,000h,000h,02dh,016h,028h,0feh,002h,000h,02dh,01bh,030h,000h	; 70d5  (.%...-.(...-.0.
	defb 02eh,006h,058h,000h,02eh,016h,050h,000h,02eh,014h,060h,000h,02eh,00ah,060h,000h	; 70e5  ..X...P...`...`.
	defb 02eh,003h,060h,000h,024h,003h,018h,000h,024h,001h,030h,000h,024h,006h,018h,000h	; 70f5  ..`.$...$.0.$...
	defb 024h,008h,028h,000h,024h,010h,018h,000h,024h,017h,020h,000h,024h,01ch,028h,000h	; 7105  $.(.$...$. .$.(.
	defb 024h,00dh,030h,000h	; 7115

; ----------------------------------------------------------------------
; DATOS sala_2: Sala 2: el largo y ordenes de pieza, columna, linea y clase de
;   choque (252 y 254: repite hacia la derecha o hacia abajo; siguen veces y
;   clase)
;   0x7119..0x71ca  (177 bytes)
DATA_sala_2:
	defb 0b1h	; 7119
	defb 02fh,000h,060h,0fch,00ch,000h,02fh,000h,058h,0fch,00ch,000h,02fh,000h,050h,0fch	; 711a  /.`.../.X.../.P.
	defb 00ch,000h,02fh,000h,048h,0fch,00ch,000h,02fh,000h,040h,0fch,00ch,000h,023h,000h	; 712a  ../.H.../.@...#.
	defb 030h,0fch,004h,000h,023h,014h,028h,0fch,002h,000h,02ch,014h,040h,000h,021h,000h	; 713a  0...#.(...,.@.!.
	defb 048h,0fch,002h,001h,021h,00eh,050h,0fch,002h,001h,021h,01ah,050h,001h,020h,000h	; 714a  H...!.P...!.P. .
	defb 008h,000h,020h,005h,010h,000h,020h,00ah,008h,000h,020h,00fh,000h,000h,020h,014h	; 715a  .. ... ... ... .
	defb 008h,000h,020h,019h,000h,000h,02dh,002h,028h,0feh,002h,000h,02dh,00ch,028h,0feh	; 716a  .. ...-.(...-.(.
	defb 002h,000h,02dh,01bh,020h,0feh,002h,000h,02dh,007h,030h,000h,02dh,016h,028h,000h	; 717a  ..-. ...-.0.-.(.
	defb 02dh,011h,020h,0feh,003h,000h,02dh,007h,008h,0feh,003h,000h,025h,005h,000h,000h	; 718a  -. ...-.....%...
	defb 02eh,001h,058h,000h,02eh,009h,050h,000h,02eh,016h,048h,000h,02eh,019h,060h,000h	; 719a  ..X...P...H...`.
	defb 02eh,010h,060h,000h,024h,00dh,020h,000h,024h,006h,008h,000h,024h,010h,018h,000h	; 71aa  ..`.$. .$...$...
	defb 024h,01ah,018h,000h,024h,017h,020h,000h,024h,001h,020h,000h,024h,008h,028h,000h	; 71ba  $...$. .$. .$.(.

; ----------------------------------------------------------------------
; DATOS sala_3: Sala 3: el largo y ordenes de pieza, columna, linea y clase de
;   choque (252 y 254: repite hacia la derecha o hacia abajo; siguen veces y
;   clase)
;   0x71ca..0x7277  (173 bytes)
DATA_sala_3:
	defb 0adh	; 71ca
	defb 02fh,000h,060h,0fch,00ch,000h,02fh,000h,058h,0fch,00ch,000h,02fh,000h,050h,0fch	; 71cb  /.`.../.X.../.P.
	defb 00ch,000h,02fh,000h,048h,0fch,00ch,000h,02fh,000h,040h,0fch,00ch,000h,021h,000h	; 71db  ../.H.../.@...!.
	defb 050h,0fch,003h,001h,023h,000h,028h,0fch,003h,000h,023h,00fh,030h,0fch,003h,000h	; 71eb  P...#.(...#.0...
	defb 02bh,00eh,040h,000h,020h,000h,000h,000h,02dh,002h,020h,0feh,002h,000h,024h,003h	; 71fb  +.@. ...-. ...$.
	defb 018h,000h,029h,010h,008h,000h,02ah,010h,028h,000h,024h,010h,020h,000h,024h,011h	; 720b  ..)...*.(.$. .$.
	defb 010h,000h,028h,010h,000h,000h,028h,015h,000h,000h,029h,015h,008h,000h,028h,015h	; 721b  ..(...(...)...(.
	defb 028h,000h,024h,016h,008h,000h,024h,015h,028h,000h,020h,00ah,000h,000h,020h,005h	; 722b  (.$...$.(. ... .
	defb 008h,000h,020h,019h,010h,000h,024h,01ch,028h,000h,02dh,01bh,030h,000h,02dh,007h	; 723b  .. ...$.(.-.0.-.
	defb 028h,000h,02dh,00ch,020h,0feh,002h,000h,024h,00dh,018h,000h,024h,006h,020h,000h	; 724b  (.-. ...$...$. .
	defb 021h,01ah,058h,001h,021h,011h,050h,001h,02eh,015h,058h,000h,02eh,00fh,060h,000h	; 725b  !.X.!.P...X...`.
	defb 02eh,005h,060h,000h,02eh,000h,040h,000h,02eh,00ch,050h,000h	; 726b  ..`...@...P.

; ----------------------------------------------------------------------
; DATOS sala_4: Sala 4: el largo y ordenes de pieza, columna, linea y clase de
;   choque (252 y 254: repite hacia la derecha o hacia abajo; siguen veces y
;   clase)
;   0x7277..0x733a  (195 bytes)
DATA_sala_4:
	defb 0c3h	; 7277
	defb 02fh,000h,060h,0fch,00ch,000h,02fh,000h,058h,0fch,00ch,000h,02fh,000h,050h,0fch	; 7278  /.`.../.X.../.P.
	defb 00ch,000h,02fh,000h,048h,0fch,00ch,000h,023h,000h,030h,000h,023h,005h,028h,000h	; 7288  ../.H...#.0.#.(.
	defb 023h,00ah,020h,000h,023h,00fh,018h,000h,023h,014h,010h,000h,023h,019h,008h,000h	; 7298  #. .#...#...#...
	defb 02fh,005h,040h,0fch,00ah,000h,02fh,00ah,038h,0fch,008h,000h,02fh,00fh,030h,0fch	; 72a8  /.@.../.8.../.0.
	defb 006h,000h,02fh,019h,020h,0fch,002h,000h,02fh,014h,028h,0fch,004h,000h,02ch,005h	; 72b8  ../. .../.(...,.
	defb 040h,000h,02ch,00ah,038h,000h,02ch,00fh,030h,000h,02ch,014h,028h,000h,02ch,019h	; 72c8  @.,.8.,.0.,.(.,.
	defb 020h,000h,02ah,01ah,000h,000h,021h,000h,058h,001h,021h,009h,050h,0fch,003h,001h	; 72d8   .*...!.X.!.P...
	defb 021h,01ah,048h,001h,020h,000h,000h,000h,020h,005h,008h,000h,020h,00ah,000h,000h	; 72e8  !.H. ... ... ...
	defb 02dh,011h,000h,0feh,004h,000h,025h,014h,000h,000h,02dh,016h,010h,000h,025h,00fh	; 72f8  -.....%...-...%.
	defb 008h,000h,025h,000h,020h,000h,02dh,002h,030h,000h,02dh,007h,028h,000h,02dh,00ch	; 7308  ..%. .-.0.-.(.-.
	defb 020h,000h,02eh,00bh,040h,000h,02eh,012h,038h,000h,02eh,019h,028h,000h,02eh,017h	; 7318   ...@...8...(...
	defb 040h,000h,02eh,01ah,058h,000h,02eh,016h,050h,000h,02eh,004h,050h,000h,02eh,007h	; 7328  @...X...P...P...
	defb 060h,000h	; 7338

; ----------------------------------------------------------------------
; DATOS sala_5: Sala 5: el largo y ordenes de pieza, columna, linea y clase de
;   choque (252 y 254: repite hacia la derecha o hacia abajo; siguen veces y
;   clase)
;   0x733a..0x7415  (219 bytes)
DATA_sala_5:
	defb 0dbh	; 733a
	defb 023h,000h,010h,000h,023h,005h,018h,000h,023h,00ah,020h,000h,023h,00fh,028h,000h	; 733b  #...#...#. .#.(.
	defb 023h,014h,030h,000h,023h,019h,038h,000h,02fh,000h,060h,0fch,00ch,000h,02fh,000h	; 734b  #.0.#.8./.`.../.
	defb 058h,0fch,00ch,000h,02fh,000h,050h,0fch,00ch,000h,02fh,000h,048h,0fch,00ah,000h	; 735b  X.../.P.../.H...
	defb 02fh,000h,040h,0fch,008h,000h,02fh,000h,038h,0fch,006h,000h,02fh,000h,030h,0fch	; 736b  /.@.../.8.../.0.
	defb 004h,000h,02fh,000h,028h,0fch,002h,000h,021h,000h,048h,0fch,003h,001h,021h,012h	; 737b  ../.(...!.H...!.
	defb 050h,001h,021h,01ah,058h,001h,02ah,001h,000h,000h,028h,001h,008h,000h,028h,006h	; 738b  P.!.X.*...(...(.
	defb 000h,000h,029h,00bh,000h,000h,029h,010h,008h,000h,029h,015h,000h,000h,022h,016h	; 739b  ..)...)...)...".
	defb 020h,000h,028h,015h,028h,000h,028h,010h,000h,000h,022h,007h,008h,000h,02ah,006h	; 73ab   .(.(.(..."...*.
	defb 010h,000h,02ah,01ah,000h,000h,029h,01ah,008h,000h,028h,01ah,028h,000h,02ah,01ah	; 73bb  ..*...)...(.(.*.
	defb 030h,000h,024h,01ah,030h,000h,024h,015h,008h,000h,024h,00ch,018h,000h,024h,002h	; 73cb  0.$.0.$...$...$.
	defb 008h,000h,024h,007h,000h,000h,024h,010h,018h,000h,024h,011h,008h,000h,024h,01bh	; 73db  ..$...$...$...$.
	defb 008h,000h,02eh,000h,038h,000h,02eh,00ch,050h,000h,02eh,005h,058h,000h,02eh,016h	; 73eb  ....8...P...X...
	defb 058h,000h,02eh,00ah,040h,000h,02bh,004h,028h,000h,02bh,009h,030h,000h,02bh,00eh	; 73fb  X...@.+.(.+.0.+.
	defb 038h,000h,02bh,013h,040h,000h,02bh,018h,048h,000h	; 740b  8.+.@.+.H.

; ----------------------------------------------------------------------
; DATOS sala_6: Sala 6: el largo y ordenes de pieza, columna, linea y clase de
;   choque (252 y 254: repite hacia la derecha o hacia abajo; siguen veces y
;   clase)
;   0x7415..0x74b6  (161 bytes)
DATA_sala_6:
	defb 0a1h	; 7415
	defb 02fh,000h,060h,0fch,00ch,000h,02fh,000h,058h,0fch,00ch,000h,02fh,000h,050h,0fch	; 7416  /.`.../.X.../.P.
	defb 00ch,000h,023h,000h,038h,0fch,002h,000h,023h,00ah,040h,0fch,004h,000h,02bh,009h	; 7426  ..#.8...#.@...+.
	defb 050h,000h,021h,000h,058h,001h,021h,007h,058h,001h,021h,010h,058h,001h,021h,01ah	; 7436  P.!.X.!.X.!.X.!.
	defb 058h,001h,020h,000h,010h,000h,020h,005h,018h,000h,020h,00ah,000h,000h,020h,00fh	; 7446  X. ... ... ... .
	defb 008h,000h,020h,014h,010h,000h,020h,019h,000h,000h,02dh,00ch,020h,0feh,005h,000h	; 7456  .. ... ...-. ...
	defb 025h,00ah,028h,000h,02dh,011h,028h,0feh,004h,000h,02dh,01bh,020h,0feh,005h,000h	; 7466  %.(.-.(...-. ...
	defb 025h,019h,030h,000h,025h,00fh,030h,000h,02dh,016h,030h,0feh,003h,000h,02dh,007h	; 7476  %.0.%.0.-.0...-.
	defb 038h,000h,02dh,002h,030h,0feh,002h,000h,024h,017h,028h,000h,024h,010h,038h,000h	; 7486  8.-.0...$.(.$.8.
	defb 024h,00bh,018h,000h,024h,01ah,018h,000h,024h,01ch,038h,000h,024h,008h,030h,000h	; 7496  $...$...$.8.$.0.
	defb 024h,001h,028h,000h,02eh,015h,060h,000h,02eh,00ch,058h,000h,02eh,004h,050h,000h	; 74a6  $.(...`...X...P.

; ----------------------------------------------------------------------
; DATOS sala_7: Sala 7: el largo y ordenes de pieza, columna, linea y clase de
;   choque (252 y 254: repite hacia la derecha o hacia abajo; siguen veces y
;   clase)
;   0x74b6..0x7585  (207 bytes)
DATA_sala_7:
	defb 0cfh	; 74b6
	defb 02fh,000h,060h,0fch,00ch,000h,02fh,000h,058h,0fch,00ch,000h,023h,000h,040h,0fch	; 74b7  /.`.../.X...#.@.
	defb 002h,000h,023h,00ah,048h,000h,023h,00fh,050h,000h,020h,00fh,030h,000h,016h,019h	; 74c7  ..#.H.#.P. .0...
	defb 038h,0fch,005h,000h,018h,014h,060h,0fch,005h,000h,018h,014h,058h,0fch,005h,000h	; 74d7  8.....`.....X...
	defb 018h,014h,050h,0fch,005h,000h,018h,014h,048h,0fch,005h,000h,018h,014h,040h,0fch	; 74e7  ..P.....H.....@.
	defb 005h,000h,019h,013h,038h,0fch,007h,000h,019h,013h,030h,0fch,007h,000h,019h,013h	; 74f7  ....8.....0.....
	defb 028h,0fch,007h,000h,01ch,015h,048h,000h,020h,014h,000h,000h,02dh,016h,020h,000h	; 7507  (.....H. ...-. .
	defb 024h,017h,018h,000h,020h,00fh,008h,000h,02dh,011h,028h,0feh,003h,000h,02dh,011h	; 7517  $... ...-.(...-.
	defb 050h,000h,024h,010h,020h,000h,024h,012h,048h,000h,021h,007h,058h,001h,021h,000h	; 7527  P.$. .$.H.!.X.!.
	defb 058h,001h,020h,000h,018h,000h,020h,005h,020h,000h,020h,00ah,028h,000h,02dh,002h	; 7537  X. ... . . .(.-.
	defb 038h,0feh,002h,000h,02dh,007h,040h,000h,02dh,00ch,048h,000h,024h,001h,030h,000h	; 7547  8...-.@.-.H.$.0.
	defb 024h,008h,038h,000h,028h,009h,000h,000h,022h,00ah,008h,000h,02ah,009h,018h,000h	; 7557  $.8.(..."...*...
	defb 022h,005h,000h,000h,028h,004h,010h,000h,024h,00ah,020h,000h,024h,005h,010h,000h	; 7567  "...(...$. .$...
	defb 02bh,00eh,060h,000h,01eh,018h,058h,0fch,002h,003h,01eh,019h,048h,003h	; 7577  +.`...X.....H.

; ----------------------------------------------------------------------
; DATOS sala_8: Sala 8: el largo y ordenes de pieza, columna, linea y clase de
;   choque (252 y 254: repite hacia la derecha o hacia abajo; siguen veces y
;   clase)
;   0x7585..0x75fc  (119 bytes)
DATA_sala_8:
	defb 077h	; 7585
	defb 016h,000h,038h,0fch,01eh,000h,017h,004h,038h,000h,018h,006h,018h,0feh,00ah,000h	; 7586  ..8.....8.......
	defb 018h,007h,018h,0feh,00ah,000h,018h,008h,018h,0feh,00ah,000h,018h,009h,018h,0feh	; 7596  ................
	defb 00ah,000h,018h,00ah,018h,0feh,00ah,000h,01ch,007h,048h,000h,01ch,007h,018h,000h	; 75a6  ..........H.....
	defb 019h,005h,010h,0fch,007h,000h,019h,005h,008h,0fch,007h,000h,017h,00bh,038h,000h	; 75b6  ..............8.
	defb 019h,005h,030h,0fch,007h,000h,019h,005h,038h,0fch,007h,000h,019h,005h,040h,0fch	; 75c6  ..0.....8.....@.
	defb 007h,000h,017h,012h,038h,000h,017h,018h,038h,000h,01eh,00dh,058h,0fch,004h,003h	; 75d6  ....8...8...X...
	defb 01eh,00eh,048h,0fch,002h,003h,00fh,016h,000h,000h,020h,00ch,018h,000h,022h,002h	; 75e6  ..H....... ...".
	defb 000h,000h,02ah,001h,010h,000h	; 75f6

; ----------------------------------------------------------------------
; DATOS sala_9: Sala 9: el largo y ordenes de pieza, columna, linea y clase de
;   choque (252 y 254: repite hacia la derecha o hacia abajo; siguen veces y
;   clase)
;   0x75fc..0x7683  (135 bytes)
DATA_sala_9:
	defb 087h	; 75fc
	defb 016h,000h,038h,0fch,01eh,000h,017h,00dh,038h,0fch,002h,000h,01ah,009h,010h,0feh	; 75fd  ..8.....8.......
	defb 00bh,000h,01ah,008h,010h,0feh,00bh,000h,01ah,007h,010h,0feh,00bh,000h,01ah,006h	; 760d  ................
	defb 010h,0feh,00bh,000h,01ah,005h,010h,0feh,00bh,000h,01ah,014h,010h,0feh,00bh,000h	; 761d  ................
	defb 01ah,015h,010h,0feh,00bh,000h,01ah,016h,010h,0feh,00bh,000h,01ah,017h,010h,0feh	; 762d  ................
	defb 00bh,000h,01ah,013h,010h,0feh,00bh,000h,019h,004h,030h,0fch,015h,000h,019h,004h	; 763d  ..........0.....
	defb 038h,0fch,015h,000h,01ah,00ah,040h,0fch,009h,000h,019h,004h,000h,0fch,007h,000h	; 764d  8.....@.........
	defb 019h,004h,008h,0fch,007h,000h,019h,012h,008h,0fch,007h,000h,019h,012h,000h,0fch	; 765d  ................
	defb 007h,000h,009h,00ch,018h,000h,01dh,006h,018h,000h,01dh,014h,018h,000h,01ch,014h	; 766d  ................
	defb 048h,000h,01ch,006h,048h,000h	; 767d

; ----------------------------------------------------------------------
; DATOS sala_10: Sala 10: el largo y ordenes de pieza, columna, linea y clase
;   de choque (252 y 254: repite hacia la derecha o hacia abajo; siguen veces
;   y clase)
;   0x7683..0x76ae  (43 bytes)
DATA_sala_10:
	defb 02bh	; 7683
	defb 016h,000h,038h,0fch,01eh,000h,017h,002h,038h,000h,017h,008h,038h,000h,017h,00eh	; 7684  ..8.....8...8...
	defb 038h,000h,017h,014h,038h,000h,017h,01ah,038h,000h,01fh,006h,058h,0fch,003h,002h	; 7694  8...8...8...X...
	defb 01fh,008h,048h,0fch,002h,002h,00fh,016h,000h,000h	; 76a4  ..H.......

; ----------------------------------------------------------------------
; DATOS sala_11: Sala 11: el largo y ordenes de pieza, columna, linea y clase
;   de choque (252 y 254: repite hacia la derecha o hacia abajo; siguen veces
;   y clase)
;   0x76ae..0x770d  (95 bytes)
DATA_sala_11:
	defb 05fh	; 76ae
	defb 016h,000h,038h,0fch,01eh,000h,017h,003h,038h,000h,017h,009h,038h,000h,017h,01bh	; 76af  ..8.....8...8...
	defb 038h,000h,01ah,00ch,060h,0fch,00dh,000h,01ah,00ch,058h,0fch,00dh,000h,01ah,00ch	; 76bf  8...`.....X.....
	defb 050h,0fch,00dh,000h,01ah,00ch,048h,0fch,00dh,000h,01ah,00ch,040h,0fch,00dh,000h	; 76cf  P.....H.....@...
	defb 019h,00bh,038h,0fch,00fh,000h,019h,00bh,030h,0fch,00fh,000h,019h,00bh,028h,0fch	; 76df  ..8.....0.....(.
	defb 00fh,000h,01bh,00dh,048h,000h,01bh,011h,048h,000h,01ch,015h,048h,000h,00fh,006h	; 76ef  ....H...H...H...
	defb 000h,000h,01eh,005h,058h,0fch,003h,003h,01eh,006h,048h,0fch,002h,003h	; 76ff  ....X.....H...

; ----------------------------------------------------------------------
; DATOS sala_12: Sala 12: el largo y ordenes de pieza, columna, linea y clase
;   de choque (252 y 254: repite hacia la derecha o hacia abajo; siguen veces
;   y clase)
;   0x770d..0x7762  (85 bytes)
DATA_sala_12:
	defb 055h	; 770d
	defb 016h,000h,038h,0fch,01eh,000h,017h,003h,038h,000h,018h,005h,060h,0fch,011h,000h	; 770e  ..8.....8...`...
	defb 018h,005h,058h,0fch,011h,000h,018h,005h,050h,0fch,011h,000h,018h,005h,048h,0fch	; 771e  ..X.....P.....H.
	defb 011h,000h,018h,005h,040h,0fch,011h,000h,019h,004h,038h,0fch,013h,000h,019h,004h	; 772e  ....@.....8.....
	defb 030h,0fch,013h,000h,019h,004h,028h,0fch,013h,000h,01ch,006h,048h,000h,01ch,00ah	; 773e  0.....(.....H...
	defb 048h,000h,01ch,00eh,048h,000h,01ch,012h,048h,000h,01fh,018h,048h,002h,01fh,017h	; 774e  H...H...H...H...
	defb 058h,0fch,002h,002h	; 775e

; ----------------------------------------------------------------------
; DATOS sala_13: Sala 13: el largo y ordenes de pieza, columna, linea y clase
;   de choque (252 y 254: repite hacia la derecha o hacia abajo; siguen veces
;   y clase)
;   0x7762..0x77ed  (139 bytes)
DATA_sala_13:
	defb 08bh	; 7762
	defb 016h,000h,038h,0fch,01eh,000h,017h,003h,038h,000h,01ah,008h,060h,0fch,00dh,000h	; 7763  ..8.....8...`...
	defb 01ah,008h,058h,0fch,00dh,000h,01ah,008h,050h,0fch,00dh,000h,01ah,008h,048h,0fch	; 7773  ..X.....P.....H.
	defb 00dh,000h,01ah,008h,040h,0fch,00dh,000h,019h,007h,038h,0fch,00fh,000h,019h,007h	; 7783  ....@.....8.....
	defb 030h,0fch,00fh,000h,019h,007h,028h,0fch,00fh,000h,01ah,00fh,028h,0fch,005h,000h	; 7793  0.....(.....(...
	defb 01ah,00fh,020h,0fch,005h,000h,01ah,00fh,018h,0fch,005h,000h,01ah,00fh,010h,0fch	; 77a3  .. .............
	defb 005h,000h,019h,00eh,008h,0fch,007h,000h,019h,00eh,000h,0fch,007h,000h,01bh,010h	; 77b3  ................
	defb 018h,000h,01ch,009h,048h,000h,01ch,00dh,048h,000h,01ch,011h,048h,000h,020h,007h	; 77c3  ....H...H...H. .
	defb 000h,000h,02dh,009h,020h,000h,024h,00ah,018h,000h,017h,019h,038h,000h,01eh,016h	; 77d3  ..-. .$.....8...
	defb 058h,0fch,003h,003h,01eh,017h,048h,0fch,002h,003h	; 77e3  X.....H...

; ----------------------------------------------------------------------
; DATOS sala_14: Sala 14: el largo y ordenes de pieza, columna, linea y clase
;   de choque (252 y 254: repite hacia la derecha o hacia abajo; siguen veces
;   y clase)
;   0x77ed..0x7880  (147 bytes)
DATA_sala_14:
	defb 093h	; 77ed
	defb 016h,000h,038h,0fch,01eh,000h,017h,001h,038h,000h,017h,007h,038h,000h,017h,013h	; 77ee  ..8.....8...8...
	defb 038h,000h,017h,019h,038h,000h,018h,00bh,010h,0feh,00bh,000h,018h,00ch,010h,0feh	; 77fe  8...8...........
	defb 00bh,000h,018h,00dh,010h,0feh,00bh,000h,018h,00eh,010h,0feh,00bh,000h,018h,00fh	; 780e  ................
	defb 010h,0feh,00bh,000h,01bh,00ch,048h,000h,01bh,00ch,018h,000h,019h,00ah,008h,0fch	; 781e  ......H.........
	defb 007h,000h,019h,00ah,000h,0fch,007h,000h,019h,00ah,038h,0fch,007h,000h,019h,00ah	; 782e  ..........8.....
	defb 030h,0fch,007h,000h,020h,003h,010h,000h,02dh,005h,030h,000h,024h,006h,028h,000h	; 783e  0... ...-.0.$.(.
	defb 020h,014h,018h,000h,019h,01ch,000h,0fch,002h,000h,019h,01ch,008h,0fch,002h,000h	; 784e   ...............
	defb 018h,01dh,010h,0feh,00bh,000h,019h,01ch,030h,0fch,002h,000h,019h,01ch,038h,0fch	; 785e  ........0.....8.
	defb 002h,000h,01fh,012h,058h,0fch,003h,002h,01fh,013h,048h,0fch,002h,002h,024h,015h	; 786e  ....X.....H...$.
	defb 030h,000h	; 787e

; ----------------------------------------------------------------------
; DATOS sala_15: Sala 15: el largo y ordenes de pieza, columna, linea y clase
;   de choque (252 y 254: repite hacia la derecha o hacia abajo; siguen veces
;   y clase)
;   0x7880..0x7907  (135 bytes)
DATA_sala_15:
	defb 087h	; 7880
	defb 019h,000h,000h,0fch,011h,000h,019h,000h,008h,0fch,011h,000h,018h,000h,010h,0fch	; 7881  ................
	defb 010h,000h,018h,000h,018h,0fch,010h,000h,018h,000h,020h,0fch,010h,000h,016h,010h	; 7891  .......... .....
	defb 038h,0fch,00eh,000h,018h,000h,028h,0fch,010h,000h,019h,000h,030h,0fch,011h,000h	; 78a1  8.....(.....0...
	defb 019h,000h,038h,0fch,011h,000h,018h,000h,040h,0fch,010h,000h,018h,000h,048h,0fch	; 78b1  ..8.....@.....H.
	defb 010h,000h,018h,000h,050h,0fch,010h,000h,018h,000h,058h,0fch,010h,000h,018h,000h	; 78c1  ....P.....X.....
	defb 060h,0fch,010h,000h,01bh,000h,048h,000h,01bh,004h,048h,000h,01bh,008h,048h,000h	; 78d1  `.....H...H...H.
	defb 01bh,00ch,048h,000h,01ch,000h,018h,000h,01ch,004h,018h,000h,01ch,008h,018h,000h	; 78e1  ..H.............
	defb 01ch,00ch,018h,000h,017h,014h,038h,000h,017h,01ah,038h,000h,01eh,012h,058h,0fch	; 78f1  ......8...8...X.
	defb 003h,003h,020h,011h,018h,000h	; 7901

; ----------------------------------------------------------------------
; DATOS sala_16: Sala 16: el largo y ordenes de pieza, columna, linea y clase
;   de choque (252 y 254: repite hacia la derecha o hacia abajo; siguen veces
;   y clase)
;   0x7907..0x7946  (63 bytes)
DATA_sala_16:
	defb 03fh	; 7907
	defb 016h,000h,038h,0fch,01eh,000h,017h,002h,038h,000h,017h,008h,038h,000h,017h,00eh	; 7908  ..8.....8...8...
	defb 038h,000h,017h,014h,038h,000h,017h,01ah,038h,000h,020h,003h,018h,000h,020h,009h	; 7918  8...8...8. ... .
	defb 010h,000h,02dh,00bh,030h,000h,024h,006h,028h,000h,024h,004h,030h,000h,024h,00ah	; 7928  ..-.0.$.(.$.0.$.
	defb 028h,000h,01fh,014h,058h,0fch,003h,002h,01fh,016h,048h,0fch,002h,002h	; 7938  (...X.....H...

; ----------------------------------------------------------------------
; DATOS sala_17: Sala 17: el largo y ordenes de pieza, columna, linea y clase
;   de choque (252 y 254: repite hacia la derecha o hacia abajo; siguen veces
;   y clase)
;   0x7946..0x799b  (85 bytes)
DATA_sala_17:
	defb 055h	; 7946
	defb 016h,000h,038h,0fch,01eh,000h,017h,002h,038h,000h,017h,008h,038h,000h,017h,00eh	; 7947  ..8.....8...8...
	defb 038h,000h,017h,01ah,038h,000h,018h,013h,020h,0feh,009h,000h,018h,014h,020h,0feh	; 7957  8...8... ..... .
	defb 009h,000h,018h,015h,020h,0feh,009h,000h,018h,016h,020h,0feh,009h,000h,018h,017h	; 7967  .... ..... .....
	defb 020h,0feh,009h,000h,019h,012h,018h,0fch,007h,000h,019h,012h,010h,0fch,007h,000h	; 7977   ...............
	defb 01ch,014h,028h,000h,00fh,00ah,000h,000h,01eh,00eh,058h,0fch,004h,003h,01eh,00fh	; 7987  ..(.......X.....
	defb 048h,0fch,003h,003h	; 7997

; ----------------------------------------------------------------------
; DATOS sala_18: Sala 18: el largo y ordenes de pieza, columna, linea y clase
;   de choque (252 y 254: repite hacia la derecha o hacia abajo; siguen veces
;   y clase)
;   0x799b..0x79fa  (95 bytes)
DATA_sala_18:
	defb 05fh	; 799b
	defb 016h,000h,038h,0fch,01eh,000h,017h,002h,038h,000h,017h,008h,038h,000h,020h,015h	; 799c  ..8.....8...8. .
	defb 018h,000h,017h,01ah,038h,000h,017h,014h,038h,000h,01eh,001h,058h,0fch,005h,003h	; 79ac  ....8...8...X...
	defb 01eh,002h,048h,0fch,003h,003h,01ah,00bh,030h,0feh,007h,000h,01ah,00ch,030h,0feh	; 79bc  ..H.....0.....0.
	defb 007h,000h,01ah,00dh,030h,0feh,007h,000h,01ah,00eh,030h,0feh,007h,000h,01ah,00fh	; 79cc  ....0.....0.....
	defb 030h,0feh,007h,000h,019h,00ah,028h,0fch,007h,000h,019h,00ah,020h,0fch,007h,000h	; 79dc  0.....(..... ...
	defb 019h,00ah,040h,0fch,007h,000h,01ch,00ch,048h,000h,01bh,00ch,030h,000h	; 79ec  ..@.....H...0.

; ----------------------------------------------------------------------
; DATOS sala_19: Sala 19: el largo y ordenes de pieza, columna, linea y clase
;   de choque (252 y 254: repite hacia la derecha o hacia abajo; siguen veces
;   y clase)
;   0x79fa..0x7a69  (111 bytes)
DATA_sala_19:
	defb 06fh	; 79fa
	defb 015h,018h,048h,0fch,002h,000h,016h,000h,038h,0fch,00fh,000h,017h,002h,038h,000h	; 79fb  ..H.....8.....8.
	defb 017h,008h,038h,000h,017h,00eh,038h,000h,015h,015h,048h,000h,019h,014h,040h,0fch	; 7a0b  ..8...8...H...@.
	defb 00ah,000h,019h,014h,038h,0fch,00ah,000h,015h,018h,018h,0fch,002h,000h,019h,017h	; 7a1b  ....8...........
	defb 010h,0fch,007h,000h,019h,017h,008h,0fch,007h,000h,01ch,019h,018h,000h,01ch,019h	; 7a2b  ................
	defb 048h,000h,019h,014h,030h,0fch,00ah,000h,01eh,002h,058h,0fch,003h,003h,01eh,005h	; 7a3b  H...0.....X.....
	defb 048h,003h,020h,006h,008h,000h,020h,000h,018h,000h,025h,006h,028h,000h,024h,009h	; 7a4b  H. ... ...%.(.$.
	defb 020h,000h,024h,001h,030h,000h,024h,009h,010h,000h,024h,007h,030h,000h	; 7a5b   .$.0.$...$.0.

; ----------------------------------------------------------------------
; DATOS sala_20: Sala 20: el largo y ordenes de pieza, columna, linea y clase
;   de choque (252 y 254: repite hacia la derecha o hacia abajo; siguen veces
;   y clase)
;   0x7a69..0x7a86  (29 bytes)
DATA_sala_20:
	defb 01dh	; 7a69
	defb 018h,000h,000h,0feh,00ch,006h,008h,000h,060h,0fch,01eh,000h,002h,009h,028h,000h	; 7a6a  ........`.....(.
	defb 027h,00eh,050h,000h,027h,014h,050h,000h,007h,00fh,010h,000h	; 7a7a  '.P.'.P.....

; ----------------------------------------------------------------------
; DATOS sala_21: Sala 21: el largo y ordenes de pieza, columna, linea y clase
;   de choque (252 y 254: repite hacia la derecha o hacia abajo; siguen veces
;   y clase)
;   0x7a86..0x7ab5  (47 bytes)
DATA_sala_21:
	defb 02fh	; 7a86
	defb 008h,000h,060h,0fch,01eh,000h,011h,003h,048h,000h,003h,008h,050h,0fch,005h,000h	; 7a87  ..`.....H...P...
	defb 004h,017h,050h,000h,014h,00eh,000h,000h,010h,00ah,038h,000h,010h,010h,038h,000h	; 7a97  ..P.......8...8.
	defb 010h,016h,038h,000h,00ah,004h,000h,0feh,005h,000h,00bh,003h,028h,000h	; 7aa7  ..8.........(.

; ----------------------------------------------------------------------
; DATOS sala_22: Sala 22: el largo y ordenes de pieza, columna, linea y clase
;   de choque (252 y 254: repite hacia la derecha o hacia abajo; siguen veces
;   y clase)
;   0x7ab5..0x7ada  (37 bytes)
DATA_sala_22:
	defb 025h	; 7ab5
	defb 008h,000h,060h,0fch,01eh,000h,003h,00dh,050h,000h,011h,009h,048h,000h,011h,011h	; 7ab6  ..`.....P...H...
	defb 048h,000h,00eh,016h,048h,0feh,003h,000h,009h,00ch,018h,000h,006h,016h,010h,000h	; 7ac6  H...H...........
	defb 006h,003h,010h,000h	; 7ad6

; ----------------------------------------------------------------------
; DATOS sala_23: Sala 23: el largo y ordenes de pieza, columna, linea y clase
;   de choque (252 y 254: repite hacia la derecha o hacia abajo; siguen veces
;   y clase)
;   0x7ada..0x7b11  (55 bytes)
DATA_sala_23:
	defb 037h	; 7ada
	defb 008h,000h,060h,0fch,01eh,000h,018h,01dh,000h,0feh,00ch,006h,003h,006h,050h,0fch	; 7adb  ..`...........P.
	defb 003h,000h,004h,00fh,050h,000h,009h,001h,010h,000h,002h,01ah,028h,000h,005h,015h	; 7aeb  ....P.......(...
	defb 048h,004h,007h,011h,018h,000h,00eh,002h,040h,0feh,004h,000h,00bh,00ah,030h,000h	; 7afb  H.......@.....0.
	defb 00ah,00bh,000h,0feh,006h,000h	; 7b0b

; ----------------------------------------------------------------------
; DATOS sala_24: Sala 24: el largo y ordenes de pieza, columna, linea y clase
;   de choque (252 y 254: repite hacia la derecha o hacia abajo; siguen veces
;   y clase)
;   0x7b11..0x7b3c  (43 bytes)
DATA_sala_24:
	defb 02bh	; 7b11
	defb 018h,000h,060h,0fch,01eh,000h,006h,007h,000h,000h,026h,018h,040h,0feh,005h,005h	; 7b12  ..`.......&.@...
	defb 011h,00bh,048h,000h,011h,010h,048h,000h,014h,00ch,008h,000h,01ah,000h,000h,0feh	; 7b22  ..H...H.........
	defb 00ch,006h,006h,013h,000h,000h,003h,014h,050h,000h	; 7b32  ........P.

; ----------------------------------------------------------------------
; DATOS sala_25: Sala 25: el largo y ordenes de pieza, columna, linea y clase
;   de choque (252 y 254: repite hacia la derecha o hacia abajo; siguen veces
;   y clase)
;   0x7b3c..0x7b8f  (83 bytes)
DATA_sala_25:
	defb 053h	; 7b3c
	defb 00ch,000h,060h,0fch,01eh,000h,011h,002h,048h,000h,011h,008h,048h,000h,003h,005h	; 7b3d  ..`.....H...H...
	defb 050h,000h,003h,016h,050h,000h,011h,013h,048h,000h,011h,019h,048h,000h,012h,00eh	; 7b4d  P...P...H...H...
	defb 008h,000h,00bh,016h,020h,000h,00bh,005h,010h,000h,00ah,006h,000h,0feh,002h,000h	; 7b5d  .... ...........
	defb 00ah,017h,000h,0feh,004h,000h,01ah,00ch,058h,0fch,006h,000h,01ah,00ch,040h,0fch	; 7b6d  ........X.....@.
	defb 006h,000h,01ah,00ch,048h,0feh,002h,000h,01ah,011h,048h,0feh,002h,000h,010h,00ch	; 7b7d  ....H.....H.....
	defb 028h,000h	; 7b8d

; ----------------------------------------------------------------------
; DATOS sala_26: Sala 26: el largo y ordenes de pieza, columna, linea y clase
;   de choque (252 y 254: repite hacia la derecha o hacia abajo; siguen veces
;   y clase)
;   0x7b8f..0x7bbc  (45 bytes)
DATA_sala_26:
	defb 02dh	; 7b8f
	defb 00ch,000h,060h,0fch,01eh,000h,003h,00ch,050h,0fch,002h,000h,004h,012h,050h,000h	; 7b90  ..`.....P.....P.
	defb 011h,008h,048h,000h,006h,003h,008h,000h,006h,010h,008h,000h,009h,009h,018h,000h	; 7ba0  ..H.............
	defb 003h,001h,050h,000h,004h,004h,050h,000h,010h,00dh,038h,000h	; 7bb0  ..P...P...8.

; ----------------------------------------------------------------------
; DATOS sala_27: Sala 27: el largo y ordenes de pieza, columna, linea y clase
;   de choque (252 y 254: repite hacia la derecha o hacia abajo; siguen veces
;   y clase)
;   0x7bbc..0x7beb  (47 bytes)
DATA_sala_27:
	defb 02fh	; 7bbc
	defb 00dh,000h,060h,0fch,01eh,000h,01ah,01dh,000h,0feh,00ch,006h,003h,003h,050h,0fch	; 7bbd  ..`...........P.
	defb 005h,000h,004h,012h,050h,000h,010h,005h,038h,000h,010h,00bh,038h,000h,010h,011h	; 7bcd  ....P...8...8...
	defb 038h,000h,014h,009h,000h,000h,006h,002h,000h,000h,006h,012h,000h,000h	; 7bdd  8.............

; ----------------------------------------------------------------------
; DATOS sala_28: Sala 28: el largo y ordenes de pieza, columna, linea y clase
;   de choque (252 y 254: repite hacia la derecha o hacia abajo; siguen veces
;   y clase)
;   0x7beb..0x7c1a  (47 bytes)
DATA_sala_28:
	defb 02fh	; 7beb
	defb 01ah,01dh,000h,0feh,00dh,006h,026h,018h,000h,0feh,00dh,005h,01ah,014h,000h,0feh	; 7bec  ......&.........
	defb 00dh,006h,00dh,000h,060h,0fch,014h,000h,01ah,000h,000h,0feh,008h,006h,006h,006h	; 7bfc  ....`...........
	defb 008h,000h,009h,00eh,020h,000h,011h,004h,048h,000h,011h,009h,048h,000h	; 7c0c  .... ...H...H.

; ----------------------------------------------------------------------
; DATOS sala_29: Sala 29: el largo y ordenes de pieza, columna, linea y clase
;   de choque (252 y 254: repite hacia la derecha o hacia abajo; siguen veces
;   y clase)
;   0x7c1a..0x7c51  (55 bytes)
DATA_sala_29:
	defb 037h	; 7c1a
	defb 00ch,000h,060h,0fch,01eh,000h,01ah,000h,000h,0feh,00ch,006h,01ah,01dh,000h,0feh	; 7c1b  ..`.............
	defb 00ch,006h,00ah,00ch,000h,0feh,007h,000h,00bh,00bh,038h,000h,003h,008h,050h,0fch	; 7c2b  ..........8...P.
	defb 002h,000h,004h,00eh,050h,000h,00eh,012h,040h,0feh,004h,000h,013h,010h,018h,000h	; 7c3b  ....P...@.......
	defb 026h,017h,040h,0feh,005h,005h	; 7c4b

; ----------------------------------------------------------------------
; DATOS sala_30: Sala 30: el largo y ordenes de pieza, columna, linea y clase
;   de choque (252 y 254: repite hacia la derecha o hacia abajo; siguen veces
;   y clase)
;   0x7c51..0x7c86  (53 bytes)
DATA_sala_30:
	defb 035h	; 7c51
	defb 00dh,000h,060h,0fch,01eh,000h,01ah,000h,000h,0feh,00ch,006h,027h,005h,050h,000h	; 7c52  ..`.........'.P.
	defb 00eh,008h,040h,0feh,004h,000h,00eh,00ah,040h,0feh,004h,000h,003h,00eh,050h,0fch	; 7c62  ..@.....@.....P.
	defb 003h,000h,004h,017h,050h,000h,007h,007h,010h,000h,00ah,012h,000h,0feh,004h,000h	; 7c72  ....P...........
	defb 00bh,011h,020h,000h	; 7c82

; ----------------------------------------------------------------------
; DATOS sala_31: Sala 31: el largo y ordenes de pieza, columna, linea y clase
;   de choque (252 y 254: repite hacia la derecha o hacia abajo; siguen veces
;   y clase)
;   0x7c86..0x7cc9  (67 bytes)
DATA_sala_31:
	defb 043h	; 7c86
	defb 00dh,000h,060h,0fch,01eh,000h,01ah,01dh,000h,0feh,00ch,006h,026h,017h,040h,0feh	; 7c87  ..`.........&.@.
	defb 005h,005h,003h,00fh,050h,003h,004h,012h,050h,000h,011h,00bh,048h,000h,00eh,003h	; 7c97  ....P...P...H...
	defb 040h,0feh,004h,000h,00eh,005h,040h,0feh,004h,000h,00eh,007h,038h,0feh,005h,000h	; 7ca7  @.....@.....8...
	defb 00ah,00ch,000h,0feh,006h,000h,00bh,00bh,028h,000h,013h,011h,020h,000h,014h,002h	; 7cb7  ........(... ...
	defb 000h,000h	; 7cc7

; ----------------------------------------------------------------------
; DATOS sala_32: Sala 32: el largo y ordenes de pieza, columna, linea y clase
;   de choque (252 y 254: repite hacia la derecha o hacia abajo; siguen veces
;   y clase)
;   0x7cc9..0x7d0e  (69 bytes)
DATA_sala_32:
	defb 045h	; 7cc9
	defb 01ah,000h,000h,0feh,00ch,006h,018h,000h,060h,0fch,01eh,000h,026h,018h,000h,0feh	; 7cca  ........`...&...
	defb 00ch,005h,01fh,003h,050h,0fch,005h,002h,01fh,005h,040h,0fch,004h,002h,01fh,006h	; 7cda  ....P.....@.....
	defb 030h,0fch,002h,002h,00ah,00eh,000h,0feh,005h,000h,00bh,00dh,020h,000h,01eh,013h	; 7cea  0........... ...
	defb 050h,0fch,002h,003h,01eh,01ch,050h,003h,01eh,014h,040h,003h,01dh,012h,028h,000h	; 7cfa  P.....P...@...(.
	defb 01dh,002h,028h,000h	; 7d0a

; ----------------------------------------------------------------------
; DATOS sala_33: Sala 33: el largo y ordenes de pieza, columna, linea y clase
;   de choque (252 y 254: repite hacia la derecha o hacia abajo; siguen veces
;   y clase)
;   0x7d0e..0x7d57  (73 bytes)
DATA_sala_33:
	defb 049h	; 7d0e
	defb 018h,000h,060h,0fch,01eh,000h,01ah,01dh,000h,0feh,00ch,006h,026h,017h,000h,0feh	; 7d0f  ..`.........&...
	defb 00ch,005h,01eh,003h,050h,0fch,004h,003h,01eh,00eh,050h,0fch,003h,003h,01eh,004h	; 7d1f  ....P.....P.....
	defb 040h,0fch,003h,003h,01eh,00fh,040h,0fch,002h,003h,01eh,005h,030h,0fch,002h,003h	; 7d2f  @.....@.....0...
	defb 00ah,00ch,000h,0feh,005h,000h,00bh,00bh,028h,000h,00eh,01bh,040h,0feh,004h,000h	; 7d3f  ........(...@...
	defb 01dh,011h,028h,000h,01dh,001h,028h,000h	; 7d4f  ..(...(.

; ----------------------------------------------------------------------
; DATOS sala_34: Sala 34: el largo y ordenes de pieza, columna, linea y clase
;   de choque (252 y 254: repite hacia la derecha o hacia abajo; siguen veces
;   y clase)
;   0x7d57..0x7d96  (63 bytes)
DATA_sala_34:
	defb 03fh	; 7d57
	defb 01ah,000h,060h,0fch,01eh,000h,01ah,000h,000h,0feh,00dh,006h,01ah,00ah,000h,0feh	; 7d58  ..`.............
	defb 008h,006h,009h,003h,020h,000h,01eh,011h,050h,0fch,003h,003h,01fh,018h,050h,0fch	; 7d68  .... ...P.....P.
	defb 002h,002h,01fh,01ah,040h,002h,01eh,012h,040h,0fch,002h,003h,00ah,015h,000h,0feh	; 7d78  ....@...@.......
	defb 005h,000h,00bh,014h,020h,000h,01dh,019h,028h,000h,01dh,00eh,028h,000h	; 7d88  .... ...(...(.

; ----------------------------------------------------------------------
; DATOS sala_35: Sala 35: el largo y ordenes de pieza, columna, linea y clase
;   de choque (252 y 254: repite hacia la derecha o hacia abajo; siguen veces
;   y clase)
;   0x7d96..0x7dd7  (65 bytes)
DATA_sala_35:
	defb 041h	; 7d96
	defb 01ah,000h,060h,0fch,01eh,000h,01ah,01dh,000h,0feh,00ch,006h,026h,017h,000h,0feh	; 7d97  ..`.........&...
	defb 00ch,005h,01fh,001h,050h,0fch,004h,002h,01fh,003h,040h,0fch,003h,002h,01fh,00fh	; 7da7  ....P.....@.....
	defb 050h,0fch,002h,002h,01fh,005h,030h,0fch,002h,002h,01dh,001h,028h,000h,01dh,011h	; 7db7  P.....0.....(...
	defb 028h,000h,00ah,008h,000h,0feh,003h,000h,00bh,007h,010h,000h,01fh,010h,040h,002h	; 7dc7  (.............@.

; ----------------------------------------------------------------------
; DATOS tablaSalas: Desplazamiento de cada sala desde 0x6FB3
;   0x7dd7..0x7e1f  (72 bytes)
DATA_tablaSalas:
	defw 00000h,000b1h,00166h,00217h,002c4h,00387h,00462h,00503h	; 7dd7
	defw 005d2h,00649h,006d0h,006fbh,0075ah,007afh,0083ah,008cdh	; 7de7
	defw 00954h,00993h,009e8h,00a47h,00ab6h,00ad3h,00b02h,00b27h	; 7df7
	defw 00b5eh,00b89h,00bdch,00c09h,00c38h,00c67h,00c9eh,00cd3h	; 7e07
	defw 00d16h,00d5bh,00da4h,00de3h	; 7e17

; ----------------------------------------------------------------------
; DATOS curvaGranada: La granada del jugador, paso a paso: lo que avanza y lo
;   que baja, mas dos
;   0x7e1f..0x7e41  (34 bytes)
DATA_curvaGranada:
	defb 003h,000h	; 7e1f
	defb 003h,000h	; 7e21
	defb 003h,000h	; 7e23
	defb 003h,002h	; 7e25
	defb 003h,002h	; 7e27
	defb 002h,004h	; 7e29
	defb 002h,004h	; 7e2b
	defb 002h,004h	; 7e2d
	defb 002h,006h	; 7e2f
	defb 001h,006h	; 7e31
	defb 001h,006h	; 7e33
	defb 001h,006h	; 7e35
	defb 001h,006h	; 7e37
	defb 001h,006h	; 7e39
	defb 000h,0f2h	; 7e3b
	defb 000h,002h	; 7e3d
	defb 000h,002h	; 7e3f

; ----------------------------------------------------------------------
; DATOS puestosSelva: Los tres escondites de cada sala de la selva: X e Y
;   0x7e41..0x7e71  (48 bytes)
DATA_puestosSelva:
	defb 006h,030h,01dh,020h,030h,020h	; 7e41
	defb 013h,020h,01dh,028h,02eh,028h	; 7e47
	defb 013h,02ah,01eh,02ah,032h,022h	; 7e4d
	defb 006h,020h,01eh,02ah,030h,028h	; 7e53
	defb 009h,024h,01dh,012h,02eh,008h	; 7e59
	defb 00ah,012h,01bh,018h,030h,028h	; 7e5f
	defb 007h,030h,01ah,032h,02fh,038h	; 7e65
	defb 007h,038h,01ch,036h,028h,01eh	; 7e6b

; ----------------------------------------------------------------------
; DATOS animEmboscada: Los siete dibujos del que se asoma, del ultimo al
;   primero
;   0x7e71..0x7e78  (7 bytes)
DATA_animEmboscada:
	defb 036h,038h,03ah,038h,036h,036h,036h	; 7e71

; ----------------------------------------------------------------------
; DATOS animPuesto: Los dibujos de los puestos del cuartel, por el numero de
;   su clase (0x7E76 + clase). 0xFF y un numero: seguir por ahi
;   0x7e78..0x7e95  (29 bytes)
DATA_animPuesto:
	defb 006h,008h,00ah,008h,0ffh,002h,010h,012h,014h,012h,0ffh,008h,000h,002h,004h,004h	; 7e78  ................
	defb 002h,000h,0ffh,00eh,01ch,01eh,020h,01eh,0ffh,016h,018h,01ah,0ffh	; 7e88  ...... ......

; ----------------------------------------------------------------------
; DATOS animMuerte: Los seis pasos de morir
;   0x7e95..0x7e9b  (6 bytes)
DATA_animMuerte:
	defb 01ch,054h,066h,068h,066h,054h	; 7e95

; ----------------------------------------------------------------------
; DATOS puertas: Las ocho puertas por las que se puede entrar: sala, sala a la
;   que da y X al salir
;   0x7e9b..0x7eb3  (24 bytes)
DATA_puertas:
	defb 014h,022h,008h	; 7e9b
	defb 018h,01ah,02eh	; 7e9e
	defb 01ah,018h,006h	; 7ea1
	defb 01bh,01ch,01eh	; 7ea4
	defb 01ch,01bh,032h	; 7ea7
	defb 01dh,01eh,004h	; 7eaa
	defb 01eh,01dh,004h	; 7ead
	defb 022h,014h,006h	; 7eb0

; ----------------------------------------------------------------------
; DATOS andar: Los tres dibujos de andar del soldado, y un cero
;   0x7eb3..0x7eb7  (4 bytes)
DATA_andar:
	defb 03ch,03eh,040h,000h	; 7eb3

; ----------------------------------------------------------------------
; DATOS andarEne: Los del enemigo
;   0x7eb7..0x7ebb  (4 bytes)
DATA_andarEne:
	defb 05ah,05ch,05eh,000h	; 7eb7

; ----------------------------------------------------------------------
; DATOS granadas: Tres fichas de cuatro bytes: X, Y, sentido y paso (0xFF,
;   libre)
;   0x7ebb..0x7ec7  (12 bytes)
DATA_granadas:
	defb 0ffh,0ffh,0ffh,0ffh	; 7ebb
	defb 0ffh,0ffh,0ffh,0ffh	; 7ebf
	defb 0ffh,0ffh,0ffh,0ffh	; 7ec3

; ----------------------------------------------------------------------
; DATOS balas: Cinco balas del jugador: X, Y (250, libre) y sentido; lo que
;   sobra no se usa
;   0x7ec7..0x7ede  (23 bytes)
DATA_balas:
	defb 0fah,0fah,0fah	; 7ec7
	defb 0fah,0fah,0fah	; 7eca
	defb 0fah,0fah,0fah	; 7ecd
	defb 0fah,0fah,0fah	; 7ed0
	defb 0fah,0fah,0fah	; 7ed3
	defb 0fah,0fah,0fah	; 7ed6
	defb 0fah,0fah,0fah	; 7ed9
	defb 0fah,0fah	; 7edc

; ----------------------------------------------------------------------
; DATOS choques: La lista de choques de la sala que se esta viendo, cinco
;   bytes por bloque: clase, Y, X, alto y ancho. En la cinta va con la de una
;   sala
;   0x7ede..0x7f0a  (44 bytes)
DATA_choques:
	defb 003h,058h,00ah,010h,00ch	; 7ede
	defb 003h,048h,00ch,010h,008h	; 7ee3
	defb 0ffh,058h,030h,010h,008h	; 7ee8
	defb 003h,048h,032h,010h,004h	; 7eed
	defb 0ffh,040h,034h,010h,006h	; 7ef2
	defb 003h,040h,024h,010h,008h	; 7ef7
	defb 0ffh,040h,020h,010h,006h	; 7efc
	defb 0ffh,040h,028h,010h,004h	; 7f01
	defb 0ffh,000h,000h,000h	; 7f06

; ----------------------------------------------------------------------
; DATOS puestos: El puesto de cada sala del cuartel (de la 8 a la 35): X, Y y
;   clase; 0, ninguno
;   0x7f0a..0x7f5e  (84 bytes)
DATA_puestos:
	defb 02ch,008h,005h	; 7f0a
	defb 000h,000h,000h	; 7f0d
	defb 02ch,008h,005h	; 7f10
	defb 00ch,008h,005h	; 7f13
	defb 000h,000h,000h	; 7f16
	defb 022h,020h,001h	; 7f19
	defb 01ah,020h,001h	; 7f1c
	defb 012h,020h,001h	; 7f1f
	defb 000h,000h,000h	; 7f22
	defb 014h,008h,004h	; 7f25
	defb 000h,000h,000h	; 7f28
	defb 028h,018h,00bh	; 7f2b
	defb 006h,038h,013h	; 7f2e
	defb 000h,000h,000h	; 7f31
	defb 01ch,048h,019h	; 7f34
	defb 000h,000h,000h	; 7f37
	defb 006h,038h,00eh	; 7f3a
	defb 01ch,048h,01dh	; 7f3d
	defb 02eh,038h,010h	; 7f40
	defb 032h,038h,013h	; 7f43
	defb 01eh,038h,013h	; 7f46
	defb 004h,038h,010h	; 7f49
	defb 004h,038h,013h	; 7f4c
	defb 01eh,048h,018h	; 7f4f
	defb 000h,000h,000h	; 7f52
	defb 036h,038h,019h	; 7f55
	defb 008h,038h,010h	; 7f58
	defb 000h,000h,000h	; 7f5b

; ----------------------------------------------------------------------
; DATOS curvaTiroEne: La granada del enemigo: lo que cambia la Y en cada paso
;   0x7f5e..0x7f8a  (44 bytes)
DATA_curvaTiroEne:
	defb 0fah,0fah,0fah,0fah,0fch,0fch,0fch,0fch,0fch,0feh,0feh,0feh,0feh,0ffh,0ffh,0ffh	; 7f5e  ................
	defb 0ffh,001h,001h,001h,001h,002h,002h,002h,002h,004h,004h,004h,004h,004h,006h,006h	; 7f6e  ................
	defb 006h,006h,008h,008h,008h,008h,008h,00ah,00ah,00ah,00ah,00ah	; 7f7e  ............

; ----------------------------------------------------------------------
; DATOS animPajaro: Los nueve dibujos del pajaro
;   0x7f8a..0x7f93  (9 bytes)
DATA_animPajaro:
	defb 022h,024h,026h,028h,02ah,028h,026h,024h,022h	; 7f8a  "$&(*(&$"

; ----------------------------------------------------------------------
; DATOS resto_7f93: Sin uso: copias de las fichas de soldados vacias. Los
;   cuatro ultimos bytes no los mueve nadie de la cinta
;   0x7f93..0x8003  (112 bytes)
DATA_resto_7f93:
	defb 000h,0fah,0fah,0fah,0fah,0fah,0fah,0fah,0fah,0fah,0fah,0fah,0fah	; 7f93  .............
	defb 000h,0fah,0fah,0fah,0fah,0fah,0fah,0fah,0fah,0fah,0fah,0fah,0fah	; 7fa0  .............
	defb 000h,0fah,0fah,0fah,0fah,0fah,0fah,0fah,0fah,0fah,0fah,0fah,0fah	; 7fad  .............
	defb 0ffh,000h,0fah,0fah,0fah,0fah,0fah,0fah,0fah,0fah,0fah,0fah,0fah	; 7fba  .............
	defb 0fah,000h,0fah,0fah,0fah,0fah,0fah,0fah,0fah,0fah,0fah,0fah,0fah	; 7fc7  .............
	defb 0fah,000h,0fah,0fah,0fah,0fah,0fah,0fah,0fah,0fah,0fah,0fah,0fah	; 7fd4  .............
	defb 0fah,0fah,000h,0fah,0fah,0fah,0fah,0fah,0fah,0fah,0fah,0fah,0fah	; 7fe1  .............
	defb 0fah,0fah,000h,0fah,0fah,0fah,0fah,0fah,0fah,0fah,0fah,0fah,0fah	; 7fee  .............
	defb 0fah,0fah,000h,0fah,0fah,0fah,0fah,0fah	; 7ffb  ........
