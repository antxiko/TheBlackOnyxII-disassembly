; ==========================================================================
; The Black Onyx II (pueblo) - ROM de 32 KB
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x04000


; ----------------------------------------------------------------------
; DATOS cabecera: "AB" y la direccion de INIT, 4010h
;   0x4000..0x4010  (16 bytes)
DATA_cabecera:
	defb 041h,042h,010h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4000  AB.@............

; ======================================================================
; CODIGO 0x4010..0x4013  (3 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL ARRANQUE =====
; ----------------------------------------------------------------------
L_4010:
	jp inicio		;4010

; ----------------------------------------------------------------------
; DATOS ceros: Sin usar
;   0x4013..0x4100  (237 bytes)
DATA_ceros:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4013  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4023  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4033  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4043  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4053  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4063  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4073  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4083  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4093  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 40a3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 40b3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 40c3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 40d3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 40e3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 40f3  .............

; ----------------------------------------------------------------------
; DATOS muros: La ciudad, de 16 por 16: dos bits por lado, norte, este, sur y
;   oeste
;   0x4100..0x4200  (256 bytes)
DATA_muros:
	defb 008h,008h,000h,038h,0b3h,0abh,082h,080h,0a0h,00ah,000h,000h,008h,000h,000h,008h	; 4100  ...8............
	defb 080h,0a0h,022h,0bah,033h,0abh,002h,000h,000h,0a0h,00eh,02ch,0aah,002h,020h,082h	; 4110  ..".3......,.. .
	defb 000h,038h,023h,08eh,00ch,0ach,002h,000h,008h,028h,000h,000h,0aah,002h,020h,00ah	; 4120  .8#......(.... .
	defb 000h,0a8h,022h,0eah,0eah,0eah,002h,020h,0aah,082h,0c0h,0c0h,0a0h,002h,020h,08ah	; 4130  ..".... ...... .
	defb 008h,0a8h,002h,080h,0a0h,082h,000h,030h,0bbh,003h,000h,000h,020h,002h,020h,08ah	; 4140  .......0.... . .
	defb 088h,088h,00ch,008h,020h,00ah,008h,028h,0aah,00ah,000h,000h,020h,00eh,00ch,088h	; 4150  .... ..(.... ...
	defb 0b0h,0abh,0c2h,0a0h,022h,0aah,082h,084h,084h,0a0h,002h,000h,000h,080h,0a0h,082h	; 4160  ...."...........
	defb 030h,0abh,00ah,028h,002h,080h,010h,000h,000h,021h,002h,000h,000h,000h,030h,003h	; 4170  0..(.....!....0.
	defb 030h,0abh,080h,0a0h,002h,008h,010h,000h,000h,021h,002h,000h,000h,000h,030h,003h	; 4180  0........!....0.
	defb 038h,0abh,002h,038h,02bh,0aah,00ah,048h,048h,028h,002h,000h,020h,002h,020h,00ah	; 4190  8..8+..HH(.. . .
	defb 082h,0a0h,082h,0a0h,082h,0a0h,082h,0b0h,083h,088h,008h,008h,008h,008h,000h,0a0h	; 41a0  ................
	defb 02ah,02eh,02ah,02eh,02ah,02eh,00ah,028h,022h,0a2h,0bah,08bh,0a0h,0aah,002h,020h	; 41b0  *.*.*..("...... 
	defb 08ah,0cch,080h,0c0h,088h,0ech,082h,0b0h,023h,00ah,082h,0b0h,023h,08ah,000h,020h	; 41c0  ........#...#.. 
	defb 0a2h,0e2h,002h,020h,0a2h,0e2h,00ah,028h,022h,0a2h,00eh,020h,00eh,0a8h,002h,020h	; 41d0  ... ...(".. ... 
	defb 00ah,028h,002h,020h,00ah,028h,082h,0b8h,023h,00ah,0e8h,022h,0eah,082h,000h,020h	; 41e0  .(. .(..#.."... 
	defb 080h,080h,000h,000h,088h,0a8h,00ah,0a8h,00ah,080h,080h,000h,080h,000h,000h,000h	; 41f0  ................

; ----------------------------------------------------------------------
; DATOS sucesos: Lo que hay en cada casilla de la ciudad
;   0x4200..0x4300  (256 bytes)
DATA_sucesos:
	defb 000h,000h,00fh,00fh,00fh,00fh,00fh,005h,005h,000h,00fh,00fh,000h,000h,00fh,000h	; 4200  ................
	defb 010h,010h,000h,00fh,00fh,00fh,00fh,005h,005h,00fh,00fh,00fh,000h,000h,000h,010h	; 4210  ................
	defb 00fh,00fh,00fh,000h,010h,000h,00fh,00fh,00fh,00fh,00fh,00fh,000h,000h,000h,010h	; 4220  ................
	defb 00fh,010h,000h,000h,000h,000h,00fh,00fh,000h,010h,00fh,01fh,000h,000h,000h,010h	; 4230  ................
	defb 00fh,010h,000h,000h,010h,00fh,00fh,00fh,01fh,00fh,00fh,00fh,000h,00fh,00fh,010h	; 4240  ................
	defb 000h,000h,00fh,010h,000h,00fh,00fh,00fh,000h,000h,000h,000h,010h,01fh,00fh,000h	; 4250  ................
	defb 00fh,00fh,00fh,010h,000h,000h,000h,076h,086h,000h,010h,000h,000h,000h,000h,000h	; 4260  .......v........
	defb 00fh,00fh,010h,010h,00fh,01fh,067h,000h,001h,097h,000h,00fh,000h,000h,00fh,00fh	; 4270  ......g.........
	defb 00fh,00fh,000h,000h,00fh,01fh,068h,002h,000h,098h,00fh,005h,00fh,000h,00fh,00fh	; 4280  ......h.........
	defb 00fh,00fh,000h,00fh,00fh,000h,000h,079h,089h,000h,000h,00fh,01fh,01fh,000h,000h	; 4290  .......y........
	defb 000h,000h,000h,000h,000h,000h,010h,00fh,00fh,000h,000h,000h,000h,000h,000h,000h	; 42a0  ................
	defb 000h,00fh,000h,00fh,000h,00fh,010h,010h,000h,002h,010h,010h,000h,000h,000h,000h	; 42b0  ................
	defb 000h,00fh,000h,00fh,000h,00fh,010h,00fh,00fh,00fh,00fh,00fh,01fh,000h,000h,000h	; 42c0  ................
	defb 000h,00fh,000h,000h,000h,00fh,010h,010h,000h,010h,00fh,010h,000h,010h,000h,000h	; 42d0  ................
	defb 000h,000h,010h,000h,000h,000h,000h,00fh,00fh,010h,00fh,00fh,010h,000h,000h,000h	; 42e0  ................
	defb 000h,000h,00fh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00fh,000h	; 42f0  ................

; ======================================================================
; CODIGO 0x4300..0x43ba  (186 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL ARRANQUE Y EL MENU =====
; ----------------------------------------------------------------------
inicio:
	ld hl,(0fc4ah)		;4300   ; la memoria libre
	ld sp,hl			;4303
	call 00138h		;4304   ; BIOS RSLREG - Reads the primary slot register | en que ranura esta el cartucho
	rrca			;4307
	rrca			;4308
	and 003h		;4309
	ld c,a			;430b
	ld b,000h		;430c
	ld hl,0fcc1h		;430e
	add hl,bc			;4311   ; si esa ranura esta ampliada
	ld c,a			;4312
	ld a,(hl)			;4313
	and 080h		;4314
	or c			;4316   ; con la secundaria
	ld c,a			;4317
	inc hl			;4318
	inc hl			;4319
	inc hl			;431a
	inc hl			;431b
	ld a,(hl)			;431c
	and 00ch		;431d
	or c			;431f
	ld h,080h		;4320
	call 00024h		;4322   ; BIOS ENASLT - Switches to specified slot and page definitively | la segunda mitad del cartucho, a la vista
	ld a,001h		;4325   ; el banco 1
	ld (077f8h),a		;4327
	xor a			;432a   ; todo apagado
	ld (0e858h),a		;432b   ; el truco: 0 a 9, la cifra apretada con las del 0 al 7
	ld (0e859h),a		;432e   ; FFh, katakana; 0, hiragana
	ld (0e840h),a		;4331   ; 1, han pasado por los seis colores en orden
	ld (0e83ah),a		;4334   ; el color que llevan encima
	ld (0e8b4h),a		;4337   ; cuantos son en el grupo
	ld (0f3dbh),a		;433a
	ld (0e809h),a		;433d   ; 1, le han dejado cambiarse de nombre
	ld a,001h		;4340   ; puede venir alguien
	ld (0e842h),a		;4342   ; 1, puede venir alguien; 0, en casa del medico
	ld a,023h		;4345   ; uno de cada treinta y cinco pasos
	ld (0e843h),a		;4347   ; uno de cada cuantos pasos viene alguien
	ld a,004h		;434a   ; la velocidad de los mensajes
	ld (0e83fh),a		;434c   ; la velocidad de los mensajes
	ld a,0f0h		;434f   ; letras blancas
	ld (0e8a8h),a		;4351   ; el color de las letras
	xor a			;4354   ; la fila de las cifras del 0 al 7
	call 00141h		;4355   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix | la BIOS
	or a			;4358   ; las ocho apretadas a la vez
	jr nz,portada		;4359
	ld a,001h		;435b   ; el truco, puesto
	ld (0e858h),a		;435d   ; el truco: 0 a 9, la cifra apretada con las del 0 al 7
portada:
	call pantalla_en_blanco		;4360   ; SCREEN 2, todo negro
	call 00041h		;4363   ; BIOS DISSCR - Inhibits the screen display | sin que se vea
	call pinta_el_rotulo		;4366   ; el rotulo
	call 00044h		;4369   ; BIOS ENASCR - Displays the screen | y ahora si
	call espera_de_lectura		;436c   ; mas larga cuanto mas alto el numero
	call espera_de_lectura		;436f   ; mas larga cuanto mas alto el numero
	ld a,005h		;4372   ; la voz del banco 5
	ld (077f8h),a		;4374
	call habla		;4377   ; habla
	ld a,001h		;437a   ; y vuelve el de siempre
	ld (077f8h),a		;437c
	call 00156h		;437f   ; BIOS KILBUF - Clears keyboard buffer
	call 0009fh		;4382   ; BIOS CHGET - One character input (waiting) | una tecla
	ld b,a			;4385
	ld a,(0e858h)		;4386   ; el truco: 0 a 9, la cifra apretada con las del 0 al 7
	or a			;4389   ; sin el truco da igual cual
	jr z,portada_p1		;438a
	ld a,b			;438c
	sub 030h		;438d   ; con el, la cifra dice cual: 1, coordenadas; 2, los personajes perfectos
	ld (0e858h),a		;438f   ; el truco: 0 a 9, la cifra apretada con las del 0 al 7
portada_p1:
	call empieza_el_azar		;4392
menu:
	call pantalla_del_menu		;4395
	call marcos		;4398   ; las cuatro ventanas
hay_alguien:
	ld a,(0e8b4h)		;439b   ; no hay nadie: hay que cargar a alguien
	or a			;439e   ; ya hay grupo
	jp nz,a_la_calle		;439f
	call borra_lo_de_abajo		;43a2   ; limpia el texto y los mensajes
	ld hl,043bah		;43a5   ; "Prepara la cinta con tus personajes. Si aún no has hecho ninguno, vuelve al MENU y hazlo. ¿Está lista la cinta?"
	call escribe_un_mensaje		;43a8   ; el primer byte es la fila
	call 00156h		;43ab   ; BIOS KILBUF - Clears keyboard buffer
	call 0009fh		;43ae   ; BIOS CHGET - One character input (waiting)
	cp 00dh		;43b1   ; RET
	jr nz,menu		;43b3
	call suma_la_ficha_p1		;43b5
	jr hay_alguien		;43b8

; ----------------------------------------------------------------------
; DATOS mensaje_43ba: "キャラクタが セーブしてある カセットを よういして ください。 キャラクタを まだ つくってないなら
;   MENU に もどって つくって ください。 カセットの じゅんびは いいですか ? [RET]"
;   0x43ba..0x443c  (130 bytes)
DATA_mensaje_43ba:
	defb 012h,020h,05ch,0b7h,0ach,0d7h,0b8h,0c0h,05ch,0b6h,0deh,020h,05ch,0beh,0b0h,0cch	; 43ba  . \.....\.. \...
	defb 0deh,05ch,0bch,0c3h,0b1h,0d9h,00dh,020h,020h,05ch,0b6h,0beh,0afh,0c4h,05ch,0a6h	; 43ca  .\.....  \....\.
	defb 020h,0d6h,0b3h,0b2h,0bch,0c3h,020h,0b8h,0c0h,0deh,0bbh,0b2h,0a1h,00dh,020h,020h	; 43da   ..... .......  
	defb 05ch,0b7h,0ach,0d7h,0b8h,0c0h,05ch,0a6h,020h,0cfh,0c0h,0deh,020h,0c2h,0b8h,0afh	; 43ea  \.....\. ... ...
	defb 0c3h,0c5h,0b2h,0c5h,0d7h,00dh,020h,020h,04dh,045h,04eh,055h,020h,0c6h,020h,0d3h	; 43fa  ......  MENU . .
	defb 0c4h,0deh,0afh,0c3h,020h,0c2h,0b8h,0afh,0c3h,020h,0b8h,0c0h,0deh,0bbh,0b2h,0a1h	; 440a  .... .... ......
	defb 00dh,020h,020h,05ch,0b6h,0beh,0afh,0c4h,05ch,0c9h,020h,0bch,0deh,0adh,0ddh,0cbh	; 441a  .  \....\. .....
	defb 0deh,0cah,020h,0b2h,0b2h,0c3h,0deh,0bdh,0b6h,020h,03fh,020h,05bh,052h,045h,054h	; 442a  .. ...... ? [RET
	defb 05dh,000h	; 443a

; ======================================================================
; CODIGO 0x443c..0x448b  (79 bytes)
; ======================================================================


a_la_calle:
	ld a,00fh		;443c   ; blanco
	ld (0f3e9h),a		;443e
	ld hl,00101h		;4441   ; en negro
	ld (0f3eah),hl		;4444
	call 00062h		;4447   ; BIOS CHGCLR - Changes the screen colors
	call colores_de_siempre		;444a   ; los muros, de sus colores
	ld hl,(0e909h)		;444d   ; donde se grabo
	ld (0e82eh),hl		;4450   ; la X
	ld hl,(0e90bh)		;4453   ; las fichas del grupo, de 57 bytes
	ld (0e830h),hl		;4456   ; el piso: 0 la ciudad, 1 a 5 bajo tierra, 6 los colores, 7 la torre
	call pinta_el_grupo		;4459   ; nombres, vidas y figuras
	xor a			;445c   ; a cero
	ld (0e833h),a		;445d   ; que casilla es
	call borra_los_mensajes		;4460   ; cinco filas
	ld hl,0448bh		;4463   ; "The Temple Awaits !"
	call escribe_un_mensaje		;4466   ; el primer byte es la fila
	ld a,006h		;4469   ; la voz del banco 6, con el letrero The Temple Awaits!
	ld (077f8h),a		;446b
	call habla		;446e   ; habla
	ld a,001h		;4471   ; y vuelve el de siempre
	ld (077f8h),a		;4473
	call espera_de_lectura		;4476   ; mas larga cuanto mas alto el numero
	call espera_de_lectura		;4479   ; mas larga cuanto mas alto el numero
	ld a,001h		;447c
	call ficha_de		;447e   ; el primero
	ld a,(ix+036h)		;4481   ; 1, entra en el laberinto
	or a			;4484   ; se grabo dentro
	call nz,al_laberinto		;4485
	jp cambia_de_piso		;4488   ; y se vuelve a dibujar

; ----------------------------------------------------------------------
; DATOS mensaje_448b: "The Temple Awaits !"
;   0x448b..0x44a6  (27 bytes)
DATA_mensaje_448b:
	defb 014h,020h,020h,020h,020h,020h,020h,054h,068h,065h,020h,054h,065h,06dh,070h,06ch	; 448b  .      The Templ
	defb 065h,020h,041h,077h,061h,069h,074h,073h,020h,021h,000h	; 449b  e Awaits !.

; ======================================================================
; CODIGO 0x44a6..0x4574  (206 bytes)
; ======================================================================


vuelta:
	call dibuja_lo_que_ve		;44a6   ; lo que se ve
	xor a			;44a9   ; a cero
	ld (0e841h),a		;44aa   ; 1, hay pelea
	ld (0e801h),a		;44ad   ; 1, aqui se puede subir
	ld (0e802h),a		;44b0   ; 1, aqui se puede bajar
	ld (0e850h),a		;44b3   ; 1, ya se ha empezado a pelear
	ld a,(0e834h)		;44b6   ; con una puerta secreta al lado, la casilla no cuenta
	or a			;44b9   ; al lado de un muro secreto no pasa nada
	jr nz,puede_venir_alguien		;44ba
	ld a,(0e833h)		;44bc   ; algo pasa en esta casilla
	or a			;44bf   ; lo que hay en la casilla
	call nz,que_casilla_es		;44c0
puede_venir_alguien:
	ld a,(0e842h)		;44c3   ; o alguien espera en ella
	or a			;44c6
	jr z,pelea_o_sigue		;44c7
	ld a,(0e843h)		;44c9   ; uno de cada cuantos pasos viene alguien
	ld c,a			;44cc   ; uno de cada tantos pasos
	call azar_hasta_C		;44cd   ; A, un azar menor que C
	cp 002h		;44d0   ; ha tocado
	call z,azar_hasta_C_p2		;44d2
pelea_o_sigue:
	ld a,(0e841h)		;44d5   ; 1, hay pelea
	or a			;44d8
	jr z,las_teclas		;44d9
	call pelea		;44db   ; Attack, Run o Talk
	jr vuelta		;44de
las_teclas:
	ld a,006h		;44e0   ; la fila de MAYUSCULAS
	call 00141h		;44e2   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 0,a		;44e5   ; SHIFT: parado
	jr z,espera_un_poco		;44e7
	xor a			;44e9
	call 000d5h		;44ea   ; BIOS GTSTCK - Returns the joystick status
	or a			;44ed
	jr nz,pelea_o_sigue		;44ee
	jr que_tecla		;44f0
espera_un_poco:
	call espera_corta		;44f2   ; un momento
que_tecla:
	ld a,023h		;44f5
	ld (0e843h),a		;44f7   ; uno de cada cuantos pasos viene alguien
	call 00156h		;44fa   ; BIOS KILBUF - Clears keyboard buffer
	ld a,005h		;44fd   ; de la S a la Z
	call 00141h		;44ff   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 1,a		;4502   ; T: el tiempo de los mensajes
	jp z,velocidad_de_los_mensajes		;4504
	ld a,003h		;4507   ; la fila 3 del teclado
	call 00141h		;4509   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 5,a		;450c   ; H: lo que lleva cada uno
	jp z,lo_que_llevan		;450e   ; con la H: oro y piedras
	bit 0,a		;4511   ; C: una pocima
	jp z,curar		;4513
	ld a,004h		;4516   ; de la K a la R
	call 00141h		;4518   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 6,a		;451b   ; Q: dejarlo
	jr z,sube_un_piso		;451d
	ld a,002h		;451f   ; la de la A y la B
	call 00141h		;4521   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 6,a		;4524   ; A: meter a otro
	jp z,uno_mas_al_grupo		;4526
	and 08dh		;4529   ; las cuatro del truco
	jp z,el_truco		;452b   ; ':', ',', '.' y 'B' a la vez, si se encendio con el
	xor a			;452e
	call 000d5h		;452f   ; BIOS GTSTCK - Returns the joystick status
	bit 0,a		;4532   ; en diagonal, no
	jr z,espera_un_poco		;4534
	srl a		;4536   ; de las ocho direcciones, cuatro
	ld (0e800h),a		;4538   ; hacia donde quiere ir
	or a			;453b   ; adelante
	jp z,adelante		;453c
	ld b,a			;453f
	ld a,(0e831h)		;4540   ; hacia donde mira: norte, este, sur, oeste
	add a,b			;4543   ; o gira
	ld (0e831h),a		;4544   ; hacia donde mira: norte, este, sur, oeste
otra_vuelta:		; otra vuelta
	jp vuelta		;4547
sube_un_piso:
	ld a,(0e842h)		;454a   ; aqui no hay por donde
	or a			;454d
	jp z,otra_vuelta		;454e   ; otra vuelta
	call borra_lo_de_abajo		;4551   ; limpia el texto y los mensajes
	ld hl,0458dh		;4554   ; "¿Guardas aquí?"
	call escribe_un_mensaje		;4557   ; el primer byte es la fila
	call si_o_no		;455a   ; Z, si
	jr nz,sigue_o_no		;455d
	call ficha_en_blanco_p2		;455f
sigue_o_no:
	call borra_lo_de_abajo		;4562   ; limpia el texto y los mensajes
	ld hl,04574h		;4565   ; "¿Seguimos jugando?"
	call escribe_un_mensaje		;4568   ; el primer byte es la fila
	call si_o_no		;456b   ; Z, si
	jp z,otra_vuelta		;456e   ; otra vuelta
	jp L_4010		;4571

; ----------------------------------------------------------------------
; DATOS mensaje_4574: "Gameを つづけますか ? [Y/N]"
;   0x4574..0x458d  (25 bytes)
DATA_mensaje_4574:
	defb 014h,020h,020h,047h,061h,06dh,065h,0a6h,020h,0c2h,0c2h,0deh,0b9h,0cfh,0bdh,0b6h	; 4574  .  Game. .......
	defb 020h,03fh,020h,05bh,059h,02fh,04eh,05dh,000h	; 4584   ? [Y/N].

; ----------------------------------------------------------------------
; DATOS mensaje_458d: "ここで セーブ しますか ? [Y/N]"
;   0x458d..0x45a9  (28 bytes)
DATA_mensaje_458d:
	defb 014h,020h,020h,0bah,0bah,0c3h,0deh,020h,05ch,0beh,0b0h,0cch,0deh,05ch,020h,0bch	; 458d  .  .... \....\ .
	defb 0cfh,0bdh,0b6h,020h,03fh,020h,05bh,059h,02fh,04eh,05dh,000h	; 459d  ... ? [Y/N].

; ======================================================================
; CODIGO 0x45a9..0x4679  (208 bytes)
; ======================================================================


curar:
	call borra_lo_de_abajo		;45a9   ; limpia el texto y los mensajes
	ld hl,04679h		;45ac   ; "¿La poción de quién?"
	call escribe_un_mensaje		;45af   ; el primer byte es la fila
	call quien_de_vosotros		;45b2   ; los nombres del grupo, y escoger uno
	or a			;45b5
	jr z,una_pocima_menos_p1		;45b6
	ld (0e804h),a		;45b8   ; cual del grupo
	call ficha_de		;45bb   ; IX, los datos del numero A
	ld a,(ix+024h)		;45be   ; sus pocimas: 0, ni frasco
	cp 002h		;45c1
	jr c,no_tiene_pocima		;45c3
	call borra_lo_de_abajo		;45c5   ; limpia el texto y los mensajes
	ld hl,046afh		;45c8   ; "¿Quién la usa?"
	call escribe_un_mensaje		;45cb   ; el primer byte es la fila
	call quien_de_vosotros		;45ce   ; los nombres del grupo, y escoger uno
	or a			;45d1
	jr z,una_pocima_menos_p1		;45d2
	call ficha_de		;45d4   ; IX, los datos del numero A
	call azar		;45d7   ; un byte
	and 007h		;45da
	add a,005h		;45dc
	add a,(ix+00ch)		;45de   ; su vida
	ld (ix+00ch),a		;45e1   ; su vida
	cp (ix+00dh)		;45e4   ; su vida, entera
	jr c,una_pocima_menos		;45e7
	ld a,(ix+00dh)		;45e9   ; su vida, entera
	ld (ix+00ch),a		;45ec   ; su vida
una_pocima_menos:
	ld a,(0e804h)		;45ef   ; cual del grupo
	call ficha_de		;45f2   ; IX, los datos del numero A
	dec (ix+024h)		;45f5   ; sus pocimas: 0, ni frasco
	call pinta_el_grupo		;45f8   ; nombres, vidas y figuras
una_pocima_menos_p1:
	jp otra_vuelta		;45fb   ; otra vuelta
no_tiene_pocima:
	call borra_lo_de_abajo		;45fe   ; limpia el texto y los mensajes
	ld hl,046a0h		;4601
	call escribe_un_mensaje		;4604   ; el primer byte es la fila
	push ix		;4607
	pop hl			;4609
	call escribe_hasta_el_cero_2		;460a   ; lo escribe
	ld hl,046a4h		;460d   ; "…no tiene"
	call escribe_hasta_el_cero_2		;4610   ; lo escribe
	call espera_ANY_KEY		;4613   ; pone [ANY KEY] y espera una tecla
	jr una_pocima_menos_p1		;4616
elige_a_uno:		; A, del 1 al 5, o 0 si nadie
	call 00156h		;4618   ; BIOS KILBUF - Clears keyboard buffer
	call 0009fh		;461b   ; BIOS CHGET - One character input (waiting)
	cp 06eh		;461e   ; n
	jr z,a_nadie		;4620
	cp 04eh		;4622   ; N
	jr z,a_nadie		;4624
	cp 031h		;4626   ; "1"
	jr c,elige_a_uno		;4628   ; A, del 1 al 5, o 0 si nadie
	cp 036h		;462a   ; "5"
	jr nc,elige_a_uno		;462c   ; A, del 1 al 5, o 0 si nadie
	sub 030h		;462e   ; de la tecla al numero
	ld b,a			;4630
	ld a,(0e8b4h)		;4631   ; cuantos son en el grupo
	cp b			;4634
	jr c,elige_a_uno		;4635   ; A, del 1 al 5, o 0 si nadie
	ld a,b			;4637
	ret			;4638
a_nadie:
	xor a			;4639
	ret			;463a
quien_de_vosotros:		; los nombres del grupo, y escoger uno
	ld hl,04696h		;463b
	call escribe_un_mensaje		;463e   ; el primer byte es la fila
	ld a,(0e8b4h)		;4641   ; cuantos son en el grupo
	ld b,a			;4644
quien_de_vosotros_p1:
	push bc			;4645
	ld a,(0e8b4h)		;4646   ; cuantos son en el grupo
	inc a			;4649
	sub b			;464a   ; del primero al ultimo
	push af			;464b
	call ficha_de		;464c   ; IX, los datos del numero A
	ld a,078h		;464f   ; columna 120
	ld (0fcb7h),a		;4651
	ld hl,04699h		;4654
	call escribe_hasta_el_cero_2		;4657   ; lo escribe
	pop af			;465a
	add a,030h		;465b   ; del numero a la tecla
	call escribe_una_letra		;465d   ; una letra, donde toque
	ld hl,0469bh		;4660   ; ")"
	call escribe_hasta_el_cero_2		;4663   ; lo escribe
	push ix		;4666
	pop hl			;4668
	call escribe_hasta_el_cero_2		;4669   ; lo escribe
	ld hl,0469eh		;466c
	call escribe_hasta_el_cero_2		;466f   ; lo escribe
	pop bc			;4672
	djnz quien_de_vosotros_p1		;4673
	call elige_a_uno		;4675   ; A, del 1 al 5, o 0 si nadie
	ret			;4678

; ----------------------------------------------------------------------
; DATOS mensaje_4679: "だれの くすり ? [N] nobody"
;   0x4679..0x4696  (29 bytes)
DATA_mensaje_4679:
	defb 013h,020h,020h,0c0h,0deh,0dah,0c9h,020h,0b8h,0bdh,0d8h,020h,03fh,00dh,00dh,020h	; 4679  .  .... ... ?.. 
	defb 020h,020h,05bh,04eh,05dh,020h,06eh,06fh,062h,06fh,064h,079h,000h	; 4689    [N] nobody.

; ----------------------------------------------------------------------
; DATOS mensaje_4696: Un texto corto: fila, huecos o signos
;   0x4696..0x469b  (5 bytes)
DATA_mensaje_4696:
	defb 012h,020h,000h,028h,000h	; 4696

; ----------------------------------------------------------------------
; DATOS mensaje_469b: ")"
;   0x469b..0x469e  (3 bytes)
DATA_mensaje_469b:
	defb 029h,020h,000h	; 469b

; ----------------------------------------------------------------------
; DATOS mensaje_469e: Un texto corto: fila, huecos o signos
;   0x469e..0x46a0  (2 bytes)
DATA_mensaje_469e:
	defb 00dh,000h	; 469e

; ----------------------------------------------------------------------
; DATOS mensaje_46a0: un texto vacio
;   0x46a0..0x46a4  (4 bytes)
DATA_mensaje_46a0:
	defb 013h,020h,020h,000h	; 46a0

; ----------------------------------------------------------------------
; DATOS mensaje_46a4: "は もっていません。"
;   0x46a4..0x46af  (11 bytes)
DATA_mensaje_46a4:
	defb 0cah,020h,0d3h,0afh,0c3h,0b2h,0cfh,0beh,0ddh,0a1h,000h	; 46a4  . .........

; ----------------------------------------------------------------------
; DATOS mensaje_46af: "だれが つかう ? [N] nobody"
;   0x46af..0x46cd  (30 bytes)
DATA_mensaje_46af:
	defb 013h,020h,020h,0c0h,0deh,0dah,0b6h,0deh,020h,0c2h,0b6h,0b3h,020h,03fh,00dh,00dh	; 46af  .  ..... ... ?..
	defb 020h,020h,020h,05bh,04eh,05dh,020h,06eh,06fh,062h,06fh,064h,079h,000h	; 46bf     [N] nobody.

; ======================================================================
; CODIGO 0x46cd..0x46fa  (45 bytes)
; ======================================================================


velocidad_de_los_mensajes:
	call borra_lo_de_abajo		;46cd   ; limpia el texto y los mensajes
	ld hl,046fah		;46d0   ; "¿Cuánto tiempo dejo los mensajes en pantalla?"
	call escribe_un_mensaje		;46d3   ; el primer byte es la fila
	ld a,(0e83fh)		;46d6   ; la velocidad de los mensajes
	add a,030h		;46d9   ; del numero a la tecla
	call escribe_una_letra		;46db   ; una letra, donde toque
	ld hl,04729h		;46de
	call escribe_hasta_el_cero_2		;46e1   ; lo escribe
	call 00156h		;46e4   ; BIOS KILBUF - Clears keyboard buffer
velocidad_de_los_mensajes_p1:
	call 0009fh		;46e7   ; BIOS CHGET - One character input (waiting)
	cp 03ah		;46ea   ; ¿":"?
	jr nc,velocidad_de_los_mensajes_p1		;46ec
	cp 030h		;46ee   ; ¿"0"?
	jr c,velocidad_de_los_mensajes_p1		;46f0
	sub 030h		;46f2   ; de la tecla al numero
	ld (0e83fh),a		;46f4   ; la velocidad de los mensajes
	jp otra_vuelta		;46f7   ; otra vuelta

; ----------------------------------------------------------------------
; DATOS mensaje_46fa: "メッセージの ひょうじ じかんを どれくらいに しますか [0-("
;   0x46fa..0x4729  (47 bytes)
DATA_mensaje_46fa:
	defb 013h,020h,020h,05ch,0d2h,0afh,0beh,0b0h,0bch,0deh,05ch,0c9h,020h,0cbh,0aeh,0b3h	; 46fa  .  \......\. ...
	defb 0bch,0deh,020h,0bch,0deh,0b6h,0ddh,0a6h,00dh,00dh,020h,020h,020h,0c4h,0deh,0dah	; 470a  .. .......   ...
	defb 0b8h,0d7h,0b2h,0c6h,020h,0bch,0cfh,0bdh,0b6h,020h,05bh,030h,02dh,028h,000h	; 471a  .... .... [0-(.

; ----------------------------------------------------------------------
; DATOS mensaje_4729: Un texto corto: fila, huecos o signos
;   0x4729..0x472b  (2 bytes)
DATA_mensaje_4729:
	defb 029h,02dh	; 4729

; ----------------------------------------------------------------------
; DATOS mensaje_472b: "9] ?"
;   0x472b..0x4730  (5 bytes)
DATA_mensaje_472b:
	defb 039h,05dh,020h,03fh,000h	; 472b

; ======================================================================
; CODIGO 0x4730..0x47f6  (198 bytes)
; ======================================================================


espera_de_lectura:		; mas larga cuanto mas alto el numero
	ld a,(0e83fh)		;4730   ; la velocidad de los mensajes
	add a,a			;4733   ; por 2
	ld b,a			;4734
	inc b			;4735
una_espera:
	ld hl,02000h		;4736
una_espera_p1:
	dec hl			;4739
	ld a,h			;473a   ; hasta que HL llega a cero
	or l			;473b
	jr nz,una_espera_p1		;473c
	djnz una_espera		;473e
	ret			;4740
lo_que_llevan:		; con la H: oro y piedras
	call borra_lo_de_abajo		;4741   ; limpia el texto y los mensajes
	ld hl,047f6h		;4744
	call escribe_un_mensaje		;4747   ; el primer byte es la fila
	ld a,(0e8b4h)		;474a   ; cuantos son en el grupo
	ld b,a			;474d
	ld c,001h		;474e
uno_por_linea:
	push bc			;4750
	ld a,c			;4751
	call ficha_de		;4752   ; IX, los datos del numero A
	push ix		;4755
	pop hl			;4757
	call escribe_hasta_el_cero_2		;4758   ; lo escribe
	ld a,070h		;475b   ; columna 112
	ld (0fcb7h),a		;475d
	call escribe_su_dinero		;4760   ; en cinco cifras
	ld c,(ix+035h)		;4763   ; sus piedras
	ld a,c			;4766
	or a			;4767   ; sin piedras
	jr nz,uno_por_linea_p1		;4768
	ld a,030h		;476a
	call escribe_una_letra		;476c   ; una letra, donde toque
	jr uno_por_linea_p2		;476f
uno_por_linea_p1:
	ld b,000h		;4771   ; 0 veces
	call escribe_un_numero		;4773   ; BC, sin ceros delante
uno_por_linea_p2:
	ld a,0bah		;4776
	call escribe_una_letra		;4778   ; una letra, donde toque
	ld hl,047ffh		;477b
	call escribe_hasta_el_cero_2		;477e   ; lo escribe
	pop bc			;4781
	inc c			;4782
	djnz uno_por_linea		;4783
	call 00156h		;4785   ; BIOS KILBUF - Clears keyboard buffer
	call 0009fh		;4788   ; BIOS CHGET - One character input (waiting)
	jp otra_vuelta		;478b   ; otra vuelta
escribe_su_dinero:		; en cinco cifras
	ld c,(ix+020h)		;478e   ; su dinero, byte bajo
	ld b,(ix+021h)		;4791   ; su dinero, byte alto
escribe_su_dinero_p1:
	ld l,c			;4794
	ld h,b			;4795
	ld de,02710h		;4796   ; diez mil
	or a			;4799   ; sin acarreo, para restar
	sbc hl,de		;479a
	jr c,escribe_su_dinero_p2		;479c
	ld c,l			;479e
	ld b,h			;479f
	ld a,031h		;47a0
	call escribe_una_letra		;47a2   ; una letra, donde toque
	ld a,001h		;47a5
	jr escribe_su_dinero_p3		;47a7
escribe_su_dinero_p2:
	ld a,020h		;47a9
	call escribe_una_letra		;47ab   ; una letra, donde toque
	xor a			;47ae
escribe_su_dinero_p3:
	call a_cifras		;47af   ; BC, a cuatro cifras; con acarreo, si pasa de diez mil
	ld c,a			;47b2
	ld a,d			;47b3
	call cifra_sin_ceros		;47b4   ; los de delante, en blanco
	ld a,e			;47b7
	call cifra_sin_ceros		;47b8   ; los de delante, en blanco
	ld a,h			;47bb
	call cifra_sin_ceros		;47bc   ; los de delante, en blanco
	ld a,l			;47bf
	call escribe_una_letra		;47c0   ; una letra, donde toque
	ld hl,047fah		;47c3   ; "GP"
	call escribe_hasta_el_cero_2		;47c6   ; lo escribe
	ret			;47c9
cifra_sin_ceros:		; los de delante, en blanco
	ld b,a			;47ca
	cp 030h		;47cb   ; "0"
	jr nz,cifra_sin_ceros_p1		;47cd
	ld a,c			;47cf
	or a			;47d0
	jr nz,cifra_sin_ceros_p2		;47d1
	ld b,020h		;47d3   ; en blanco
	jr cifra_sin_ceros_p2		;47d5
cifra_sin_ceros_p1:
	ld c,001h		;47d7
cifra_sin_ceros_p2:
	ld a,b			;47d9
	call escribe_una_letra		;47da   ; una letra, donde toque
	ret			;47dd
cifra_sin_ceros_p3:
	call 00156h		;47de   ; BIOS KILBUF - Clears keyboard buffer
	ld hl,04804h		;47e1
	call escribe_un_mensaje		;47e4   ; el primer byte es la fila
	ld a,0c8h		;47e7   ; columna 200
	ld (0fcb7h),a		;47e9
	ld hl,04807h		;47ec   ; "[ANY]"
	call escribe_hasta_el_cero_2		;47ef   ; lo escribe
	call 0009fh		;47f2   ; BIOS CHGET - One character input (waiting)
	ret			;47f5

; ----------------------------------------------------------------------
; DATOS mensaje_47f6: un texto vacio
;   0x47f6..0x47fa  (4 bytes)
DATA_mensaje_47f6:
	defb 012h,020h,020h,000h	; 47f6

; ----------------------------------------------------------------------
; DATOS mensaje_47fa: "GP"
;   0x47fa..0x47ff  (5 bytes)
DATA_mensaje_47fa:
	defb 020h,047h,050h,020h,000h	; 47fa

; ----------------------------------------------------------------------
; DATOS mensaje_47ff: un texto vacio
;   0x47ff..0x4804  (5 bytes)
DATA_mensaje_47ff:
	defb 00dh,020h,020h,020h,000h	; 47ff

; ----------------------------------------------------------------------
; DATOS mensaje_4804: Un texto corto: fila, huecos o signos
;   0x4804..0x4807  (3 bytes)
DATA_mensaje_4804:
	defb 016h,020h,000h	; 4804

; ----------------------------------------------------------------------
; DATOS mensaje_4807: "[ANY]"
;   0x4807..0x480d  (6 bytes)
DATA_mensaje_4807:
	defb 05bh,041h,04eh,059h,05dh,000h	; 4807

; ======================================================================
; CODIGO 0x480d..0x4864  (87 bytes)
; ======================================================================


a_cifras:		; BC, a cuatro cifras; con acarreo, si pasa de diez mil
	push bc			;480d
	push af			;480e
	ld hl,0d8f0h		;480f   ; menos diez mil
	add hl,bc			;4812   ; acarreo: no cabe en cuatro cifras
	jr c,suma_potencias_p7		;4813
	ld hl,00000h		;4815
	ld de,04864h		;4818
suma_potencias:
	ld a,c			;481b
suma_potencias_p1:
	or a			;481c   ; ya no quedan bits
	jr nz,suma_potencias_p2		;481d
	or b			;481f
	jr z,suma_potencias_p4		;4820
	ld b,000h		;4822
	ld de,04874h		;4824
suma_potencias_p2:
	rra			;4827   ; el bit mas bajo
	jr nc,suma_potencias_p3		;4828
	ld c,a			;482a
	ld a,(de)			;482b
	add a,l			;482c
	daa			;482d   ; en decimal
	ld l,a			;482e
	inc de			;482f
	ld a,(de)			;4830
	adc a,h			;4831
	daa			;4832   ; en decimal
	ld h,a			;4833
	inc de			;4834
	jr suma_potencias		;4835
suma_potencias_p3:
	inc de			;4837
	inc de			;4838
	jr suma_potencias_p1		;4839
suma_potencias_p4:
	ld b,002h		;483b
suma_potencias_p5:
	ld a,h			;483d
	push hl			;483e
	and 0f0h		;483f
	rra			;4841   ; la cifra alta, abajo
	rra			;4842
	rra			;4843
	rra			;4844
	or 0f0h		;4845   ; y a letra: 30h y la cifra
	and 03fh		;4847
	ld d,a			;4849
	pop hl			;484a
	ld a,h			;484b
	and 00fh		;484c
	or 0f0h		;484e
	and 03fh		;4850
	ld e,a			;4852   ; la otra
	dec b			;4853
	jr z,suma_potencias_p6		;4854
	push de			;4856
	ld h,l			;4857
	jr suma_potencias_p5		;4858
suma_potencias_p6:
	ex de,hl			;485a
	pop de			;485b
	pop af			;485c
	pop bc			;485d
	and a			;485e   ; sin acarreo: ha cabido
	ret			;485f
suma_potencias_p7:
	pop af			;4860
	pop bc			;4861
	scf			;4862
	ret			;4863

; ----------------------------------------------------------------------
; DATOS potencias_de_dos: En decimal: 1, 2, 4... para pasar un numero a cifras
;   0x4864..0x4880  (28 bytes)
DATA_potencias_de_dos:
	defb 001h,000h,002h,000h,004h,000h,008h,000h,016h,000h,032h,000h,064h,000h,028h,001h	; 4864  ..........2.d.(.
	defb 056h,002h,012h,005h,024h,010h,048h,020h,096h,040h,092h,081h	; 4874  V...$.H .@..

; ======================================================================
; CODIGO 0x4880..0x4936  (182 bytes)
; ======================================================================


uno_mas_al_grupo:
	ld a,(0e8b4h)		;4880   ; cuantos son en el grupo
	cp 005h		;4883   ; ya son cinco
	jp z,otra_vuelta		;4885   ; otra vuelta
	call borra_lo_de_abajo		;4888   ; limpia el texto y los mensajes
	ld hl,0971ah		;488b   ; "カセットの じゅんびを してください [RET]"
	call escribe_un_mensaje		;488e   ; el primer byte es la fila
	call espera_RETURN		;4891   ; Z, si era RETURN
	jp nz,otra_vuelta		;4894   ; otra vuelta
	call suma_la_ficha_p1		;4897
	jp otra_vuelta		;489a   ; otra vuelta
espera_RETURN:		; Z, si era RETURN
	call 00156h		;489d   ; BIOS KILBUF - Clears keyboard buffer
	call 0009fh		;48a0   ; BIOS CHGET - One character input (waiting)
	cp 00dh		;48a3
	ret			;48a5
el_truco:		; ':', ',', '.' y 'B' a la vez, si se encendio con el
	ld a,(0e858h)		;48a6   ; sin eso, nada
	or a			;48a9   ; no
	jp z,otra_vuelta		;48aa   ; otra vuelta
	ld a,(0e8b4h)		;48ad   ; cuantos son en el grupo
uno_de_oro:
	push af			;48b0
	call ficha_de		;48b1   ; IX, los datos del numero A
	ld (ix+01ch),0b3h		;48b4   ; a un paso de subir de nivel
	ld (ix+00fh),064h		;48b8   ; cien en todo
	ld (ix+00dh),064h		;48bc   ; cien de vida
	ld (ix+00ch),064h		;48c0   ; su vida
	ld (ix+010h),009h		;48c4   ; la mejor arma
	ld (ix+012h),017h		;48c8   ; el mejor casco
	ld (ix+016h),005h		;48cc   ; la mejor armadura
	ld (ix+014h),003h		;48d0   ; y el mejor escudo
	ld (ix+020h),098h		;48d4   ; quince mil de oro
	ld (ix+021h),03ah		;48d8   ; su dinero, byte alto
	ld (ix+00eh),064h		;48dc   ; cien de destreza
	pop af			;48e0
	dec a			;48e1
	jr nz,uno_de_oro		;48e2
	call acabado_el_grupo		;48e4   ; no queda nadie
	call suma_la_defensa		;48e7   ; casco, escudo y dos veces la armadura
	jp otra_vuelta		;48ea   ; otra vuelta

; ----------------------------------------------------------------------
; ===== ANDAR =====
; ----------------------------------------------------------------------
adelante:
	ld a,(0e835h)		;48ed   ; lo que tiene delante: 0 nada, 1 puerta secreta, 2 muro, 3 puerta
	cp 001h		;48f0   ; puerta secreta: lleva a otro sitio
	jr z,$+109		;48f2
	cp 002h		;48f4   ; un muro
	jr z,no_se_puede		;48f6
	ld a,(0e835h)		;48f8   ; lo que tiene delante: 0 nada, 1 puerta secreta, 2 muro, 3 puerta
	or a			;48fb
	jr z,anda_y_ya		;48fc
	ld a,00ah		;48fe
	ld (0e843h),a		;4900   ; uno de cada cuantos pasos viene alguien
	ld a,(0e830h)		;4903   ; el piso: 0 la ciudad, 1 a 5 bajo tierra, 6 los colores, 7 la torre
	cp 006h		;4906   ; en el laberinto de colores...
	jr nz,anda_y_ya		;4908
	ld a,(0e83ah)		;490a   ; ...hay que llevar el negro encima
	or a			;490d
	jr z,con_el_negro		;490e
anda:
	call un_paso		;4910   ; X e Y, una casilla adelante
	jr $+99		;4913
anda_y_ya:
	call un_paso		;4915   ; X e Y, una casilla adelante
	jp vuelta		;4918
con_el_negro:
	ld a,(0e840h)		;491b   ; y haber pasado por los seis colores en orden
	or a			;491e
	jr nz,anda		;491f
no_se_puede:
	call borra_lo_de_abajo		;4921   ; limpia el texto y los mensajes
	call un_golpe		;4924   ; el ruido
	ld hl,04936h		;4927   ; "¡¡No se puede avanzar!!"
	call letrero_en_el_dibujo		;492a   ; centrado, dentro de la vista
	call espera_corta		;492d   ; un momento
	call espera_de_lectura		;4930   ; mas larga cuanto mas alto el numero
	jp vuelta		;4933

; ----------------------------------------------------------------------
; DATOS mensaje_4936: "すすめません!!"
;   0x4936..0x4940  (10 bytes)
DATA_mensaje_4936:
	defb 00eh,0bdh,0bdh,0d2h,0cfh,0beh,0ddh,021h,021h,000h	; 4936  .......!!.

; ======================================================================
; CODIGO 0x4940..0x496e  (46 bytes)
; ======================================================================


un_paso:		; X e Y, una casilla adelante
	ld hl,04a58h		;4940
	ld a,(0e831h)		;4943   ; hacia donde mira: norte, este, sur, oeste
	ld c,a			;4946
	ld b,000h		;4947
	add hl,bc			;4949
	ld c,(hl)			;494a
	ld a,(0e82eh)		;494b   ; la X
	add a,c			;494e
	ld (0e82eh),a		;494f   ; la X
	ld bc,00004h		;4952
	add hl,bc			;4955
	ld c,(hl)			;4956
	ld a,(0e82fh)		;4957   ; la Y
	add a,c			;495a
	ld (0e82fh),a		;495b   ; la Y
	ret			;495e
por_la_puerta_secreta:		; la casilla dice a donde
	ld a,(0e832h)		;495f   ; quien espera en esta casilla
	ld (0e82eh),a		;4962   ; la X
	ld a,(0e833h)		;4965   ; que casilla es
	ld (0e82fh),a		;4968   ; la Y
	jp vuelta		;496b

; ----------------------------------------------------------------------
; DATOS cuantas_clases_de_bicho: Por piso
;   0x496e..0x4976  (8 bytes)
DATA_cuantas_clases_de_bicho:
	defb 002h,008h,009h,009h,009h,009h,009h,004h	; 496e  ........

; ======================================================================
; CODIGO 0x4976..0x49d6  (96 bytes)
; ======================================================================


cambia_de_piso:
	ld a,(0e830h)		;4976   ; el piso: 0 la ciudad, 1 a 5 bajo tierra, 6 los colores, 7 la torre
	ld e,a			;4979
	ld d,000h		;497a
	ld hl,0496eh		;497c
	add hl,de			;497f   ; el que toca
	ld a,(hl)			;4980
	ld (0e845h),a		;4981   ; entre cuantas clases de bicho se sortea
	ld a,(0e830h)		;4984   ; el piso: 0 la ciudad, 1 a 5 bajo tierra, 6 los colores, 7 la torre
	cp 006h		;4987   ; el laberinto de colores
	jr z,piso_de_los_colores		;4989
	call colores_de_siempre		;498b   ; los muros, de sus colores
	jp vuelta		;498e
piso_de_los_colores:
	ld hl,0e8adh		;4991   ; los seis ultimos colores por los que han pasado
	ld de,0e8aeh		;4994   ; los seis ultimos colores por los que han pasado
	ld bc,00005h		;4997   ; los cinco ultimos, uno mas atras
	lddr		;499a
	ld a,(0e833h)		;499c   ; que casilla es
	sub 007h		;499f   ; y el de ahora
	ld (0e8a9h),a		;49a1   ; los seis ultimos colores por los que han pasado
	ld a,(0e833h)		;49a4   ; que casilla es
	cp 009h		;49a7   ; es un color
	jr c,piso_de_los_colores_p1		;49a9
	call borra_lo_de_abajo		;49ab   ; limpia el texto y los mensajes
	ld hl,049d6h		;49ae   ; "El color del muro es"
	call escribe_un_mensaje		;49b1   ; el primer byte es la fila
	ld hl,(0e83dh)		;49b4   ; el nombre del color
	call escribe_hasta_el_cero_2		;49b7   ; lo escribe
	call un_golpe		;49ba   ; el ruido
	call espera_ANY_KEY		;49bd   ; pone [ANY KEY] y espera una tecla
piso_de_los_colores_p1:
	call mira_el_orden		;49c0   ; si los seis ultimos son los buenos, del reves
	ld a,(0e83ah)		;49c3   ; el color que llevan encima
	ld (0e836h),a		;49c6   ; el color de los muros de frente
	ld a,(0e83bh)		;49c9   ; el color de los muros de lado, en el laberinto
	ld (0e838h),a		;49cc   ; el color de los muros de lado
	xor a			;49cf   ; a cero
	ld (0e839h),a		;49d0   ; el color de las puertas
	jp vuelta		;49d3

; ----------------------------------------------------------------------
; DATOS mensaje_49d6: "かべの いろは"
;   0x49d6..0x49e5  (15 bytes)
DATA_mensaje_49d6:
	defb 014h,020h,020h,020h,020h,0b6h,0cdh,0deh,0c9h,020h,0b2h,0dbh,0cah,020h,000h	; 49d6  .    .... ... .

; ======================================================================
; CODIGO 0x49e5..0x4a14  (47 bytes)
; ======================================================================


mira_el_orden:		; si los seis ultimos son los buenos, del reves
	ld b,006h		;49e5   ; rojo, morado, verde, azul, amarillo y blanco
	ld hl,0e8a9h		;49e7   ; los seis ultimos colores por los que han pasado
mira_el_orden_p1:
	ld a,(hl)			;49ea   ; los seis ultimos colores por los que han pasado
	dec a			;49eb
	cp b			;49ec
	ret nz			;49ed
	inc hl			;49ee
	djnz mira_el_orden_p1		;49ef
	ld a,001h		;49f1   ; ya puede pasar
	ld (0e840h),a		;49f3   ; 1, han pasado por los seis colores en orden
	call suena_mucho		;49f6   ; treinta golpes
	ret			;49f9
suena_mucho:		; treinta golpes
	ld b,01eh		;49fa   ; 30 veces
suena_mucho_p1:
	push bc			;49fc
	call un_golpe		;49fd   ; el ruido
	ld b,000h		;4a00   ; 0 veces
suena_mucho_p2:
	djnz suena_mucho_p2		;4a02
	pop bc			;4a04
	djnz suena_mucho_p1		;4a05
	ret			;4a07
colores_de_siempre:		; los muros, de sus colores
	ld hl,04a14h		;4a08
	ld de,0e836h		;4a0b   ; el color de los muros de frente
	ld bc,00004h		;4a0e
	ldir		;4a11   ; 4 bytes
	ret			;4a13

; ----------------------------------------------------------------------
; DATOS colores_de_los_muros: Muro, puerta secreta, lados y puerta
;   0x4a14..0x4a18  (4 bytes)
DATA_colores_de_los_muros:
	defb 050h,010h,070h,0a0h	; 4a14

; ======================================================================
; CODIGO 0x4a18..0x4a58  (64 bytes)
; ======================================================================


letrero_en_el_dibujo:		; centrado, dentro de la vista
	ld b,(hl)			;4a18
	inc hl			;4a19
	push hl			;4a1a
	ld c,000h		;4a1b
letrero_en_el_dibujo_p1:
	ld a,(hl)			;4a1d
	or a			;4a1e
	jr z,letrero_en_el_dibujo_p2		;4a1f
	ld a,008h		;4a21   ; ocho puntos por letra
	add a,c			;4a23
	ld c,a			;4a24
	inc c			;4a25
	inc hl			;4a26
	jr letrero_en_el_dibujo_p1		;4a27
letrero_en_el_dibujo_p2:
	srl c		;4a29   ; entre 2
	ld a,c			;4a2b
	or 007h		;4a2c
	inc a			;4a2e
	ld c,a			;4a2f
	ld a,0c8h		;4a30
	sub c			;4a32
	ld (0fcb7h),a		;4a33
	ld a,b			;4a36
	rlca			;4a37   ; los bits altos, abajo
	rlca			;4a38
	rlca			;4a39
	ld (0fcb9h),a		;4a3a
	pop hl			;4a3d
	call escribe_hasta_el_cero		;4a3e   ; sigue escribiendo
	ret			;4a41
escribe_hasta_el_cero:
	ld a,(hl)			;4a42
	or a			;4a43
	ret z			;4a44
	call escribe_una_letra		;4a45   ; una letra, donde toque
	inc hl			;4a48
	jr escribe_hasta_el_cero		;4a49   ; sigue escribiendo
espera_corta:		; un momento
	push af			;4a4b
	push hl			;4a4c
	ld hl,01000h		;4a4d
espera_corta_p1:
	dec hl			;4a50
	ld a,h			;4a51   ; hasta cero
	or l			;4a52
	jr nz,espera_corta_p1		;4a53
	pop hl			;4a55
	pop af			;4a56
	ret			;4a57

; ----------------------------------------------------------------------
; DATOS a_donde_mira: Cuanto suma a la X y a la Y cada direccion
;   0x4a58..0x4a60  (8 bytes)
DATA_a_donde_mira:
	defb 000h,001h,000h,00fh,00fh,000h,001h,000h	; 4a58  ........

; ======================================================================
; CODIGO 0x4a60..0x4ae8  (136 bytes)
; ======================================================================


coordenadas_a_la_vista:		; que aqui no llama nadie
	push af			;4a60
	push bc			;4a61
	push de			;4a62
	push hl			;4a63
	ld a,020h		;4a64   ; columna 32
	ld (0fcb7h),a		;4a66
	xor a			;4a69
	ld (0fcb9h),a		;4a6a
	ld a,058h		;4a6d   ; X
	call escribe_una_letra		;4a6f   ; una letra, donde toque
	call dos_puntos		;4a72   ; y un espacio
	ld a,(0e82eh)		;4a75   ; la X
	call escribe_en_hexadecimal		;4a78   ; a
	call un_espacio		;4a7b
	ld a,059h		;4a7e   ; Y
	call escribe_una_letra		;4a80   ; una letra, donde toque
	call dos_puntos		;4a83   ; y un espacio
	ld a,(0e82fh)		;4a86   ; la Y
	call escribe_en_hexadecimal		;4a89   ; a
	call un_espacio		;4a8c
	ld a,05ah		;4a8f   ; Z, el piso
	call escribe_una_letra		;4a91   ; una letra, donde toque
	call dos_puntos		;4a94   ; y un espacio
	ld a,(0e830h)		;4a97   ; el piso: 0 la ciudad, 1 a 5 bajo tierra, 6 los colores, 7 la torre
	call escribe_en_hexadecimal		;4a9a   ; a
	call un_espacio		;4a9d
	ld a,044h		;4aa0   ; D, hacia donde mira
	call escribe_una_letra		;4aa2   ; una letra, donde toque
	call dos_puntos		;4aa5   ; y un espacio
	ld a,(0e831h)		;4aa8   ; hacia donde mira: norte, este, sur, oeste
	call escribe_en_hexadecimal		;4aab   ; a
	call un_espacio		;4aae
	ld a,054h		;4ab1   ; T, lo que hay en la casilla
	call escribe_una_letra		;4ab3   ; una letra, donde toque
	call dos_puntos		;4ab6   ; y un espacio
	ld a,(0e832h)		;4ab9   ; quien espera en esta casilla
	call escribe_en_hexadecimal		;4abc   ; a
	pop hl			;4abf
	pop de			;4ac0
	pop bc			;4ac1
	pop af			;4ac2
	ret			;4ac3
dos_puntos:
	ld a,03ah		;4ac4
	call escribe_una_letra		;4ac6   ; una letra, donde toque
	ret			;4ac9
un_espacio:
	ld a,020h		;4aca
	call escribe_una_letra		;4acc   ; una letra, donde toque
	ret			;4acf
pinta_el_rotulo:
	ld hl,(0f3cbh)		;4ad0   ; la tabla de los dibujos de los caracteres
	ld de,00700h		;4ad3   ; en la segunda mitad de la pantalla
	add hl,de			;4ad6
	ex de,hl			;4ad7
	ld hl,04b1fh		;4ad8
	ld bc,00820h		;4adb   ; ocho filas de 32 caracteres
	call pinta_varios_caracteres		;4ade   ; b filas de c
	ld hl,04ae8h		;4ae1   ; B.P.S. 1984 y ASCII 1986
	call escribe_un_mensaje		;4ae4   ; el primer byte es la fila
	ret			;4ae7

; ----------------------------------------------------------------------
; DATOS mensaje_4ae8: "(c) 1984 B.P.S. (c) 1986 ASCII Corporation"
;   0x4ae8..0x4b1f  (55 bytes)
DATA_mensaje_4ae8:
	defb 012h,020h,020h,020h,020h,020h,020h,020h,028h,063h,029h,020h,031h,039h,038h,034h	; 4ae8  .       (c) 1984
	defb 020h,042h,02eh,050h,02eh,053h,02eh,00dh,00dh,020h,020h,020h,028h,063h,029h,020h	; 4af8   B.P.S...   (c) 
	defb 031h,039h,038h,036h,020h,041h,053h,043h,049h,049h,020h,043h,06fh,072h,070h,06fh	; 4b08  1986 ASCII Corpo
	defb 072h,061h,074h,069h,06fh,06eh,000h	; 4b18

; ----------------------------------------------------------------------
; DATOS rotulo_de_la_portada: The Black Onyx, 32 caracteres por 8: forma y
;   color
;   0x4b1f..0x5b1f  (4096 bytes)
DATA_rotulo_de_la_portada:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 4b1f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 4b2f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4b3f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4b4f  ................
	defb 07fh,000h,063h,031h,011h,021h,001h,001h,071h,057h,071h,071h,031h,031h,031h,031h	; 4b5f  ..c1.!..qWqq1111
	defb 0feh,000h,0c6h,08ch,088h,084h,080h,080h,071h,057h,071h,071h,031h,031h,031h,031h	; 4b6f  ........qWqq1111
	defb 0f0h,060h,060h,060h,060h,060h,06eh,073h,071h,071h,071h,031h,031h,031h,031h,031h	; 4b7f  .`````nsqqq11111
	defb 000h,000h,000h,000h,000h,000h,007h,08ch,001h,001h,001h,001h,001h,051h,031h,031h	; 4b8f  .............Q11
	defb 000h,000h,000h,000h,000h,000h,0c0h,0e0h,001h,001h,001h,001h,001h,001h,031h,031h	; 4b9f  ..............11
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4baf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 4bbf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 4bcf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 4bdf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 4bef  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 4bff  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 4c0f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 4c1f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 4c2f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 4c3f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 4c4f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 4c5f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 4c6f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 4c7f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 4c8f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,011h,011h,011h,011h,011h,011h,011h,011h	; 4c9f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,011h,011h,011h,011h,011h,011h,011h,011h	; 4caf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,011h,011h,011h,011h,011h,011h,011h,011h	; 4cbf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 4ccf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 4cdf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 4cef  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 4cff  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 4d0f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 4d1f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 4d2f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4d3f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4d4f  ................
	defb 001h,001h,001h,001h,001h,001h,003h,007h,0a1h,0a1h,091h,091h,081h,081h,061h,061h	; 4d5f  ..............aa
	defb 080h,080h,080h,080h,080h,080h,0c0h,0e0h,0a1h,0a1h,091h,091h,081h,081h,061h,061h	; 4d6f  ..............aa
	defb 061h,061h,061h,061h,061h,061h,061h,0f3h,0a1h,0a1h,091h,091h,081h,081h,061h,061h	; 4d7f  aaaaaaa.......aa
	defb 098h,098h,099h,09ah,09ah,09ch,08fh,0c7h,0a1h,0a1h,091h,091h,081h,081h,061h,061h	; 4d8f  ..............aa
	defb 060h,0c0h,000h,000h,020h,060h,0e0h,0c0h,0a1h,0a1h,001h,001h,081h,081h,061h,061h	; 4d9f  `... `........aa
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4daf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 4dbf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 4dcf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 4ddf  ................
	defb 000h,000h,000h,000h,000h,001h,003h,007h,001h,001h,001h,001h,021h,021h,021h,021h	; 4def  ............!!!!
	defb 003h,00fh,03fh,078h,0e0h,0c0h,080h,000h,021h,021h,021h,021h,021h,021h,021h,021h	; 4dff  ..?x....!!!!!!!!
	defb 0e0h,0f8h,0feh,00fh,003h,001h,000h,000h,021h,021h,021h,021h,021h,021h,021h,001h	; 4e0f  ........!!!!!!!.
	defb 000h,000h,000h,000h,080h,0c0h,0e0h,070h,001h,001h,001h,001h,021h,021h,021h,021h	; 4e1f  .......p....!!!!
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 4e2f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 4e3f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 4e4f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 4e5f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 4e6f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 4e7f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 4e8f  ................
	defb 000h,000h,020h,000h,010h,002h,000h,000h,081h,081h,081h,081h,081h,081h,081h,081h	; 4e9f  .. .............
	defb 0c2h,021h,01ch,03fh,0ffh,00fh,043h,081h,081h,0a1h,081h,081h,081h,081h,081h,081h	; 4eaf  .!.?..C.........
	defb 000h,080h,078h,01fh,0c3h,0e0h,0e1h,0f4h,081h,081h,081h,081h,081h,081h,081h,081h	; 4ebf  ..x.............
	defb 000h,007h,01fh,0ffh,0ffh,07dh,01eh,0bch,081h,081h,081h,081h,081h,081h,081h,081h	; 4ecf  .....}..........
	defb 000h,080h,0e0h,0d6h,000h,004h,008h,040h,081h,081h,081h,081h,081h,0a1h,081h,0a1h	; 4edf  .......@........
	defb 000h,000h,000h,000h,020h,080h,000h,000h,081h,081h,081h,081h,081h,081h,081h,081h	; 4eef  .... ...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 4eff  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 4f0f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 4f1f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 4f2f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 4f3f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 4f4f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 4f5f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 4f6f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 4f7f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 4f8f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 4f9f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 4faf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 4fbf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 4fcf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 4fdf  ................
	defb 006h,00ch,00ch,018h,018h,030h,030h,030h,021h,021h,021h,021h,021h,021h,021h,021h	; 4fef  .....000!!!!!!!!
	defb 000h,000h,000h,000h,000h,000h,000h,001h,021h,021h,021h,021h,021h,001h,001h,031h	; 4fff  ........!!!!!..1
	defb 000h,000h,000h,000h,000h,000h,000h,040h,001h,001h,001h,001h,001h,001h,001h,031h	; 500f  .......@.......1
	defb 030h,018h,018h,00ch,00ch,006h,006h,006h,021h,021h,021h,021h,021h,021h,021h,021h	; 501f  0.......!!!!!!!!
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 502f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 503f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 504f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 505f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 506f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 507f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 508f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,081h,081h,081h,081h,081h,081h,081h,081h	; 509f  ................
	defb 001h,081h,001h,020h,004h,040h,000h,020h,081h,0a1h,081h,081h,0a1h,081h,081h,0a1h	; 50af  ... .@. ........
	defb 0eah,0f0h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,081h,081h,081h,081h,081h,081h,081h,081h	; 50bf  ................
	defb 0deh,07eh,03eh,03eh,0beh,07eh,07eh,03eh,081h,081h,081h,081h,081h,081h,081h,081h	; 50cf  .~>>.~~>........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,081h,081h,081h,081h,081h,081h,081h,081h	; 50df  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,081h,081h,081h,081h,081h,081h,081h,081h	; 50ef  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 50ff  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 510f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 511f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 512f  ................
	defb 07fh,0deh,0dch,06ch,010h,00ch,013h,01ch,071h,071h,071h,071h,071h,071h,071h,031h	; 513f  ...l....qqqqqqq1
	defb 0f8h,01ch,00eh,00eh,00eh,00eh,00ch,0d8h,071h,071h,071h,071h,071h,071h,071h,031h	; 514f  ........qqqqqqq1
	defb 03fh,01fh,00eh,00eh,00eh,00eh,00eh,00eh,071h,071h,071h,071h,071h,071h,071h,031h	; 515f  ?.......qqqqqqq1
	defb 080h,000h,000h,000h,000h,000h,000h,000h,071h,001h,001h,001h,001h,001h,001h,001h	; 516f  ........q.......
	defb 01fh,03dh,019h,00bh,002h,006h,004h,00ch,071h,071h,071h,071h,071h,071h,071h,031h	; 517f  .=......qqqqqqq1
	defb 0feh,0ffh,03bh,036h,02ch,018h,034h,06ch,071h,071h,071h,071h,071h,071h,071h,031h	; 518f  ..;6,.4lqqqqqqq1
	defb 000h,003h,006h,00ch,00dh,019h,018h,030h,001h,071h,071h,071h,071h,071h,071h,031h	; 519f  .......0.qqqqqq1
	defb 0fch,087h,003h,0c3h,0a7h,03fh,01fh,00eh,071h,071h,071h,071h,071h,071h,071h,031h	; 51af  .....?..qqqqqqq1
	defb 01fh,03fh,037h,0b7h,093h,08ch,003h,004h,071h,071h,071h,071h,071h,071h,071h,031h	; 51bf  .?7.....qqqqqqq1
	defb 0c3h,0c1h,081h,001h,003h,006h,00ch,0f0h,071h,071h,071h,071h,071h,071h,071h,031h	; 51cf  ........qqqqqqq1
	defb 0e0h,0c0h,0c0h,080h,000h,000h,000h,000h,071h,071h,071h,071h,001h,001h,001h,001h	; 51df  ........qqqq....
	defb 030h,060h,060h,060h,040h,060h,040h,061h,021h,021h,021h,021h,021h,021h,021h,021h	; 51ef  0```@`@a!!!!!!!!
	defb 0ffh,0eah,0ffh,0aah,0fdh,0aah,0f5h,0aah,013h,013h,013h,013h,013h,013h,013h,013h	; 51ff  ................
	defb 0ffh,0abh,0ffh,0aah,05fh,0aah,057h,0aah,013h,013h,013h,013h,013h,013h,013h,013h	; 520f  ...._.W.........
	defb 002h,003h,001h,001h,001h,001h,001h,041h,021h,021h,021h,021h,021h,021h,021h,021h	; 521f  .......A!!!!!!!!
	defb 03fh,07fh,06eh,06eh,026h,018h,006h,00bh,071h,071h,071h,071h,071h,071h,071h,031h	; 522f  ?.nn&...qqqqqqq1
	defb 0ffh,00fh,007h,003h,003h,001h,001h,001h,071h,071h,071h,071h,071h,071h,071h,071h	; 523f  ........qqqqqqqq
	defb 01fh,0b8h,093h,0c7h,0cfh,0c7h,0c7h,0c3h,071h,071h,071h,071h,071h,071h,071h,031h	; 524f  ........qqqqqqq1
	defb 0f0h,0e3h,09ch,060h,000h,080h,0c0h,0e0h,071h,071h,071h,071h,071h,071h,071h,031h	; 525f  ...`....qqqqqqq1
	defb 0f1h,0fbh,079h,038h,030h,030h,060h,060h,071h,071h,071h,071h,071h,071h,071h,031h	; 526f  ..y800``qqqqqqq1
	defb 0ffh,08eh,038h,0f3h,0fch,070h,038h,03ch,071h,071h,071h,071h,071h,071h,071h,031h	; 527f  ..8..p8<qqqqqqq1
	defb 00eh,03fh,0ffh,007h,006h,00ch,018h,030h,071h,071h,071h,071h,071h,071h,071h,031h	; 528f  .?.....0qqqqqqq1
	defb 000h,000h,000h,000h,000h,000h,000h,000h,011h,011h,011h,011h,011h,011h,011h,011h	; 529f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,081h,081h,081h,081h,081h,081h,081h,081h	; 52af  ................
	defb 0f8h,0f8h,0f8h,0f8h,0f8h,0fah,0f8h,0fch,081h,081h,081h,081h,081h,081h,081h,081h	; 52bf  ................
	defb 07eh,03eh,03eh,03eh,03eh,03eh,03eh,03eh,081h,081h,081h,081h,081h,081h,081h,081h	; 52cf  ~>>>>>>>........
	defb 000h,000h,000h,010h,040h,000h,020h,000h,081h,081h,081h,0a1h,081h,081h,0a1h,081h	; 52df  ....@. .........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 52ef  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 52ff  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 530f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 531f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 532f  ................
	defb 01ch,01ch,01ch,01ch,01ch,01ch,01ch,01ch,031h,031h,031h,0a1h,0a1h,0a1h,091h,091h	; 533f  ........111.....
	defb 070h,038h,01ch,00eh,00eh,007h,007h,007h,031h,031h,031h,0a1h,0a1h,0a1h,091h,091h	; 534f  p8......111.....
	defb 00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,031h,031h,031h,0a1h,0a1h,0a1h,091h,091h	; 535f  ........111.....
	defb 000h,000h,010h,018h,038h,030h,010h,010h,001h,001h,031h,0a1h,0a1h,0a1h,091h,091h	; 536f  ....80....1.....
	defb 008h,009h,01bh,016h,01ch,038h,030h,020h,031h,031h,031h,0a1h,0a1h,0a1h,091h,091h	; 537f  .....80 111.....
	defb 0dch,09ch,00eh,00eh,00eh,00eh,007h,007h,031h,031h,031h,0a1h,0a1h,0a1h,091h,091h	; 538f  ........111.....
	defb 030h,030h,030h,030h,030h,030h,030h,038h,031h,031h,031h,0a1h,0a1h,0a1h,091h,091h	; 539f  00000008111.....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 53af  ................
	defb 007h,007h,007h,007h,007h,007h,007h,007h,031h,031h,031h,0a1h,0a1h,0a1h,091h,091h	; 53bf  ........111.....
	defb 030h,018h,00ch,00eh,00eh,00eh,007h,007h,031h,031h,031h,0a1h,0a1h,0a1h,091h,091h	; 53cf  0.......111.....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,0a1h,0a1h	; 53df  ................
	defb 040h,061h,040h,061h,040h,041h,060h,021h,021h,021h,021h,021h,021h,021h,021h,021h	; 53ef  @a@a@A`!!!!!!!!!
	defb 0f5h,0aah,0d4h,0a8h,0d0h,0a8h,0d0h,0a8h,013h,013h,013h,013h,013h,013h,013h,013h	; 53ff  ................
	defb 057h,02ah,015h,00ah,005h,00ah,005h,00ah,013h,013h,013h,013h,013h,013h,013h,013h	; 540f  W*..............
	defb 001h,041h,001h,041h,001h,041h,001h,042h,021h,021h,021h,021h,021h,021h,021h,021h	; 541f  .A.A.A.B!!!!!!!!
	defb 00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,031h,031h,031h,0a1h,0a1h,0a1h,091h,091h	; 542f  ........111.....
	defb 0c1h,061h,063h,0c3h,003h,003h,007h,006h,031h,031h,031h,0a1h,0a1h,0a1h,091h,091h	; 543f  .ac.....111.....
	defb 0c1h,0c0h,0c0h,080h,080h,000h,000h,000h,031h,031h,031h,0a1h,0a1h,0a1h,001h,001h	; 544f  ........111.....
	defb 0f0h,0f9h,07fh,03eh,01eh,00eh,00eh,00eh,031h,031h,031h,0a1h,0a1h,0a1h,091h,091h	; 545f  ...>....111.....
	defb 0c0h,080h,000h,000h,000h,000h,000h,000h,031h,031h,001h,001h,001h,001h,001h,001h	; 546f  ........11......
	defb 01ch,00eh,00fh,007h,007h,00fh,019h,030h,031h,031h,031h,0a1h,0a1h,0a1h,091h,091h	; 547f  .......0111.....
	defb 060h,0c0h,080h,000h,080h,0c0h,0c0h,0e0h,031h,031h,031h,0a1h,0a1h,0a1h,091h,091h	; 548f  `.......111.....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,081h,081h,081h,081h,081h,081h,081h,081h	; 549f  ................
	defb 000h,080h,040h,000h,080h,028h,008h,008h,081h,0a1h,0a1h,081h,081h,0a1h,081h,0a1h	; 54af  ..@..(..........
	defb 0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,081h,081h,081h,081h,081h,081h,081h,081h	; 54bf  ................
	defb 03eh,03fh,03fh,03eh,03eh,03eh,03eh,03eh,081h,081h,081h,081h,081h,081h,081h,081h	; 54cf  >??>>>>>........
	defb 080h,000h,020h,000h,000h,000h,004h,000h,081h,081h,0a1h,081h,081h,081h,0a1h,081h	; 54df  .. .............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,081h,081h,081h,081h,081h,081h,081h,081h	; 54ef  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 54ff  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 550f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 551f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 552f  ................
	defb 01ch,01ch,01ch,01ch,01eh,03fh,07fh,07fh,091h,081h,081h,081h,061h,061h,061h,061h	; 553f  .....?......aaaa
	defb 007h,007h,007h,00fh,01eh,0feh,0fch,0f0h,091h,081h,081h,081h,061h,061h,061h,061h	; 554f  ............aaaa
	defb 00eh,00fh,01fh,03ch,070h,0c1h,09fh,070h,091h,081h,081h,081h,061h,061h,061h,061h	; 555f  ...<p..p....aaaa
	defb 008h,008h,084h,006h,01eh,0ffh,0ffh,078h,091h,081h,081h,081h,061h,061h,061h,061h	; 556f  .......x....aaaa
	defb 060h,060h,060h,070h,07ch,07ch,03ch,038h,091h,081h,081h,081h,061h,061h,061h,061h	; 557f  ```p||<8....aaaa
	defb 007h,007h,003h,003h,003h,003h,007h,007h,091h,081h,081h,081h,061h,061h,061h,061h	; 558f  ............aaaa
	defb 038h,01ch,09eh,08fh,08fh,0c7h,0e3h,0e0h,091h,081h,081h,081h,061h,061h,061h,061h	; 559f  8...........aaaa
	defb 000h,000h,001h,003h,0cfh,0ffh,0feh,0fch,001h,001h,061h,061h,061h,061h,061h,061h	; 55af  ..........aaaaaa
	defb 007h,087h,087h,087h,007h,00fh,01fh,01fh,091h,081h,081h,081h,061h,061h,061h,061h	; 55bf  ............aaaa
	defb 007h,007h,003h,003h,003h,083h,0c3h,0c1h,091h,081h,061h,061h,061h,061h,061h,061h	; 55cf  ..........aaaaaa
	defb 000h,000h,080h,080h,080h,0c0h,0e0h,0e0h,061h,061h,081h,081h,061h,061h,061h,061h	; 55df  ........aa..aaaa
	defb 020h,020h,031h,010h,018h,008h,00ch,004h,021h,021h,021h,021h,021h,021h,021h,021h	; 55ef    1.....!!!!!!!!
	defb 0d0h,0a8h,0f4h,0aah,0f5h,0aah,0ffh,0eah,013h,013h,013h,013h,013h,013h,013h,013h	; 55ff  ................
	defb 005h,00ah,017h,02ah,057h,0aah,07fh,0abh,013h,013h,013h,013h,013h,013h,013h,013h	; 560f  ...*W...........
	defb 002h,002h,042h,004h,004h,008h,008h,010h,021h,021h,021h,021h,021h,021h,021h,021h	; 561f  ..B.....!!!!!!!!
	defb 00eh,00eh,00eh,00eh,00eh,01fh,03fh,03fh,091h,081h,081h,081h,061h,061h,061h,061h	; 562f  ......??....aaaa
	defb 006h,006h,004h,004h,004h,007h,087h,083h,091h,081h,081h,081h,061h,061h,061h,061h	; 563f  ............aaaa
	defb 000h,000h,000h,000h,0e0h,0f0h,0f0h,090h,001h,001h,001h,001h,061h,061h,061h,061h	; 564f  ............aaaa
	defb 00eh,00eh,00eh,00eh,00eh,01fh,03fh,03fh,091h,081h,081h,081h,061h,061h,061h,061h	; 565f  ......??....aaaa
	defb 000h,000h,000h,001h,001h,001h,081h,080h,001h,001h,061h,061h,061h,061h,061h,061h	; 566f  ..........aaaaaa
	defb 060h,0c0h,0c0h,0c0h,0f0h,0f8h,0fch,0fch,091h,081h,081h,081h,061h,061h,061h,061h	; 567f  `...........aaaa
	defb 0f0h,070h,038h,03ch,01ch,03eh,07fh,07fh,091h,081h,081h,081h,061h,061h,061h,061h	; 568f  .p8<.>......aaaa
	defb 000h,000h,010h,000h,004h,023h,000h,000h,081h,081h,081h,081h,081h,081h,081h,081h	; 569f  .....#..........
	defb 011h,043h,001h,003h,007h,01fh,07fh,039h,0a1h,081h,081h,081h,081h,081h,081h,081h	; 56af  .C.....9........
	defb 0f8h,0f8h,0f8h,0f8h,0fch,0dfh,0e7h,080h,081h,081h,081h,081h,081h,081h,081h,081h	; 56bf  ................
	defb 03eh,03fh,03fh,05fh,0ffh,0ffh,0efh,018h,081h,081h,081h,081h,081h,081h,081h,081h	; 56cf  >??_............
	defb 004h,040h,088h,048h,080h,048h,0f1h,0aeh,081h,0a1h,081h,081h,0a1h,0a1h,081h,081h	; 56df  .@.H.H..........
	defb 000h,000h,000h,000h,000h,000h,060h,000h,081h,081h,081h,081h,081h,081h,081h,081h	; 56ef  ......`.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 56ff  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 570f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 571f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 572f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 573f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 574f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 575f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 576f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 577f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 578f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 579f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 57af  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 57bf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 57cf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 57df  ................
	defb 004h,002h,001h,000h,000h,000h,000h,000h,021h,021h,021h,021h,011h,011h,011h,011h	; 57ef  ........!!!!....
	defb 000h,001h,000h,080h,040h,030h,00ch,003h,021h,031h,021h,021h,021h,021h,021h,021h	; 57ff  ....@0..!1!!!!!!
	defb 000h,040h,000h,000h,001h,006h,018h,0e0h,021h,031h,021h,021h,021h,021h,021h,021h	; 580f  .@......!1!!!!!!
	defb 010h,020h,040h,080h,000h,000h,000h,000h,021h,021h,021h,021h,021h,001h,001h,001h	; 581f  . @.....!!!!!...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 582f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 583f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 584f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 585f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 586f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 587f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 588f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 589f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 58af  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 58bf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 58cf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 58df  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 58ef  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 58ff  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 590f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 591f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 592f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 593f  ................
	defb 000h,000h,000h,000h,0eah,000h,000h,000h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h	; 594f  ................
	defb 000h,02eh,063h,070h,03eh,007h,063h,03ah,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h	; 595f  ..cp>.c:........
	defb 000h,000h,000h,03ch,066h,05ch,060h,03eh,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h	; 596f  ...<f\`>........
	defb 000h,000h,000h,034h,065h,0c5h,0cdh,075h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h	; 597f  ...4e..u........
	defb 000h,000h,000h,091h,0b3h,0dbh,083h,081h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h	; 598f  ................
	defb 000h,002h,002h,066h,017h,006h,016h,066h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h	; 599f  ...f...f........
	defb 000h,001h,000h,0c0h,060h,060h,040h,021h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h	; 59af  ....``@!........
	defb 000h,0bch,04ch,0c4h,0d1h,0d1h,0c1h,0c0h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h	; 59bf  ..L.............
	defb 000h,000h,000h,0b1h,09bh,09bh,09bh,0d3h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h	; 59cf  ................
	defb 000h,000h,000h,020h,060h,090h,000h,000h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h	; 59df  ... `...........
	defb 000h,062h,0bch,008h,010h,018h,018h,03ch,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h	; 59ef  .b.....<........
	defb 000h,040h,040h,0d8h,0edh,0cdh,0c9h,0c4h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h	; 59ff  .@@.............
	defb 000h,000h,000h,0f0h,098h,070h,080h,0f8h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h	; 5a0f  .....p..........
	defb 000h,06fh,013h,031h,034h,034h,030h,070h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h	; 5a1f  .o.1440p........
	defb 000h,000h,060h,002h,066h,047h,056h,026h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h	; 5a2f  ..`.fGV&........
	defb 000h,000h,000h,047h,0cch,02bh,00ch,007h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h	; 5a3f  ...G.+..........
	defb 000h,000h,001h,083h,0c3h,083h,001h,0c0h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h	; 5a4f  ................
	defb 000h,070h,088h,009h,013h,003h,083h,07bh,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h	; 5a5f  .p.....{........
	defb 000h,000h,000h,026h,063h,090h,001h,006h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h	; 5a6f  ...&c...........
	defb 000h,000h,000h,065h,06ch,0c6h,080h,00fh,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h	; 5a7f  ...el...........
	defb 000h,000h,004h,08ch,01fh,08ch,0cdh,086h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h	; 5a8f  ................
	defb 000h,000h,000h,08dh,019h,031h,033h,01dh,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h	; 5a9f  .....13.........
	defb 000h,020h,018h,010h,030h,020h,034h,018h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h	; 5aaf  . ..0 4.........
	defb 000h,000h,000h,000h,0aeh,000h,000h,000h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h	; 5abf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 5acf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 5adf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 5aef  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 5aff  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5b0f  ................

; ======================================================================
; CODIGO 0x5b1f..0x5bb8  (153 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LA VOZ: 16 KB DE SONIDO GRABADO =====
; ----------------------------------------------------------------------
habla:		; lo del banco que haya puesto en 8000h: 32.768 muestras de cuatro bits
	di			;5b1f
	push af			;5b20
	push bc			;5b21
	push de			;5b22
	push hl			;5b23
	ld a,(0f3e0h)		;5b24
	and 0dfh		;5b27   ; sin interrupciones del chip de video, que se notarian
	ld b,a			;5b29
	ld c,001h		;5b2a
	call 00047h		;5b2c   ; BIOS WRTVDP - Writes data in the VDP-register
	call 0013eh		;5b2f   ; BIOS RDVDP - Reads VDP status register | olvida la que hubiera
	ld a,007h		;5b32   ; que voces suenan
	call 00096h		;5b34   ; BIOS RDPSG - Reads value from PSG-register | para dejarlo luego igual
	push af			;5b37
	ld a,009h		;5b38   ; la voz B, callada
	ld e,000h		;5b3a
	call 00093h		;5b3c   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,007h		;5b3f   ; que voces suenan, y cual lleva ruido
	ld e,0bdh		;5b41   ; solo la voz B
	call 00093h		;5b43   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,002h		;5b46   ; con el tono mas agudo posible
	ld e,000h		;5b48   ; asi no es un tono: es un nivel fijo
	call 00093h		;5b4a   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,003h		;5b4d   ; tono de la voz B, parte gruesa
	ld e,000h		;5b4f
	call 00093h		;5b51   ; BIOS WRTPSG - Writes data to PSG-register
	ld hl,08000h		;5b54   ; el banco entero
	ld bc,04000h		;5b57   ; 16 KB
	di			;5b5a
una_muestra:
	ld a,(hl)			;5b5b
	rrca			;5b5c
	rrca			;5b5d
	rrca			;5b5e
	rrca			;5b5f
	and 00fh		;5b60   ; los cuatro bits de arriba
	ld e,a			;5b62
	ld a,009h		;5b63   ; son el volumen de la voz B
	call 00093h		;5b65   ; BIOS WRTPSG - Writes data to PSG-register
	call nada		;5b68   ; lo justo para que dure
	inc de			;5b6b   ; no hace nada: iguala los tiempos de las dos mitades
	dec de			;5b6c
	ld a,b			;5b6d
	or c			;5b6e
	jp la_otra_muestra		;5b6f
la_otra_muestra:
	ld a,(hl)			;5b72
	nop			;5b73   ; le da tiempo al chip de video
	nop			;5b74
	nop			;5b75
	nop			;5b76
	and 00fh		;5b77   ; los cuatro de abajo
	ld e,a			;5b79
	ld a,009h		;5b7a   ; el volumen de la voz B
	call 00093h		;5b7c   ; BIOS WRTPSG - Writes data to PSG-register
	call nada		;5b7f   ; lo justo para que dure
	inc hl			;5b82
	dec bc			;5b83
	ld a,b			;5b84
	or c			;5b85   ; hasta el final del banco
	jp nz,una_muestra		;5b86
	pop af			;5b89   ; las voces, como estaban
	ld e,a			;5b8a
	ld a,007h		;5b8b   ; que voces suenan, y cual lleva ruido
	call 00093h		;5b8d   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,(0f3e0h)		;5b90
	or 020h		;5b93   ; y las interrupciones tambien
	ld b,a			;5b95
	ld c,001h		;5b96
	call 00047h		;5b98   ; BIOS WRTVDP - Writes data in the VDP-register
	ld e,000h		;5b9b
	ld a,009h		;5b9d   ; volumen de la voz B
	call 00093h		;5b9f   ; BIOS WRTPSG - Writes data to PSG-register
	pop hl			;5ba2
	pop de			;5ba3
	pop bc			;5ba4
	pop af			;5ba5
	ei			;5ba6
	ret			;5ba7
nada:
	nop			;5ba8   ; le da tiempo al chip de video
	ret			;5ba9

; ----------------------------------------------------------------------
; ===== LO QUE PASA EN UNA CASILLA =====
; ----------------------------------------------------------------------
que_casilla_es:
	ld hl,05bb8h		;5baa
	ld d,000h		;5bad
	sla a		;5baf   ; dos bytes cada una
	ld e,a			;5bb1
	add hl,de			;5bb2
	ld e,(hl)			;5bb3
	inc hl			;5bb4
	ld d,(hl)			;5bb5
	ex de,hl			;5bb6
	jp (hl)			;5bb7   ; y alla va

; ----------------------------------------------------------------------
; DATOS que_hace_cada_casilla: Dieciseis rutinas
;   0x5bb8..0x5bd8  (32 bytes)
DATA_que_hace_cada_casilla:
	defb 0e2h,05bh,0d8h,05bh,0d9h,05bh,0dah,05bh,0dfh,05bh,0e0h,05bh,0e1h,05bh,0e2h,05bh	; 5bb8  .[.[.[.[.[.[.[.[
	defb 0e3h,05bh,0edh,05bh,0edh,05bh,0edh,05bh,0edh,05bh,0edh,05bh,0edh,05bh,0eeh,05bh	; 5bc8  .[.[.[.[.[.[.[.[

; ======================================================================
; CODIGO 0x5bd8..0x5bea  (18 bytes)
; ======================================================================


que_casilla_es_p1:
	ret			;5bd8
que_casilla_es_p2:
	ret			;5bd9
se_abre_lo_de_enfrente:
	xor a			;5bda   ; a cero
	ld (0e835h),a		;5bdb   ; lo que tiene delante: 0 nada, 1 puerta secreta, 2 muro, 3 puerta
	ret			;5bde
se_abre_lo_de_enfrente_p1:
	ret			;5bdf
se_abre_lo_de_enfrente_p2:
	ret			;5be0
se_abre_lo_de_enfrente_p3:
	ret			;5be1
se_abre_lo_de_enfrente_p4:
	ret			;5be2
se_abre_lo_de_enfrente_p5:
	ld hl,05beah		;5be3   ; "negro"
	ld a,000h		;5be6
	jr $+5		;5be8

; ----------------------------------------------------------------------
; DATOS mensaje_5bea: "くろ"
;   0x5bea..0x5bed  (3 bytes)
DATA_mensaje_5bea:
	defb 0b8h,0dbh,000h	; 5bea

; ======================================================================
; CODIGO 0x5bed..0x5c1a  (45 bytes)
; ======================================================================


se_abre_lo_de_enfrente_p6:
	ret			;5bed
busca_el_sitio:
	ld hl,05c1bh		;5bee   ; ciento doce sitios
uno_de_ellos:
	ld a,(0e82eh)		;5bf1   ; la X
	cp (hl)			;5bf4   ; la X
	jr nz,no_es_la_X		;5bf5
	ld a,(0e82fh)		;5bf7   ; la Y
	inc hl			;5bfa
	cp (hl)			;5bfb   ; la Y
	jr nz,no_es_la_Y		;5bfc
	ld a,(0e831h)		;5bfe   ; y hacia donde mira
	inc hl			;5c01
	ld e,(hl)			;5c02
	inc e			;5c03   ; FFh: se mire adonde se mire
	jr z,ese_es		;5c04
	cp (hl)			;5c06   ; hacia donde mira
	jr nz,no_es_ninguno		;5c07
ese_es:
	inc hl			;5c09
	ld e,(hl)			;5c0a
	inc hl			;5c0b
	ld d,(hl)			;5c0c   ; la rutina de ese sitio
	ex de,hl			;5c0d
	jp (hl)			;5c0e   ; su rutina
no_es_la_X:
	inc hl			;5c0f
no_es_la_Y:
	inc hl			;5c10
no_es_ninguno:
	inc hl			;5c11
	inc hl			;5c12
	inc hl			;5c13
	ld a,(hl)			;5c14
	cp 0ffh		;5c15   ; se acabo la lista
	ret z			;5c17
	jr uno_de_ellos		;5c18

; ----------------------------------------------------------------------
; DATOS ret_suelto
;   0x5c1a..0x5c1b  (1 bytes)
DATA_ret_suelto:
	defb 0c9h	; 5c1a

; ----------------------------------------------------------------------
; DATOS sitios_de_la_ciudad: Ciento doce: X, Y, hacia donde se mira (FFh, da
;   igual) y que rutina
;   0x5c1b..0x5e4c  (561 bytes)
DATA_sitios_de_la_ciudad:
	defb 00ah,002h,000h,04ch,05eh,00bh,002h,000h,04ch,05eh,00bh,000h,002h,071h,073h,00ah	; 5c1b  ...L^...L^...qs.
	defb 000h,002h,071h,073h,00bh,000h,001h,078h,073h,00ah,000h,001h,078h,073h,00bh,000h	; 5c2b  ..qs...xs...xs..
	defb 003h,07fh,073h,00ah,000h,003h,07fh,073h,003h,000h,001h,086h,073h,00eh,000h,001h	; 5c3b  ..s....s....s...
	defb 094h,073h,00eh,00fh,001h,094h,073h,00eh,000h,003h,09bh,073h,00eh,00fh,003h,09bh	; 5c4b  .s....s....s....
	defb 073h,00dh,004h,002h,08dh,073h,00eh,004h,002h,08dh,073h,00eh,000h,000h,0a2h,073h	; 5c5b  s....s....s....s
	defb 00eh,00fh,000h,0a2h,073h,002h,000h,003h,0a2h,073h,002h,00fh,003h,0a2h,073h,00eh	; 5c6b  ....s....s....s.
	defb 000h,002h,0a9h,073h,00eh,00fh,002h,0a9h,073h,002h,000h,001h,0a9h,073h,002h,00fh	; 5c7b  ...s....s....s..
	defb 001h,0a9h,073h,00bh,009h,000h,0b0h,073h,00bh,007h,002h,0b0h,073h,00ah,008h,001h	; 5c8b  ..s....s....s...
	defb 0b0h,073h,00ch,008h,003h,0b0h,073h,00ch,009h,001h,0b1h,073h,00dh,009h,003h,0b1h	; 5c9b  .s....s....s....
	defb 073h,00ah,004h,000h,0b8h,073h,00bh,004h,000h,0b8h,073h,009h,004h,003h,0bfh,073h	; 5cab  s....s....s....s
	defb 00bh,00eh,000h,0cdh,073h,00eh,007h,001h,0dah,073h,00eh,008h,001h,0dah,073h,00fh	; 5cbb  ....s....s....s.
	defb 007h,001h,0e1h,073h,00fh,008h,001h,0e1h,073h,00fh,007h,003h,0d5h,074h,00fh,008h	; 5ccb  ...s....s....t..
	defb 003h,0d5h,074h,004h,000h,003h,0d5h,074h,001h,002h,001h,0d5h,074h,007h,00ah,001h	; 5cdb  ..t....t....t...
	defb 0d5h,074h,007h,00ch,001h,0d5h,074h,002h,006h,000h,0d5h,074h,00fh,007h,002h,0dch	; 5ceb  .t....t....t....
	defb 074h,00fh,008h,002h,0dch,074h,004h,000h,002h,0dch,074h,00fh,007h,000h,0e3h,074h	; 5cfb  t....t....t....t
	defb 00fh,008h,000h,0e3h,074h,004h,000h,000h,0e3h,074h,000h,006h,001h,00eh,077h,000h	; 5d0b  ....t....t....w.
	defb 007h,001h,015h,077h,000h,008h,001h,01ch,077h,000h,009h,001h,023h,077h,001h,009h	; 5d1b  ...w....w...#w..
	defb 001h,0ceh,075h,001h,008h,001h,0ceh,075h,001h,006h,001h,0ceh,075h,001h,007h,001h	; 5d2b  ..u....u....u...
	defb 0eah,074h,002h,002h,003h,02ah,077h,000h,003h,001h,031h,077h,000h,003h,003h,046h	; 5d3b  .t...*w...1w...F
	defb 077h,000h,004h,001h,038h,077h,000h,004h,003h,03fh,077h,001h,00ch,000h,04dh,077h	; 5d4b  w...8w...?w...Mw
	defb 001h,00ch,002h,054h,077h,003h,00ch,000h,05bh,077h,005h,00ch,000h,062h,077h,005h	; 5d5b  ...Tw...[w...bw.
	defb 00ch,002h,069h,077h,008h,00eh,003h,070h,077h,008h,00ch,003h,077h,077h,007h,00ch	; 5d6b  ..iw...pw...ww..
	defb 003h,094h,05eh,008h,00ah,003h,085h,077h,004h,000h,001h,08ch,077h,004h,001h,001h	; 5d7b  ..^....w....w...
	defb 096h,077h,004h,001h,003h,09dh,077h,004h,001h,002h,0a4h,077h,002h,005h,002h,07eh	; 5d8b  .w....w....w...~
	defb 077h,00ah,00ch,003h,0abh,077h,005h,004h,0ffh,0c6h,073h,005h,005h,0ffh,0c6h,073h	; 5d9b  w....w....s....s
	defb 006h,005h,0ffh,0c6h,073h,006h,004h,0ffh,0c6h,073h,006h,003h,0ffh,0c6h,073h,006h	; 5dab  ....s....s....s.
	defb 002h,0ffh,0c6h,073h,006h,001h,0ffh,0c6h,073h,006h,000h,0ffh,0c6h,073h,007h,002h	; 5dbb  ...s....s....s..
	defb 0ffh,0c6h,073h,007h,003h,0ffh,0c6h,073h,007h,004h,0ffh,0c6h,073h,007h,005h,0ffh	; 5dcb  ..s....s....s...
	defb 0c6h,073h,008h,002h,0ffh,0c6h,073h,009h,002h,0ffh,0c6h,073h,009h,001h,0ffh,0c6h	; 5ddb  .s....s....s....
	defb 073h,00bh,001h,002h,0eeh,077h,00ah,001h,002h,0eeh,077h,00bh,003h,000h,0feh,077h	; 5deb  s....w....w....w
	defb 00ah,003h,000h,0feh,077h,00dh,005h,002h,005h,078h,00eh,005h,002h,005h,078h,003h	; 5dfb  ....w....x....x.
	defb 009h,003h,0b0h,077h,001h,00bh,000h,0e1h,068h,001h,00dh,002h,0e1h,06bh,003h,00bh	; 5e0b  ...w....h....k..
	defb 000h,078h,06dh,005h,00bh,000h,091h,06fh,005h,00dh,002h,07bh,071h,005h,000h,001h	; 5e1b  .xm....o...{q...
	defb 0b8h,064h,005h,001h,001h,0cfh,065h,003h,001h,003h,037h,067h,007h,00eh,003h,0bbh	; 5e2b  .d....e...7g....
	defb 060h,003h,000h,0ffh,0b0h,060h,00eh,007h,0ffh,0b0h,060h,00eh,008h,0ffh,0b0h,060h	; 5e3b  `....`....`....`
	defb 0ffh	; 5e4b

; ======================================================================
; CODIGO 0x5e4c..0x5fe2  (406 bytes)
; ======================================================================


entra_en_el_templo:
	ld a,00fh		;5e4c   ; por abajo del todo
	ld (0e82fh),a		;5e4e   ; la Y
	ld a,(0e82eh)		;5e51   ; la X
	sub 00ah		;5e54   ; diez columnas a la izquierda
	ld (0e82eh),a		;5e56   ; la X
al_laberinto:
	ld b,005h		;5e59   ; los cinco
marcalos:
	push bc			;5e5b
	ld a,b			;5e5c
	call ficha_de		;5e5d   ; IX, los datos del numero A
	ld (ix+036h),001h		;5e60   ; estan dentro
	pop bc			;5e64
	djnz marcalos		;5e65
	call salta_al_laberinto		;5e67   ; y aqui se queda hasta que salgan
	ld a,001h		;5e6a   ; el banco 1
	ld (077f8h),a		;5e6c
	ld b,005h		;5e6f   ; los cinco
desmarcalos:
	push bc			;5e71
	ld a,b			;5e72
	call ficha_de		;5e73   ; IX, los datos del numero A
	ld (ix+036h),000h		;5e76   ; estan fuera
	pop bc			;5e7a
	djnz desmarcalos		;5e7b
	ld a,003h		;5e7d   ; delante de la puerta
	ld (0e82fh),a		;5e7f   ; la Y
	ld a,(0e82eh)		;5e82   ; la X
	add a,00ah		;5e85   ; diez columnas a la derecha
	ld (0e82eh),a		;5e87   ; la X
	call marcos		;5e8a   ; las cuatro ventanas
	call pinta_el_grupo		;5e8d   ; nombres, vidas y figuras
	call dibuja_lo_que_ve		;5e90   ; techo, suelo y muros
	ret			;5e93

; ----------------------------------------------------------------------
; ===== LA TIENDA DE PIEDRAS =====
; ----------------------------------------------------------------------
tienda_de_piedras:
	call borra_lo_de_abajo		;5e94   ; limpia el texto y los mensajes
	xor a			;5e97
	call ficha_de		;5e98   ; IX, los datos del numero A
	ld (ix+012h),00eh		;5e9b   ; asi es quien atiende
	call dibuja_al_tendero		;5e9f   ; el tendero, sin nada en las manos
	ld (ix+016h),006h		;5ea2   ; su armadura
	ld (ix+015h),001h		;5ea6   ; su casco
	call dibuja_al_tendero_p1		;5eaa
	ld hl,05fe2h		;5ead   ; Maya Gem Trading Co.
	call escribe_un_mensaje		;5eb0   ; el primer byte es la fila
	call espera_ANY_KEY		;5eb3   ; pone [ANY KEY] y espera una tecla
a_quien_atiende:
	call borra_los_mensajes		;5eb6   ; cinco filas
	ld hl,0600ah		;5eb9   ; "¿Quién vende piedras?"
	call escribe_un_mensaje		;5ebc   ; el primer byte es la fila
	call quien_de_vosotros		;5ebf   ; los nombres del grupo, y escoger uno
	or a			;5ec2
	jp z,sale_de_la_tienda		;5ec3
	call ficha_de		;5ec6   ; IX, los datos del numero A
	ld a,(ix+035h)		;5ec9   ; sus piedras
	or a			;5ecc
	jr nz,a_quien_atiende_p1		;5ecd
	call borra_los_mensajes		;5ecf   ; cinco filas
	ld hl,06a92h		;5ed2
	call escribe_un_mensaje		;5ed5   ; el primer byte es la fila
	push ix		;5ed8
	pop hl			;5eda
	call escribe_hasta_el_cero_2		;5edb   ; lo escribe
	ld hl,06030h		;5ede   ; "…no tiene piedras"
	call escribe_hasta_el_cero_2		;5ee1   ; lo escribe
	call espera_ANY_KEY		;5ee4   ; pone [ANY KEY] y espera una tecla
	jr a_quien_atiende		;5ee7   ; una cifra, del 1 al 5; 0, nadie
a_quien_atiende_p1:
	call borra_los_mensajes		;5ee9   ; cinco filas
	ld hl,06324h		;5eec
	call escribe_un_mensaje		;5eef   ; el primer byte es la fila
	push ix		;5ef2
	pop hl			;5ef4
	call escribe_hasta_el_cero_2		;5ef5   ; lo escribe
	ld hl,06048h		;5ef8   ; "…"
	call escribe_hasta_el_cero_2		;5efb   ; lo escribe
	ld b,000h		;5efe
	ld c,(ix+035h)		;5f00   ; sus piedras
	call escribe_un_numero		;5f03   ; BC, sin ceros delante
	ld hl,0604eh		;5f06   ; "…tiene esas. ¿Cuántas vende?"
	call escribe_hasta_el_cero_2		;5f09   ; lo escribe
	call teclea_un_numero		;5f0c   ; hasta cinco cifras; Z, si ninguna
	jr z,a_quien_atiende		;5f0f   ; una cifra, del 1 al 5; 0, nadie
	ld a,(0e808h)		;5f11   ; el precio, o el numero tecleado
	or a			;5f14
	jp nz,suma_al_banco_p3		;5f15
	ld a,(0e807h)		;5f18   ; el precio, o el numero tecleado
	ld c,a			;5f1b
	ld a,(ix+035h)		;5f1c   ; sus piedras
	sub c			;5f1f
	jp c,suma_al_banco_p3		;5f20
	call borra_los_mensajes		;5f23   ; cinco filas
	ld c,0ffh		;5f26   ; del 0 al 254
	call azar_hasta_C		;5f28   ; A, un azar menor que C
	ld e,a			;5f2b
	ld a,(0e807h)		;5f2c   ; el precio, o el numero tecleado
	call multiplica		;5f2f   ; HL, A por E
	push hl			;5f32
	ld e,0ffh		;5f33
	ld a,(0e807h)		;5f35   ; el precio, o el numero tecleado
	ld (0e8b2h),a		;5f38   ; cual se dibuja, o en que fila esta la flecha
	call multiplica		;5f3b   ; HL, A por E
	pop de			;5f3e
	add hl,de			;5f3f
	push hl			;5f40
	ld hl,0608ch		;5f41   ; "Entonces,"
	call escribe_un_mensaje		;5f44   ; el primer byte es la fila
	pop hl			;5f47
	ld (0e807h),hl		;5f48   ; el precio, o el numero tecleado
	ld a,(0e8b2h)		;5f4b   ; cual se dibuja, o en que fila esta la flecha
	ld c,a			;5f4e
	ld a,(ix+035h)		;5f4f   ; sus piedras
	sub c			;5f52
	ld (ix+035h),a		;5f53   ; sus piedras
	push hl			;5f56
	xor a			;5f57   ; a cero
	ld (0e8b3h),a		;5f58   ; el color de la barra, o en que columna esta la flecha
	ld a,h			;5f5b
	or l			;5f5c
	jr nz,cuenta_las_cifras		;5f5d
	ld a,030h		;5f5f
	call escribe_una_letra		;5f61   ; una letra, donde toque
	jr al_banco		;5f64
cuenta_las_cifras:
	call pasa_de_diez_mil		;5f66   ; se guarda aparte
	jr nc,de_diez_mil_en_diez_mil		;5f69
	ld a,(0e8b3h)		;5f6b   ; el color de la barra, o en que columna esta la flecha
	inc a			;5f6e
	ld (0e8b3h),a		;5f6f   ; el color de la barra, o en que columna esta la flecha
	call menos_diez_mil		;5f72   ; se guarda aparte
	jr cuenta_las_cifras		;5f75
de_diez_mil_en_diez_mil:
	ld a,(0e8b3h)		;5f77   ; el color de la barra, o en que columna esta la flecha
	or a			;5f7a
	jr z,el_resto		;5f7b
	add a,030h		;5f7d   ; en cifra
	call escribe_una_letra		;5f7f   ; una letra, donde toque
el_resto:
	ld bc,(0e807h)		;5f82   ; el precio, o el numero tecleado
	call escribe_un_numero		;5f86   ; BC, sin ceros delante
al_banco:
	ld hl,06095h		;5f89   ; "…G.P. que ingresamos en el banco"
	call escribe_hasta_el_cero_2		;5f8c   ; lo escribe
	pop hl			;5f8f
	ld (0e807h),hl		;5f90   ; el precio, o el numero tecleado
	call pasa_de_diez_mil		;5f93   ; se guarda aparte
	jr nc,suma_al_banco		;5f96
	inc (ix+01fh)		;5f98   ; lo del banco, de diez mil en diez mil
	call menos_diez_mil		;5f9b   ; se guarda aparte
suma_al_banco:
	ld hl,(0e807h)		;5f9e   ; el precio, o el numero tecleado
	ld d,(ix+01eh)		;5fa1   ; lo del banco, byte alto
	ld e,(ix+01dh)		;5fa4   ; lo del banco, byte bajo
	add hl,de			;5fa7
	ld (0e807h),hl		;5fa8   ; el precio, o el numero tecleado
suma_al_banco_p1:
	call pasa_de_diez_mil		;5fab   ; se guarda aparte
	jr nc,suma_al_banco_p2		;5fae
	inc (ix+01fh)		;5fb0   ; lo del banco, de diez mil en diez mil
	call menos_diez_mil		;5fb3   ; se guarda aparte
	jr suma_al_banco_p1		;5fb6
suma_al_banco_p2:
	ld hl,(0e807h)		;5fb8   ; el precio, o el numero tecleado
	ld (ix+01dh),l		;5fbb   ; lo del banco, byte bajo
	ld (ix+01eh),h		;5fbe   ; lo del banco, byte alto
	call espera_ANY_KEY		;5fc1   ; pone [ANY KEY] y espera una tecla
	jp a_quien_atiende		;5fc4   ; una cifra, del 1 al 5; 0, nadie
suma_al_banco_p3:
	call borra_los_mensajes		;5fc7   ; cinco filas
	ld hl,06324h		;5fca
	call escribe_un_mensaje		;5fcd   ; el primer byte es la fila
	push ix		;5fd0
	pop hl			;5fd2
	call escribe_hasta_el_cero_2		;5fd3   ; lo escribe
	ld hl,0606fh		;5fd6   ; "…no tiene tantas piedras"
	call escribe_hasta_el_cero_2		;5fd9   ; lo escribe
	call espera_ANY_KEY		;5fdc   ; pone [ANY KEY] y espera una tecla
	jp a_quien_atiende		;5fdf   ; una cifra, del 1 al 5; 0, nadie

; ----------------------------------------------------------------------
; DATOS mensaje_5fe2: "ここは Maya Gem Trading Co.です。"
;   0x5fe2..0x600a  (40 bytes)
DATA_mensaje_5fe2:
	defb 012h,020h,0bah,0bah,0cah,020h,04dh,061h,079h,061h,020h,047h,065h,06dh,00dh,00dh	; 5fe2  . ... Maya Gem..
	defb 020h,020h,020h,020h,020h,020h,020h,020h,054h,072h,061h,064h,069h,06eh,067h,020h	; 5ff2          Trading 
	defb 043h,06fh,02eh,0c3h,0deh,0bdh,0a1h,000h	; 6002  Co......

; ----------------------------------------------------------------------
; DATOS mensaje_600a: "だれが ほうせきを うりますか ? [N] Nobody"
;   0x600a..0x6030  (38 bytes)
DATA_mensaje_600a:
	defb 012h,020h,0c0h,0deh,0dah,0b6h,0deh,020h,0ceh,0b3h,0beh,0b7h,0a6h,00dh,020h,020h	; 600a  . ..... ......  
	defb 0b3h,0d8h,0cfh,0bdh,0b6h,020h,03fh,00dh,00dh,020h,020h,05bh,04eh,05dh,020h,04eh	; 601a  ..... ?..  [N] N
	defb 06fh,062h,06fh,064h,079h,000h	; 602a

; ----------------------------------------------------------------------
; DATOS mensaje_6030: "さんは ほうせきを もっていません。"
;   0x6030..0x6048  (24 bytes)
DATA_mensaje_6030:
	defb 020h,0bbh,0ddh,0cah,00dh,00dh,020h,020h,020h,0ceh,0b3h,0beh,0b7h,0a6h,020h,0d3h	; 6030   .....   ..... .
	defb 0afh,0c3h,0b2h,0cfh,0beh,0ddh,0a1h,000h	; 6040  ........

; ----------------------------------------------------------------------
; DATOS mensaje_6048: "さんは"
;   0x6048..0x604e  (6 bytes)
DATA_mensaje_6048:
	defb 020h,0bbh,0ddh,0cah,020h,000h	; 6048

; ----------------------------------------------------------------------
; DATOS mensaje_604e: "こ もっています。 いくつ ほうせきを うりますか ?"
;   0x604e..0x606f  (33 bytes)
DATA_mensaje_604e:
	defb 020h,0bah,020h,0d3h,0afh,0c3h,0b2h,0cfh,0bdh,0a1h,00dh,00dh,020h,020h,0b2h,0b8h	; 604e   . .........  ..
	defb 0c2h,020h,0ceh,0b3h,0beh,0b7h,0a6h,020h,0b3h,0d8h,0cfh,0bdh,0b6h,020h,03fh,020h	; 605e  . ..... ..... ? 
	defb 000h	; 606e

; ----------------------------------------------------------------------
; DATOS mensaje_606f: "さんは そんなに ほうせきを もっていません。"
;   0x606f..0x608c  (29 bytes)
DATA_mensaje_606f:
	defb 020h,0bbh,0ddh,0cah,00dh,00dh,020h,020h,020h,0bfh,0ddh,0c5h,0c6h,020h,0ceh,0b3h	; 606f   .....   .... ..
	defb 0beh,0b7h,0a6h,020h,0d3h,0afh,0c3h,0b2h,0cfh,0beh,0ddh,0a1h,000h	; 607f  ... .........

; ----------------------------------------------------------------------
; DATOS mensaje_608c: "それでは"
;   0x608c..0x6095  (9 bytes)
DATA_mensaje_608c:
	defb 012h,020h,0bfh,0dah,0c3h,0deh,0cah,020h,000h	; 608c  . ..... .

; ----------------------------------------------------------------------
; DATOS mensaje_6095: "G.P. ぎんこうに ふりこみます。"
;   0x6095..0x60b0  (27 bytes)
DATA_mensaje_6095:
	defb 047h,02eh,050h,02eh,00dh,00dh,020h,020h,020h,020h,020h,020h,0b7h,0deh,0ddh,0bah	; 6095  G.P...      ....
	defb 0b3h,0c6h,020h,0cch,0d8h,0bah,0d0h,0cfh,0bdh,0a1h,000h	; 60a5  .. ........

; ======================================================================
; CODIGO 0x60b0..0x6291  (481 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL BANCO =====
; ----------------------------------------------------------------------
sale_del_medico_a_la_calle:
	ld a,001h		;60b0
	ld (0e842h),a		;60b2   ; 1, puede venir alguien; 0, en casa del medico
	ret			;60b5
entra_en_casa_del_medico:		; ahi no puede venir nadie
	xor a			;60b6   ; a cero
	ld (0e842h),a		;60b7   ; 1, puede venir alguien; 0, en casa del medico
	ret			;60ba
banco:		; el banco
	call borra_lo_de_abajo		;60bb   ; limpia el texto y los mensajes
	xor a			;60be
	call ficha_de		;60bf   ; IX, los datos del numero A
	ld (ix+012h),012h		;60c2   ; su cabeza
	ld (ix+013h),007h		;60c6   ; su ropa
	call dibuja_al_tendero		;60ca   ; el tendero, sin nada en las manos
	call dibuja_al_tendero_p1		;60cd
	ld hl,06291h		;60d0   ; "Bienvenidos. Soy Tyr Pendragon, cajero de este banco."
	call escribe_un_mensaje		;60d3   ; el primer byte es la fila
	call espera_ANY_KEY		;60d6   ; pone [ANY KEY] y espera una tecla
banco_p1:
	call borra_los_mensajes		;60d9   ; cinco filas
	ld hl,062cdh		;60dc   ; "¿A quién atiendo?"
	call escribe_un_mensaje		;60df   ; el primer byte es la fila
banco_p2:
	call quien_de_vosotros		;60e2   ; los nombres del grupo, y escoger uno
	or a			;60e5
	jp z,sale_de_la_tienda_b		;60e6   ; a la calle
	cp 0ffh		;60e9
	jr z,banco_p2		;60eb
	ld (0e804h),a		;60ed   ; cual del grupo
ingresar_o_sacar:
	call borra_los_mensajes		;60f0   ; cinco filas
	ld hl,062f5h		;60f3   ; "[D] Deposit [W] Withdraw [L] Leave"
	call escribe_un_mensaje		;60f6   ; el primer byte es la fila
ingresar_o_sacar_p1:
	call 00156h		;60f9   ; BIOS KILBUF - Clears keyboard buffer
	call 0009fh		;60fc   ; BIOS CHGET - One character input (waiting)
	cp 06ch		;60ff   ; L: otro
	jr z,banco_p1		;6101
	cp 04ch		;6103   ; ¿"L"?
	jr z,banco_p1		;6105
	cp 064h		;6107   ; D: ingresar
	jr z,ingresar		;6109   ; en el banco
	cp 044h		;610b   ; ¿"D"?
	jr z,ingresar		;610d   ; en el banco
	cp 077h		;610f   ; W: sacar
	jp z,sacar		;6111   ; del banco
	cp 057h		;6114   ; ¿"W"?
	jp z,sacar		;6116   ; del banco
	jr ingresar_o_sacar_p1		;6119
ingresar:
	call borra_los_mensajes		;611b   ; cinco filas
	ld hl,06324h		;611e
	call escribe_un_mensaje		;6121   ; el primer byte es la fila
	ld a,(0e804h)		;6124   ; cual del grupo
	call ficha_de		;6127   ; IX, los datos del numero A
	push ix		;612a
	pop hl			;612c
	call escribe_hasta_el_cero_2		;612d   ; lo escribe
	ld hl,06328h		;6130   ; "Lleva encima"
	call escribe_hasta_el_cero_2		;6133   ; lo escribe
	call escribe_su_dinero		;6136   ; en cinco cifras
	ld hl,06335h		;6139   ; "¿Cuánto quiere ingresar?"
	call escribe_hasta_el_cero_2		;613c   ; lo escribe
	call teclea_un_numero		;613f   ; hasta cinco cifras; Z, si ninguna
	jp z,ingresar_o_sacar		;6142
	call cuenta_el_dinero		;6145   ; HL, lo que le quedaria
	jr c,ingresar		;6148   ; en el banco
	call pasa_de_quince_mil		;614a   ; acarreo, si pasa
	jr c,ingresar		;614d   ; en el banco
	ld l,(ix+020h)		;614f   ; su dinero, byte bajo
	ld h,(ix+021h)		;6152   ; su dinero, byte alto
	ld de,(0e807h)		;6155   ; el precio, o el numero tecleado
	or a			;6159   ; sin acarreo, para restar
	sbc hl,de		;615a
	ld (ix+020h),l		;615c   ; su dinero, byte bajo
	ld (ix+021h),h		;615f   ; su dinero, byte alto
	call pasa_de_diez_mil		;6162   ; se guarda aparte
	jr nc,ingresar_p1		;6165
	inc (ix+01fh)		;6167   ; lo del banco, de diez mil en diez mil
	call menos_diez_mil		;616a   ; se guarda aparte
ingresar_p1:
	ld hl,(0e807h)		;616d   ; el precio, o el numero tecleado
	ld d,(ix+01eh)		;6170   ; lo del banco, byte alto
	ld e,(ix+01dh)		;6173   ; lo del banco, byte bajo
	add hl,de			;6176
	ld (0e807h),hl		;6177   ; el precio, o el numero tecleado
ingresar_p2:
	call pasa_de_diez_mil		;617a   ; se guarda aparte
	jr nc,ingresar_p3		;617d
	inc (ix+01fh)		;617f   ; lo del banco, de diez mil en diez mil
	call menos_diez_mil		;6182   ; se guarda aparte
	jr ingresar_p2		;6185
ingresar_p3:
	ld hl,(0e807h)		;6187   ; el precio, o el numero tecleado
	ld (ix+01dh),l		;618a   ; lo del banco, byte bajo
	ld (ix+01eh),h		;618d   ; lo del banco, byte alto
	jp ingresar_o_sacar		;6190
sacar:
	call borra_los_mensajes		;6193   ; cinco filas
	ld hl,06324h		;6196
	call escribe_un_mensaje		;6199   ; el primer byte es la fila
	ld a,(0e804h)		;619c   ; cual del grupo
	call ficha_de		;619f   ; IX, los datos del numero A
	push ix		;61a2
	pop hl			;61a4
	call escribe_hasta_el_cero_2		;61a5   ; lo escribe
	ld hl,06351h		;61a8   ; "El saldo de … es"
	call escribe_hasta_el_cero_2		;61ab   ; lo escribe
	ld c,(ix+01dh)		;61ae   ; lo del banco, byte bajo
	ld b,(ix+01eh)		;61b1   ; lo del banco, byte alto
	ld a,(ix+01fh)		;61b4   ; lo del banco, de diez mil en diez mil
	or a			;61b7
	jr nz,sacar_p1		;61b8
	call escribe_su_dinero_p1		;61ba
	jr cuanto_saca		;61bd
sacar_p1:
	push bc			;61bf
	ld b,000h		;61c0
	ld c,a			;61c2
	call escribe_un_numero		;61c3   ; BC, sin ceros delante
	pop bc			;61c6
	call diez_miles		;61c7
cuanto_saca:
	ld hl,0635dh		;61ca   ; "¿Cuánto quiere sacar?"
	call escribe_hasta_el_cero_2		;61cd   ; lo escribe
	call teclea_un_numero		;61d0   ; hasta cinco cifras; Z, si ninguna
	jp z,ingresar_o_sacar		;61d3
	ld hl,(0e807h)		;61d6   ; el precio, o el numero tecleado
	ld (0e8b9h),hl		;61d9   ; una ficha suelta: la que se hace, se carga o se guarda
	ld l,(ix+020h)		;61dc   ; su dinero, byte bajo
	ld h,(ix+021h)		;61df   ; su dinero, byte alto
	ld de,(0e807h)		;61e2   ; el precio, o el numero tecleado
	add hl,de			;61e6
	ld de,03a99h		;61e7
	or a			;61ea   ; sin acarreo, para restar
	sbc hl,de		;61eb
	jr nc,sacar		;61ed   ; del banco
	call pasa_de_quince_mil		;61ef   ; acarreo, si pasa
	jr c,sacar		;61f2   ; del banco
	ld hl,(0e807h)		;61f4   ; el precio, o el numero tecleado
	ld de,02710h		;61f7
	or a			;61fa   ; sin acarreo, para restar
	sbc hl,de		;61fb
	jr c,cuanto_saca_p1		;61fd
	ld a,(ix+01fh)		;61ff   ; lo del banco, de diez mil en diez mil
	or a			;6202
	jr z,sacar		;6203   ; del banco
	dec (ix+01fh)		;6205   ; lo del banco, de diez mil en diez mil
	ld (0e807h),hl		;6208   ; el precio, o el numero tecleado
cuanto_saca_p1:
	ld l,(ix+01dh)		;620b   ; lo del banco, byte bajo
	ld h,(ix+01eh)		;620e   ; lo del banco, byte alto
	ld de,(0e807h)		;6211   ; el precio, o el numero tecleado
	or a			;6215   ; sin acarreo, para restar
	sbc hl,de		;6216
	jr nc,resta_del_banco		;6218
	ld a,(ix+01fh)		;621a   ; lo del banco, de diez mil en diez mil
	or a			;621d
	jp z,sacar		;621e   ; del banco
	dec (ix+01fh)		;6221   ; lo del banco, de diez mil en diez mil
	ld l,(ix+01dh)		;6224   ; lo del banco, byte bajo
	ld h,(ix+01eh)		;6227   ; lo del banco, byte alto
	ld de,02710h		;622a
	add hl,de			;622d
	ld de,(0e807h)		;622e   ; el precio, o el numero tecleado
	or a			;6232   ; sin acarreo, para restar
	sbc hl,de		;6233
resta_del_banco:
	ld (ix+01dh),l		;6235   ; lo del banco, byte bajo
	ld (ix+01eh),h		;6238   ; lo del banco, byte alto
	ld hl,(0e8b9h)		;623b   ; una ficha suelta: la que se hace, se carga o se guarda
	ld e,(ix+020h)		;623e   ; su dinero, byte bajo
	ld d,(ix+021h)		;6241   ; su dinero, byte alto
	add hl,de			;6244
	ld (ix+020h),l		;6245   ; su dinero, byte bajo
	ld (ix+021h),h		;6248   ; su dinero, byte alto
	jp ingresar_o_sacar		;624b
diez_miles:
	ld a,001h		;624e
	call cifras_de_BC		;6250
	call escribe_una_letra		;6253   ; una letra, donde toque
	ld hl,0637ah		;6256   ; "G.P."
	call escribe_hasta_el_cero_2		;6259   ; lo escribe
	ret			;625c
escribe_un_numero:		; BC, sin ceros delante
	xor a			;625d
	call cifras_de_BC		;625e
	call una_cifra		;6261   ; una cifra; los ceros de delante, no
	ret			;6264
cifras_de_BC:
	call a_cifras		;6265   ; BC, a cuatro cifras; con acarreo, si pasa de diez mil
	ld c,a			;6268
	ld a,d			;6269
	call una_cifra		;626a   ; una cifra; los ceros de delante, no
	ld a,e			;626d
	call una_cifra		;626e   ; una cifra; los ceros de delante, no
	ld a,h			;6271
	call una_cifra		;6272   ; una cifra; los ceros de delante, no
	ld a,l			;6275
	ret			;6276
una_cifra:		; una cifra; los ceros de delante, no
	ld b,a			;6277
	cp 030h		;6278   ; "0"
	jr nz,una_cifra_p1		;627a
	ld a,c			;627c
	or a			;627d
	jr nz,una_cifra_p2		;627e
	ld b,020h		;6280   ; en blanco
	jr una_cifra_p2		;6282
una_cifra_p1:
	ld c,001h		;6284
una_cifra_p2:
	ld a,b			;6286
	cp 020h		;6287
	ret z			;6289
	call escribe_una_letra		;628a   ; una letra, donde toque
	ret			;628d
sale_de_la_tienda_b:		; a la calle
	jp sale_de_la_tienda		;628e

; ----------------------------------------------------------------------
; DATOS mensaje_6291: "いらっしゃいませ。 わたしは とう ぎんこうの すいとうがかりの Tyr Pendragonです。"
;   0x6291..0x62cd  (60 bytes)
DATA_mensaje_6291:
	defb 012h,020h,020h,0b2h,0d7h,0afh,0bch,0ach,0b2h,0cfh,0beh,0a1h,020h,0dch,0c0h,0bch	; 6291  .  ......... ...
	defb 0cah,020h,0c4h,0b3h,020h,0b7h,0deh,0ddh,0bah,0b3h,0c9h,00dh,00dh,020h,020h,020h	; 62a1  . .. ........   
	defb 0bdh,0b2h,0c4h,0b3h,0b6h,0deh,0b6h,0d8h,0c9h,020h,054h,079h,072h,020h,050h,065h	; 62b1  ......... Tyr Pe
	defb 06eh,064h,072h,061h,067h,06fh,06eh,0c3h,0deh,0bdh,0a1h,000h	; 62c1  ndragon.....

; ----------------------------------------------------------------------
; DATOS mensaje_62cd: "どなたを おてつだい しましょうか ? [N] Nobody"
;   0x62cd..0x62f5  (40 bytes)
DATA_mensaje_62cd:
	defb 012h,020h,0c4h,0deh,0c5h,0c0h,0a6h,020h,0b5h,0c3h,0c2h,0c0h,0deh,0b2h,00dh,020h	; 62cd  . ..... ....... 
	defb 020h,0bch,0cfh,0bch,0aeh,0b3h,0b6h,020h,03fh,00dh,00dh,020h,020h,05bh,04eh,05dh	; 62dd   ...... ?..  [N]
	defb 020h,04eh,06fh,062h,06fh,064h,079h,000h	; 62ed   Nobody.

; ----------------------------------------------------------------------
; DATOS mensaje_62f5: "[D] Deposit [W] Withdraw [L] Leave"
;   0x62f5..0x6324  (47 bytes)
DATA_mensaje_62f5:
	defb 013h,020h,020h,020h,05bh,044h,05dh,020h,044h,065h,070h,06fh,073h,069h,074h,00dh	; 62f5  .   [D] Deposit.
	defb 020h,020h,020h,020h,05bh,057h,05dh,020h,057h,069h,074h,068h,064h,072h,061h,077h	; 6305      [W] Withdraw
	defb 00dh,020h,020h,020h,020h,05bh,04ch,05dh,020h,04ch,065h,061h,076h,065h,000h	; 6315  .    [L] Leave.

; ----------------------------------------------------------------------
; DATOS mensaje_6324: un texto vacio
;   0x6324..0x6328  (4 bytes)
DATA_mensaje_6324:
	defb 012h,020h,020h,000h	; 6324

; ----------------------------------------------------------------------
; DATOS mensaje_6328: "おてもちは"
;   0x6328..0x6335  (13 bytes)
DATA_mensaje_6328:
	defb 0a4h,020h,0b5h,0c3h,0d3h,0c1h,0cah,00dh,00dh,020h,020h,020h,000h	; 6328  . .......   .

; ----------------------------------------------------------------------
; DATOS mensaje_6335: "です。 おいくら ごにゅうきんで ?"
;   0x6335..0x6351  (28 bytes)
DATA_mensaje_6335:
	defb 020h,0c3h,0deh,0bdh,0a1h,00dh,00dh,020h,020h,020h,0b5h,0b2h,0b8h,0d7h,020h,0bah	; 6335   ......   .... .
	defb 0deh,0c6h,0adh,0b3h,0b7h,0ddh,0c3h,0deh,020h,03fh,020h,000h	; 6345  ........ ? .

; ----------------------------------------------------------------------
; DATOS mensaje_6351: "の よきんは"
;   0x6351..0x635d  (12 bytes)
DATA_mensaje_6351:
	defb 0c9h,020h,0d6h,0b7h,0ddh,0cah,00dh,00dh,020h,020h,020h,000h	; 6351  . ......   .

; ----------------------------------------------------------------------
; DATOS mensaje_635d: "です。 おいくら おひきだしですか ?"
;   0x635d..0x637a  (29 bytes)
DATA_mensaje_635d:
	defb 020h,0c3h,0deh,0bdh,0a1h,00dh,00dh,020h,020h,020h,0b5h,0b2h,0b8h,0d7h,020h,0b5h	; 635d   ......   .... .
	defb 0cbh,0b7h,0c0h,0deh,0bch,0c3h,0deh,0bdh,0b6h,020h,03fh,020h,000h	; 636d  ......... ? .

; ----------------------------------------------------------------------
; DATOS mensaje_637a: "G.P."
;   0x637a..0x6380  (6 bytes)
DATA_mensaje_637a:
	defb 020h,047h,02eh,050h,02eh,000h	; 637a

; ======================================================================
; CODIGO 0x6380..0x6577  (503 bytes)
; ======================================================================


pasa_de_quince_mil:		; acarreo, si pasa
	ld hl,03a98h		;6380
	ld de,(0e807h)		;6383   ; el precio, o el numero tecleado
	or a			;6387   ; sin acarreo, para restar
	sbc hl,de		;6388
	ret			;638a
pasa_de_diez_mil:
	ld hl,0270fh		;638b
	ld de,(0e807h)		;638e   ; el precio, o el numero tecleado
	or a			;6392   ; sin acarreo, para restar
	sbc hl,de		;6393
	ret			;6395
menos_diez_mil:
	ld hl,(0e807h)		;6396   ; el precio, o el numero tecleado
	ld de,02710h		;6399
	or a			;639c   ; sin acarreo, para restar
	sbc hl,de		;639d
	ld (0e807h),hl		;639f   ; el precio, o el numero tecleado
	ret			;63a2
escribe_en_hexadecimal:		; a
	push af			;63a3   ; las dos cifras
	push af			;63a4
	rrca			;63a5   ; la cifra de arriba
	rrca			;63a6
	rrca			;63a7
	rrca			;63a8
	call una_cifra_hexadecimal		;63a9   ; la escribe
	pop af			;63ac
	call una_cifra_hexadecimal		;63ad   ; y la de abajo
	pop af			;63b0
	ret			;63b1
una_cifra_hexadecimal:
	and 00fh		;63b2
	add a,090h		;63b4   ; de 0 a 9, o de A a F
	daa			;63b6   ; sin comparar nada
	adc a,040h		;63b7
	daa			;63b9   ; en decimal
	call escribe_una_letra		;63ba   ; una letra, donde toque
	ret			;63bd
teclea_un_numero:		; hasta cinco cifras; Z, si ninguna
	ld hl,0e8b9h		;63be   ; una ficha suelta: la que se hace, se carga o se guarda
	xor a			;63c1   ; a cero
	ld (0e8afh),a		;63c2   ; cuantas letras o cifras lleva
teclea_un_numero_p1:
	push hl			;63c5
	call 00156h		;63c6   ; BIOS KILBUF - Clears keyboard buffer
	call 0009fh		;63c9   ; BIOS CHGET - One character input (waiting)
	pop hl			;63cc
	cp 00dh		;63cd   ; RETURN
	jr z,cifras_a_numero		;63cf
	cp 008h		;63d1   ; borrar
	jr z,borra_una_cifra		;63d3   ; con la de borrar
	cp 07fh		;63d5
	jr z,borra_una_cifra		;63d7   ; con la de borrar
	cp 01dh		;63d9
	jr z,borra_una_cifra		;63db   ; con la de borrar
	cp 030h		;63dd   ; ¿"0"?
	jr c,teclea_un_numero_p1		;63df
	cp 03ah		;63e1   ; ¿":"?
	jr nc,teclea_un_numero_p1		;63e3
	call escribe_una_letra		;63e5   ; una letra, donde toque
	sub 030h		;63e8   ; de la tecla al numero
	ld (hl),a			;63ea
	inc hl			;63eb
	ld a,(0e8afh)		;63ec   ; cuantas letras o cifras lleva
	inc a			;63ef
	ld (0e8afh),a		;63f0   ; cuantas letras o cifras lleva
	cp 005h		;63f3
	jr nz,teclea_un_numero_p1		;63f5
teclea_un_numero_p2:
	call 0009fh		;63f7   ; BIOS CHGET - One character input (waiting)
	cp 00dh		;63fa
	jr z,cifras_a_numero		;63fc
	cp 008h		;63fe
	jr z,borra_una_cifra		;6400   ; con la de borrar
	cp 01dh		;6402
	jr z,borra_una_cifra		;6404   ; con la de borrar
	cp 07fh		;6406
	jr nz,teclea_un_numero_p2		;6408
borra_una_cifra:
	ld a,(0e8afh)		;640a   ; cuantas letras o cifras lleva
	or a			;640d
	jr z,teclea_un_numero_p1		;640e
	dec a			;6410
	ld (0e8afh),a		;6411   ; cuantas letras o cifras lleva
	push hl			;6414
	call borra_una_letra		;6415
	pop hl			;6418
	dec hl			;6419
	jr teclea_un_numero_p1		;641a
cifras_a_numero:
	ld a,(0e8afh)		;641c   ; cuantas letras o cifras lleva
	or a			;641f
	ret z			;6420
	dec hl			;6421
	ld bc,00000h		;6422
	ld c,(hl)			;6425
	dec a			;6426
	ld (0e8afh),a		;6427   ; cuantas letras o cifras lleva
	jr z,cifras_a_numero_p1		;642a
	dec hl			;642c
	ld a,(hl)			;642d
	rrca			;642e
	rrca			;642f
	rrca			;6430
	rrca			;6431
	or c			;6432
	ld c,a			;6433
	ld a,(0e8afh)		;6434   ; cuantas letras o cifras lleva
	dec a			;6437
	jr z,cifras_a_numero_p1		;6438
	dec hl			;643a
	ld b,(hl)			;643b
	dec a			;643c
	ld (0e8afh),a		;643d   ; cuantas letras o cifras lleva
	jr z,cifras_a_numero_p1		;6440
	dec hl			;6442
	ld a,(hl)			;6443
	rrca			;6444
	rrca			;6445
	rrca			;6446
	rrca			;6447
	or b			;6448
	ld b,a			;6449
	ld a,(0e8afh)		;644a   ; cuantas letras o cifras lleva
	dec a			;644d
	jr z,cifras_a_numero_p1		;644e
	dec hl			;6450
	ld a,(hl)			;6451
	cp 001h		;6452
	jr z,cifras_a_numero_p2		;6454
	ld hl,0ffffh		;6456
	ld (0e807h),hl		;6459   ; el precio, o el numero tecleado
	ld a,001h		;645c
	or a			;645e
	ret			;645f
cifras_a_numero_p1:
	call decimal_a_binario		;6460
	ld (0e807h),hl		;6463   ; el precio, o el numero tecleado
	ld a,001h		;6466
	or a			;6468
	ret			;6469
cifras_a_numero_p2:
	call decimal_a_binario		;646a
	ld de,02710h		;646d   ; fila 39, punto 16
	add hl,de			;6470
	ld (0e807h),hl		;6471   ; el precio, o el numero tecleado
	ld a,001h		;6474
	or a			;6476
	ret			;6477
decimal_a_binario:
	push bc			;6478
	push de			;6479
	push af			;647a
	ld hl,00000h		;647b
	ld a,002h		;647e   ; dos bytes
	scf			;6480
decimal_a_binario_p1:
	push af			;6481
	ld a,b			;6482
	jr nc,decimal_a_binario_p2		;6483
	rrca			;6485   ; la cifra alta, abajo
	rrca			;6486
	rrca			;6487
	rrca			;6488
decimal_a_binario_p2:
	and 00fh		;6489   ; una cifra
	jr nz,decimal_a_binario_p3		;648b
	or h			;648d
	or l			;648e
	jr z,decimal_a_binario_p5		;648f
	xor a			;6491
	jr decimal_a_binario_p4		;6492
decimal_a_binario_p3:
	cp 00ah		;6494
	jr nc,decimal_a_binario_p6		;6496
decimal_a_binario_p4:
	ld d,h			;6498
	ld e,l			;6499
	add hl,hl			;649a   ; HL por diez, mas la cifra
	add hl,hl			;649b
	add hl,de			;649c
	add hl,hl			;649d   ; por 2
	add a,l			;649e
	ld l,a			;649f
	ld a,h			;64a0
	adc a,000h		;64a1
	ld h,a			;64a3
decimal_a_binario_p5:
	pop af			;64a4
	ccf			;64a5   ; una cifra y la otra
	jr nc,decimal_a_binario_p1		;64a6
	ld b,c			;64a8   ; el otro byte
	dec a			;64a9
	jr nz,decimal_a_binario_p1		;64aa
	pop af			;64ac
	scf			;64ad
	ccf			;64ae
	pop de			;64af
	pop bc			;64b0
	ret			;64b1
decimal_a_binario_p6:
	pop af			;64b2
	pop af			;64b3
	scf			;64b4   ; no era una cifra
	pop de			;64b5
	pop bc			;64b6
	ret			;64b7
decimal_a_binario_p7:
	call borra_lo_de_abajo		;64b8   ; limpia el texto y los mensajes
	xor a			;64bb
	call ficha_de		;64bc   ; IX, los datos del numero A
	ld (ix+012h),00eh		;64bf   ; su cabeza
	call dibuja_al_tendero		;64c3   ; el tendero, sin nada en las manos
	ld (ix+016h),007h		;64c6   ; su armadura
	call dibuja_al_tendero_p1		;64ca
	ld hl,06577h		;64cd   ; "Soy la doctora Slea. A ver, a ver, que os miro."
	call escribe_un_mensaje		;64d0   ; el primer byte es la fila
	call espera_ANY_KEY		;64d3   ; pone [ANY KEY] y espera una tecla
	call dinero_a_la_vista		;64d6   ; el dinero de cada uno, en la vista
	ld a,(0e8b4h)		;64d9   ; cuantos son en el grupo
	ld b,a			;64dc
cura_a_uno:
	push bc			;64dd
	ld a,(0e8b4h)		;64de   ; cuantos son en el grupo
	inc a			;64e1
	sub b			;64e2   ; del primero al ultimo
	ld (0e804h),a		;64e3   ; cual del grupo
	call ficha_de		;64e6   ; IX, los datos del numero A
	ld a,(ix+020h)		;64e9   ; su dinero, byte bajo
	or (ix+021h)		;64ec   ; su dinero, byte alto
	jr z,cura_a_uno_p2		;64ef
	ld a,(ix+00dh)		;64f1   ; su vida, entera
	sub (ix+00ch)		;64f4   ; su vida
	jr z,cura_a_uno_p2		;64f7
	ld (0e8b2h),a		;64f9   ; cual se dibuja, o en que fila esta la flecha
	ld e,a			;64fc
	ld d,000h		;64fd
	ld a,(ix+01bh)		;64ff   ; cada punto cuesta su nivel, mas uno
	inc a			;6502
	ld b,a			;6503
	ld hl,00000h		;6504
cura_a_uno_p1:
	add hl,de			;6507
	djnz cura_a_uno_p1		;6508
	ld (0e807h),hl		;650a   ; el precio, o el numero tecleado
	call lo_que_pueda_pagar		;650d
	call borra_los_mensajes		;6510   ; cinco filas
	ld hl,065a7h		;6513
	call escribe_un_mensaje		;6516   ; el primer byte es la fila
	push ix		;6519
	pop hl			;651b
	call escribe_hasta_el_cero_2		;651c   ; lo escribe
	ld hl,065aah		;651f   ; "La cura cuesta"
	call escribe_hasta_el_cero_2		;6522   ; lo escribe
	ld bc,(0e807h)		;6525   ; el precio, o el numero tecleado
	call escribe_su_dinero_p1		;6529
	ld hl,065b3h		;652c   ; "¿Le parece bien?"
	call escribe_hasta_el_cero_2		;652f   ; lo escribe
	call si_o_no		;6532   ; Z, si
	jr nz,cura_a_uno_p2		;6535
	ld a,(0e8b2h)		;6537   ; cual se dibuja, o en que fila esta la flecha
	add a,(ix+00ch)		;653a   ; su vida
	ld (ix+00ch),a		;653d   ; su vida
	call paga		;6540   ; le quita el precio y ensena lo que queda
	call pinta_el_grupo		;6543   ; nombres, vidas y figuras
	call dinero_a_la_vista		;6546   ; el dinero de cada uno, en la vista
cura_a_uno_p2:
	pop bc			;6549
	djnz cura_a_uno		;654a
	jp sale_de_la_tienda		;654c
lo_que_pueda_pagar:
	ld l,(ix+020h)		;654f   ; su dinero, byte bajo
	ld h,(ix+021h)		;6552   ; su dinero, byte alto
	ld de,(0e807h)		;6555   ; el precio, o el numero tecleado
	or a			;6559   ; sin acarreo, para restar
	sbc hl,de		;655a
	ret nc			;655c
	ld l,(ix+020h)		;655d   ; su dinero, byte bajo
	ld h,(ix+021h)		;6560   ; su dinero, byte alto
	ld (0e807h),hl		;6563   ; el precio, o el numero tecleado
	ld e,(ix+01bh)		;6566   ; su nivel de guerrero
	inc e			;6569
	ld d,000h		;656a
	xor a			;656c
lo_que_pueda_pagar_p1:
	inc a			;656d
	or a			;656e   ; sin acarreo, para restar
	sbc hl,de		;656f
	jr nc,lo_que_pueda_pagar_p1		;6571
	ld (0e8b2h),a		;6573   ; cual se dibuja, o en que fila esta la flecha
	ret			;6576

; ----------------------------------------------------------------------
; DATOS mensaje_6577: "わたしは Slea<A4>いしゃです。 どれどれ しんさつして あげましょう。"
;   0x6577..0x65a7  (48 bytes)
DATA_mensaje_6577:
	defb 012h,020h,020h,0dch,0c0h,0bch,0cah,020h,053h,06ch,065h,061h,0a4h,0b2h,0bch,0ach	; 6577  .  .... Slea....
	defb 0c3h,0deh,0bdh,0a1h,00dh,00dh,020h,020h,020h,0c4h,0deh,0dah,0c4h,0deh,0dah,020h	; 6587  ......   ...... 
	defb 0bch,0ddh,0bbh,0c2h,0bch,0c3h,020h,0b1h,0b9h,0deh,0cfh,0bch,0aeh,0b3h,0a1h,000h	; 6597  ...... .........

; ----------------------------------------------------------------------
; DATOS mensaje_65a7: Un texto corto: fila, huecos o signos
;   0x65a7..0x65aa  (3 bytes)
DATA_mensaje_65a7:
	defb 013h,020h,000h	; 65a7

; ----------------------------------------------------------------------
; DATOS mensaje_65aa: "ちりょうには"
;   0x65aa..0x65b3  (9 bytes)
DATA_mensaje_65aa:
	defb 020h,0c1h,0d8h,0aeh,0b3h,0c6h,0cah,020h,000h	; 65aa   ...... .

; ----------------------------------------------------------------------
; DATOS mensaje_65b3: "かかりますが よろしいですか? [Y/N]"
;   0x65b3..0x65cf  (28 bytes)
DATA_mensaje_65b3:
	defb 00dh,00dh,020h,020h,0b6h,0b6h,0d8h,0cfh,0bdh,0b6h,0deh,020h,0d6h,0dbh,0bch,0b2h	; 65b3  ..  ....... ....
	defb 0c3h,0deh,0bdh,0b6h,03fh,020h,05bh,059h,02fh,04eh,05dh,000h	; 65c3  ....? [Y/N].

; ======================================================================
; CODIGO 0x65cf..0x669a  (203 bytes)
; ======================================================================


examen:		; Slea dice los numeros, que no se ven en otro sitio
	call borra_lo_de_abajo		;65cf   ; limpia el texto y los mensajes
	xor a			;65d2
	call ficha_de		;65d3   ; IX, los datos del numero A
	ld (ix+012h),00dh		;65d6   ; su cabeza
	call dibuja_al_tendero		;65da   ; el tendero, sin nada en las manos
	ld (ix+016h),007h		;65dd   ; su armadura
	call dibuja_al_tendero_p1		;65e1
	ld hl,0669ah		;65e4   ; "Soy la doctora Slea."
	call escribe_un_mensaje		;65e7   ; el primer byte es la fila
	call espera_ANY_KEY		;65ea   ; pone [ANY KEY] y espera una tecla
	call borra_los_mensajes		;65ed   ; cinco filas
	call dinero_a_la_vista		;65f0   ; el dinero de cada uno, en la vista
	ld a,(0e8b4h)		;65f3   ; cuantos son en el grupo
	ld b,a			;65f6
examen_p1:
	ld hl,066b3h		;65f7   ; "¿A quién examino?"
	call escribe_un_mensaje		;65fa   ; el primer byte es la fila
examen_p2:
	call elige_comprador		;65fd   ; A, del 1 al 5; 6 se va; FFh, otra cosa
	cp 006h		;6600
	jr z,sale_del_examen		;6602
	cp 0ffh		;6604
	jr z,examen_p2		;6606
	ld (0e804h),a		;6608   ; cual del grupo
	call borra_los_mensajes		;660b   ; cinco filas
	ld a,(0e804h)		;660e   ; cual del grupo
	call ficha_de		;6611   ; IX, los datos del numero A
	ld a,(ix+01bh)		;6614   ; su nivel de guerrero
	ld l,a			;6617
	ld h,000h		;6618
	add hl,hl			;661a   ; dieciseis monedas por nivel
	add hl,hl			;661b
	add hl,hl			;661c
	add hl,hl			;661d
	ld (0e807h),hl		;661e   ; el precio, o el numero tecleado
	ld hl,066d6h		;6621
	call escribe_un_mensaje		;6624   ; el primer byte es la fila
	push ix		;6627
	pop hl			;6629
	call escribe_hasta_el_cero_2		;662a   ; lo escribe
	ld hl,066dah		;662d   ; "El examen cuesta"
	call escribe_hasta_el_cero_2		;6630   ; lo escribe
	ld bc,(0e807h)		;6633   ; el precio, o el numero tecleado
	call escribe_su_dinero_p1		;6637
	ld hl,066e1h		;663a   ; "¿Le parece bien?"
	call escribe_hasta_el_cero_2		;663d   ; lo escribe
	call si_o_no		;6640   ; Z, si
	jr nz,otro_examen		;6643
	call borra_los_mensajes		;6645   ; cinco filas
	call cuenta_el_dinero		;6648   ; HL, lo que le quedaria
	jr c,sin_dinero		;664b   ; no le llega
	ld hl,06701h		;664d   ; "LVL ="
	ld a,(ix+01bh)		;6650   ; su nivel de guerrero
	call letrero_y_numero		;6653   ; del articulo
	ld hl,0670bh		;6656   ; "LIFE="
	ld a,(ix+00dh)		;6659   ; su vida, entera
	call letrero_y_numero		;665c   ; del articulo
	ld hl,06715h		;665f   ; "STR ="
	ld a,(ix+00fh)		;6662   ; su fuerza
	call letrero_y_numero		;6665   ; del articulo
	ld hl,0671fh		;6668   ; "DEX ="
	ld a,(ix+00eh)		;666b   ; su destreza
	call letrero_y_numero		;666e   ; del articulo
	call paga		;6671   ; le quita el precio y ensena lo que queda
	call espera_ANY_KEY		;6674   ; pone [ANY KEY] y espera una tecla
otro_examen:
	call borra_los_mensajes		;6677   ; cinco filas
	jp examen_p1		;667a
sale_del_examen:
	jp sale_de_la_tienda		;667d
sin_dinero:		; no le llega
	call borra_los_mensajes		;6680   ; cinco filas
	ld hl,06a92h		;6683
	call escribe_un_mensaje		;6686   ; el primer byte es la fila
	push ix		;6689
	pop hl			;668b
	call escribe_hasta_el_cero_2		;668c   ; lo escribe
	ld hl,06a96h		;668f   ; "…no tiene bastante dinero"
	call escribe_hasta_el_cero_2		;6692   ; lo escribe
	call espera_ANY_KEY		;6695   ; pone [ANY KEY] y espera una tecla
	jr otro_examen		;6698

; ----------------------------------------------------------------------
; DATOS mensaje_669a: "わたしは Slea という いしゃです。"
;   0x669a..0x66b3  (25 bytes)
DATA_mensaje_669a:
	defb 013h,020h,020h,0dch,0c0h,0bch,0cah,020h,053h,06ch,065h,061h,020h,0c4h,0b2h,0b3h	; 669a  .  .... Slea ...
	defb 020h,0b2h,0bch,0ach,0c3h,0deh,0bdh,0a1h,000h	; 66aa   ........

; ----------------------------------------------------------------------
; DATOS mensaje_66b3: "だれを みて あげましょうか? [L] Leave"
;   0x66b3..0x66d6  (35 bytes)
DATA_mensaje_66b3:
	defb 013h,020h,020h,0c0h,0deh,0dah,0a6h,020h,0d0h,0c3h,020h,0b1h,0b9h,0deh,0cfh,0bch	; 66b3  .  .... .. .....
	defb 0aeh,0b3h,0b6h,03fh,00dh,00dh,020h,020h,020h,05bh,04ch,05dh,020h,04ch,065h,061h	; 66c3  ...?..   [L] Lea
	defb 076h,065h,000h	; 66d3

; ----------------------------------------------------------------------
; DATOS mensaje_66d6: un texto vacio
;   0x66d6..0x66da  (4 bytes)
DATA_mensaje_66d6:
	defb 013h,020h,020h,000h	; 66d6

; ----------------------------------------------------------------------
; DATOS mensaje_66da: "けんさには"
;   0x66da..0x66e1  (7 bytes)
DATA_mensaje_66da:
	defb 020h,0b9h,0ddh,0bbh,0c6h,0cah,000h	; 66da

; ----------------------------------------------------------------------
; DATOS mensaje_66e1: "ひつようですが よろしいですか ? [Y/N]"
;   0x66e1..0x6701  (32 bytes)
DATA_mensaje_66e1:
	defb 00dh,00dh,020h,020h,020h,0cbh,0c2h,0d6h,0b3h,0c3h,0deh,0bdh,0b6h,0deh,020h,0d6h	; 66e1  ..   ......... .
	defb 0dbh,0bch,0b2h,0c3h,0deh,0bdh,0b6h,020h,03fh,020h,05bh,059h,02fh,04eh,05dh,000h	; 66f1  ....... ? [Y/N].

; ----------------------------------------------------------------------
; DATOS mensaje_6701: "LVL ="
;   0x6701..0x670b  (10 bytes)
DATA_mensaje_6701:
	defb 013h,020h,020h,020h,04ch,056h,04ch,020h,03dh,000h	; 6701  .   LVL =.

; ----------------------------------------------------------------------
; DATOS mensaje_670b: "LIFE="
;   0x670b..0x6715  (10 bytes)
DATA_mensaje_670b:
	defb 014h,020h,020h,020h,04ch,049h,046h,045h,03dh,000h	; 670b  .   LIFE=.

; ----------------------------------------------------------------------
; DATOS mensaje_6715: "STR ="
;   0x6715..0x671f  (10 bytes)
DATA_mensaje_6715:
	defb 015h,020h,020h,020h,053h,054h,052h,020h,03dh,000h	; 6715  .   STR =.

; ----------------------------------------------------------------------
; DATOS mensaje_671f: "DEX ="
;   0x671f..0x6729  (10 bytes)
DATA_mensaje_671f:
	defb 016h,020h,020h,020h,044h,045h,058h,020h,03dh,000h	; 671f  .   DEX =.

; ======================================================================
; CODIGO 0x6729..0x6846  (285 bytes)
; ======================================================================


letrero_y_numero:
	push af			;6729
	call escribe_un_mensaje		;672a   ; el primer byte es la fila
	pop af			;672d
numero_de_un_byte:
	push bc			;672e
	ld c,a			;672f
	ld b,000h		;6730
	call escribe_un_numero		;6732   ; BC, sin ceros delante
	pop bc			;6735
	ret			;6736
botica:		; Pandora: frascos y pocimas
	call borra_lo_de_abajo		;6737   ; limpia el texto y los mensajes
	xor a			;673a
	call ficha_de		;673b   ; IX, los datos del numero A
	ld (ix+012h),000h		;673e   ; su cabeza
	call dibuja_al_tendero		;6742   ; el tendero, sin nada en las manos
	ld (ix+016h),007h		;6745   ; su armadura
	call dibuja_al_tendero_p1		;6749
	ld hl,06846h		;674c   ; "Bienvenidos. Soy Pandora, la boticaria. Tengo pociones y frascos para llevarlas."
	call saluda		;674f   ; el saludo, y espera
botica_p1:
	ld b,002h		;6752
un_articulo_de_botica:		; sigue ensenando
	push bc			;6754
	ld a,b			;6755
	ld (0e806h),a		;6756   ; que articulo
	call borra_el_mostrador		;6759   ; limpia el nombre del articulo
	ld hl,06a2ah		;675c
	call escribe_un_mensaje		;675f   ; el primer byte es la fila
	ld de,068c1h		;6762
	pop bc			;6765
	push bc			;6766
	ld a,b			;6767
	call busca_el_articulo		;6768   ; DE, el numero A de la lista
	ld a,(de)			;676b
	ld (0e807h),a		;676c   ; el precio, o el numero tecleado
	inc de			;676f
	ld a,(de)			;6770
	ld (0e808h),a		;6771   ; el precio, o el numero tecleado
	inc de			;6774
	ex de,hl			;6775
	call escribe_hasta_el_cero_2		;6776   ; lo escribe
	ld hl,06a2dh		;6779   ; "¿Quién lo compra?"
	call escribe_hasta_el_cero_2		;677c   ; lo escribe
	call elige_comprador		;677f   ; A, del 1 al 5; 6 se va; FFh, otra cosa
	pop bc			;6782
	cp 006h		;6783
	jp z,compra_la_pocima_p4		;6785
	cp 0ffh		;6788
	jr nz,un_articulo_de_botica_p1		;678a
	djnz un_articulo_de_botica		;678c
	jr botica_p1		;678e
un_articulo_de_botica_p1:
	ld (0e804h),a		;6790   ; cual del grupo
	call le_llega		;6793   ; acarreo, si no tiene bastante
	jr c,un_articulo_de_botica		;6796   ; sigue ensenando
	call quien_lo_va_a_llevar		;6798   ; A, quien se lo pone
	ld a,(0e805h)		;679b   ; quien se lo queda
	cp 006h		;679e
	jp z,compra_la_pocima_p4		;67a0
	cp 0ffh		;67a3
	jr z,un_articulo_de_botica		;67a5   ; sigue ensenando
	call ficha_de		;67a7   ; IX, los datos del numero A
	ld a,(0e806h)		;67aa   ; que articulo
	cp 001h		;67ad
	jr z,compra_la_pocima		;67af
	ld a,(ix+024h)		;67b1   ; sin frasco no hay pocima
	or a			;67b4
	jr z,compra_el_frasco		;67b5
	push bc			;67b7
	call borra_los_mensajes		;67b8   ; cinco filas
	ld hl,06882h		;67bb
	call escribe_un_mensaje		;67be   ; el primer byte es la fila
	push ix		;67c1
	pop hl			;67c3
	call escribe_hasta_el_cero_2		;67c4   ; lo escribe
	ld hl,06896h		;67c7   ; "…ya tiene un frasco"
	call escribe_hasta_el_cero_2		;67ca   ; lo escribe
	call espera_ANY_KEY		;67cd   ; pone [ANY KEY] y espera una tecla
	call borra_los_mensajes		;67d0   ; cinco filas
	ld hl,06a49h		;67d3   ; "[ANY KEY] Next Item [L] Leave"
	call escribe_un_mensaje		;67d6   ; el primer byte es la fila
	pop bc			;67d9
	jp un_articulo_de_botica		;67da   ; sigue ensenando
compra_el_frasco:
	ld (ix+024h),001h		;67dd   ; sus pocimas: 0, ni frasco
	jr compra_la_pocima_p3		;67e1
compra_la_pocima:
	ld a,(ix+024h)		;67e3   ; sus pocimas: 0, ni frasco
	or a			;67e6
	jr nz,compra_la_pocima_p1		;67e7
	push bc			;67e9
	call borra_los_mensajes		;67ea   ; cinco filas
	ld hl,06882h		;67ed
	call escribe_un_mensaje		;67f0   ; el primer byte es la fila
	push ix		;67f3
	pop hl			;67f5
	call escribe_hasta_el_cero_2		;67f6   ; lo escribe
	ld hl,06886h		;67f9   ; "…no tiene frasco"
	call escribe_hasta_el_cero_2		;67fc   ; lo escribe
	call espera_ANY_KEY		;67ff   ; pone [ANY KEY] y espera una tecla
	call borra_los_mensajes		;6802   ; cinco filas
	ld hl,06a49h		;6805   ; "[ANY KEY] Next Item [L] Leave"
	call escribe_un_mensaje		;6808   ; el primer byte es la fila
	pop bc			;680b
	jp un_articulo_de_botica		;680c   ; sigue ensenando
compra_la_pocima_p1:
	cp 006h		;680f   ; cinco pocimas es lo mas
	jr nz,compra_la_pocima_p2		;6811
	push bc			;6813
	call borra_los_mensajes		;6814   ; cinco filas
	ld hl,06882h		;6817
	call escribe_un_mensaje		;681a   ; el primer byte es la fila
	push ix		;681d
	pop hl			;681f
	call escribe_hasta_el_cero_2		;6820   ; lo escribe
	ld hl,068afh		;6823   ; "En el frasco de … ya no cabe más"
	call escribe_hasta_el_cero_2		;6826   ; lo escribe
	call espera_ANY_KEY		;6829   ; pone [ANY KEY] y espera una tecla
	call borra_los_mensajes		;682c   ; cinco filas
	ld hl,06a49h		;682f   ; "[ANY KEY] Next Item [L] Leave"
	call escribe_un_mensaje		;6832   ; el primer byte es la fila
	pop bc			;6835
	jp un_articulo_de_botica		;6836   ; sigue ensenando
compra_la_pocima_p2:
	inc a			;6839
	ld (ix+024h),a		;683a   ; sus pocimas: 0, ni frasco
compra_la_pocima_p3:
	call paga		;683d   ; le quita el precio y ensena lo que queda
	jp un_articulo_de_botica		;6840   ; sigue ensenando
compra_la_pocima_p4:
	jp sale_de_la_tienda		;6843

; ----------------------------------------------------------------------
; DATOS mensaje_6846: "いらっしゃいませ。 わたし Pandora やくざいしよ。 くすりと その ようきを おいてます。"
;   0x6846..0x6882  (60 bytes)
DATA_mensaje_6846:
	defb 012h,020h,020h,0b2h,0d7h,0afh,0bch,0ach,0b2h,0cfh,0beh,0a1h,020h,0dch,0c0h,0bch	; 6846  .  ......... ...
	defb 020h,050h,061h,06eh,064h,06fh,072h,061h,00dh,020h,020h,020h,0d4h,0b8h,0bbh,0deh	; 6856   Pandora.   ....
	defb 0b2h,0bch,0d6h,0a1h,00dh,020h,020h,020h,0b8h,0bdh,0d8h,0c4h,020h,0bfh,0c9h,020h	; 6866  .....   .... .. 
	defb 0d6h,0b3h,0b7h,0a6h,020h,0b5h,0b2h,0c3h,0cfh,0bdh,0a1h,000h	; 6876  .... .......

; ----------------------------------------------------------------------
; DATOS mensaje_6882: un texto vacio
;   0x6882..0x6886  (4 bytes)
DATA_mensaje_6882:
	defb 013h,020h,020h,000h	; 6882

; ----------------------------------------------------------------------
; DATOS mensaje_6886: "は ようきを もっていません。"
;   0x6886..0x6896  (16 bytes)
DATA_mensaje_6886:
	defb 0cah,020h,0d6h,0b3h,0b7h,0a6h,020h,0d3h,0afh,0c3h,0b2h,0cfh,0beh,0ddh,0a1h,000h	; 6886  . .... .........

; ----------------------------------------------------------------------
; DATOS mensaje_6896: "は すでに ようきを もっています。"
;   0x6896..0x68af  (25 bytes)
DATA_mensaje_6896:
	defb 0cah,020h,00dh,00dh,020h,020h,020h,0bdh,0c3h,0deh,0c6h,020h,0d6h,0b3h,0b7h,0a6h	; 6896  . ..   .... ....
	defb 020h,0d3h,0afh,0c3h,0b2h,0cfh,0bdh,0a1h,000h	; 68a6   ........

; ----------------------------------------------------------------------
; DATOS mensaje_68af: "の ようきには もうはいりません。"
;   0x68af..0x68c1  (18 bytes)
DATA_mensaje_68af:
	defb 0c9h,020h,0d6h,0b3h,0b7h,0c6h,0cah,020h,0d3h,0b3h,0cah,0b2h,0d8h,0cfh,0beh,0ddh	; 68af  . ..... ........
	defb 0a1h,000h	; 68bf

; ----------------------------------------------------------------------
; DATOS precio_68c1: Lo que cuesta, y antes, un separador
;   0x68c1..0x68c3  (2 bytes)
DATA_precio_68c1:
	defb 037h,000h	; 68c1

; ----------------------------------------------------------------------
; DATOS mensaje_68c3: "くすりは 55 G.P."
;   0x68c3..0x68d0  (13 bytes)
DATA_mensaje_68c3:
	defb 0b8h,0bdh,0d8h,0cah,020h,035h,035h,020h,047h,02eh,050h,02eh,000h	; 68c3  .... 55 G.P..

; ----------------------------------------------------------------------
; DATOS precio_68d0: Lo que cuesta, y antes, un separador
;   0x68d0..0x68d3  (3 bytes)
DATA_precio_68d0:
	defb 001h,023h,000h	; 68d0

; ----------------------------------------------------------------------
; DATOS mensaje_68d3: "ようきは 35 G.P."
;   0x68d3..0x68e0  (13 bytes)
DATA_mensaje_68d3:
	defb 0d6h,0b3h,0b7h,0cah,020h,033h,035h,020h,047h,02eh,050h,02eh,000h	; 68d3  .... 35 G.P..

; ----------------------------------------------------------------------
; DATOS mensaje_68e0: Un texto corto: fila, huecos o signos
;   0x68e0..0x68e1  (1 bytes)
DATA_mensaje_68e0:
	defb 001h	; 68e0

; ======================================================================
; CODIGO 0x68e1..0x6981  (160 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LAS TIENDAS =====
; ----------------------------------------------------------------------
armeria:		; Blick Armstrong: armaduras
	call borra_lo_de_abajo		;68e1   ; limpia el texto y los mensajes
	xor a			;68e4
	call ficha_de		;68e5   ; IX, los datos del numero A
	ld (ix+012h),000h		;68e8   ; su cabeza
	ld (ix+013h),000h		;68ec   ; su ropa
	call dibuja_al_tendero		;68f0   ; el tendero, sin nada en las manos
	ld hl,069f6h		;68f3   ; "Bienvenidos. Me llamo Blick Armstrong."
	call saluda		;68f6   ; el saludo, y espera
armeria_p1:
	ld b,005h		;68f9
una_armadura:
	push bc			;68fb
	xor a			;68fc
	call ficha_de		;68fd   ; IX, los datos del numero A
	pop bc			;6900
	push bc			;6901
	ld a,006h		;6902
	sub b			;6904
	ld (ix+016h),a		;6905   ; su armadura
	ld (0e806h),a		;6908   ; que articulo
	call borra_el_mostrador		;690b   ; limpia el nombre del articulo
	ld de,06981h		;690e
	call ensena_el_articulo		;6911   ; nombre y precio
	call elige_comprador		;6914   ; A, del 1 al 5; 6 se va; FFh, otra cosa
	pop bc			;6917
	cp 006h		;6918
	jr z,una_armadura_p2		;691a
	cp 0ffh		;691c
	jr nz,una_armadura_p1		;691e
	djnz una_armadura		;6920
	jr armeria_p1		;6922
una_armadura_p1:
	ld (0e804h),a		;6924   ; cual del grupo
	call le_llega		;6927   ; acarreo, si no tiene bastante
	jr c,una_armadura		;692a
	call quien_lo_va_a_llevar		;692c   ; A, quien se lo pone
	ld a,(0e805h)		;692f   ; quien se lo queda
	cp 006h		;6932
	jr z,una_armadura_p2		;6934
	cp 0ffh		;6936
	jr z,una_armadura		;6938
	push bc			;693a
	call ficha_de		;693b   ; IX, los datos del numero A
	ld a,(0e806h)		;693e   ; que articulo
	ld (ix+016h),a		;6941   ; su armadura
	call acabado_el_grupo		;6944   ; no queda nadie
	call paga		;6947   ; le quita el precio y ensena lo que queda
	pop bc			;694a
	jr una_armadura		;694b
una_armadura_p2:
	jp sale_de_la_tienda		;694d
borra_el_mostrador:		; limpia el nombre del articulo
	push bc			;6950
	ld hl,(0f3cbh)		;6951   ; la tabla de los dibujos de los caracteres
	ld de,01210h		;6954
	add hl,de			;6957
	ld bc,000e0h		;6958
	xor a			;695b   ; nada
	call 00056h		;695c   ; BIOS FILVRM - Fills VRAM with value
	ld de,00100h		;695f
	add hl,de			;6962
	ld bc,000e0h		;6963
	xor a			;6966   ; nada
	call 00056h		;6967   ; BIOS FILVRM - Fills VRAM with value
	pop bc			;696a
	ret			;696b
busca_el_articulo:		; DE, el numero A de la lista
	dec a			;696c
	ret z			;696d
	ld b,a			;696e
busca_el_articulo_p1:
	ld a,(de)			;696f
	or a			;6970
	jr z,busca_el_articulo_p3		;6971
	inc de			;6973
	jr busca_el_articulo_p1		;6974
busca_el_articulo_p2:
	inc de			;6976
	ld a,b			;6977
	jr busca_el_articulo		;6978   ; DE, el numero A de la lista
busca_el_articulo_p3:
	inc de			;697a
	ld a,(de)			;697b
	dec a			;697c
	jr z,busca_el_articulo_p2		;697d
	jr busca_el_articulo_p1		;697f

; ----------------------------------------------------------------------
; DATOS precio_6981: Lo que cuesta, y antes, un separador
;   0x6981..0x6983  (2 bytes)
DATA_precio_6981:
	defb 028h,000h	; 6981

; ----------------------------------------------------------------------
; DATOS mensaje_6983: "Leather (40 G.P.)"
;   0x6983..0x6995  (18 bytes)
DATA_mensaje_6983:
	defb 04ch,065h,061h,074h,068h,065h,072h,020h,028h,034h,030h,020h,047h,02eh,050h,02eh	; 6983  Leather (40 G.P.
	defb 029h,000h	; 6993

; ----------------------------------------------------------------------
; DATOS precio_6995: Lo que cuesta, y antes, un separador
;   0x6995..0x6998  (3 bytes)
DATA_precio_6995:
	defb 001h,0a0h,000h	; 6995

; ----------------------------------------------------------------------
; DATOS mensaje_6998: "Hauberk (160 G.P.)"
;   0x6998..0x69ab  (19 bytes)
DATA_mensaje_6998:
	defb 048h,061h,075h,062h,065h,072h,06bh,020h,028h,031h,036h,030h,020h,047h,02eh,050h	; 6998  Hauberk (160 G.P
	defb 02eh,029h,000h	; 69a8

; ----------------------------------------------------------------------
; DATOS precio_69ab: Lo que cuesta, y antes, un separador
;   0x69ab..0x69ad  (2 bytes)
DATA_precio_69ab:
	defb 001h,080h	; 69ab

; ----------------------------------------------------------------------
; DATOS mensaje_69ad: "Half plate (640 G.P.)"
;   0x69ad..0x69c4  (23 bytes)
DATA_mensaje_69ad:
	defb 002h,048h,061h,06ch,066h,020h,070h,06ch,061h,074h,065h,020h,028h,036h,034h,030h	; 69ad  .Half plate (640
	defb 020h,047h,02eh,050h,02eh,029h,000h	; 69bd

; ----------------------------------------------------------------------
; DATOS precio_69c4: Lo que cuesta, y antes, un separador
;   0x69c4..0x69c6  (2 bytes)
DATA_precio_69c4:
	defb 001h,000h	; 69c4

; ----------------------------------------------------------------------
; DATOS mensaje_69c6: "Full plate (2560 G.P.)"
;   0x69c6..0x69de  (24 bytes)
DATA_mensaje_69c6:
	defb 00ah,046h,075h,06ch,06ch,020h,070h,06ch,061h,074h,065h,020h,028h,032h,035h,036h	; 69c6  .Full plate (256
	defb 030h,020h,047h,02eh,050h,02eh,029h,000h	; 69d6  0 G.P.).

; ----------------------------------------------------------------------
; DATOS precio_69de: Lo que cuesta, y antes, un separador
;   0x69de..0x69e0  (2 bytes)
DATA_precio_69de:
	defb 001h,000h	; 69de

; ----------------------------------------------------------------------
; DATOS mensaje_69e0: "(Tabard (10240 G.P.)"
;   0x69e0..0x69f5  (21 bytes)
DATA_mensaje_69e0:
	defb 028h,054h,061h,062h,061h,072h,064h,020h,028h,031h,030h,032h,034h,030h,020h,047h	; 69e0  (Tabard (10240 G
	defb 02eh,050h,02eh,029h,000h	; 69f0

; ----------------------------------------------------------------------
; DATOS mensaje_69f5: Un texto corto: fila, huecos o signos
;   0x69f5..0x69f6  (1 bytes)
DATA_mensaje_69f5:
	defb 001h	; 69f5

; ----------------------------------------------------------------------
; DATOS mensaje_69f6: "ようこそ いらっしゃいませ。 わたしは Blick Armstrong と もうします。"
;   0x69f6..0x6a2a  (52 bytes)
DATA_mensaje_69f6:
	defb 012h,020h,020h,0d6h,0b3h,0bah,0bfh,020h,0b2h,0d7h,0afh,0bch,0ach,0b2h,0cfh,0beh	; 69f6  .  .... ........
	defb 0a1h,020h,0dch,0c0h,0bch,0cah,00dh,00dh,020h,020h,020h,042h,06ch,069h,063h,06bh	; 6a06  . ......   Blick
	defb 020h,041h,072h,06dh,073h,074h,072h,06fh,06eh,067h,020h,0c4h,020h,0d3h,0b3h,0bch	; 6a16   Armstrong . ...
	defb 0cfh,0bdh,0a1h,000h	; 6a26

; ----------------------------------------------------------------------
; DATOS mensaje_6a2a: Un texto corto: fila, huecos o signos
;   0x6a2a..0x6a2d  (3 bytes)
DATA_mensaje_6a2a:
	defb 012h,020h,000h	; 6a2a

; ----------------------------------------------------------------------
; DATOS mensaje_6a2d: "です。 どなたが おかいに なりますか ?"
;   0x6a2d..0x6a49  (28 bytes)
DATA_mensaje_6a2d:
	defb 020h,0c3h,0deh,0bdh,0a1h,00dh,020h,020h,0c4h,0deh,0c5h,0c0h,0b6h,0deh,020h,0b5h	; 6a2d   .....  ...... .
	defb 0b6h,0b2h,0c6h,020h,0c5h,0d8h,0cfh,0bdh,0b6h,020h,03fh,000h	; 6a3d  ... ..... ?.

; ----------------------------------------------------------------------
; DATOS mensaje_6a49: "[ANY KEY] Next Item [L] Leave"
;   0x6a49..0x6a7b  (50 bytes)
DATA_mensaje_6a49:
	defb 015h,020h,020h,020h,020h,020h,020h,05bh,041h,04eh,059h,020h,04bh,045h,059h,05dh	; 6a49  .      [ANY KEY]
	defb 020h,04eh,065h,078h,074h,020h,049h,074h,065h,06dh,00dh,020h,020h,020h,020h,020h	; 6a59   Next Item.     
	defb 020h,020h,05bh,04ch,05dh,020h,020h,020h,020h,020h,020h,020h,04ch,065h,061h,076h	; 6a69    [L]       Leav
	defb 065h,000h	; 6a79

; ----------------------------------------------------------------------
; DATOS mensaje_6a7b: "どなたが おつかいに なりますか ?"
;   0x6a7b..0x6a92  (23 bytes)
DATA_mensaje_6a7b:
	defb 013h,020h,0c4h,0deh,0c5h,0c0h,0b6h,0deh,020h,0b5h,0c2h,0b6h,0b2h,0c6h,020h,0c5h	; 6a7b  . ...... ..... .
	defb 0d8h,0cfh,0bdh,0b6h,020h,03fh,000h	; 6a8b

; ----------------------------------------------------------------------
; DATOS mensaje_6a92: un texto vacio
;   0x6a92..0x6a96  (4 bytes)
DATA_mensaje_6a92:
	defb 013h,020h,020h,000h	; 6a92

; ----------------------------------------------------------------------
; DATOS mensaje_6a96: "さん おかねが たりません。"
;   0x6a96..0x6aab  (21 bytes)
DATA_mensaje_6a96:
	defb 020h,0bbh,0ddh,00dh,00dh,020h,020h,020h,0b5h,0b6h,0c8h,0b6h,0deh,020h,0c0h,0d8h	; 6a96   ....   ..... ..
	defb 0cfh,0beh,0ddh,0a1h,000h	; 6aa6

; ======================================================================
; CODIGO 0x6aab..0x6bb4  (265 bytes)
; ======================================================================


dibuja_al_tendero:		; el tendero, sin nada en las manos
	xor a			;6aab
	call ficha_de		;6aac   ; IX, los datos del numero A
	ld (ix+010h),000h		;6aaf   ; su arma; FFh, es el genio
	ld (ix+015h),000h		;6ab3   ; su casco
	ld (ix+016h),000h		;6ab7   ; su armadura
	ld (ix+014h),000h		;6abb   ; su escudo
	call dibuja_al_tendero_p1		;6abf
	ret			;6ac2
dibuja_al_tendero_p1:
	ld (ix+031h),000h		;6ac3   ; 1 y 2, la lampara; 4, rubi; 8, zafiro; 10h, es un clon
	ld (ix+02bh),000h		;6ac7   ; su nivel de mago: 0, es guerrero
pinta_al_tendero:		; el tendero, con lo que tenga puesto
	ld hl,(0f3cbh)		;6acb   ; la tabla de los dibujos de los caracteres
	ld de,00db8h		;6ace
	add hl,de			;6ad1
	xor a			;6ad2   ; a cero
	ld (0e8b2h),a		;6ad3   ; cual se dibuja, o en que fila esta la flecha
	call dibuja_la_cabeza		;6ad6   ; o el casco
	call dibuja_el_cuerpo		;6ad9   ; ropa o armadura
	call dibuja_el_cuerpo_p6		;6adc
	ret			;6adf
ensena_el_articulo:		; nombre y precio
	push de			;6ae0
	ld hl,06a2ah		;6ae1
	call escribe_un_mensaje		;6ae4   ; el primer byte es la fila
	call dibuja_al_tendero_p1		;6ae7
	pop de			;6aea
	ld a,(0e806h)		;6aeb   ; que articulo
	call busca_el_articulo		;6aee   ; DE, el numero A de la lista
	ld a,(de)			;6af1
	ld (0e807h),a		;6af2   ; el precio, o el numero tecleado
	inc de			;6af5
	ld a,(de)			;6af6
	ld (0e808h),a		;6af7   ; el precio, o el numero tecleado
	inc de			;6afa
	ex de,hl			;6afb
	call escribe_hasta_el_cero_2		;6afc   ; lo escribe
	ld hl,06a2dh		;6aff   ; "¿Quién lo compra?"
	call escribe_hasta_el_cero_2		;6b02   ; lo escribe
	ret			;6b05
le_llega:		; acarreo, si no tiene bastante
	push bc			;6b06
	call cuenta_el_dinero		;6b07   ; HL, lo que le quedaria
	jr nc,le_llega_p1		;6b0a
	call borra_los_mensajes		;6b0c   ; cinco filas
	ld hl,06a92h		;6b0f
	call escribe_un_mensaje		;6b12   ; el primer byte es la fila
	push ix		;6b15
	pop hl			;6b17
	call escribe_hasta_el_cero_2		;6b18   ; lo escribe
	ld hl,06a96h		;6b1b   ; "…no tiene bastante dinero"
	call escribe_hasta_el_cero_2		;6b1e   ; lo escribe
	call espera_ANY_KEY		;6b21   ; pone [ANY KEY] y espera una tecla
	call borra_los_mensajes		;6b24   ; cinco filas
	ld hl,06a49h		;6b27   ; "[ANY KEY] Next Item [L] Leave"
	call escribe_un_mensaje		;6b2a   ; el primer byte es la fila
	pop bc			;6b2d
	scf			;6b2e
	ret			;6b2f
le_llega_p1:
	pop bc			;6b30
	ret			;6b31
quien_lo_va_a_llevar:		; A, quien se lo pone
	push bc			;6b32
	call borra_el_mostrador		;6b33   ; limpia el nombre del articulo
	ld hl,06a7bh		;6b36   ; "¿Quién lo va a usar?"
	call escribe_un_mensaje		;6b39   ; el primer byte es la fila
	call elige_comprador		;6b3c   ; A, del 1 al 5; 6 se va; FFh, otra cosa
	ld (0e805h),a		;6b3f   ; quien se lo queda
	pop bc			;6b42
	ret			;6b43
paga:		; le quita el precio y ensena lo que queda
	push bc			;6b44
	call cuenta_el_dinero		;6b45   ; HL, lo que le quedaria
	ld (ix+020h),l		;6b48   ; su dinero, byte bajo
	ld (ix+021h),h		;6b4b   ; su dinero, byte alto
	call dinero_a_la_vista		;6b4e   ; el dinero de cada uno, en la vista
	pop bc			;6b51
	ret			;6b52
cuenta_el_dinero:		; HL, lo que le quedaria
	ld a,(0e804h)		;6b53   ; cual del grupo
	call ficha_de		;6b56   ; IX, los datos del numero A
	ld l,(ix+020h)		;6b59   ; su dinero, byte bajo
	ld h,(ix+021h)		;6b5c   ; su dinero, byte alto
	ld de,(0e807h)		;6b5f   ; el precio, o el numero tecleado
	or a			;6b63   ; sin acarreo, para restar
	sbc hl,de		;6b64
	ret			;6b66
saluda:		; el saludo, y espera
	call escribe_un_mensaje		;6b67   ; el primer byte es la fila
	call espera_ANY_KEY		;6b6a   ; pone [ANY KEY] y espera una tecla
	call borra_los_mensajes		;6b6d   ; cinco filas
	call dinero_a_la_vista		;6b70   ; el dinero de cada uno, en la vista
	ld hl,06a49h		;6b73   ; "[ANY KEY] Next Item [L] Leave"
	call escribe_un_mensaje		;6b76   ; el primer byte es la fila
	ret			;6b79
dinero_a_la_vista:		; el dinero de cada uno, en la vista
	call borra_el_dibujo		;6b7a   ; diez filas de doce caracteres
	ld hl,06bb6h		;6b7d
	call escribe_un_mensaje		;6b80   ; el primer byte es la fila
	ld a,(0e8b4h)		;6b83   ; cuantos son en el grupo
	ld b,a			;6b86
	ld c,001h		;6b87
	ld d,000h		;6b89
dinero_a_la_vista_p1:
	push bc			;6b8b
	push de			;6b8c
	ld a,090h		;6b8d   ; columna 144
	ld (0fcb7h),a		;6b8f
	ld a,c			;6b92
	call ficha_de		;6b93   ; IX, los datos del numero A
	call escribe_su_dinero		;6b96   ; en cinco cifras
	ld hl,06bb4h		;6b99
	call escribe_hasta_el_cero_2		;6b9c   ; lo escribe
	pop de			;6b9f
	inc d			;6ba0
	push de			;6ba1
	ld a,d			;6ba2
	add a,030h		;6ba3   ; del numero a la tecla
	call escribe_una_letra		;6ba5   ; una letra, donde toque
	ld hl,06bb9h		;6ba8
	call escribe_hasta_el_cero_2		;6bab   ; lo escribe
	pop de			;6bae
	pop bc			;6baf
	inc c			;6bb0
	djnz dinero_a_la_vista_p1		;6bb1
	ret			;6bb3

; ----------------------------------------------------------------------
; DATOS mensaje_6bb4: Un texto corto: fila, huecos o signos
;   0x6bb4..0x6bbc  (8 bytes)
DATA_mensaje_6bb4:
	defb 03ah,000h,001h,020h,000h,00dh,00dh,000h	; 6bb4  :.. ....

; ======================================================================
; CODIGO 0x6bbc..0x6bd4  (24 bytes)
; ======================================================================


espera_ANY_KEY:		; pone [ANY KEY] y espera una tecla
	ld hl,06bd4h		;6bbc
	call escribe_un_mensaje		;6bbf   ; el primer byte es la fila
	ld a,0a8h		;6bc2   ; columna 168
	ld (0fcb7h),a		;6bc4
	ld hl,06bd7h		;6bc7   ; "[ANY KEY]"
	call escribe_hasta_el_cero_2		;6bca   ; lo escribe
	call 00156h		;6bcd   ; BIOS KILBUF - Clears keyboard buffer
	call 0009fh		;6bd0   ; BIOS CHGET - One character input (waiting)
	ret			;6bd3

; ----------------------------------------------------------------------
; DATOS mensaje_6bd4: Un texto corto: fila, huecos o signos
;   0x6bd4..0x6bd7  (3 bytes)
DATA_mensaje_6bd4:
	defb 016h,020h,000h	; 6bd4

; ----------------------------------------------------------------------
; DATOS mensaje_6bd7: "[ANY KEY]"
;   0x6bd7..0x6be1  (10 bytes)
DATA_mensaje_6bd7:
	defb 05bh,041h,04eh,059h,020h,04bh,045h,059h,05dh,000h	; 6bd7  [ANY KEY].

; ======================================================================
; CODIGO 0x6be1..0x6c5d  (124 bytes)
; ======================================================================


escudos:		; Hrolf Battershield
	call borra_lo_de_abajo		;6be1   ; limpia el texto y los mensajes
	xor a			;6be4
	call ficha_de		;6be5   ; IX, los datos del numero A
	ld (ix+012h),003h		;6be8   ; su cabeza
	ld (ix+013h),003h		;6bec   ; su ropa
	call dibuja_al_tendero		;6bf0   ; el tendero, sin nada en las manos
	ld hl,06c5dh		;6bf3   ; "Soy Hrolf Battershield, el mejor fabricante de escudos del país. Comprad algo."
	call saluda		;6bf6   ; el saludo, y espera
escudos_p1:
	ld b,003h		;6bf9
un_escudo:
	push bc			;6bfb
	xor a			;6bfc
	call ficha_de		;6bfd   ; IX, los datos del numero A
	pop bc			;6c00
	push bc			;6c01
	ld a,004h		;6c02
	sub b			;6c04
	ld (ix+014h),a		;6c05   ; su escudo
	ld (0e806h),a		;6c08   ; que articulo
	call borra_el_mostrador		;6c0b   ; limpia el nombre del articulo
	ld de,06cabh		;6c0e
	call ensena_el_articulo		;6c11   ; nombre y precio
	call elige_comprador		;6c14   ; A, del 1 al 5; 6 se va; FFh, otra cosa
	pop bc			;6c17
	cp 006h		;6c18
	jr z,un_escudo_p3		;6c1a
	cp 0ffh		;6c1c
	jr nz,un_escudo_p1		;6c1e
	djnz un_escudo		;6c20
	jr escudos_p1		;6c22
un_escudo_p1:
	ld (0e804h),a		;6c24   ; cual del grupo
	call le_llega		;6c27   ; acarreo, si no tiene bastante
	jr c,un_escudo		;6c2a
	call quien_lo_va_a_llevar		;6c2c   ; A, quien se lo pone
	ld a,(0e805h)		;6c2f   ; quien se lo queda
	cp 006h		;6c32
	jr z,un_escudo_p3		;6c34
	cp 0ffh		;6c36
	jr z,un_escudo		;6c38
	call arma_de_dos_manos		;6c3a   ; Z, si no puede llevar escudo
	jr nz,un_escudo_p2		;6c3d
	call deja_el_arma		;6c3f   ; pregunta si la deja; Z, si
	jr nz,un_escudo		;6c42
un_escudo_p2:
	push bc			;6c44
	ld a,(0e805h)		;6c45   ; quien se lo queda
	call ficha_de		;6c48   ; IX, los datos del numero A
	ld a,(0e806h)		;6c4b   ; que articulo
	ld (ix+014h),a		;6c4e   ; su escudo
	call acabado_el_grupo		;6c51   ; no queda nadie
	call paga		;6c54   ; le quita el precio y ensena lo que queda
	pop bc			;6c57
	jr un_escudo		;6c58
un_escudo_p3:
	jp sale_de_la_tienda		;6c5a

; ----------------------------------------------------------------------
; DATOS mensaje_6c5d: "おれは この くに いちばんの Shield メーカー Hrolf Battershield だ。 なにか
;   かってけよ。"
;   0x6c5d..0x6cab  (78 bytes)
DATA_mensaje_6c5d:
	defb 012h,020h,020h,0b5h,0dah,0cah,020h,0bah,0c9h,020h,0b8h,0c6h,020h,0b2h,0c1h,0cah	; 6c5d  .  ... .. .. ...
	defb 0deh,0ddh,0c9h,00dh,020h,020h,020h,053h,068h,069h,065h,06ch,064h,020h,05ch,0d2h	; 6c6d  ....   Shield \.
	defb 0b0h,0b6h,0b0h,05ch,020h,00dh,020h,020h,020h,048h,072h,06fh,06ch,066h,020h,042h	; 6c7d  ...\ .   Hrolf B
	defb 061h,074h,074h,065h,072h,073h,068h,069h,065h,06ch,064h,020h,0c0h,0deh,0a1h,00dh	; 6c8d  attershield ....
	defb 020h,020h,020h,0c5h,0c6h,0b6h,020h,0b6h,0afh,0c3h,0b9h,0d6h,0a1h,000h	; 6c9d     ... .......

; ----------------------------------------------------------------------
; DATOS precio_6cab: Lo que cuesta, y antes, un separador
;   0x6cab..0x6cad  (2 bytes)
DATA_precio_6cab:
	defb 01eh,000h	; 6cab

; ----------------------------------------------------------------------
; DATOS mensaje_6cad: "S-shield (30 G.P.)"
;   0x6cad..0x6cc0  (19 bytes)
DATA_mensaje_6cad:
	defb 053h,02dh,073h,068h,069h,065h,06ch,064h,020h,028h,033h,030h,020h,047h,02eh,050h	; 6cad  S-shield (30 G.P
	defb 02eh,029h,000h	; 6cbd

; ----------------------------------------------------------------------
; DATOS precio_6cc0: Lo que cuesta, y antes, un separador
;   0x6cc0..0x6cc2  (2 bytes)
DATA_precio_6cc0:
	defb 001h,00eh	; 6cc0

; ----------------------------------------------------------------------
; DATOS mensaje_6cc2: "M-shield (270 G.P.)"
;   0x6cc2..0x6cd7  (21 bytes)
DATA_mensaje_6cc2:
	defb 001h,04dh,02dh,073h,068h,069h,065h,06ch,064h,020h,028h,032h,037h,030h,020h,047h	; 6cc2  .M-shield (270 G
	defb 02eh,050h,02eh,029h,000h	; 6cd2

; ----------------------------------------------------------------------
; DATOS precio_6cd7: Lo que cuesta, y antes, un separador
;   0x6cd7..0x6cd9  (2 bytes)
DATA_precio_6cd7:
	defb 001h,07eh	; 6cd7

; ----------------------------------------------------------------------
; DATOS mensaje_6cd9: "L-shield (2430 G.P.)"
;   0x6cd9..0x6cef  (22 bytes)
DATA_mensaje_6cd9:
	defb 009h,04ch,02dh,073h,068h,069h,065h,06ch,064h,020h,028h,032h,034h,033h,030h,020h	; 6cd9  .L-shield (2430 
	defb 047h,02eh,050h,02eh,029h,000h	; 6ce9

; ----------------------------------------------------------------------
; DATOS mensaje_6cef: Un texto corto: fila, huecos o signos
;   0x6cef..0x6cf0  (1 bytes)
DATA_mensaje_6cef:
	defb 001h	; 6cef

; ======================================================================
; CODIGO 0x6cf0..0x6d36  (70 bytes)
; ======================================================================


arma_de_dos_manos:		; Z, si no puede llevar escudo
	ld a,(0e805h)		;6cf0   ; quien se lo queda
	push bc			;6cf3
	call ficha_de		;6cf4   ; IX, los datos del numero A
	pop bc			;6cf7
	ld a,(ix+010h)		;6cf8   ; su arma; FFh, es el genio
	cp 006h		;6cfb
	ret z			;6cfd
	cp 008h		;6cfe
	ret z			;6d00
	cp 009h		;6d01
	ret z			;6d03
	ld a,001h		;6d04
	or a			;6d06
	ret			;6d07
deja_el_arma:		; pregunta si la deja; Z, si
	push bc			;6d08
	call borra_los_mensajes		;6d09   ; cinco filas
	ld hl,06d36h		;6d0c   ; "Su arma es de dos manos. ¿La deja?"
	call escribe_un_mensaje		;6d0f   ; el primer byte es la fila
	call si_o_no		;6d12   ; Z, si
	jr z,deja_el_arma_p2		;6d15
	call borra_los_mensajes		;6d17   ; cinco filas
	ld hl,06a49h		;6d1a   ; "[ANY KEY] Next Item [L] Leave"
	call escribe_un_mensaje		;6d1d   ; el primer byte es la fila
	ld a,001h		;6d20
	or a			;6d22
deja_el_arma_p1:
	pop bc			;6d23
	ret			;6d24
deja_el_arma_p2:
	call borra_los_mensajes		;6d25   ; cinco filas
	xor a			;6d28
	ld (ix+010h),a		;6d29   ; su arma; FFh, es el genio
	ld hl,06a49h		;6d2c   ; "[ANY KEY] Next Item [L] Leave"
	call escribe_un_mensaje		;6d2f   ; el primer byte es la fila
	xor a			;6d32
	or a			;6d33
	jr deja_el_arma_p1		;6d34

; ----------------------------------------------------------------------
; DATOS mensaje_6d36: "あなたの Weaponは りょうてで もつ ものです。 Weaponを てばなしますか ? [Y/N]"
;   0x6d36..0x6d78  (66 bytes)
DATA_mensaje_6d36:
	defb 012h,020h,020h,0b1h,0c5h,0c0h,0c9h,020h,057h,065h,061h,070h,06fh,06eh,0cah,020h	; 6d36  .  .... Weapon. 
	defb 0d8h,0aeh,0b3h,0c3h,0c3h,0deh,00dh,00dh,020h,020h,020h,0d3h,0c2h,020h,0d3h,0c9h	; 6d46  ........   .. ..
	defb 0c3h,0deh,0bdh,0a1h,00dh,00dh,020h,020h,020h,057h,065h,061h,070h,06fh,06eh,0a6h	; 6d56  ......   Weapon.
	defb 020h,0c3h,0cah,0deh,0c5h,0bch,0cfh,0bdh,0b6h,020h,03fh,020h,05bh,059h,02fh,04eh	; 6d66   ........ ? [Y/N
	defb 05dh,000h	; 6d76

; ======================================================================
; CODIGO 0x6d78..0x6df4  (124 bytes)
; ======================================================================


tienda_de_armas:		; Darnoc
	call borra_lo_de_abajo		;6d78   ; limpia el texto y los mensajes
	xor a			;6d7b
	call ficha_de		;6d7c   ; IX, los datos del numero A
	ld (ix+012h),002h		;6d7f   ; su cabeza
	ld (ix+013h),002h		;6d83   ; su ropa
	call dibuja_al_tendero		;6d87   ; el tendero, sin nada en las manos
	ld hl,06df4h		;6d8a   ; "Bienvenidos. Darnoc, especialista en armas."
	call saluda		;6d8d   ; el saludo, y espera
tienda_de_armas_p1:
	ld b,009h		;6d90
un_arma:
	push bc			;6d92
	xor a			;6d93
	call ficha_de		;6d94   ; IX, los datos del numero A
	pop bc			;6d97
	push bc			;6d98
	ld a,00ah		;6d99
	sub b			;6d9b
	ld (0e806h),a		;6d9c   ; que articulo
	ld (ix+010h),a		;6d9f   ; su arma; FFh, es el genio
	call borra_el_mostrador		;6da2   ; limpia el nombre del articulo
	ld de,06e20h		;6da5
	call ensena_el_articulo		;6da8   ; nombre y precio
	call elige_comprador		;6dab   ; A, del 1 al 5; 6 se va; FFh, otra cosa
	pop bc			;6dae
	cp 006h		;6daf
	jr z,un_arma_p3		;6db1
	cp 0ffh		;6db3
	jr nz,un_arma_p1		;6db5
	djnz un_arma		;6db7
	jr tienda_de_armas_p1		;6db9
un_arma_p1:
	ld (0e804h),a		;6dbb   ; cual del grupo
	call le_llega		;6dbe   ; acarreo, si no tiene bastante
	jr c,un_arma		;6dc1
	call quien_lo_va_a_llevar		;6dc3   ; A, quien se lo pone
	ld a,(0e805h)		;6dc6   ; quien se lo queda
	cp 006h		;6dc9
	jr z,un_arma_p3		;6dcb
	cp 0ffh		;6dcd
	jr z,un_arma		;6dcf
	call lleva_escudo		;6dd1   ; Z, si el arma es de dos manos y lo lleva
	jr nz,un_arma_p2		;6dd4
	call deja_el_escudo		;6dd6   ; pregunta si lo deja; Z, si
	jr nz,un_arma		;6dd9
un_arma_p2:
	push bc			;6ddb
	ld a,(0e805h)		;6ddc   ; quien se lo queda
	call ficha_de		;6ddf   ; IX, los datos del numero A
	ld a,(0e806h)		;6de2   ; que articulo
	ld (ix+010h),a		;6de5   ; su arma; FFh, es el genio
	call acabado_el_grupo		;6de8   ; no queda nadie
	call paga		;6deb   ; le quita el precio y ensena lo que queda
	pop bc			;6dee
	jr un_arma		;6def
un_arma_p3:
	jp sale_de_la_tienda		;6df1

; ----------------------------------------------------------------------
; DATOS mensaje_6df4: "いらっしゃいませ。 Darnoc ぶき せんもんで ございます。"
;   0x6df4..0x6e20  (44 bytes)
DATA_mensaje_6df4:
	defb 012h,020h,020h,0b2h,0d7h,0afh,0bch,0ach,0b2h,0cfh,0beh,0a1h,00dh,00dh,020h,020h	; 6df4  .  ...........  
	defb 020h,044h,061h,072h,06eh,06fh,063h,020h,0cch,0deh,0b7h,020h,0beh,0ddh,0d3h,0ddh	; 6e04   Darnoc ... ....
	defb 0c3h,0deh,020h,0bah,0deh,0bbh,0deh,0b2h,0cfh,0bdh,0a1h,000h	; 6e14  .. .........

; ----------------------------------------------------------------------
; DATOS precio_6e20: Lo que cuesta, y antes, un separador
;   0x6e20..0x6e22  (2 bytes)
DATA_precio_6e20:
	defb 00ah,000h	; 6e20

; ----------------------------------------------------------------------
; DATOS mensaje_6e22: "Knife (10 G.P.)"
;   0x6e22..0x6e32  (16 bytes)
DATA_mensaje_6e22:
	defb 04bh,06eh,069h,066h,065h,020h,028h,031h,030h,020h,047h,02eh,050h,02eh,029h,000h	; 6e22  Knife (10 G.P.).

; ----------------------------------------------------------------------
; DATOS precio_6e32: Lo que cuesta, y antes, un separador
;   0x6e32..0x6e35  (3 bytes)
DATA_precio_6e32:
	defb 001h,014h,000h	; 6e32

; ----------------------------------------------------------------------
; DATOS mensaje_6e35: "Club (20 G.P.)"
;   0x6e35..0x6e44  (15 bytes)
DATA_mensaje_6e35:
	defb 043h,06ch,075h,062h,020h,028h,032h,030h,020h,047h,02eh,050h,02eh,029h,000h	; 6e35  Club (20 G.P.).

; ----------------------------------------------------------------------
; DATOS precio_6e44: Lo que cuesta, y antes, un separador
;   0x6e44..0x6e47  (3 bytes)
DATA_precio_6e44:
	defb 001h,028h,000h	; 6e44

; ----------------------------------------------------------------------
; DATOS mensaje_6e47: "Mace (40 G.P.)"
;   0x6e47..0x6e56  (15 bytes)
DATA_mensaje_6e47:
	defb 04dh,061h,063h,065h,020h,028h,034h,030h,020h,047h,02eh,050h,02eh,029h,000h	; 6e47  Mace (40 G.P.).

; ----------------------------------------------------------------------
; DATOS precio_6e56: Lo que cuesta, y antes, un separador
;   0x6e56..0x6e59  (3 bytes)
DATA_precio_6e56:
	defb 001h,050h,000h	; 6e56

; ----------------------------------------------------------------------
; DATOS mensaje_6e59: "Short sword (80 G.P.)"
;   0x6e59..0x6e6f  (22 bytes)
DATA_mensaje_6e59:
	defb 053h,068h,06fh,072h,074h,020h,073h,077h,06fh,072h,064h,020h,028h,038h,030h,020h	; 6e59  Short sword (80 
	defb 047h,02eh,050h,02eh,029h,000h	; 6e69

; ----------------------------------------------------------------------
; DATOS precio_6e6f: Lo que cuesta, y antes, un separador
;   0x6e6f..0x6e72  (3 bytes)
DATA_precio_6e6f:
	defb 001h,0a0h,000h	; 6e6f

; ----------------------------------------------------------------------
; DATOS mensaje_6e72: "Axe (160 G.P.)"
;   0x6e72..0x6e81  (15 bytes)
DATA_mensaje_6e72:
	defb 041h,078h,065h,020h,028h,031h,036h,030h,020h,047h,02eh,050h,02eh,029h,000h	; 6e72  Axe (160 G.P.).

; ----------------------------------------------------------------------
; DATOS precio_6e81: Lo que cuesta, y antes, un separador
;   0x6e81..0x6e83  (2 bytes)
DATA_precio_6e81:
	defb 001h,040h	; 6e81

; ----------------------------------------------------------------------
; DATOS mensaje_6e83: "Spear (320 G.P.)"
;   0x6e83..0x6e95  (18 bytes)
DATA_mensaje_6e83:
	defb 001h,053h,070h,065h,061h,072h,020h,028h,033h,032h,030h,020h,047h,02eh,050h,02eh	; 6e83  .Spear (320 G.P.
	defb 029h,000h	; 6e93

; ----------------------------------------------------------------------
; DATOS precio_6e95: Lo que cuesta, y antes, un separador
;   0x6e95..0x6e97  (2 bytes)
DATA_precio_6e95:
	defb 001h,080h	; 6e95

; ----------------------------------------------------------------------
; DATOS mensaje_6e97: "Broad sword (640 G.P.)"
;   0x6e97..0x6eaf  (24 bytes)
DATA_mensaje_6e97:
	defb 002h,042h,072h,06fh,061h,064h,020h,073h,077h,06fh,072h,064h,020h,028h,036h,034h	; 6e97  .Broad sword (64
	defb 030h,020h,047h,02eh,050h,02eh,029h,000h	; 6ea7  0 G.P.).

; ----------------------------------------------------------------------
; DATOS precio_6eaf: Lo que cuesta, y antes, un separador
;   0x6eaf..0x6eb1  (2 bytes)
DATA_precio_6eaf:
	defb 001h,000h	; 6eaf

; ----------------------------------------------------------------------
; DATOS mensaje_6eb1: "Claymore (1280 G.P.)"
;   0x6eb1..0x6ec7  (22 bytes)
DATA_mensaje_6eb1:
	defb 005h,043h,06ch,061h,079h,06dh,06fh,072h,065h,020h,028h,031h,032h,038h,030h,020h	; 6eb1  .Claymore (1280 
	defb 047h,02eh,050h,02eh,029h,000h	; 6ec1

; ----------------------------------------------------------------------
; DATOS precio_6ec7: Lo que cuesta, y antes, un separador
;   0x6ec7..0x6ec9  (2 bytes)
DATA_precio_6ec7:
	defb 001h,000h	; 6ec7

; ----------------------------------------------------------------------
; DATOS mensaje_6ec9: "Battle axe (2560 G.P.)"
;   0x6ec9..0x6ee1  (24 bytes)
DATA_mensaje_6ec9:
	defb 00ah,042h,061h,074h,074h,06ch,065h,020h,061h,078h,065h,020h,028h,032h,035h,036h	; 6ec9  .Battle axe (256
	defb 030h,020h,047h,02eh,050h,02eh,029h,000h	; 6ed9  0 G.P.).

; ----------------------------------------------------------------------
; DATOS mensaje_6ee1: Un texto corto: fila, huecos o signos
;   0x6ee1..0x6ee2  (1 bytes)
DATA_mensaje_6ee1:
	defb 001h	; 6ee1

; ======================================================================
; CODIGO 0x6ee2..0x6f48  (102 bytes)
; ======================================================================


lleva_escudo:		; Z, si el arma es de dos manos y lo lleva
	ld a,(0e806h)		;6ee2   ; que articulo
	cp 006h		;6ee5
	jr z,lleva_escudo_p2		;6ee7
	cp 008h		;6ee9
	jr z,lleva_escudo_p2		;6eeb
	cp 009h		;6eed
	jr z,lleva_escudo_p2		;6eef
lleva_escudo_p1:
	ld a,001h		;6ef1
	or a			;6ef3
	ret			;6ef4
lleva_escudo_p2:
	push bc			;6ef5
	ld a,(0e805h)		;6ef6   ; quien se lo queda
	call ficha_de		;6ef9   ; IX, los datos del numero A
	pop bc			;6efc
	ld a,(ix+014h)		;6efd   ; su escudo
	or a			;6f00
	jr z,lleva_escudo_p1		;6f01
	xor a			;6f03
	or a			;6f04
	ret			;6f05
lleva_escudo_p3:
	push bc			;6f06
	call borra_los_mensajes		;6f07   ; cinco filas
	ld hl,06f48h		;6f0a   ; "Con escudo no puede usar esta arma. ¿Deja el escudo?"
	call escribe_un_mensaje		;6f0d   ; el primer byte es la fila
	call si_o_no		;6f10   ; Z, si
	jr z,deja_el_escudo_p2		;6f13
	ld a,001h		;6f15
	or a			;6f17
	jr deja_el_escudo_p1		;6f18
deja_el_escudo:		; pregunta si lo deja; Z, si
	push bc			;6f1a
	call borra_los_mensajes		;6f1b   ; cinco filas
	ld hl,06f48h		;6f1e   ; "Con escudo no puede usar esta arma. ¿Deja el escudo?"
	call escribe_un_mensaje		;6f21   ; el primer byte es la fila
	call si_o_no		;6f24   ; Z, si
	jr z,deja_el_escudo_p2		;6f27
	call borra_los_mensajes		;6f29   ; cinco filas
	ld hl,06a49h		;6f2c   ; "[ANY KEY] Next Item [L] Leave"
	call escribe_un_mensaje		;6f2f   ; el primer byte es la fila
	ld a,001h		;6f32
	or a			;6f34
deja_el_escudo_p1:
	pop bc			;6f35
	ret			;6f36
deja_el_escudo_p2:
	call borra_los_mensajes		;6f37   ; cinco filas
	xor a			;6f3a
	ld (ix+014h),a		;6f3b   ; su escudo
	ld hl,06a49h		;6f3e   ; "[ANY KEY] Next Item [L] Leave"
	call escribe_un_mensaje		;6f41   ; el primer byte es la fila
	xor a			;6f44
	or a			;6f45
	jr deja_el_escudo_p1		;6f46

; ----------------------------------------------------------------------
; DATOS mensaje_6f48: "Shieldを もっていては この Weaponは つかえません。 Shieldを てばなしますか ?
;   [Y/N]"
;   0x6f48..0x6f91  (73 bytes)
DATA_mensaje_6f48:
	defb 012h,020h,020h,020h,053h,068h,069h,065h,06ch,064h,0a6h,020h,0d3h,0afh,0c3h,0b2h	; 6f48  .   Shield. ....
	defb 0c3h,0cah,00dh,00dh,020h,020h,020h,020h,0bah,0c9h,020h,057h,065h,061h,070h,06fh	; 6f58  ....    .. Weapo
	defb 06eh,0cah,020h,0c2h,0b6h,0b4h,0cfh,0beh,0ddh,0a1h,00dh,00dh,020h,020h,020h,020h	; 6f68  n. .........    
	defb 053h,068h,069h,065h,06ch,064h,0a6h,020h,0c3h,0cah,0deh,0c5h,0bch,0cfh,0bdh,0b6h	; 6f78  Shield. ........
	defb 020h,03fh,020h,05bh,059h,02fh,04eh,05dh,000h	; 6f88   ? [Y/N].

; ======================================================================
; CODIGO 0x6f91..0x702d  (156 bytes)
; ======================================================================


cascos:		; Niels Hjelmersson
	call quita_y_pone_los_cascos		;6f91   ; en la tienda se ven las cabezas; fuera, los cascos
	call borra_lo_de_abajo		;6f94   ; limpia el texto y los mensajes
	xor a			;6f97
	call ficha_de		;6f98   ; IX, los datos del numero A
	ld (ix+012h),003h		;6f9b   ; su cabeza
	ld (ix+013h),003h		;6f9f   ; su ropa
	call dibuja_al_tendero		;6fa3   ; el tendero, sin nada en las manos
	ld hl,0702dh		;6fa6   ; "Bienvenidos. Me llamo Niels Hjelmersson."
	call saluda		;6fa9   ; el saludo, y espera
cascos_p1:
	ld b,003h		;6fac
un_casco:
	push bc			;6fae
	xor a			;6faf
	call ficha_de		;6fb0   ; IX, los datos del numero A
	pop bc			;6fb3
	push bc			;6fb4
	ld a,018h		;6fb5
	sub b			;6fb7
	ld (ix+015h),a		;6fb8   ; su casco
	sub 014h		;6fbb
	ld (0e806h),a		;6fbd   ; que articulo
	call borra_el_mostrador		;6fc0   ; limpia el nombre del articulo
	ld de,07057h		;6fc3
	call ensena_el_articulo		;6fc6   ; nombre y precio
	call elige_comprador		;6fc9   ; A, del 1 al 5; 6 se va; FFh, otra cosa
	pop bc			;6fcc
	cp 006h		;6fcd
	jr z,un_casco_p2		;6fcf
	cp 0ffh		;6fd1
	jr nz,un_casco_p1		;6fd3
	djnz un_casco		;6fd5
	jr cascos_p1		;6fd7
un_casco_p1:
	ld (0e804h),a		;6fd9   ; cual del grupo
	call le_llega		;6fdc   ; acarreo, si no tiene bastante
	jr c,un_casco		;6fdf
	call quien_lo_va_a_llevar		;6fe1   ; A, quien se lo pone
	ld a,(0e805h)		;6fe4   ; quien se lo queda
	cp 006h		;6fe7
	jr z,un_casco_p2		;6fe9
	cp 0ffh		;6feb
	jr z,un_casco		;6fed
	push bc			;6fef
	call ficha_de		;6ff0   ; IX, los datos del numero A
	ld a,(0e806h)		;6ff3   ; que articulo
	add a,014h		;6ff6
	ld (ix+015h),a		;6ff8   ; su casco
	call acabado_el_grupo		;6ffb   ; no queda nadie
	call paga		;6ffe   ; le quita el precio y ensena lo que queda
	pop bc			;7001
	jr un_casco		;7002
un_casco_p2:
	call quita_y_pone_los_cascos		;7004   ; en la tienda se ven las cabezas; fuera, los cascos
	jp sale_de_la_tienda		;7007
quita_y_pone_los_cascos:		; en la tienda se ven las cabezas; fuera, los cascos
	push af			;700a
	ld a,(0e8b4h)		;700b   ; cuantos son en el grupo
	ld b,a			;700e
quita_y_pone_los_cascos_p1:
	push bc			;700f
	ld a,(0e8b4h)		;7010   ; cuantos son en el grupo
	inc a			;7013
	sub b			;7014   ; del primero al ultimo
	call ficha_de		;7015   ; IX, los datos del numero A
	ld a,(ix+012h)		;7018   ; su cabeza
	ld c,a			;701b
	ld a,(ix+015h)		;701c   ; su casco
	ld (ix+015h),c		;701f   ; su casco
	ld (ix+012h),a		;7022   ; su cabeza
	pop bc			;7025
	djnz quita_y_pone_los_cascos_p1		;7026
	call acabado_el_grupo		;7028   ; no queda nadie
	pop af			;702b
	ret			;702c

; ----------------------------------------------------------------------
; DATOS mensaje_702d: "いらっしゃい。 Niels Hjelmersson と もうします。"
;   0x702d..0x7057  (42 bytes)
DATA_mensaje_702d:
	defb 012h,020h,020h,0b2h,0d7h,0afh,0bch,0ach,0b2h,0a1h,00dh,00dh,020h,020h,020h,04eh	; 702d  .  .........   N
	defb 069h,065h,06ch,073h,020h,048h,06ah,065h,06ch,06dh,065h,072h,073h,073h,06fh,06eh	; 703d  iels Hjelmersson
	defb 020h,0c4h,020h,0d3h,0b3h,0bch,0cfh,0bdh,0a1h,000h	; 704d   . .......

; ----------------------------------------------------------------------
; DATOS precio_7057: Lo que cuesta, y antes, un separador
;   0x7057..0x7059  (2 bytes)
DATA_precio_7057:
	defb 028h,000h	; 7057

; ----------------------------------------------------------------------
; DATOS mensaje_7059: "Chain coif (40 G.P.)"
;   0x7059..0x706e  (21 bytes)
DATA_mensaje_7059:
	defb 043h,068h,061h,069h,06eh,020h,063h,06fh,069h,066h,020h,028h,034h,030h,020h,047h	; 7059  Chain coif (40 G
	defb 02eh,050h,02eh,029h,000h	; 7069

; ----------------------------------------------------------------------
; DATOS precio_706e: Lo que cuesta, y antes, un separador
;   0x706e..0x7070  (2 bytes)
DATA_precio_706e:
	defb 001h,040h	; 706e

; ----------------------------------------------------------------------
; DATOS mensaje_7070: "Winged helm (320 G.P.)"
;   0x7070..0x7088  (24 bytes)
DATA_mensaje_7070:
	defb 001h,057h,069h,06eh,067h,065h,064h,020h,068h,065h,06ch,06dh,020h,028h,033h,032h	; 7070  .Winged helm (32
	defb 030h,020h,047h,02eh,050h,02eh,029h,000h	; 7080  0 G.P.).

; ----------------------------------------------------------------------
; DATOS precio_7088: Lo que cuesta, y antes, un separador
;   0x7088..0x708a  (2 bytes)
DATA_precio_7088:
	defb 001h,000h	; 7088

; ----------------------------------------------------------------------
; DATOS mensaje_708a: "Horned helm (2560 G.P.)"
;   0x708a..0x70a3  (25 bytes)
DATA_mensaje_708a:
	defb 00ah,048h,06fh,072h,06eh,065h,064h,020h,068h,065h,06ch,06dh,020h,028h,032h,035h	; 708a  .Horned helm (25
	defb 036h,030h,020h,047h,02eh,050h,02eh,029h,000h	; 709a  60 G.P.).

; ----------------------------------------------------------------------
; DATOS mensaje_70a3: Un texto corto: fila, huecos o signos
;   0x70a3..0x70a4  (1 bytes)
DATA_mensaje_70a3:
	defb 001h	; 70a3

; ----------------------------------------------------------------------
; DATOS mensaje_70a4: "ヘア ファッション サロン Toddに ようこそ。"
;   0x70a4..0x70c4  (32 bytes)
DATA_mensaje_70a4:
	defb 013h,020h,020h,020h,05ch,0cdh,0b1h,020h,0cch,0a7h,0afh,0bch,0aeh,0ddh,020h,0bbh	; 70a4  .   \.. ...... .
	defb 0dbh,0ddh,05ch,020h,054h,06fh,064h,064h,0c6h,020h,0d6h,0b3h,0bah,0bfh,0a1h,000h	; 70b4  ..\ Todd. ......

; ----------------------------------------------------------------------
; DATOS mensaje_70c4: "だれがヘアスタイルを かえますか ? 8 G.P. かかります。 [N] Nobody"
;   0x70c4..0x70fd  (57 bytes)
DATA_mensaje_70c4:
	defb 012h,020h,0c0h,0deh,0dah,0b6h,0deh,05ch,0cdh,0b1h,0bdh,0c0h,0b2h,0d9h,05ch,0a6h	; 70c4  . .....\......\.
	defb 00dh,020h,020h,0b6h,0b4h,0cfh,0bdh,0b6h,020h,03fh,00dh,020h,020h,038h,020h,047h	; 70d4  .  ..... ?.  8 G
	defb 02eh,050h,02eh,020h,0b6h,0b6h,0d8h,0cfh,0bdh,0a1h,00dh,00dh,020h,020h,05bh,04eh	; 70e4  .P. ........  [N
	defb 05dh,020h,04eh,06fh,062h,06fh,064h,079h,000h	; 70f4  ] Nobody.

; ----------------------------------------------------------------------
; DATOS mensaje_70fd: "ヘアスタイルを えらんでください。 カーソル キー,スペース キーで えらんで ください。"
;   0x70fd..0x7141  (68 bytes)
DATA_mensaje_70fd:
	defb 013h,020h,020h,05ch,0cdh,0b1h,0bdh,0c0h,0b2h,0d9h,05ch,0a6h,020h,0b4h,0d7h,0ddh	; 70fd  .  \......\. ...
	defb 0c3h,0deh,0b8h,0c0h,0deh,0bbh,0b2h,0a1h,00dh,00dh,020h,020h,020h,05ch,0b6h,0b0h	; 710d  ..........   \..
	defb 0bfh,0d9h,020h,0b7h,0b0h,05ch,02ch,05ch,0bdh,0cdh,0dfh,0b0h,0bdh,020h,0b7h,0b0h	; 711d  .. ..\,\..... ..
	defb 05ch,0c3h,0deh,00dh,020h,020h,020h,0b4h,0d7h,0ddh,0c3h,0deh,020h,0b8h,0c0h,0deh	; 712d  \...   ..... ...
	defb 0bbh,0b2h,0a1h,000h	; 713d

; ----------------------------------------------------------------------
; DATOS mensaje_7141: "これで いいですか ? [RET]"
;   0x7141..0x715b  (26 bytes)
DATA_mensaje_7141:
	defb 014h,020h,020h,020h,020h,020h,0bah,0dah,0c3h,0deh,020h,0b2h,0b2h,0c3h,0deh,0bdh	; 7141  .     .... .....
	defb 0b6h,020h,03fh,020h,05bh,052h,045h,054h,05dh,000h	; 7151  . ? [RET].

; ----------------------------------------------------------------------
; DATOS flecha_de_la_peluqueria: La flecha y el hueco para borrarla
;   0x715b..0x717b  (32 bytes)
DATA_flecha_de_la_peluqueria:
	defb 010h,038h,054h,092h,010h,010h,010h,000h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 715b  .8T.............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 716b  ................

; ======================================================================
; CODIGO 0x717b..0x7331  (438 bytes)
; ======================================================================


sastre:		; la tienda ha cerrado
	call borra_lo_de_abajo		;717b   ; limpia el texto y los mensajes
	ld (ix+012h),004h		;717e   ; su cabeza
	ld (ix+013h),004h		;7182   ; su ropa
	call dibuja_al_tendero		;7186   ; el tendero, sin nada en las manos
	ld hl,070a4h		;7189   ; "Bienvenidos a la peluquería de Todd."
	call escribe_un_mensaje		;718c   ; el primer byte es la fila
	call espera_ANY_KEY		;718f   ; pone [ANY KEY] y espera una tecla
sale_a_la_calle:		; un paso atras, sin girarse
	call borra_los_mensajes		;7192   ; cinco filas
sale_a_la_calle_p1:
	call dinero_a_la_vista		;7195   ; el dinero de cada uno, en la vista
	ld hl,070c4h		;7198   ; "¿Quién cambia de peinado? Son 8 G.P."
	call escribe_un_mensaje		;719b   ; el primer byte es la fila
	call quien_de_vosotros		;719e   ; los nombres del grupo, y escoger uno
peluqueria:
	or a			;71a1
	jp z,sale_de_la_tienda		;71a2
	ld (0e804h),a		;71a5   ; cual del grupo
	ld hl,00008h		;71a8
	ld (0e807h),hl		;71ab   ; el precio, o el numero tecleado
	call sale_de_la_tienda_p1		;71ae
	jr c,sale_a_la_calle_p1		;71b1
	call borra_el_dibujo		;71b3   ; diez filas de doce caracteres
	ld hl,(0f3cbh)		;71b6   ; la tabla de los dibujos de los caracteres
	ld de,00298h		;71b9
	add hl,de			;71bc
	ex de,hl			;71bd
	ld hl,09abch		;71be   ; caras y cuerpos 9abc
	ld b,004h		;71c1
una_fila_de_caras:
	ld c,005h		;71c3   ; cinco por fila
una_cara:
	push bc			;71c5
	push hl			;71c6
	push de			;71c7
	call pinta_un_caracter		;71c8   ; forma y color
	pop de			;71cb
	ld hl,00010h		;71cc
	add hl,de			;71cf
	ex de,hl			;71d0
	pop hl			;71d1
	ld bc,00010h		;71d2   ; sus dieciseis bytes
	add hl,bc			;71d5
	pop bc			;71d6
	dec c			;71d7
	jr nz,una_cara		;71d8
	push bc			;71da
	ld bc,001b0h		;71db   ; la fila de abajo
	ex de,hl			;71de
	add hl,bc			;71df
	ex de,hl			;71e0
	pop bc			;71e1
	djnz una_fila_de_caras		;71e2
	xor a			;71e4   ; a cero
	ld (0e8b2h),a		;71e5   ; cual se dibuja, o en que fila esta la flecha
	ld (0e8b3h),a		;71e8   ; el color de la barra, o en que columna esta la flecha
que_peinado:
	call borra_los_mensajes		;71eb   ; cinco filas
	ld hl,070fdh		;71ee   ; "Elige peinado con los cursores y la barra espaciadora."
	call escribe_un_mensaje		;71f1   ; el primer byte es la fila
mueve_la_flecha_2:
	call pon_la_flecha		;71f4
	call 0009fh		;71f7   ; BIOS CHGET - One character input (waiting)
	push af			;71fa
	call quita_la_flecha		;71fb
	pop af			;71fe
	cp 01eh		;71ff   ; arriba
	jr z,arriba		;7201
	cp 01ch		;7203   ; a la derecha
	jr z,a_la_derecha		;7205
	cp 01fh		;7207   ; abajo
	jr z,abajo		;7209
	cp 01dh		;720b   ; a la izquierda
	jr z,a_la_izquierda		;720d
	cp 020h		;720f   ; ese
	jr nz,mueve_la_flecha_2		;7211
	call pon_la_flecha		;7213
	call borra_los_mensajes		;7216   ; cinco filas
	ld hl,07141h		;7219   ; "¿Así está bien?"
	call escribe_un_mensaje		;721c   ; el primer byte es la fila
	call 0009fh		;721f   ; BIOS CHGET - One character input (waiting)
	cp 00dh		;7222   ; RET: seguro
	jr nz,que_peinado		;7224
	ld a,(0e804h)		;7226   ; cual del grupo
	call ficha_de		;7229   ; IX, los datos del numero A
	ld a,(0e8b2h)		;722c   ; cual se dibuja, o en que fila esta la flecha
	ld e,005h		;722f   ; cinco por fila
	call multiplica		;7231   ; HL, A por E
	ld a,(0e8b3h)		;7234   ; el color de la barra, o en que columna esta la flecha
	add a,l			;7237
	ld (ix+015h),a		;7238   ; su peinado
	call paga		;723b   ; le quita el precio y ensena lo que queda
	call acabado_el_grupo		;723e   ; no queda nadie
	call borra_los_mensajes		;7241   ; cinco filas
	jp sale_a_la_calle_p1		;7244
arriba:
	ld a,(0e8b2h)		;7247   ; cual se dibuja, o en que fila esta la flecha
	or a			;724a
	jr z,mueve_la_flecha_2		;724b
	dec a			;724d
	ld (0e8b2h),a		;724e   ; cual se dibuja, o en que fila esta la flecha
	jr mueve_la_flecha_2		;7251
a_la_derecha:
	ld a,(0e8b3h)		;7253   ; el color de la barra, o en que columna esta la flecha
	cp 004h		;7256   ; cinco columnas
	jr z,mueve_la_flecha_2		;7258
	inc a			;725a
	ld (0e8b3h),a		;725b   ; el color de la barra, o en que columna esta la flecha
	jr mueve_la_flecha_2		;725e
abajo:
	ld a,(0e8b2h)		;7260   ; cual se dibuja, o en que fila esta la flecha
	cp 003h		;7263   ; cuatro filas
	jr z,mueve_la_flecha_2		;7265
	inc a			;7267
	ld (0e8b2h),a		;7268   ; cual se dibuja, o en que fila esta la flecha
	jr mueve_la_flecha_2		;726b
a_la_izquierda:
	ld a,(0e8b3h)		;726d   ; el color de la barra, o en que columna esta la flecha
	or a			;7270
	jr z,mueve_la_flecha_2		;7271
	dec a			;7273
	ld (0e8b3h),a		;7274   ; el color de la barra, o en que columna esta la flecha
	jp mueve_la_flecha_2		;7277
pon_la_flecha:
	call donde_va_la_flecha		;727a
	ld hl,0715bh		;727d
	call pinta_un_caracter		;7280   ; forma y color
	ret			;7283
quita_la_flecha:
	call donde_va_la_flecha		;7284
	ld hl,0716bh		;7287
	call pinta_un_caracter		;728a   ; forma y color
	ret			;728d
donde_va_la_flecha:
	ld e,080h		;728e   ; media pantalla por fila
	ld a,(0e8b2h)		;7290   ; cual se dibuja, o en que fila esta la flecha
	add a,a			;7293   ; por 4
	add a,a			;7294
	call multiplica		;7295   ; HL, A por E
	push hl			;7298
	ld e,010h		;7299   ; dos caracteres por columna
	ld a,(0e8b3h)		;729b   ; el color de la barra, o en que columna esta la flecha
	call multiplica		;729e   ; HL, A por E
	ld e,l			;72a1
	ld d,000h		;72a2
	pop hl			;72a4
	add hl,de			;72a5
	ld de,00398h		;72a6
	add hl,de			;72a9
	ex de,hl			;72aa
	ld hl,(0f3cbh)		;72ab   ; la tabla de los dibujos de los caracteres
	add hl,de			;72ae
	ex de,hl			;72af
	ret			;72b0
sale_de_la_tienda:
	call suma_la_defensa		;72b1   ; casco, escudo y dos veces la armadura
	call borra_los_mensajes		;72b4   ; cinco filas
	ld hl,07331h		;72b7   ; "Muchas gracias."
	call escribe_un_mensaje		;72ba   ; el primer byte es la fila
	call espera_de_lectura		;72bd   ; mas larga cuanto mas alto el numero
	ld hl,04a58h		;72c0
	ld a,(0e831h)		;72c3   ; hacia donde mira: norte, este, sur, oeste
	inc a			;72c6   ; media vuelta
	inc a			;72c7
	and 003h		;72c8   ; cuatro direcciones
	ld c,a			;72ca
	ld b,000h		;72cb
	add hl,bc			;72cd
	ld c,(hl)			;72ce
	ld a,(0e82eh)		;72cf   ; la X
	add a,c			;72d2
	ld (0e82eh),a		;72d3   ; la X
	ld bc,00004h		;72d6
	add hl,bc			;72d9
	ld c,(hl)			;72da
	ld a,(0e82fh)		;72db   ; la Y
	add a,c			;72de
	ld (0e82fh),a		;72df   ; la Y
	pop hl			;72e2
	jp vuelta		;72e3
sale_de_la_tienda_p1:
	push bc			;72e6
	call cuenta_el_dinero		;72e7   ; HL, lo que le quedaria
	jr nc,sale_de_la_tienda_p2		;72ea
	call borra_los_mensajes		;72ec   ; cinco filas
	ld hl,06a92h		;72ef
	call escribe_un_mensaje		;72f2   ; el primer byte es la fila
	push ix		;72f5
	pop hl			;72f7
	call escribe_hasta_el_cero_2		;72f8   ; lo escribe
	ld hl,06a96h		;72fb   ; "…no tiene bastante dinero"
	call escribe_hasta_el_cero_2		;72fe   ; lo escribe
	call espera_ANY_KEY		;7301   ; pone [ANY KEY] y espera una tecla
	call borra_los_mensajes		;7304   ; cinco filas
	pop bc			;7307
	scf			;7308
	ret			;7309
sale_de_la_tienda_p2:
	pop bc			;730a
	ret			;730b
suma_la_defensa:		; casco, escudo y dos veces la armadura
	ld a,(0e8b4h)		;730c   ; cuantos son en el grupo
	ld b,a			;730f
suma_la_defensa_p1:
	push bc			;7310
	ld a,(0e8b4h)		;7311   ; cuantos son en el grupo
	inc a			;7314
	sub b			;7315   ; del primero al ultimo
	call ficha_de		;7316   ; IX, los datos del numero A
	ld a,(ix+015h)		;7319   ; su casco
	sub 014h		;731c
	jr nc,suma_la_defensa_p2		;731e
	xor a			;7320
suma_la_defensa_p2:
	add a,(ix+014h)		;7321   ; su escudo
	add a,(ix+016h)		;7324   ; su armadura
	add a,(ix+016h)		;7327   ; su armadura
	ld (ix+011h),a		;732a   ; su defensa
	pop bc			;732d
	djnz suma_la_defensa_p1		;732e
	ret			;7330

; ----------------------------------------------------------------------
; DATOS mensaje_7331: "どうも ありがとう ございました。"
;   0x7331..0x734a  (25 bytes)
DATA_mensaje_7331:
	defb 013h,020h,020h,0c4h,0deh,0b3h,0d3h,020h,0b1h,0d8h,0b6h,0deh,0c4h,0b3h,020h,0bah	; 7331  .  .... ...... .
	defb 0deh,0bbh,0deh,0b2h,0cfh,0bch,0c0h,0a1h,000h	; 7341  .........

; ======================================================================
; CODIGO 0x734a..0x7431  (231 bytes)
; ======================================================================


elige_comprador:		; A, del 1 al 5; 6 se va; FFh, otra cosa
	call 00156h		;734a   ; BIOS KILBUF - Clears keyboard buffer
	call 0009fh		;734d   ; BIOS CHGET - One character input (waiting)
	cp 06ch		;7350   ; L
	jr z,se_va		;7352
	cp 04ch		;7354   ; ¿"L"?
	jr z,se_va		;7356
	cp 036h		;7358   ; ¿"6"?
	jr nc,otra_tecla		;735a
	cp 031h		;735c   ; ¿"1"?
	jr c,otra_tecla		;735e
	sub 030h		;7360   ; de la tecla al numero
	ld b,a			;7362
	ld a,(0e8b4h)		;7363   ; cuantos son en el grupo
	sub b			;7366
	jr c,otra_tecla		;7367
	ld a,b			;7369
	ret			;736a
otra_tecla:
	ld a,0ffh		;736b   ; si
	ret			;736d
se_va:
	ld a,006h		;736e
	ret			;7370

; ----------------------------------------------------------------------
; ===== LOS LETREROS DE LA CALLE =====
; ----------------------------------------------------------------------
letrero_GATE:
	ld hl,078f2h		;7371   ; "GATE"
	call letrero_en_el_dibujo		;7374   ; centrado, dentro de la vista
	ret			;7377
letrero_GATE_derecha:
	ld hl,078f8h		;7378   ; "GATE >"
	call letrero_en_el_dibujo		;737b   ; centrado, dentro de la vista
	ret			;737e
letrero_GATE_izquierda:
	ld hl,07900h		;737f
	call letrero_en_el_dibujo		;7382   ; centrado, dentro de la vista
	ret			;7385
letrero_PHYSICKER:
	ld hl,07922h		;7386   ; "PHYSICKER"
	call letrero_en_el_dibujo		;7389   ; centrado, dentro de la vista
	ret			;738c
letrero_ARENA:
	ld hl,0792dh		;738d   ; "ARENA"
	call letrero_en_el_dibujo		;7390   ; centrado, dentro de la vista
	ret			;7393
letrero_ARENA_derecha:
	ld hl,07934h		;7394   ; "ARENA >"
	call letrero_en_el_dibujo		;7397   ; centrado, dentro de la vista
	ret			;739a
letrero_ARENA_izquierda:
	ld hl,0793dh		;739b
	call letrero_en_el_dibujo		;739e   ; centrado, dentro de la vista
	ret			;73a1
letrero_MARKET_derecha:
	ld hl,0795dh		;73a2   ; "MARKET >"
	call letrero_en_el_dibujo		;73a5   ; centrado, dentro de la vista
	ret			;73a8
letrero_MARKET_izquierda:
	ld hl,07967h		;73a9
	call letrero_en_el_dibujo		;73ac   ; centrado, dentro de la vista
	ret			;73af
letrero_MARKET_izquierda_p1:
	ret			;73b0
letrero_MARKET_izquierda_p2:
	ld hl,07971h		;73b1   ; "THE WALL"
	call letrero_en_el_dibujo		;73b4   ; centrado, dentro de la vista
	ret			;73b7
letrero_MARKET_izquierda_p3:
	ld hl,0797bh		;73b8   ; "TEMPLE"
	call letrero_en_el_dibujo		;73bb   ; centrado, dentro de la vista
	ret			;73be
letrero_MARKET_izquierda_p4:
	ld hl,07983h		;73bf   ; "CEMETERY"
	call letrero_en_el_dibujo		;73c2   ; centrado, dentro de la vista
	ret			;73c5
letrero_MARKET_izquierda_p5:
	ld hl,0798dh		;73c6   ; "+ CEMETERY +"
	call letrero_en_el_dibujo		;73c9   ; centrado, dentro de la vista
	ret			;73cc
letrero_del_pozo:
	ld hl,0799bh		;73cd   ; "DO NOT"
	call letrero_en_el_dibujo		;73d0   ; centrado, dentro de la vista
	ld hl,079a3h		;73d3   ; "ENTER !!"
	call letrero_en_el_dibujo		;73d6   ; centrado, dentro de la vista
	ret			;73d9
letrero_THE_WALL:
	ld hl,079adh		;73da   ; "CITY HALL"
	call letrero_en_el_dibujo		;73dd   ; centrado, dentro de la vista
	ret			;73e0
recepcion_del_ayuntamiento:
	call entra_en_casa_del_medico		;73e1   ; ahi no puede venir nadie
	call borra_lo_de_abajo		;73e4   ; limpia el texto y los mensajes
	xor a			;73e7
	call ficha_de		;73e8   ; IX, los datos del numero A
	ld (ix+012h),00eh		;73eb   ; asi es quien atiende
	call dibuja_al_tendero		;73ef   ; el tendero, sin nada en las manos
	ld (ix+016h),006h		;73f2   ; su armadura
	ld (ix+015h),004h		;73f6   ; su casco
otra_eleccion:
	call dibuja_al_tendero_p1		;73fa
	ld hl,07431h		;73fd   ; "Recepción del ayuntamiento de Utsuro."
	call escribe_un_mensaje		;7400   ; el primer byte es la fila
	call espera_ANY_KEY		;7403   ; pone [ANY KEY] y espera una tecla
	call borra_los_mensajes		;7406   ; cinco filas
	ld hl,07451h		;7409   ; "¿Viene a cambiarse de nombre?"
	call escribe_un_mensaje		;740c   ; el primer byte es la fila
	call si_o_no		;740f   ; vienes a cambiarte de nombre?
	jr z,a_la_oficina_2		;7412
	xor a			;7414   ; a cero
	ld (0e809h),a		;7415   ; 1, le han dejado cambiarse de nombre
	call borra_los_mensajes		;7418   ; cinco filas
	ld hl,0747ah		;741b   ; pues pase y vea
	call escribe_un_mensaje		;741e   ; el primer byte es la fila
	ret			;7421
a_la_oficina_2:
	ld a,0ffh		;7422   ; le dejan
	ld (0e809h),a		;7424   ; 1, le han dejado cambiarse de nombre
	call borra_los_mensajes		;7427   ; cinco filas
	ld hl,074a6h		;742a   ; "Para cambiar de nombre, vaya a la office#2."
	call escribe_un_mensaje		;742d   ; el primer byte es la fila
	ret			;7430

; ----------------------------------------------------------------------
; DATOS mensaje_7431: "こちらは ウツロのまちの やくしょの うけつけです。"
;   0x7431..0x7451  (32 bytes)
DATA_mensaje_7431:
	defb 014h,020h,0bah,0c1h,0d7h,0cah,020h,05ch,0b3h,0c2h,0dbh,05ch,0c9h,0cfh,0c1h,0c9h	; 7431  . .... \...\....
	defb 020h,0d4h,0b8h,0bch,0aeh,0c9h,020h,0b3h,0b9h,0c2h,0b9h,0c3h,0deh,0bdh,0a1h,000h	; 7441   ..... .........

; ----------------------------------------------------------------------
; DATOS mensaje_7451: "なまえを へんこうに いらしたのですか ? [y/n]"
;   0x7451..0x747a  (41 bytes)
DATA_mensaje_7451:
	defb 013h,020h,020h,0c5h,0cfh,0b4h,0a6h,020h,0cdh,0ddh,0bah,0b3h,0c6h,00dh,00dh,020h	; 7451  .  .... ....... 
	defb 020h,020h,020h,020h,020h,020h,020h,0b2h,0d7h,0bch,0c0h,0c9h,0c3h,0deh,0bdh,0b6h	; 7461         .........
	defb 020h,03fh,020h,05bh,079h,02fh,06eh,05dh,000h	; 7471   ? [y/n].

; ----------------------------------------------------------------------
; DATOS mensaje_747a: "しつれいしました。 どうぞ じゆうに けんがくして ください。"
;   0x747a..0x74a6  (44 bytes)
DATA_mensaje_747a:
	defb 013h,020h,020h,0bch,0c2h,0dah,0b2h,0bch,0cfh,0bch,0c0h,0a1h,00dh,00dh,020h,020h	; 747a  .  ...........  
	defb 020h,0c4h,0deh,0b3h,0bfh,0deh,020h,0bch,0deh,0d5h,0b3h,0c6h,020h,0b9h,0ddh,0b6h	; 748a   ..... ..... ...
	defb 0deh,0b8h,0bch,0c3h,020h,0b8h,0c0h,0deh,0bbh,0b2h,0a1h,000h	; 749a  .... .......

; ----------------------------------------------------------------------
; DATOS mensaje_74a6: "なまえを へんこうするなら あちらの office#2に いって ください。"
;   0x74a6..0x74d5  (47 bytes)
DATA_mensaje_74a6:
	defb 013h,020h,020h,0c5h,0cfh,0b4h,0a6h,020h,0cdh,0ddh,0bah,0b3h,0bdh,0d9h,0c5h,0d7h	; 74a6  .  .... ........
	defb 00dh,00dh,020h,020h,020h,0b1h,0c1h,0d7h,0c9h,020h,06fh,066h,066h,069h,063h,065h	; 74b6  ..   .... office
	defb 023h,032h,0c6h,020h,0b2h,0afh,0c3h,020h,0b8h,0c0h,0deh,0bbh,0b2h,0a1h,000h	; 74c6  #2. ... .......

; ======================================================================
; CODIGO 0x74d5..0x7607  (306 bytes)
; ======================================================================


a_la_oficina_2_p1:
	ld hl,079b8h		;74d5   ; "EXIT"
	call letrero_en_el_dibujo		;74d8   ; centrado, dentro de la vista
	ret			;74db
letrero_TEMPLE:
	ld hl,079beh		;74dc   ; "EXIT >"
	call letrero_en_el_dibujo		;74df   ; centrado, dentro de la vista
	ret			;74e2
letrero_CEMETERY:
	ld hl,079c6h		;74e3
	call letrero_en_el_dibujo		;74e6   ; centrado, dentro de la vista
	ret			;74e9
oficina_2:
	ld a,(0e809h)		;74ea   ; 1, le han dejado cambiarse de nombre
	or a			;74ed   ; sin pasar por recepcion no atienden
	jp z,oficinas_que_no_son		;74ee
	call borra_lo_de_abajo		;74f1   ; limpia el texto y los mensajes
	xor a			;74f4
	call ficha_de		;74f5   ; IX, los datos del numero A
	ld (ix+012h),00dh		;74f8   ; su cabeza
	ld (ix+013h),005h		;74fc   ; su ropa
	call dibuja_al_tendero		;7500   ; el tendero, sin nada en las manos
	call dibuja_al_tendero_p1		;7503
	ld hl,07659h		;7506   ; "Sí, aquí puede cambiarse de nombre. La tasa son 15000 G.P."
	call escribe_un_mensaje		;7509   ; el primer byte es la fila
	call espera_ANY_KEY		;750c   ; pone [ANY KEY] y espera una tecla
quien_se_cambia:
	call dinero_a_la_vista		;750f   ; el dinero de cada uno, en la vista
	call borra_los_mensajes		;7512   ; cinco filas
	ld hl,07695h		;7515   ; "¿Quién se cambia de nombre?"
	call escribe_un_mensaje		;7518   ; el primer byte es la fila
	call quien_de_vosotros		;751b   ; los nombres del grupo, y escoger uno
	or a			;751e
	jp z,sale_de_la_tienda		;751f
	ld (0e804h),a		;7522   ; cual del grupo
	call ficha_de		;7525   ; IX, los datos del numero A
	ld hl,03a98h		;7528   ; quince mil
	ld (0e807h),hl		;752b   ; el precio, o el numero tecleado
	call sale_de_la_tienda_p1		;752e   ; paga
	jr c,quien_se_cambia		;7531
el_nombre_nuevo:
	call borra_los_mensajes		;7533   ; cinco filas
	ld hl,076bah		;7536   ; hasta diez letras
	call escribe_un_mensaje		;7539   ; el primer byte es la fila
	xor a			;753c   ; a cero
	ld (0e8afh),a		;753d   ; cuantas letras o cifras lleva
	ld hl,0e8b9h		;7540   ; una ficha suelta: la que se hace, se carga o se guarda
una_letra:
	call 0009fh		;7543   ; BIOS CHGET - One character input (waiting)
	cp 00dh		;7546   ; RET
	jr z,ya_esta_el_nombre		;7548
	cp 05ch		;754a   ; el cambio de alfabeto no vale
	jr z,una_letra		;754c
	cp 008h		;754e   ; borrar
	jr z,borra_una		;7550
	cp 07fh		;7552   ; o borrar
	jr z,borra_una		;7554
	cp 01dh		;7556   ; o atras
	jr z,borra_una		;7558
	cp 030h		;755a   ; los signos no valen
	jr c,una_letra		;755c
	ld c,a			;755e
	ld a,(0e8afh)		;755f   ; cuantas letras o cifras lleva
	cp 00ah		;7562   ; diez letras
	jr z,una_letra		;7564
	ld (hl),c			;7566
	ld a,c			;7567
	call escribe_una_letra		;7568   ; una letra, donde toque
	ld a,(0e8afh)		;756b   ; cuantas letras o cifras lleva
	inc a			;756e
	ld (0e8afh),a		;756f   ; cuantas letras o cifras lleva
	inc hl			;7572
	jr una_letra		;7573
ya_esta_el_nombre:
	ld (hl),000h		;7575
	ld a,(0e8afh)		;7577   ; cuantas letras o cifras lleva
	or a			;757a   ; sin letras, nada
	jr z,quien_se_cambia		;757b
	call ya_esta		;757d   ; ya hay alguien que se llama asi
	jr nz,ponselo		;7580
	call borra_los_mensajes		;7582   ; cinco filas
	ld hl,076edh		;7585   ; "Ese nombre ya lo tiene alguien."
	call escribe_un_mensaje		;7588   ; el primer byte es la fila
	call espera_ANY_KEY		;758b   ; pone [ANY KEY] y espera una tecla
	jr el_nombre_nuevo		;758e
borra_una:
	ld a,(0e8afh)		;7590   ; cuantas letras o cifras lleva
	or a			;7593   ; no hay nada que borrar
	jr z,una_letra		;7594
	dec a			;7596
	ld (0e8afh),a		;7597   ; cuantas letras o cifras lleva
	push hl			;759a
	ld hl,(0fcb7h)		;759b
	ld de,00008h		;759e   ; un caracter atras
	or a			;75a1   ; sin acarreo, para restar
	sbc hl,de		;75a2
	ld (0fcb7h),hl		;75a4
	ld a,0a0h		;75a7
	call escribe_una_letra		;75a9   ; una letra, donde toque
	ld (0fcb7h),hl		;75ac
	pop hl			;75af
	dec hl			;75b0
	jr una_letra		;75b1
ponselo:
	push ix		;75b3
	pop de			;75b5
	ld hl,0e8b9h		;75b6   ; una ficha suelta: la que se hace, se carga o se guarda
	ld a,(0e8afh)		;75b9   ; cuantas letras o cifras lleva
	inc a			;75bc
	ld c,a			;75bd
	ld b,000h		;75be
	ldir		;75c0   ; el nombre nuevo
	call paga		;75c2   ; le quita el precio y ensena lo que queda
	call borra_los_nombres		;75c5   ; las diez filas de los nombres
	call pinta_el_grupo		;75c8   ; nombres, vidas y figuras
	jp quien_se_cambia		;75cb
oficinas_que_no_son:
	call borra_lo_de_abajo		;75ce   ; limpia el texto y los mensajes
	xor a			;75d1
	call ficha_de		;75d2   ; IX, los datos del numero A
	ld (ix+012h),00eh		;75d5   ; su cabeza
	ld (ix+013h),003h		;75d9   ; su ropa
	call dibuja_al_tendero		;75dd   ; el tendero, sin nada en las manos
	call dibuja_al_tendero_p1		;75e0
	ld a,(0e809h)		;75e3   ; 1, le han dejado cambiarse de nombre
	or a			;75e6   ; si viene de recepcion
	jr z,numero_de_oficina		;75e7
	ld hl,07607h		;75e9   ; "Aquí no es. Vaya a la office#2."
	call escribe_un_mensaje		;75ec   ; el primer byte es la fila
	ret			;75ef
numero_de_oficina:
	ld hl,07631h		;75f0   ; "Aquí es la oficina administrativa número…"
	call escribe_un_mensaje		;75f3   ; el primer byte es la fila
	ld a,(0e82fh)		;75f6   ; la Y
	sub 005h		;75f9   ; segun la fila
	add a,030h		;75fb   ; del numero a la tecla
	call escribe_una_letra		;75fd   ; una letra, donde toque
	ld hl,07654h		;7600
	call escribe_hasta_el_cero_2		;7603   ; lo escribe
	ret			;7606

; ----------------------------------------------------------------------
; DATOS mensaje_7607: "こちらでは ありません。 office#2へ いって ください。"
;   0x7607..0x7631  (42 bytes)
DATA_mensaje_7607:
	defb 013h,020h,020h,0bah,0c1h,0d7h,0c3h,0deh,0cah,020h,0b1h,0d8h,0cfh,0beh,0ddh,0a1h	; 7607  .  ...... ......
	defb 00dh,00dh,020h,020h,020h,06fh,066h,066h,069h,063h,065h,023h,032h,0cdh,020h,0b2h	; 7617  ..   office#2. .
	defb 0afh,0c3h,020h,0b8h,0c0h,0deh,0bbh,0b2h,0a1h,000h	; 7627  .. .......

; ----------------------------------------------------------------------
; DATOS mensaje_7631: "こちらは administration office#"
;   0x7631..0x7654  (35 bytes)
DATA_mensaje_7631:
	defb 013h,020h,020h,0bah,0c1h,0d7h,0cah,020h,061h,064h,06dh,069h,06eh,069h,073h,074h	; 7631  .  .... administ
	defb 072h,061h,074h,069h,06fh,06eh,00dh,00dh,020h,020h,020h,06fh,066h,066h,069h,063h	; 7641  ration..   offic
	defb 065h,023h,000h	; 7651

; ----------------------------------------------------------------------
; DATOS mensaje_7654: Un texto corto: fila, huecos o signos
;   0x7654..0x7659  (5 bytes)
DATA_mensaje_7654:
	defb 0c3h,0deh,0bdh,0a1h,000h	; 7654

; ----------------------------------------------------------------------
; DATOS mensaje_7659: "はい ここで なまえを へんこうすることが できます。 てすうりょうは 15000 G.P.です。"
;   0x7659..0x7695  (60 bytes)
DATA_mensaje_7659:
	defb 012h,020h,0cah,0b2h,020h,0bah,0bah,0c3h,0deh,020h,0c5h,0cfh,0b4h,0a6h,020h,0cdh	; 7659  . .. .... .... .
	defb 0ddh,0bah,0b3h,0bdh,0d9h,0bah,0c4h,0b6h,0deh,00dh,020h,020h,0c3h,0deh,0b7h,0cfh	; 7669  ..........  ....
	defb 0bdh,0a1h,00dh,020h,020h,0c3h,0bdh,0b3h,0d8h,0aeh,0b3h,0cah,020h,031h,035h,030h	; 7679  ...  ....... 150
	defb 030h,030h,020h,047h,02eh,050h,02eh,0c3h,0deh,0bdh,0a1h,000h	; 7689  00 G.P......

; ----------------------------------------------------------------------
; DATOS mensaje_7695: "だれが なまえを かえますか ? [N] Nobody"
;   0x7695..0x76ba  (37 bytes)
DATA_mensaje_7695:
	defb 012h,020h,0c0h,0deh,0dah,0b6h,0deh,020h,0c5h,0cfh,0b4h,0a6h,00dh,020h,020h,0b6h	; 7695  . ..... .....  .
	defb 0b4h,0cfh,0bdh,0b6h,020h,03fh,00dh,00dh,020h,020h,05bh,04eh,05dh,020h,04eh,06fh	; 76a5  .... ?..  [N] No
	defb 062h,06fh,064h,079h,000h	; 76b5

; ----------------------------------------------------------------------
; DATOS mensaje_76ba: "なまえを にゅうりょく してください。 10もじまで O.K.です。 :"
;   0x76ba..0x76ed  (51 bytes)
DATA_mensaje_76ba:
	defb 012h,020h,020h,0c5h,0cfh,0b4h,0a6h,020h,0c6h,0adh,0b3h,0d8h,0aeh,0b8h,020h,0bch	; 76ba  .  .... ...... .
	defb 0c3h,0b8h,0c0h,0deh,0bbh,0b2h,0a1h,00dh,020h,020h,020h,031h,030h,0d3h,0bch,0deh	; 76ca  ........   10...
	defb 0cfh,0c3h,0deh,020h,04fh,02eh,04bh,02eh,0c3h,0deh,0bdh,0a1h,00dh,00dh,020h,020h	; 76da  ... O.K.......  
	defb 020h,03ah,000h	; 76ea

; ----------------------------------------------------------------------
; DATOS mensaje_76ed: "その なまえは すでに つかわれています。"
;   0x76ed..0x770e  (33 bytes)
DATA_mensaje_76ed:
	defb 013h,020h,020h,0bfh,0c9h,020h,0c5h,0cfh,0b4h,0cah,00dh,00dh,020h,020h,020h,020h	; 76ed  .  .. ......    
	defb 020h,020h,0bdh,0c3h,0deh,0c6h,020h,0c2h,0b6h,0dch,0dah,0c3h,0b2h,0cfh,0bdh,0a1h	; 76fd    .... .........
	defb 000h	; 770d

; ======================================================================
; CODIGO 0x770e..0x77dc  (206 bytes)
; ======================================================================


letrero_JAIL:
	ld hl,079ceh		;770e   ; "OFFICE #1"
	call letrero_en_el_dibujo		;7711   ; centrado, dentro de la vista
	ret			;7714
letrero_EXIT:
	ld hl,079d9h		;7715   ; "OFFICE #2"
	call letrero_en_el_dibujo		;7718   ; centrado, dentro de la vista
	ret			;771b
letrero_EXIT_derecha:
	ld hl,079e4h		;771c   ; "OFFICE #3"
	call letrero_en_el_dibujo		;771f   ; centrado, dentro de la vista
	ret			;7722
letrero_EXIT_izquierda:
	ld hl,079efh		;7723   ; "OFFICE #4"
	call letrero_en_el_dibujo		;7726   ; centrado, dentro de la vista
	ret			;7729
letrero_celda_1:
	ld hl,079fah		;772a   ; "UTSURO INN"
	call letrero_en_el_dibujo		;772d   ; centrado, dentro de la vista
	ret			;7730
letrero_celda_2:
	ld hl,07a06h		;7731   ; "ROOM #1"
	call letrero_en_el_dibujo		;7734   ; centrado, dentro de la vista
	ret			;7737
letrero_celda_3:
	ld hl,07a0fh		;7738   ; "ROOM #2"
	call letrero_en_el_dibujo		;773b   ; centrado, dentro de la vista
	ret			;773e
letrero_celda_4:
	ld hl,07a18h		;773f   ; "ROOM #3"
	call letrero_en_el_dibujo		;7742   ; centrado, dentro de la vista
	ret			;7745
letrero_UTSURO_INN:
	ld hl,07a21h		;7746   ; "ROOM #4"
	call letrero_en_el_dibujo		;7749   ; centrado, dentro de la vista
	ret			;774c
letrero_cuarto_1:
	ld hl,07a2ah		;774d   ; "ARMOR"
	call letrero_en_el_dibujo		;7750   ; centrado, dentro de la vista
	ret			;7753
letrero_cuarto_2:
	ld hl,07a31h		;7754   ; "SHIELDS"
	call letrero_en_el_dibujo		;7757   ; centrado, dentro de la vista
	ret			;775a
letrero_cuarto_3:
	ld hl,07a3ah		;775b   ; "WEAPONS"
	call letrero_en_el_dibujo		;775e   ; centrado, dentro de la vista
	ret			;7761
letrero_cuarto_4:
	ld hl,07a43h		;7762   ; "HELMS"
	call letrero_en_el_dibujo		;7765   ; centrado, dentro de la vista
	ret			;7768
letrero_ARMOR:
	ld hl,07a4ah		;7769   ; "BARBER"
	call letrero_en_el_dibujo		;776c   ; centrado, dentro de la vista
	ret			;776f
letrero_SHIELDS:
	ld hl,07a52h		;7770   ; "BANK"
	call letrero_en_el_dibujo		;7773   ; centrado, dentro de la vista
	ret			;7776
letrero_WEAPONS:
	ld hl,07a58h		;7777   ; "MAYA GEMS"
	call letrero_en_el_dibujo		;777a   ; centrado, dentro de la vista
	ret			;777d
letrero_HELMS:
	ld hl,07a63h		;777e   ; "TOM'S GROG"
	call letrero_en_el_dibujo		;7781   ; centrado, dentro de la vista
	ret			;7784
letrero_TAILOR:
	ld hl,07a6fh		;7785   ; "GRUB"
	call letrero_en_el_dibujo		;7788   ; centrado, dentro de la vista
	ret			;778b
letrero_SURGERY:
	call entra_en_casa_del_medico		;778c   ; ahi no puede venir nadie
	ld hl,07a75h		;778f   ; "SURGERY"
	call letrero_en_el_dibujo		;7792   ; centrado, dentro de la vista
	ret			;7795
letrero_EXAMINATIONS:
	ld hl,07a7eh		;7796   ; "EXAMINATIONS"
	call letrero_en_el_dibujo		;7799   ; centrado, dentro de la vista
	ret			;779c
letrero_DRUGS:
	ld hl,07a8ch		;779d   ; "DRUGS"
	call letrero_en_el_dibujo		;77a0   ; centrado, dentro de la vista
	ret			;77a3
letrero_PATIENTS:
	ld hl,07a93h		;77a4   ; "PATIENTS"
	call letrero_en_el_dibujo		;77a7   ; centrado, dentro de la vista
	ret			;77aa
puerta_abierta:
	xor a			;77ab   ; a cero
	ld (0e835h),a		;77ac   ; lo que tiene delante: 0 nada, 1 puerta secreta, 2 muro, 3 puerta
	ret			;77af
KEIMATOBI:		; te manda a otra casilla
	call borra_los_mensajes		;77b0   ; cinco filas
	ld hl,077dch		;77b3
	call escribe_un_mensaje		;77b6   ; el primer byte es la fila
	ld b,002h		;77b9   ; dos veces
otra_vez:
	push bc			;77bb
	ld hl,077e1h		;77bc   ; KEIMATOBI!
	call escribe_hasta_el_cero_2		;77bf   ; lo escribe
	call espera_de_lectura		;77c2   ; mas larga cuanto mas alto el numero
	pop bc			;77c5
	djnz otra_vez		;77c6
	call espera_de_lectura		;77c8   ; mas larga cuanto mas alto el numero
	call espera_de_lectura		;77cb   ; mas larga cuanto mas alto el numero
	call borra_los_mensajes		;77ce   ; cinco filas
	ld a,00ah		;77d1   ; columna 10
	ld (0e82eh),a		;77d3   ; la X
	ld a,00ch		;77d6   ; fila 12
	ld (0e82fh),a		;77d8   ; la Y
	ret			;77db

; ----------------------------------------------------------------------
; DATOS mensaje_77dc: un texto vacio
;   0x77dc..0x77e1  (5 bytes)
DATA_mensaje_77dc:
	defb 014h,020h,020h,020h,000h	; 77dc

; ----------------------------------------------------------------------
; DATOS mensaje_77e1: "KEIMATOBI!"
;   0x77e1..0x77ee  (13 bytes)
DATA_mensaje_77e1:
	defb 04bh,045h,049h,04dh,041h,054h,04fh,042h,049h,021h,020h,020h,000h	; 77e1  KEIMATOBI!  .

; ======================================================================
; CODIGO 0x77ee..0x78c4  (214 bytes)
; ======================================================================


puerta_de_la_ciudad:		; aun no se puede salir
	ld hl,078f2h		;77ee   ; "GATE"
	call letrero_en_el_dibujo		;77f1   ; centrado, dentro de la vista
	ld hl,07908h		;77f4   ; "Todavía no se puede salir de la ciudad."
	call escribe_un_mensaje		;77f7   ; el primer byte es la fila
	call acuerdate_de_guardar		;77fa   ; para guardar, Q; y cierra el paso
	ret			;77fd
puerta_del_templo:		; aun no se puede entrar
	ld hl,0797bh		;77fe   ; "TEMPLE"
	call letrero_en_el_dibujo		;7801   ; centrado, dentro de la vista
	ret			;7804
puerta_de_la_arena:		; aun no se puede entrar
	ld hl,0792dh		;7805   ; "ARENA"
	call letrero_en_el_dibujo		;7808   ; centrado, dentro de la vista
	ld hl,07946h		;780b   ; "Todavía no se puede entrar en la Arena."
	call escribe_un_mensaje		;780e   ; el primer byte es la fila
	call acuerdate_de_guardar		;7811   ; para guardar, Q; y cierra el paso
	ret			;7814
acuerdate_de_guardar:		; para guardar, Q; y cierra el paso
	ld hl,078c4h		;7815   ; "Para guardar, pulsa [Q]uit"
	call escribe_un_mensaje		;7818   ; el primer byte es la fila
	ld hl,078e4h		;781b   ; "…"
	call escribe_un_mensaje		;781e   ; el primer byte es la fila
	ld a,002h		;7821
	ld (0e835h),a		;7823   ; lo que tiene delante: 0 nada, 1 puerta secreta, 2 muro, 3 puerta
	ret			;7826

; ----------------------------------------------------------------------
; ===== ESCRIBIR =====
; ----------------------------------------------------------------------
escribe_una_letra:		; una letra, donde toque
	push af			;7827
	push bc			;7828
	push de			;7829
	push hl			;782a
	cp 05ch		;782b   ; cambia entre hiragana y katakana
	jp z,cambia_de_kana		;782d
	call hiragana		;7830   ; los codigos del katakana, a los del hiragana
	cp 00dh		;7833   ; linea nueva
	jr z,linea_nueva		;7835
	cp 020h		;7837
	jr z,letra_siguiente		;7839
	ld l,a			;783b
	ld h,000h		;783c
	add hl,hl			;783e   ; por 8
	add hl,hl			;783f
	add hl,hl			;7840
	ld de,(0f920h)		;7841
	add hl,de			;7845
	push hl			;7846
	ld a,(0fcb9h)		;7847
	ld l,a			;784a
	ld h,000h		;784b
	add hl,hl			;784d   ; por 32
	add hl,hl			;784e
	add hl,hl			;784f
	add hl,hl			;7850
	add hl,hl			;7851
	ld d,000h		;7852
	ld a,(0fcb7h)		;7854
	ld e,a			;7857
	add hl,de			;7858
	ex de,hl			;7859
	pop hl			;785a
	push de			;785b
	ld bc,00008h		;785c
	call 0005ch		;785f   ; BIOS LDIRVM - Block transfers to VRAM from memory
	pop de			;7862
	ld hl,(0e823h)		;7863   ; de la forma a su color, en la VRAM
	add hl,de			;7866
	ld a,(0e8a8h)		;7867   ; el color de las letras
	ld bc,00008h		;786a
	call 00056h		;786d   ; BIOS FILVRM - Fills VRAM with value
letra_siguiente:
	ld a,(0fcb7h)		;7870
	add a,008h		;7873
	ld (0fcb7h),a		;7875
letra_siguiente_p1:
	pop hl			;7878
	pop de			;7879
	pop bc			;787a
	pop af			;787b
	ret			;787c
linea_nueva:
	xor a			;787d
	ld (0fcb7h),a		;787e
	ld a,(0fcb9h)		;7881
	add a,008h		;7884   ; ocho lineas mas abajo
	ld (0fcb9h),a		;7886
	jr letra_siguiente_p1		;7889
cambia_de_kana:
	ld a,(0e859h)		;788b   ; FFh, katakana; 0, hiragana
	cpl			;788e
	ld (0e859h),a		;788f   ; FFh, katakana; 0, hiragana
	jr letra_siguiente_p1		;7892
hiragana:		; los codigos del katakana, a los del hiragana
	cp 080h		;7894   ; ¿negativo?
	ret c			;7896
	ld c,a			;7897
	ld a,(0e859h)		;7898   ; FFh, katakana; 0, hiragana
	or a			;789b
	ld a,c			;789c
	ret nz			;789d
	cp 0a6h		;789e
	ret c			;78a0
	cp 0deh		;78a1
	ret nc			;78a3
	cp 0c0h		;78a4
	jr c,hiragana_p1		;78a6
	add a,020h		;78a8
	ret			;78aa
hiragana_p1:
	sub 020h		;78ab
	ret			;78ad
escribe_un_mensaje:		; el primer byte es la fila
	ld a,(hl)			;78ae
	inc hl			;78af
	rlca			;78b0   ; los bits altos, abajo
	rlca			;78b1
	rlca			;78b2
	ld (0fcb9h),a		;78b3
	ld a,008h		;78b6   ; columna 8
	ld (0fcb7h),a		;78b8
escribe_un_mensaje_p1:
	ld a,(hl)			;78bb
	or a			;78bc
	ret z			;78bd
	call escribe_una_letra		;78be   ; una letra, donde toque
	inc hl			;78c1
	jr escribe_un_mensaje_p1		;78c2

; ----------------------------------------------------------------------
; DATOS mensaje_78c4: "セーブの ときは [Q]uit (セーブ)を"
;   0x78c4..0x78e4  (32 bytes)
DATA_mensaje_78c4:
	defb 013h,020h,020h,05ch,0beh,0b0h,0cch,0deh,05ch,0c9h,020h,0c4h,0b7h,0cah,020h,05bh	; 78c4  .  \....\. ... [
	defb 051h,05dh,075h,069h,074h,020h,028h,05ch,0beh,0b0h,0cch,0deh,05ch,029h,0a6h,000h	; 78d4  Q]uit (\....\)..

; ----------------------------------------------------------------------
; DATOS mensaje_78e4: "おして ください。"
;   0x78e4..0x78f2  (14 bytes)
DATA_mensaje_78e4:
	defb 014h,020h,020h,0b5h,0bch,0c3h,020h,0b8h,0c0h,0deh,0bbh,0b2h,0a1h,000h	; 78e4  .  ... .......

; ----------------------------------------------------------------------
; DATOS mensaje_78f2: "GATE"
;   0x78f2..0x78f8  (6 bytes)
DATA_mensaje_78f2:
	defb 00eh,047h,041h,054h,045h,000h	; 78f2

; ----------------------------------------------------------------------
; DATOS mensaje_78f8: "GATE >"
;   0x78f8..0x7900  (8 bytes)
DATA_mensaje_78f8:
	defb 00eh,047h,041h,054h,045h,020h,03eh,000h	; 78f8  .GATE >.

; ----------------------------------------------------------------------
; DATOS mensaje_7900: Un texto corto: fila, huecos o signos
;   0x7900..0x7902  (2 bytes)
DATA_mensaje_7900:
	defb 00eh,03ch	; 7900

; ----------------------------------------------------------------------
; DATOS mensaje_7902: "GATE"
;   0x7902..0x7908  (6 bytes)
DATA_mensaje_7902:
	defb 020h,047h,041h,054h,045h,000h	; 7902

; ----------------------------------------------------------------------
; DATOS mensaje_7908: "まだ まちを でることは できません。"
;   0x7908..0x7922  (26 bytes)
DATA_mensaje_7908:
	defb 012h,020h,020h,0cfh,0c0h,0deh,020h,0cfh,0c1h,0a6h,020h,0c3h,0deh,0d9h,0bah,0c4h	; 7908  .  ... ... .....
	defb 0cah,020h,0c3h,0deh,0b7h,0cfh,0beh,0ddh,0a1h,000h	; 7918  . ........

; ----------------------------------------------------------------------
; DATOS mensaje_7922: "PHYSICKER"
;   0x7922..0x792d  (11 bytes)
DATA_mensaje_7922:
	defb 00eh,050h,048h,059h,053h,049h,043h,04bh,045h,052h,000h	; 7922  .PHYSICKER.

; ----------------------------------------------------------------------
; DATOS mensaje_792d: "ARENA"
;   0x792d..0x7934  (7 bytes)
DATA_mensaje_792d:
	defb 00eh,041h,052h,045h,04eh,041h,000h	; 792d

; ----------------------------------------------------------------------
; DATOS mensaje_7934: "ARENA >"
;   0x7934..0x793d  (9 bytes)
DATA_mensaje_7934:
	defb 00eh,041h,052h,045h,04eh,041h,020h,03eh,000h	; 7934  .ARENA >.

; ----------------------------------------------------------------------
; DATOS mensaje_793d: Un texto corto: fila, huecos o signos
;   0x793d..0x793f  (2 bytes)
DATA_mensaje_793d:
	defb 00eh,03ch	; 793d

; ----------------------------------------------------------------------
; DATOS mensaje_793f: "ARENA"
;   0x793f..0x7946  (7 bytes)
DATA_mensaje_793f:
	defb 020h,041h,052h,045h,04eh,041h,000h	; 793f

; ----------------------------------------------------------------------
; DATOS mensaje_7946: "まだ Arenaには はいれません。"
;   0x7946..0x795d  (23 bytes)
DATA_mensaje_7946:
	defb 012h,020h,020h,0cfh,0c0h,0deh,020h,041h,072h,065h,06eh,061h,0c6h,0cah,020h,0cah	; 7946  .  ... Arena.. .
	defb 0b2h,0dah,0cfh,0beh,0ddh,0a1h,000h	; 7956

; ----------------------------------------------------------------------
; DATOS mensaje_795d: "MARKET >"
;   0x795d..0x7967  (10 bytes)
DATA_mensaje_795d:
	defb 00eh,04dh,041h,052h,04bh,045h,054h,020h,03eh,000h	; 795d  .MARKET >.

; ----------------------------------------------------------------------
; DATOS mensaje_7967: Un texto corto: fila, huecos o signos
;   0x7967..0x7969  (2 bytes)
DATA_mensaje_7967:
	defb 00eh,03ch	; 7967

; ----------------------------------------------------------------------
; DATOS mensaje_7969: "MARKET"
;   0x7969..0x7971  (8 bytes)
DATA_mensaje_7969:
	defb 020h,04dh,041h,052h,04bh,045h,054h,000h	; 7969   MARKET.

; ----------------------------------------------------------------------
; DATOS mensaje_7971: "THE WALL"
;   0x7971..0x797b  (10 bytes)
DATA_mensaje_7971:
	defb 00eh,054h,048h,045h,020h,057h,041h,04ch,04ch,000h	; 7971  .THE WALL.

; ----------------------------------------------------------------------
; DATOS mensaje_797b: "TEMPLE"
;   0x797b..0x7983  (8 bytes)
DATA_mensaje_797b:
	defb 00eh,054h,045h,04dh,050h,04ch,045h,000h	; 797b  .TEMPLE.

; ----------------------------------------------------------------------
; DATOS mensaje_7983: "CEMETERY"
;   0x7983..0x798d  (10 bytes)
DATA_mensaje_7983:
	defb 00eh,043h,045h,04dh,045h,054h,045h,052h,059h,000h	; 7983  .CEMETERY.

; ----------------------------------------------------------------------
; DATOS mensaje_798d: "+ CEMETERY +"
;   0x798d..0x799b  (14 bytes)
DATA_mensaje_798d:
	defb 00eh,02bh,020h,043h,045h,04dh,045h,054h,045h,052h,059h,020h,02bh,000h	; 798d  .+ CEMETERY +.

; ----------------------------------------------------------------------
; DATOS mensaje_799b: "DO NOT"
;   0x799b..0x79a3  (8 bytes)
DATA_mensaje_799b:
	defb 00dh,044h,04fh,020h,04eh,04fh,054h,000h	; 799b  .DO NOT.

; ----------------------------------------------------------------------
; DATOS mensaje_79a3: "ENTER !!"
;   0x79a3..0x79ad  (10 bytes)
DATA_mensaje_79a3:
	defb 00fh,045h,04eh,054h,045h,052h,020h,021h,021h,000h	; 79a3  .ENTER !!.

; ----------------------------------------------------------------------
; DATOS mensaje_79ad: "CITY HALL"
;   0x79ad..0x79b8  (11 bytes)
DATA_mensaje_79ad:
	defb 00eh,043h,049h,054h,059h,020h,048h,041h,04ch,04ch,000h	; 79ad  .CITY HALL.

; ----------------------------------------------------------------------
; DATOS mensaje_79b8: "EXIT"
;   0x79b8..0x79be  (6 bytes)
DATA_mensaje_79b8:
	defb 00eh,045h,058h,049h,054h,000h	; 79b8

; ----------------------------------------------------------------------
; DATOS mensaje_79be: "EXIT >"
;   0x79be..0x79c6  (8 bytes)
DATA_mensaje_79be:
	defb 00eh,045h,058h,049h,054h,020h,03eh,000h	; 79be  .EXIT >.

; ----------------------------------------------------------------------
; DATOS mensaje_79c6: Un texto corto: fila, huecos o signos
;   0x79c6..0x79c8  (2 bytes)
DATA_mensaje_79c6:
	defb 00eh,03ch	; 79c6

; ----------------------------------------------------------------------
; DATOS mensaje_79c8: "EXIT"
;   0x79c8..0x79ce  (6 bytes)
DATA_mensaje_79c8:
	defb 020h,045h,058h,049h,054h,000h	; 79c8

; ----------------------------------------------------------------------
; DATOS mensaje_79ce: "OFFICE #1"
;   0x79ce..0x79d9  (11 bytes)
DATA_mensaje_79ce:
	defb 00eh,04fh,046h,046h,049h,043h,045h,020h,023h,031h,000h	; 79ce  .OFFICE #1.

; ----------------------------------------------------------------------
; DATOS mensaje_79d9: "OFFICE #2"
;   0x79d9..0x79e4  (11 bytes)
DATA_mensaje_79d9:
	defb 00eh,04fh,046h,046h,049h,043h,045h,020h,023h,032h,000h	; 79d9  .OFFICE #2.

; ----------------------------------------------------------------------
; DATOS mensaje_79e4: "OFFICE #3"
;   0x79e4..0x79ef  (11 bytes)
DATA_mensaje_79e4:
	defb 00eh,04fh,046h,046h,049h,043h,045h,020h,023h,033h,000h	; 79e4  .OFFICE #3.

; ----------------------------------------------------------------------
; DATOS mensaje_79ef: "OFFICE #4"
;   0x79ef..0x79fa  (11 bytes)
DATA_mensaje_79ef:
	defb 00eh,04fh,046h,046h,049h,043h,045h,020h,023h,034h,000h	; 79ef  .OFFICE #4.

; ----------------------------------------------------------------------
; DATOS mensaje_79fa: "UTSURO INN"
;   0x79fa..0x7a06  (12 bytes)
DATA_mensaje_79fa:
	defb 00eh,055h,054h,053h,055h,052h,04fh,020h,049h,04eh,04eh,000h	; 79fa  .UTSURO INN.

; ----------------------------------------------------------------------
; DATOS mensaje_7a06: "ROOM #1"
;   0x7a06..0x7a0f  (9 bytes)
DATA_mensaje_7a06:
	defb 00eh,052h,04fh,04fh,04dh,020h,023h,031h,000h	; 7a06  .ROOM #1.

; ----------------------------------------------------------------------
; DATOS mensaje_7a0f: "ROOM #2"
;   0x7a0f..0x7a18  (9 bytes)
DATA_mensaje_7a0f:
	defb 00eh,052h,04fh,04fh,04dh,020h,023h,032h,000h	; 7a0f  .ROOM #2.

; ----------------------------------------------------------------------
; DATOS mensaje_7a18: "ROOM #3"
;   0x7a18..0x7a21  (9 bytes)
DATA_mensaje_7a18:
	defb 00eh,052h,04fh,04fh,04dh,020h,023h,033h,000h	; 7a18  .ROOM #3.

; ----------------------------------------------------------------------
; DATOS mensaje_7a21: "ROOM #4"
;   0x7a21..0x7a2a  (9 bytes)
DATA_mensaje_7a21:
	defb 00eh,052h,04fh,04fh,04dh,020h,023h,034h,000h	; 7a21  .ROOM #4.

; ----------------------------------------------------------------------
; DATOS mensaje_7a2a: "ARMOR"
;   0x7a2a..0x7a31  (7 bytes)
DATA_mensaje_7a2a:
	defb 00eh,041h,052h,04dh,04fh,052h,000h	; 7a2a

; ----------------------------------------------------------------------
; DATOS mensaje_7a31: "SHIELDS"
;   0x7a31..0x7a3a  (9 bytes)
DATA_mensaje_7a31:
	defb 00eh,053h,048h,049h,045h,04ch,044h,053h,000h	; 7a31  .SHIELDS.

; ----------------------------------------------------------------------
; DATOS mensaje_7a3a: "WEAPONS"
;   0x7a3a..0x7a43  (9 bytes)
DATA_mensaje_7a3a:
	defb 00eh,057h,045h,041h,050h,04fh,04eh,053h,000h	; 7a3a  .WEAPONS.

; ----------------------------------------------------------------------
; DATOS mensaje_7a43: "HELMS"
;   0x7a43..0x7a4a  (7 bytes)
DATA_mensaje_7a43:
	defb 00eh,048h,045h,04ch,04dh,053h,000h	; 7a43

; ----------------------------------------------------------------------
; DATOS mensaje_7a4a: "BARBER"
;   0x7a4a..0x7a52  (8 bytes)
DATA_mensaje_7a4a:
	defb 00eh,042h,041h,052h,042h,045h,052h,000h	; 7a4a  .BARBER.

; ----------------------------------------------------------------------
; DATOS mensaje_7a52: "BANK"
;   0x7a52..0x7a58  (6 bytes)
DATA_mensaje_7a52:
	defb 00eh,042h,041h,04eh,04bh,000h	; 7a52

; ----------------------------------------------------------------------
; DATOS mensaje_7a58: "MAYA GEMS"
;   0x7a58..0x7a63  (11 bytes)
DATA_mensaje_7a58:
	defb 00eh,04dh,041h,059h,041h,020h,047h,045h,04dh,053h,000h	; 7a58  .MAYA GEMS.

; ----------------------------------------------------------------------
; DATOS mensaje_7a63: "TOM'S GROG"
;   0x7a63..0x7a6f  (12 bytes)
DATA_mensaje_7a63:
	defb 00eh,054h,04fh,04dh,027h,053h,020h,047h,052h,04fh,047h,000h	; 7a63  .TOM'S GROG.

; ----------------------------------------------------------------------
; DATOS mensaje_7a6f: "GRUB"
;   0x7a6f..0x7a75  (6 bytes)
DATA_mensaje_7a6f:
	defb 00eh,047h,052h,055h,042h,000h	; 7a6f

; ----------------------------------------------------------------------
; DATOS mensaje_7a75: "SURGERY"
;   0x7a75..0x7a7e  (9 bytes)
DATA_mensaje_7a75:
	defb 00eh,053h,055h,052h,047h,045h,052h,059h,000h	; 7a75  .SURGERY.

; ----------------------------------------------------------------------
; DATOS mensaje_7a7e: "EXAMINATIONS"
;   0x7a7e..0x7a8c  (14 bytes)
DATA_mensaje_7a7e:
	defb 00eh,045h,058h,041h,04dh,049h,04eh,041h,054h,049h,04fh,04eh,053h,000h	; 7a7e  .EXAMINATIONS.

; ----------------------------------------------------------------------
; DATOS mensaje_7a8c: "DRUGS"
;   0x7a8c..0x7a93  (7 bytes)
DATA_mensaje_7a8c:
	defb 00eh,044h,052h,055h,047h,053h,000h	; 7a8c

; ----------------------------------------------------------------------
; DATOS mensaje_7a93: "PATIENTS"
;   0x7a93..0x7a9d  (10 bytes)
DATA_mensaje_7a93:
	defb 00eh,050h,041h,054h,049h,045h,04eh,054h,053h,000h	; 7a93  .PATIENTS.

; ======================================================================
; CODIGO 0x7a9d..0x7b08  (107 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LA VISTA EN TRES DIMENSIONES =====
; ----------------------------------------------------------------------
marcos:		; las cuatro ventanas
	call pantalla_en_blanco		;7a9d   ; SCREEN 2, todo negro
	ld de,08c00h		;7aa0
	ld c,08bh		;7aa3
	call raya_vertical		;7aa5   ; una raya, en la columna D
	ld de,00c00h		;7aa8
	ld c,0bfh		;7aab
	call raya_vertical		;7aad   ; una raya, en la columna D
	ld de,0f300h		;7ab0
	ld c,0bfh		;7ab3
	call raya_vertical		;7ab5   ; una raya, en la columna D
	ld de,00c00h		;7ab8
	ld c,0f3h		;7abb
	call raya_horizontal		;7abd   ; una raya, en la linea E
	ld de,00c58h		;7ac0
	ld c,0f3h		;7ac3
	call raya_horizontal		;7ac5   ; una raya, en la linea E
	ld de,00c8ch		;7ac8
	ld c,0f3h		;7acb
	call raya_horizontal		;7acd   ; una raya, en la linea E
	ld de,00cbfh		;7ad0
	ld c,0f3h		;7ad3
	call raya_horizontal		;7ad5   ; una raya, en la linea E
	ret			;7ad8
pantalla_en_blanco:		; SCREEN 2, todo negro
	ld a,002h		;7ad9
	ld (0fcafh),a		;7adb
	call 0005fh		;7ade   ; BIOS CHGMOD - Switches to given screen mode
	ld a,00fh		;7ae1
	ld (0f3e9h),a		;7ae3
	ld hl,00101h		;7ae6
	ld (0f3eah),hl		;7ae9
	call 00062h		;7aec   ; BIOS CHGCLR - Changes the screen colors
	ld a,041h		;7aef
	ld hl,(0f3c9h)		;7af1   ; la tabla de los colores
	ld bc,01800h		;7af4
	call 00056h		;7af7   ; BIOS FILVRM - Fills VRAM with value
	ld hl,(0f3c9h)		;7afa   ; la tabla de los colores
	ld de,(0f3cbh)		;7afd   ; la tabla de los dibujos de los caracteres
	or a			;7b01   ; sin acarreo, para restar
	sbc hl,de		;7b02
	ld (0e823h),hl		;7b04   ; de la forma a su color, en la VRAM
	ret			;7b07

; ----------------------------------------------------------------------
; DATOS mascaras_de_la_vista: Para las diagonales
;   0x7b08..0x7b38  (48 bytes)
DATA_mascaras_de_la_vista:
	defb 001h,002h,004h,008h,010h,020h,040h,080h,080h,040h,020h,010h,008h,004h,002h,001h	; 7b08  ..... @..@ .....
	defb 000h,000h,000h,000h,010h,020h,040h,080h,000h,000h,000h,000h,008h,004h,002h,001h	; 7b18  ..... @.........
	defb 080h,040h,020h,010h,000h,000h,000h,000h,001h,002h,004h,008h,000h,000h,000h,000h	; 7b28  .@ .............

; ======================================================================
; CODIGO 0x7b38..0x7f2b  (1011 bytes)
; ======================================================================


raya_horizontal:		; una raya, en la linea E
	push de			;7b38
	ld a,c			;7b39
	sub d			;7b3a
	srl a		;7b3b   ; entre 8
	srl a		;7b3d
	srl a		;7b3f
	ld (0e820h),a		;7b41   ; cuantos puntos, o lo que se mezcla
	call direccion_del_punto		;7b44   ; en la pantalla
	ld (0e821h),hl		;7b47   ; por donde va la raya
	pop de			;7b4a
	push de			;7b4b
	ld a,d			;7b4c
	ld b,0ffh		;7b4d
	call mascara_del_punto		;7b4f   ; los bits desde ese punto
	call escribe_un_byte		;7b52   ; A, en la pantalla
	pop de			;7b55
	ld d,c			;7b56
	call direccion_del_punto		;7b57   ; en la pantalla
	ld a,c			;7b5a
	ld b,07fh		;7b5b
	call mascara_del_punto		;7b5d   ; los bits desde ese punto
	cpl			;7b60
	call escribe_un_byte		;7b61   ; A, en la pantalla
	ld a,(0e820h)		;7b64   ; cuantos puntos, o lo que se mezcla
	or a			;7b67
	ret z			;7b68
	ld b,a			;7b69
	ld hl,(0e821h)		;7b6a   ; por donde va la raya
raya_de_caracteres:
	ld a,0ffh		;7b6d
	ld de,00008h		;7b6f
	add hl,de			;7b72
	push hl			;7b73
	call escribe_un_byte		;7b74   ; A, en la pantalla
	pop hl			;7b77
	djnz raya_de_caracteres		;7b78
	ret			;7b7a
mascara_del_punto:		; los bits desde ese punto
	and 007h		;7b7b
mascara_del_punto_p1:
	or a			;7b7d
	jr z,mascara_del_punto_p2		;7b7e
	srl b		;7b80   ; entre 2
	dec a			;7b82
	jr mascara_del_punto_p1		;7b83
mascara_del_punto_p2:
	ld a,b			;7b85
	ret			;7b86
escribe_un_byte:		; A, en la pantalla
	ex de,hl			;7b87
	ld hl,(0f3cbh)		;7b88   ; la tabla de los dibujos de los caracteres
	add hl,de			;7b8b
	call 0004dh		;7b8c   ; BIOS WRTVRM - Writes data in VRAM
	ret			;7b8f
direccion_del_punto:
	push de			;7b90
	ld a,e			;7b91
	and 0f8h		;7b92
	ld l,a			;7b94
	ld h,000h		;7b95
	ld b,005h		;7b97   ; 5 veces
direccion_del_punto_p1:
	sla l		;7b99   ; por treinta y dos... y por ocho
	rl h		;7b9b
	djnz direccion_del_punto_p1		;7b9d
	ld a,e			;7b9f
	and 007h		;7ba0
	ld e,a			;7ba2   ; la linea dentro del caracter
	ld d,000h		;7ba3
	add hl,de			;7ba5
	pop de			;7ba6
	ld a,d			;7ba7
	and 0f8h		;7ba8
	ld e,a			;7baa   ; y la columna
	ld d,000h		;7bab
	add hl,de			;7bad
	ret			;7bae
raya_vertical:		; una raya, en la columna D
	ld a,c			;7baf
	sub e			;7bb0
	ld (0e820h),a		;7bb1   ; cuantos puntos, o lo que se mezcla
	push de			;7bb4
	call direccion_del_punto		;7bb5   ; en la pantalla
	ld (0e821h),hl		;7bb8   ; por donde va la raya
	pop de			;7bbb
	push de			;7bbc
	ld a,d			;7bbd
	and 007h		;7bbe
	ld b,080h		;7bc0
raya_vertical_p1:
	or a			;7bc2
	jr z,raya_vertical_p2		;7bc3
	srl b		;7bc5   ; entre 2
	dec a			;7bc7
	jr raya_vertical_p1		;7bc8
raya_vertical_p2:
	pop de			;7bca
	push de			;7bcb
	ld a,b			;7bcc
	ld (0e825h),a		;7bcd   ; la mascara de un punto
	ld a,e			;7bd0
	and 007h		;7bd1
	ld b,a			;7bd3
	ld a,008h		;7bd4
	sub b			;7bd6
	ld b,a			;7bd7
	ld hl,(0e821h)		;7bd8   ; por donde va la raya
raya_vertical_p3:
	ld a,(0e825h)		;7bdb   ; la mascara de un punto
	push hl			;7bde
	call escribe_un_byte		;7bdf   ; A, en la pantalla
	pop hl			;7be2
	inc hl			;7be3
	djnz raya_vertical_p3		;7be4
	pop de			;7be6
	ld a,c			;7be7
	sub e			;7be8
	push bc			;7be9
	srl a		;7bea   ; entre 8
	srl a		;7bec
	srl a		;7bee
	dec a			;7bf0
	ld b,a			;7bf1
	ld hl,(0e821h)		;7bf2   ; por donde va la raya
	ld a,0f8h		;7bf5
	and l			;7bf7
	ld l,a			;7bf8
raya_vertical_p4:
	ld de,00100h		;7bf9
	add hl,de			;7bfc
	ld a,(0e825h)		;7bfd   ; la mascara de un punto
	push bc			;7c00
	ld bc,00008h		;7c01
	push hl			;7c04
	call 00056h		;7c05   ; BIOS FILVRM - Fills VRAM with value
	pop hl			;7c08
	pop bc			;7c09
	djnz raya_vertical_p4		;7c0a
	pop bc			;7c0c
	ld a,c			;7c0d
	and 007h		;7c0e
	ld c,a			;7c10
	inc c			;7c11
	ld b,000h		;7c12
	ld de,00100h		;7c14
	add hl,de			;7c17
	ld a,(0e825h)		;7c18   ; la mascara de un punto
	call 00056h		;7c1b   ; BIOS FILVRM - Fills VRAM with value
	ret			;7c1e
borra_la_vista:		; limpia el dibujo y el texto
	call borra_lo_de_abajo		;7c1f   ; limpia el texto y los mensajes
borra_el_dibujo:		; diez filas de doce caracteres
	ld hl,(0f3cdh)		;7c22   ; la tabla de los sprites
	ld de,00014h		;7c25
	add hl,de			;7c28
	ld a,0d0h		;7c29
	call 0004dh		;7c2b   ; BIOS WRTVRM - Writes data in VRAM
	ld hl,(0f3cbh)		;7c2e   ; la tabla de los dibujos de los caracteres
	ld de,00190h		;7c31
	add hl,de			;7c34
	ld de,00100h		;7c35
	push hl			;7c38
	ld b,00ah		;7c39   ; 10 veces
borra_el_dibujo_p1:
	push bc			;7c3b
	ld bc,00060h		;7c3c
	xor a			;7c3f   ; nada
	call 00056h		;7c40   ; BIOS FILVRM - Fills VRAM with value
	pop bc			;7c43
	add hl,de			;7c44
	djnz borra_el_dibujo_p1		;7c45
	pop hl			;7c47
	ld de,(0e823h)		;7c48   ; de la forma a su color, en la VRAM
	add hl,de			;7c4c
	ld b,00ah		;7c4d   ; 10 veces
	ld de,00100h		;7c4f
borra_el_dibujo_p2:
	push bc			;7c52
	ld bc,00060h		;7c53
	ld a,040h		;7c56
	call 00056h		;7c58   ; BIOS FILVRM - Fills VRAM with value
	pop bc			;7c5b
	add hl,de			;7c5c
	djnz borra_el_dibujo_p2		;7c5d
	ld hl,(0f3c7h)		;7c5f   ; la tabla de los nombres
	ld de,00033h		;7c62
	add hl,de			;7c65
	ld b,007h		;7c66
	ld a,013h		;7c68
	add a,020h		;7c6a
	call reparte_los_numeros_de_caracter		;7c6c
	ld b,003h		;7c6f
	ld a,013h		;7c71
	call reparte_los_numeros_de_caracter		;7c73
	ret			;7c76
reparte_los_numeros_de_caracter:
	ld de,00016h		;7c77
reparte_los_numeros_de_caracter_p1:
	ld c,00ah		;7c7a
reparte_los_numeros_de_caracter_p2:
	push af			;7c7c
	call 0004dh		;7c7d   ; BIOS WRTVRM - Writes data in VRAM | numeros seguidos, de diez en diez
	pop af			;7c80
	inc a			;7c81
	inc hl			;7c82   ; la casilla siguiente
	dec c			;7c83
	jr nz,reparte_los_numeros_de_caracter_p2		;7c84
	add hl,de			;7c86
	add a,016h		;7c87
	djnz reparte_los_numeros_de_caracter_p1		;7c89
	ret			;7c8b
borra_lo_de_abajo:		; limpia el texto y los mensajes
	call borra_el_texto		;7c8c   ; espacios encima
	call borra_los_mensajes		;7c8f   ; cinco filas
	ret			;7c92
borra_el_texto:
	ld b,005h		;7c93
	ld hl,(0f3cbh)		;7c95   ; la tabla de los dibujos de los caracteres
	ld de,00c90h		;7c98
	add hl,de			;7c9b
borra_el_texto_p1:
	push bc			;7c9c
	xor a			;7c9d   ; nada
	ld bc,00060h		;7c9e
	call 00056h		;7ca1   ; BIOS FILVRM - Fills VRAM with value
	push hl			;7ca4
	ld de,(0e823h)		;7ca5   ; de la forma a su color, en la VRAM
	add hl,de			;7ca9
	ld bc,00060h		;7caa
	xor a			;7cad   ; nada
	call 00056h		;7cae   ; BIOS FILVRM - Fills VRAM with value
	pop hl			;7cb1
	pop bc			;7cb2
	ld de,00100h		;7cb3
	add hl,de			;7cb6
	djnz borra_el_texto_p1		;7cb7
	ret			;7cb9
borra_los_mensajes:		; cinco filas
	ld hl,(0f3cbh)		;7cba   ; la tabla de los dibujos de los caracteres
	ld de,01210h		;7cbd
	add hl,de			;7cc0
	ld b,005h		;7cc1   ; 5 veces
borra_los_mensajes_p1:
	push bc			;7cc3
	xor a			;7cc4   ; nada
	ld bc,000e0h		;7cc5
	call 00056h		;7cc8   ; BIOS FILVRM - Fills VRAM with value
	pop bc			;7ccb
	ld de,00100h		;7ccc
	add hl,de			;7ccf
	djnz borra_los_mensajes_p1		;7cd0
	ret			;7cd2
techo_en_punta:		; las rayas del techo
	ld de,00198h		;7cd3
	ld hl,(0f3cbh)		;7cd6   ; la tabla de los dibujos de los caracteres
	add hl,de			;7cd9
	ld b,004h		;7cda   ; 4 veces
techo_en_punta_p1:
	push bc			;7cdc
	push hl			;7cdd
	ex de,hl			;7cde
	ld hl,07b10h		;7cdf
	ld bc,00008h		;7ce2
	call 0005ch		;7ce5   ; BIOS LDIRVM - Block transfers to VRAM from memory
	pop hl			;7ce8
	pop bc			;7ce9
	ld de,00108h		;7cea
	add hl,de			;7ced
	djnz techo_en_punta_p1		;7cee
	ex de,hl			;7cf0
	ld hl,07b28h		;7cf1
	ld bc,00004h		;7cf4
	call 0005ch		;7cf7   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld de,001e0h		;7cfa
	ld hl,(0f3cbh)		;7cfd   ; la tabla de los dibujos de los caracteres
	add hl,de			;7d00
	ld b,004h		;7d01   ; 4 veces
techo_en_punta_p2:
	push bc			;7d03
	push hl			;7d04
	ex de,hl			;7d05
	ld hl,07b08h		;7d06
	ld bc,00008h		;7d09
	call 0005ch		;7d0c   ; BIOS LDIRVM - Block transfers to VRAM from memory
	pop hl			;7d0f
	pop bc			;7d10
	ld de,000f8h		;7d11
	add hl,de			;7d14
	djnz techo_en_punta_p2		;7d15
	ex de,hl			;7d17
	ld hl,07b30h		;7d18
	ld bc,00004h		;7d1b
	call 0005ch		;7d1e   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ret			;7d21
rayas_del_techo:
	ld d,098h		;7d22
	ld e,00fh		;7d24
	ld c,0e0h		;7d26
	call raya_horizontal		;7d28   ; una raya, en la linea E
	ld d,098h		;7d2b
	ld e,01fh		;7d2d
	ld c,0e0h		;7d2f
	call raya_horizontal		;7d31   ; una raya, en la linea E
	ld d,0a8h		;7d34
	ld e,027h		;7d36
	ld c,0d0h		;7d38
	call raya_horizontal		;7d3a   ; una raya, en la linea E
	ld d,0b0h		;7d3d
	ld e,02bh		;7d3f
	ld c,0cfh		;7d41
	call raya_horizontal		;7d43   ; una raya, en la linea E
	ret			;7d46
suelo_en_punta:		; las rayas del suelo
	ld de,00a98h		;7d47
	ld hl,(0f3cbh)		;7d4a   ; la tabla de los dibujos de los caracteres
	add hl,de			;7d4d
	ld b,004h		;7d4e   ; 4 veces
suelo_en_punta_p1:
	push bc			;7d50
	push hl			;7d51
	ex de,hl			;7d52
	ld hl,07b08h		;7d53
	ld bc,00008h		;7d56
	call 0005ch		;7d59   ; BIOS LDIRVM - Block transfers to VRAM from memory
	pop hl			;7d5c
	pop bc			;7d5d
	ld de,000f8h		;7d5e
	or a			;7d61   ; sin acarreo, para restar
	sbc hl,de		;7d62
	djnz suelo_en_punta_p1		;7d64
	ex de,hl			;7d66
	ld hl,07b18h		;7d67
	ld bc,00008h		;7d6a
	call 0005ch		;7d6d   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld de,00ae0h		;7d70
	ld hl,(0f3cbh)		;7d73   ; la tabla de los dibujos de los caracteres
	add hl,de			;7d76
	ld b,004h		;7d77   ; 4 veces
suelo_en_punta_p2:
	push bc			;7d79
	push hl			;7d7a
	ex de,hl			;7d7b
	ld hl,07b10h		;7d7c
	ld bc,00008h		;7d7f
	call 0005ch		;7d82   ; BIOS LDIRVM - Block transfers to VRAM from memory
	pop hl			;7d85
	pop bc			;7d86
	ld de,00108h		;7d87
	or a			;7d8a   ; sin acarreo, para restar
	sbc hl,de		;7d8b
	djnz suelo_en_punta_p2		;7d8d
	ex de,hl			;7d8f
	ld hl,07b20h		;7d90
	ld bc,00008h		;7d93
	call 0005ch		;7d96   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ret			;7d99
rayas_del_suelo:
	ld d,098h		;7d9a
	ld e,050h		;7d9c
	ld c,0e0h		;7d9e
	call raya_horizontal		;7da0   ; una raya, en la linea E
	ld d,098h		;7da3
	ld e,040h		;7da5
	ld c,0e0h		;7da7
	call raya_horizontal		;7da9   ; una raya, en la linea E
	ld d,0a8h		;7dac
	ld e,038h		;7dae
	ld c,0d0h		;7db0
	call raya_horizontal		;7db2   ; una raya, en la linea E
	ld d,0b0h		;7db5
	ld e,034h		;7db7
	ld c,0cfh		;7db9
	call raya_horizontal		;7dbb   ; una raya, en la linea E
	ret			;7dbe
dibuja_lo_que_ve:		; techo, suelo y muros
	call borra_la_vista		;7dbf   ; limpia el dibujo y el texto
	ld a,(0e830h)		;7dc2   ; el piso: 0 la ciudad, 1 a 5 bajo tierra, 6 los colores, 7 la torre
	and 007h		;7dc5
	cp 007h		;7dc7   ; en la torre, sin techo
	jr z,dibuja_lo_que_ve_p1		;7dc9
	or a			;7dcb
	call nz,techo_en_punta		;7dcc   ; las rayas del techo
	call suelo_en_punta		;7dcf   ; las rayas del suelo
dibuja_lo_que_ve_p1:
	call mira_alrededor		;7dd2
	call dibuja_los_muros		;7dd5
	ld a,(0e830h)		;7dd8   ; el piso: 0 la ciudad, 1 a 5 bajo tierra, 6 los colores, 7 la torre
	cp 007h		;7ddb
	jr z,dibuja_lo_que_ve_p2		;7ddd
	call rayas_del_suelo		;7ddf
	ld a,(0e830h)		;7de2   ; el piso: 0 la ciudad, 1 a 5 bajo tierra, 6 los colores, 7 la torre
	or a			;7de5
	call nz,rayas_del_techo		;7de6
dibuja_lo_que_ve_p2:
	ld hl,(0f3c9h)		;7de9   ; la tabla de los colores
	ld de,00098h		;7dec
	add hl,de			;7def
	ld a,041h		;7df0
	call 0004dh		;7df2   ; BIOS WRTVRM - Writes data in VRAM
	ld de,00048h		;7df5
	add hl,de			;7df8
	ld a,041h		;7df9
	call 0004dh		;7dfb   ; BIOS WRTVRM - Writes data in VRAM
	ret			;7dfe
mira_alrededor:
	call deja_en_su_sitio		;7dff   ; el mapa da la vuelta: de un borde se pasa al otro
	call lee_la_casilla		;7e02   ; que hay aqui y quien espera
	call mira_cuatro_casillas		;7e05   ; adelante, y los lados de cada una
	ret			;7e08
deja_en_su_sitio:		; el mapa da la vuelta: de un borde se pasa al otro
	ld a,(0e82eh)		;7e09   ; la X
	and 00fh		;7e0c
	ld (0e82eh),a		;7e0e   ; la X
	ld b,a			;7e11
	ld a,(0e82fh)		;7e12   ; la Y
	and 00fh		;7e15
	ld (0e82fh),a		;7e17   ; la Y
	rrca			;7e1a
	rrca			;7e1b
	rrca			;7e1c
	rrca			;7e1d
	or b			;7e1e
	ld (0e82bh),a		;7e1f   ; la casilla: Y por dieciseis, mas X
	ld a,(0e830h)		;7e22   ; el piso: 0 la ciudad, 1 a 5 bajo tierra, 6 los colores, 7 la torre
	and 007h		;7e25
	ld (0e830h),a		;7e27   ; el piso: 0 la ciudad, 1 a 5 bajo tierra, 6 los colores, 7 la torre
	ld a,(0e831h)		;7e2a   ; hacia donde mira: norte, este, sur, oeste
	and 003h		;7e2d
	ld (0e831h),a		;7e2f   ; hacia donde mira: norte, este, sur, oeste
	ld b,a			;7e32
	ld a,003h		;7e33
	sub b			;7e35
	ld (0e826h),a		;7e36   ; que dos bits son los de enfrente
	inc a			;7e39
	and 003h		;7e3a
	ld (0e829h),a		;7e3c   ; los de la izquierda
	dec a			;7e3f
	dec a			;7e40
	and 003h		;7e41
	ld (0e827h),a		;7e43   ; los de la derecha
	dec a			;7e46
	and 003h		;7e47
	ld (0e828h),a		;7e49   ; los de detras
	ret			;7e4c
lee_la_casilla:		; que hay aqui y quien espera
	ld hl,04100h		;7e4d
	ld a,(0e82bh)		;7e50   ; la casilla: Y por dieciseis, mas X
	ld e,a			;7e53
	ld a,(0e830h)		;7e54   ; el piso: 0 la ciudad, 1 a 5 bajo tierra, 6 los colores, 7 la torre
	ld d,a			;7e57
	add hl,de			;7e58
	ld (0e82ch),hl		;7e59   ; donde esta en el mapa
	ld de,00100h		;7e5c
	add hl,de			;7e5f
	ld a,(hl)			;7e60
	push af			;7e61
	and 00fh		;7e62
	ld (0e833h),a		;7e64   ; que casilla es
	pop af			;7e67
	and 0f0h		;7e68
	rrca			;7e6a
	rrca			;7e6b
	rrca			;7e6c
	rrca			;7e6d
	ld (0e832h),a		;7e6e   ; quien espera en esta casilla
	ret			;7e71
mira_cuatro_casillas:		; adelante, y los lados de cada una
	ld ix,0e80ah		;7e72   ; los cuatro muros de enfrente
	ld hl,(0e82ch)		;7e76   ; donde esta en el mapa
	ld b,004h		;7e79
una_casilla_mas_alla:
	push bc			;7e7b
	ld a,(0e826h)		;7e7c   ; que dos bits son los de enfrente
	ld (0e82ah),a		;7e7f   ; los que se miran ahora
	call muro_de_ese_lado		;7e82   ; dos bits
	ld (ix+000h),a		;7e85   ; su nombre
	ld a,(0e827h)		;7e88   ; los de la derecha
	ld (0e82ah),a		;7e8b   ; los que se miran ahora
	call muro_de_ese_lado		;7e8e   ; dos bits
	ld (ix+004h),a		;7e91
	ld a,(0e829h)		;7e94   ; los de la izquierda
	ld (0e82ah),a		;7e97   ; los que se miran ahora
	call muro_de_ese_lado		;7e9a   ; dos bits
	ld (ix+008h),a		;7e9d
	push hl			;7ea0
	call da_un_paso_a_un_lado		;7ea1
	ld a,(0e826h)		;7ea4   ; que dos bits son los de enfrente
	ld (0e82ah),a		;7ea7   ; los que se miran ahora
	call muro_de_ese_lado		;7eaa   ; dos bits
	ld (ix+00ch),a		;7ead   ; su vida
	pop hl			;7eb0
	push hl			;7eb1
	call da_un_paso_al_otro_lado		;7eb2
	call muro_de_ese_lado		;7eb5   ; dos bits
	ld (ix+010h),a		;7eb8   ; su arma; FFh, es el genio
	pop hl			;7ebb
	call da_un_paso_adelante		;7ebc
	inc ix		;7ebf
	pop bc			;7ec1
	djnz una_casilla_mas_alla		;7ec2
	ld a,(0e80ah)		;7ec4   ; los cuatro muros de enfrente
	ld (0e835h),a		;7ec7   ; lo que tiene delante: 0 nada, 1 puerta secreta, 2 muro, 3 puerta
	ld c,000h		;7eca
	ld hl,(0e82ch)		;7ecc   ; donde esta en el mapa
	ld a,(0e828h)		;7ecf   ; los de detras
	ld (0e82ah),a		;7ed2   ; los que se miran ahora
	call muro_de_ese_lado		;7ed5   ; dos bits
	cp 001h		;7ed8
	jr nz,hay_puerta_secreta		;7eda
	ld c,001h		;7edc
hay_puerta_secreta:
	ld a,(0e80ah)		;7ede   ; los cuatro muros de enfrente
	cp 001h		;7ee1
	jr nz,hay_puerta_secreta_p1		;7ee3
	ld c,001h		;7ee5
hay_puerta_secreta_p1:
	ld a,(0e80eh)		;7ee7   ; los cuatro muros de la derecha
	cp 001h		;7eea
	jr nz,hay_puerta_secreta_p2		;7eec
	ld c,001h		;7eee
hay_puerta_secreta_p2:
	ld a,(0e812h)		;7ef0   ; los cuatro muros de la izquierda
	cp 001h		;7ef3
	jr nz,hay_puerta_secreta_p3		;7ef5
	ld c,001h		;7ef7
hay_puerta_secreta_p3:
	ld a,c			;7ef9
	ld (0e834h),a		;7efa   ; 1, hay una puerta secreta al lado
	ret			;7efd
muro_de_ese_lado:		; dos bits
	ld a,(0e82ah)		;7efe   ; los que se miran ahora
	ld b,a			;7f01
	inc b			;7f02
	ld a,(hl)			;7f03
muro_de_ese_lado_p1:
	dec b			;7f04
	jr z,muro_de_ese_lado_p2		;7f05
	rrca			;7f07
	rrca			;7f08
	jr muro_de_ese_lado_p1		;7f09
muro_de_ese_lado_p2:
	and 003h		;7f0b
	ret			;7f0d
da_un_paso_a_un_lado:
	push hl			;7f0e
	ld hl,07f2dh		;7f0f
	jr da_un_paso_adelante_p1		;7f12
da_un_paso_al_otro_lado:
	push hl			;7f14
	ld hl,07f31h		;7f15
	jr da_un_paso_adelante_p1		;7f18
da_un_paso_adelante:
	push hl			;7f1a
	ld hl,07f2bh		;7f1b
da_un_paso_adelante_p1:
	ld a,(0e831h)		;7f1e   ; hacia donde mira: norte, este, sur, oeste
	add a,a			;7f21   ; por 2
	ld e,a			;7f22
	ld d,000h		;7f23
	add hl,de			;7f25
	ld e,(hl)			;7f26
	inc hl			;7f27
	ld d,(hl)			;7f28
	ex de,hl			;7f29
	jp (hl)			;7f2a

; ----------------------------------------------------------------------
; DATOS casilla_de_al_lado: Segun hacia donde se mira
;   0x7f2b..0x7f39  (14 bytes)
DATA_casilla_de_al_lado:
	defb 039h,07fh,03fh,07fh,04dh,07fh,053h,07fh,039h,07fh,03fh,07fh,04dh,07fh	; 7f2b  9.?.M.S.9.?.M.

; ======================================================================
; CODIGO 0x7f39..0x804e  (277 bytes)
; ======================================================================


una_al_norte:
	pop hl			;7f39
	ld a,l			;7f3a
	sub 010h		;7f3b
	ld l,a			;7f3d
	ret			;7f3e
una_al_este:
	pop hl			;7f3f
	ld a,l			;7f40
	inc a			;7f41   ; una columna mas
	and 00fh		;7f42   ; sin salir de la fila: da la vuelta
	push af			;7f44
	ld a,l			;7f45
	and 0f0h		;7f46
	ld l,a			;7f48
	pop af			;7f49
	or l			;7f4a
	ld l,a			;7f4b
	ret			;7f4c
una_al_sur:
	pop hl			;7f4d
	ld a,l			;7f4e
	add a,010h		;7f4f
	ld l,a			;7f51
	ret			;7f52
una_al_oeste:
	pop hl			;7f53
	ld a,l			;7f54
	dec a			;7f55   ; una columna menos
	and 00fh		;7f56   ; sin salir de la fila: da la vuelta
	push af			;7f58
	ld a,l			;7f59
	and 0f0h		;7f5a
	ld l,a			;7f5c
	pop af			;7f5d
	or l			;7f5e
	ld l,a			;7f5f
	ret			;7f60
dibuja_los_muros:
	call lado_derecho		;7f61
	call lado_izquierdo		;7f64
	call enfrente		;7f67
	ret			;7f6a
lado_derecho:
	call muro_derecho_1		;7f6b
	ret nz			;7f6e   ; si habia muro, ya esta
	call hueco_derecho_1		;7f6f
	ret nz			;7f72
	call hueco_derecho_1_lejos		;7f73
	ret			;7f76
lado_izquierdo:
	call muro_izquierdo_1		;7f77
	ret nz			;7f7a   ; si habia muro, ya esta
	call hueco_izquierdo_1		;7f7b
	ret nz			;7f7e
	call hueco_izquierdo_1_lejos		;7f7f
	ret			;7f82
enfrente:
	ld a,(0e80ah)		;7f83   ; los cuatro muros de enfrente
	or a			;7f86
	jr z,si_enfrente_esta_abierto		;7f87
	call muro_pegado		;7f89
	ret			;7f8c
si_enfrente_esta_abierto:
	call segundo_a_la_derecha		;7f8d
	call segundo_a_la_izquierda		;7f90
	call segundo_enfrente		;7f93
	ret			;7f96
segundo_a_la_derecha:
	call muro_derecho_2		;7f97
	ret nz			;7f9a   ; si habia muro, ya esta
	call hueco_derecho_2		;7f9b
	ret nz			;7f9e
	call hueco_derecho_2_lejos		;7f9f
	ret			;7fa2
segundo_a_la_izquierda:
	call muro_izquierdo_2		;7fa3
	ret nz			;7fa6   ; si habia muro, ya esta
	call hueco_izquierdo_2		;7fa7
	ret nz			;7faa
	call hueco_izquierdo_2_lejos		;7fab
	ret			;7fae
segundo_enfrente:
	ld a,(0e80bh)		;7faf   ; los cuatro muros de enfrente
	or a			;7fb2
	jr z,si_el_segundo_esta_abierto		;7fb3
	call muro_a_dos_pasos		;7fb5   ; con lo que haya detras
	ret			;7fb8
si_el_segundo_esta_abierto:
	call tercero_a_la_derecha		;7fb9
	call tercero_a_la_izquierda		;7fbc
	call tercero_enfrente		;7fbf
	ret			;7fc2
tercero_a_la_derecha:
	call muro_derecho_3		;7fc3
	ret nz			;7fc6   ; si habia muro, ya esta
	call hueco_derecho_3		;7fc7
	ret nz			;7fca
	call hueco_derecho_3_lejos		;7fcb
	ret			;7fce
tercero_a_la_izquierda:
	call muro_izquierdo_3		;7fcf
	ret nz			;7fd2   ; si habia muro, ya esta
	call hueco_izquierdo_3		;7fd3
	ret nz			;7fd6
	call hueco_izquierdo_3_lejos		;7fd7
	ret			;7fda
tercero_enfrente:
	ld a,(0e80ch)		;7fdb   ; los cuatro muros de enfrente
	or a			;7fde
	jr z,tercero_enfrente_p1		;7fdf
	call muro_a_tres_pasos		;7fe1   ; con lo que haya detras
	ret			;7fe4
tercero_enfrente_p1:
	call cuarto_a_la_derecha		;7fe5
	call cuarto_a_la_izquierda		;7fe8
	call muro_al_fondo		;7feb
	ret			;7fee
cuarto_a_la_derecha:
	call muro_derecho_4		;7fef
	ret nz			;7ff2
	call hueco_derecho_4		;7ff3
	ret			;7ff6
cuarto_a_la_izquierda:
	call muro_izquierdo_4		;7ff7
	ret nz			;7ffa
	call hueco_izquierdo_4		;7ffb
	ret			;7ffe
muro_pegado:
	call color_de_frente		;7fff   ; segun sea muro, puerta secreta o puerta
	ld de,00208h		;8002
	ld bc,00608h		;8005
	ld a,054h		;8008
	call pinta_un_muro		;800a   ; C columnas por B filas
	ld de,00808h		;800d
	ld bc,00208h		;8010
	ld a,014h		;8013
	call pinta_la_parte_de_abajo		;8015   ; las otras dos filas
	ld a,(0e80ah)		;8018   ; los cuatro muros de enfrente
	cp 003h		;801b   ; una puerta: con su adorno
	jr nz,muro_pegado_p1		;801d
	ld hl,(0f3c7h)		;801f   ; la tabla de los nombres
	ld de,000b5h		;8022
	add hl,de			;8025
	ld a,e			;8026
	call 0004dh		;8027   ; BIOS WRTVRM - Writes data in VRAM
	call esquina_de_la_vista		;802a   ; HL, donde empieza el dibujo en tres dimensiones
	ld de,00510h		;802d
	add hl,de			;8030
	push hl			;8031
	ex de,hl			;8032
	ld hl,0804eh		;8033   ; pomo
	ld bc,00008h		;8036
	call 0005ch		;8039   ; BIOS LDIRVM - Block transfers to VRAM from memory
	pop hl			;803c
	ld de,(0e823h)		;803d   ; de la forma a su color, en la VRAM
	add hl,de			;8041
	ld a,(0e839h)		;8042   ; el color de las puertas
	ld bc,00008h		;8045
	call 00056h		;8048   ; BIOS FILVRM - Fills VRAM with value
muro_pegado_p1:
	jp dibujado		;804b   ; ya esta: no hace falta mirar mas lejos

; ----------------------------------------------------------------------
; DATOS pomo: De las puertas
;   0x804e..0x8056  (8 bytes)
DATA_pomo:
	defb 000h,000h,03ch,03ch,03ch,03ch,000h,000h	; 804e  ..<<<<..

; ======================================================================
; CODIGO 0x8056..0x822d  (471 bytes)
; ======================================================================


pinta_un_muro:		; C columnas por B filas
	call raya_de_arriba_del_muro		;8056
	ld d,000h		;8059
	call numera_el_muro		;805b   ; los numeros de caracter, para pintarlo
	ret			;805e
raya_de_arriba_del_muro:
	push af			;805f
	push bc			;8060
	ld a,c			;8061
	ld (0e81eh),a		;8062   ; cuantas columnas
	call esquina_de_la_vista		;8065   ; HL, donde empieza el dibujo en tres dimensiones
	add hl,de			;8068
	call un_caracter_lleno		;8069   ; ocho lineas del color del muro
	pop bc			;806c
	pop af			;806d
	ld hl,(0f3c7h)		;806e   ; la tabla de los nombres
	ld e,a			;8071
	ret			;8072
numera_el_muro:		; los numeros de caracter, para pintarlo
	add hl,de			;8073
numera_el_muro_p1:
	push hl			;8074
	push af			;8075
	ld a,(0e81eh)		;8076   ; cuantas columnas
	ld c,a			;8079
	pop af			;807a
numera_el_muro_p2:
	push af			;807b
	call 0004dh		;807c   ; BIOS WRTVRM - Writes data in VRAM
	pop af			;807f
	inc hl			;8080
	dec c			;8081
	jr nz,numera_el_muro_p2		;8082
	pop hl			;8084
	ld de,00020h		;8085   ; un renglon de la pantalla
	add hl,de			;8088
	djnz numera_el_muro_p1		;8089
	ret			;808b
pinta_la_parte_de_abajo:		; las otras dos filas
	call raya_de_arriba_del_muro		;808c
	ld d,001h		;808f
	call numera_el_muro		;8091   ; los numeros de caracter, para pintarlo
	ret			;8094
muro_a_dos_pasos:
	call color_de_frente		;8095   ; segun sea muro, puerta secreta o puerta
	ld de,00418h		;8098
	ld bc,00404h		;809b
	ld a,096h		;809e
	call pinta_un_muro		;80a0   ; C columnas por B filas
	jp dibujado		;80a3   ; ya esta: no hace falta mirar mas lejos
muro_a_tres_pasos:
	call color_de_frente		;80a6   ; segun sea muro, puerta secreta o puerta
	ld de,00520h		;80a9
	ld bc,00202h		;80ac
	ld a,0b7h		;80af
	call pinta_un_muro		;80b1   ; C columnas por B filas
	jp dibujado		;80b4   ; ya esta: no hace falta mirar mas lejos
muro_al_fondo:
	ld a,(0e80dh)		;80b7   ; los cuatro muros de enfrente
	or a			;80ba
	ret z			;80bb
	call color_de_frente		;80bc   ; segun sea muro, puerta secreta o puerta
	call esquina_de_la_vista		;80bf   ; HL, donde empieza el dibujo en tres dimensiones
	ld a,(0e815h)		;80c2   ; los cuatro muros de la izquierda
	or a			;80c5
	jr nz,muro_al_fondo_p1		;80c6
	ld a,(0e81dh)		;80c8   ; lo que hay detras de los huecos de la izquierda
	or a			;80cb
	jr z,muro_al_fondo_p2		;80cc
muro_al_fondo_p1:
	ld de,00524h		;80ce
	call pinta_un_pico		;80d1   ; la punta donde se juntan dos muros
	ld de,00620h		;80d4
	call pinta_un_pico		;80d7   ; la punta donde se juntan dos muros
	jr muro_al_fondo_p3		;80da
muro_al_fondo_p2:
	push hl			;80dc
	ld de,00524h		;80dd
	add hl,de			;80e0
	ld a,00fh		;80e1
	call mezcla_un_trozo		;80e3   ; medio caracter, sin borrar el otro medio
	ld de,000fch		;80e6
	add hl,de			;80e9
	ld a,00fh		;80ea
	call mezcla_un_trozo		;80ec   ; medio caracter, sin borrar el otro medio
	pop hl			;80ef
muro_al_fondo_p3:
	ld a,(0e811h)		;80f0   ; los cuatro muros de la derecha
	or a			;80f3
	jr nz,muro_al_fondo_p4		;80f4
	ld a,(0e819h)		;80f6   ; lo que hay detras de los huecos de la derecha
	or a			;80f9
	jr z,muro_al_fondo_p5		;80fa
muro_al_fondo_p4:
	ld de,0052ch		;80fc
	call pinta_un_pico		;80ff   ; la punta donde se juntan dos muros
	ld de,00628h		;8102
	call pinta_un_pico		;8105   ; la punta donde se juntan dos muros
	jr muro_al_fondo_p6		;8108
muro_al_fondo_p5:
	ld de,0052ch		;810a
	add hl,de			;810d
	ld a,0f0h		;810e
	call mezcla_un_trozo		;8110   ; medio caracter, sin borrar el otro medio
	ld de,000fch		;8113
	add hl,de			;8116
	ld a,0f0h		;8117
	call mezcla_un_trozo		;8119   ; medio caracter, sin borrar el otro medio
muro_al_fondo_p6:
	jp dibujado		;811c   ; ya esta: no hace falta mirar mas lejos
mezcla_un_trozo:		; medio caracter, sin borrar el otro medio
	push hl			;811f
	ld (0e820h),a		;8120   ; cuantos puntos, o lo que se mezcla
	ld b,004h		;8123
mezcla_un_trozo_p1:
	call 0004ah		;8125   ; BIOS RDVRM - Reads the content of VRAM
	ld e,a			;8128
	ld a,(0e820h)		;8129   ; cuantos puntos, o lo que se mezcla
	or e			;812c
	call 0004dh		;812d   ; BIOS WRTVRM - Writes data in VRAM
	push hl			;8130
	ld de,(0e823h)		;8131   ; de la forma a su color, en la VRAM
	add hl,de			;8135
	call 0004ah		;8136   ; BIOS RDVRM - Reads the content of VRAM
	and 00fh		;8139
	ld e,a			;813b
	ld a,(0e81fh)		;813c   ; de que color
	or e			;813f
	call 0004dh		;8140   ; BIOS WRTVRM - Writes data in VRAM
	pop hl			;8143
	inc hl			;8144
	djnz mezcla_un_trozo_p1		;8145
	pop hl			;8147
	ret			;8148
pinta_un_pico:		; la punta donde se juntan dos muros
	push hl			;8149
	add hl,de			;814a
	ld de,(0e823h)		;814b   ; de la forma a su color, en la VRAM
	add hl,de			;814f
	ld b,004h		;8150
	ld a,(0e81fh)		;8152   ; de que color
	and 0f0h		;8155
	rrca			;8157
	rrca			;8158
	rrca			;8159
	rrca			;815a
pinta_un_pico_p1:
	push af			;815b
	call 0004ah		;815c   ; BIOS RDVRM - Reads the content of VRAM
	and 0f0h		;815f
	ld c,a			;8161
	pop af			;8162
	or c			;8163
	call 0004dh		;8164   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;8167
	djnz pinta_un_pico_p1		;8168
	pop hl			;816a
	ret			;816b
muro_derecho_1:
	ld a,(0e80eh)		;816c   ; los cuatro muros de la derecha
	or a			;816f
	ret z			;8170
	call color_de_lado		;8171   ; segun sea muro, puerta secreta o puerta
	call esquina_de_la_vista		;8174   ; HL, donde empieza el dibujo en tres dimensiones
	ld de,00148h		;8177
	add hl,de			;817a
	call cuesta_derecha_arriba		;817b   ; un caracter en cuesta
	ld de,00700h		;817e
	add hl,de			;8181
	call un_caracter_lleno		;8182   ; ocho lineas del color del muro
	call una_fila_mas_abajo		;8185   ; HL, una fila mas abajo
	call un_caracter_lleno		;8188   ; ocho lineas del color del muro
	call una_fila_mas_abajo		;818b   ; HL, una fila mas abajo
	call cuesta_derecha_abajo		;818e   ; un caracter en cuesta
	ld de,00248h		;8191
	ld bc,00601h		;8194
	ld a,05ch		;8197
	call pinta_un_muro		;8199   ; C columnas por B filas
	jp dibujado		;819c   ; ya esta: no hace falta mirar mas lejos
muro_derecho_2:
	ld a,(0e80fh)		;819f   ; los cuatro muros de la derecha
	or a			;81a2
	ret z			;81a3
	call color_de_lado		;81a4   ; segun sea muro, puerta secreta o puerta
	call esquina_de_la_vista		;81a7   ; HL, donde empieza el dibujo en tres dimensiones
	ld de,00240h		;81aa
	add hl,de			;81ad
	call cuesta_derecha_arriba		;81ae   ; un caracter en cuesta
	ld de,000f8h		;81b1
	add hl,de			;81b4
	call cuesta_derecha_arriba		;81b5   ; un caracter en cuesta
	ld de,00008h		;81b8
	add hl,de			;81bb
	call un_caracter_lleno		;81bc   ; ocho lineas del color del muro
	ld de,004f8h		;81bf
	add hl,de			;81c2
	call cuesta_derecha_abajo		;81c3   ; un caracter en cuesta
	ld de,00008h		;81c6
	add hl,de			;81c9
	call un_caracter_lleno		;81ca   ; ocho lineas del color del muro
	ld de,00100h		;81cd
	add hl,de			;81d0
	call cuesta_derecha_abajo		;81d1   ; un caracter en cuesta
	ld de,00438h		;81d4
	ld bc,00402h		;81d7
	ld a,09ah		;81da
	call pinta_un_muro		;81dc   ; C columnas por B filas
	jp dibujado		;81df   ; ya esta: no hace falta mirar mas lejos
muro_derecho_3:
	ld a,(0e810h)		;81e2   ; los cuatro muros de la derecha
	or a			;81e5
	ret z			;81e6
	call color_de_lado		;81e7   ; segun sea muro, puerta secreta o puerta
	call esquina_de_la_vista		;81ea   ; HL, donde empieza el dibujo en tres dimensiones
	ld de,00430h		;81ed
	add hl,de			;81f0
	call cuesta_derecha_arriba		;81f1   ; un caracter en cuesta
	ld de,00300h		;81f4
	add hl,de			;81f7
	call cuesta_derecha_abajo		;81f8   ; un caracter en cuesta
	ld de,00530h		;81fb
	ld bc,00201h		;81fe
	ld a,0b9h		;8201
	call pinta_un_muro		;8203   ; C columnas por B filas
	jp dibujado		;8206   ; ya esta: no hace falta mirar mas lejos
muro_derecho_4:
	ld a,(0e811h)		;8209   ; los cuatro muros de la derecha
	or a			;820c
	ret z			;820d
	call color_de_lado		;820e   ; segun sea muro, puerta secreta o puerta
	call esquina_de_la_vista		;8211   ; HL, donde empieza el dibujo en tres dimensiones
	push hl			;8214
	ld de,00528h		;8215   ; fila 5, punto 40
	add hl,de			;8218
	ld de,0822dh		;8219   ; pico del fondo A
	call pinta_el_pico		;821c   ; la punta donde se juntan dos muros
	ld de,00104h		;821f   ; fila 1, punto 4
	add hl,de			;8222
	ld de,08231h		;8223
	call pinta_el_pico		;8226   ; la punta donde se juntan dos muros
	pop hl			;8229
	jp hueco_derecho_4_trozo		;822a

; ----------------------------------------------------------------------
; DATOS pico_del_fondo_A: Para el ultimo muro
;   0x822d..0x8235  (8 bytes)
DATA_pico_del_fondo_A:
	defb 001h,003h,007h,00fh,00fh,007h,003h,001h	; 822d  ........

; ======================================================================
; CODIGO 0x8235..0x8317  (226 bytes)
; ======================================================================


pinta_el_pico:		; la punta donde se juntan dos muros
	push hl			;8235
	ld b,004h		;8236   ; 4 veces
pinta_el_pico_p1:
	call 0004ah		;8238   ; BIOS RDVRM - Reads the content of VRAM
	ex de,hl			;823b
	or (hl)			;823c
	ex de,hl			;823d
	call 0004dh		;823e   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;8241
	inc de			;8242
	djnz pinta_el_pico_p1		;8243
	pop hl			;8245
	push hl			;8246
	ld de,(0e823h)		;8247   ; de la forma a su color, en la VRAM
	add hl,de			;824b
	ld bc,00004h		;824c
	ld a,(0e81fh)		;824f   ; de que color
	call 00056h		;8252   ; BIOS FILVRM - Fills VRAM with value
	pop hl			;8255
	ret			;8256
muro_izquierdo_1:
	ld a,(0e812h)		;8257   ; los cuatro muros de la izquierda
	or a			;825a
	ret z			;825b
	call color_de_lado		;825c   ; segun sea muro, puerta secreta o puerta
	call esquina_de_la_vista		;825f   ; HL, donde empieza el dibujo en tres dimensiones
	call una_fila_mas_abajo		;8262   ; HL, una fila mas abajo
	call cuesta_izquierda_arriba		;8265   ; un caracter en cuesta
	ld de,00700h		;8268   ; siete filas mas abajo
	add hl,de			;826b
	call un_caracter_lleno		;826c   ; ocho lineas del color del muro
	call una_fila_mas_abajo		;826f   ; HL, una fila mas abajo
	call un_caracter_lleno		;8272   ; ocho lineas del color del muro
	call una_fila_mas_abajo		;8275   ; HL, una fila mas abajo
	call cuesta_izquierda_abajo		;8278   ; un caracter en cuesta
	ld de,00200h		;827b
	ld bc,00601h		;827e
	ld a,053h		;8281
	call pinta_un_muro		;8283   ; C columnas por B filas
	jp dibujado		;8286   ; ya esta: no hace falta mirar mas lejos
muro_izquierdo_2:
	ld a,(0e813h)		;8289   ; los cuatro muros de la izquierda
	or a			;828c
	ret z			;828d
	call color_de_lado		;828e   ; segun sea muro, puerta secreta o puerta
	call esquina_de_la_vista		;8291   ; HL, donde empieza el dibujo en tres dimensiones
	ld de,00208h		;8294   ; fila 2, punto 8
	add hl,de			;8297
	call cuesta_izquierda_arriba		;8298   ; un caracter en cuesta
	ld de,00100h		;829b   ; una fila mas abajo
	add hl,de			;829e
	call un_caracter_lleno		;829f   ; ocho lineas del color del muro
	ld de,00008h		;82a2   ; un caracter a la derecha
	add hl,de			;82a5
	call cuesta_izquierda_arriba		;82a6   ; un caracter en cuesta
	ld de,004f8h		;82a9   ; fila 4, punto 248
	add hl,de			;82ac
	call un_caracter_lleno		;82ad   ; ocho lineas del color del muro
	ld de,00008h		;82b0   ; un caracter a la derecha
	add hl,de			;82b3
	call cuesta_izquierda_abajo		;82b4   ; un caracter en cuesta
	ld de,000f8h		;82b7   ; una fila mas abajo y un caracter a la izquierda
	add hl,de			;82ba
	call cuesta_izquierda_abajo		;82bb   ; un caracter en cuesta
	ld de,00408h		;82be
	ld bc,00402h		;82c1
	ld a,094h		;82c4
	call pinta_un_muro		;82c6   ; C columnas por B filas
	jp dibujado		;82c9   ; ya esta: no hace falta mirar mas lejos
muro_izquierdo_3:
	ld a,(0e814h)		;82cc   ; los cuatro muros de la izquierda
	or a			;82cf
	ret z			;82d0
	call color_de_lado		;82d1   ; segun sea muro, puerta secreta o puerta
	call esquina_de_la_vista		;82d4   ; HL, donde empieza el dibujo en tres dimensiones
	ld de,00418h		;82d7   ; fila 4, punto 24
	add hl,de			;82da
	call cuesta_izquierda_arriba		;82db   ; un caracter en cuesta
	ld de,00300h		;82de   ; tres filas mas abajo
	add hl,de			;82e1
	call cuesta_izquierda_abajo		;82e2   ; un caracter en cuesta
	ld de,00518h		;82e5
	ld bc,00201h		;82e8
	ld a,0b6h		;82eb
	call pinta_un_muro		;82ed   ; C columnas por B filas
	jp dibujado		;82f0   ; ya esta: no hace falta mirar mas lejos
muro_izquierdo_4:
	ld a,(0e815h)		;82f3   ; los cuatro muros de la izquierda
	or a			;82f6
	ret z			;82f7
	call color_de_lado		;82f8   ; segun sea muro, puerta secreta o puerta
	call esquina_de_la_vista		;82fb   ; HL, donde empieza el dibujo en tres dimensiones
	push hl			;82fe
	ld de,00520h		;82ff   ; fila 5, punto 32
	add hl,de			;8302
	ld de,08317h		;8303   ; pico del fondo B
	call pinta_el_pico		;8306   ; la punta donde se juntan dos muros
	ld de,00104h		;8309   ; fila 1, punto 4
	add hl,de			;830c
	ld de,0831bh		;830d
	call pinta_el_pico		;8310   ; la punta donde se juntan dos muros
	pop hl			;8313
	jp hueco_izquierdo_4_trozo		;8314

; ----------------------------------------------------------------------
; DATOS pico_del_fondo_B: Para el ultimo muro
;   0x8317..0x831f  (8 bytes)
DATA_pico_del_fondo_B:
	defb 080h,0c0h,0e0h,0f0h,0f0h,0e0h,0c0h,080h	; 8317  ........

; ======================================================================
; CODIGO 0x831f..0x8501  (482 bytes)
; ======================================================================


hueco_derecho_1:
	ld a,(0e816h)		;831f   ; lo que hay detras de los huecos de la derecha
	or a			;8322
	ret z			;8323
	call color_de_frente		;8324   ; segun sea muro, puerta secreta o puerta
	call esquina_de_la_vista		;8327   ; HL, donde empieza el dibujo en tres dimensiones
	ld de,00848h		;832a   ; fila 8, punto 72
	add hl,de			;832d
	call un_caracter_lleno		;832e   ; ocho lineas del color del muro
	call una_fila_mas_abajo		;8331   ; HL, una fila mas abajo
	call un_caracter_lleno		;8334   ; ocho lineas del color del muro
	ld de,00248h		;8337
	ld bc,00601h		;833a
	ld a,05ch		;833d
	call pinta_un_muro		;833f   ; C columnas por B filas
	jp dibujado		;8342   ; ya esta: no hace falta mirar mas lejos
hueco_derecho_1_lejos:
	call hay_muro_derecho_2		;8345
	ret z			;8348
	call color_de_frente		;8349   ; segun sea muro, puerta secreta o puerta
	ld de,00448h		;834c
	ld bc,00401h		;834f
	ld a,09ch		;8352
	call pinta_un_muro		;8354   ; C columnas por B filas
	jp dibujado		;8357   ; ya esta: no hace falta mirar mas lejos
hueco_derecho_2:
	call hay_muro_derecho_2		;835a
	ret z			;835d
	call color_de_frente		;835e   ; segun sea muro, puerta secreta o puerta
	ld de,00438h		;8361
	ld bc,00402h		;8364
	ld a,09ah		;8367
	call pinta_un_muro		;8369   ; C columnas por B filas
	jp dibujado		;836c   ; ya esta: no hace falta mirar mas lejos
hay_muro_derecho_2:
	ld a,(0e817h)		;836f   ; lo que hay detras de los huecos de la derecha
	or a			;8372
	ret			;8373
hueco_derecho_2_lejos:
	call hay_muro_derecho_3		;8374
	ret z			;8377
	call color_de_frente		;8378   ; segun sea muro, puerta secreta o puerta
	ld de,00538h		;837b
	ld bc,00201h		;837e
	ld a,0bah		;8381
	call pinta_un_muro		;8383   ; C columnas por B filas
	jp dibujado		;8386   ; ya esta: no hace falta mirar mas lejos
hueco_derecho_3:
	call hay_muro_derecho_3		;8389
	ret z			;838c
	call color_de_frente		;838d   ; segun sea muro, puerta secreta o puerta
	ld de,00530h		;8390
	ld bc,00201h		;8393
	ld a,0b9h		;8396
	call pinta_un_muro		;8398   ; C columnas por B filas
	jp dibujado		;839b   ; ya esta: no hace falta mirar mas lejos
hueco_derecho_3_p1:
	ret			;839e
hay_muro_derecho_3:
	ld a,(0e818h)		;839f   ; lo que hay detras de los huecos de la derecha
	or a			;83a2
	ret			;83a3
hueco_derecho_3_lejos:
	call hay_muro_derecho_4		;83a4
	ret z			;83a7
	call color_de_frente		;83a8   ; segun sea muro, puerta secreta o puerta
	call esquina_de_la_vista		;83ab   ; HL, donde empieza el dibujo en tres dimensiones
	ld de,00534h		;83ae   ; fila 5, punto 52
	add hl,de			;83b1
	ld a,0f0h		;83b2
	call trozo_pequeno		;83b4   ; medio caracter
	ld de,000fch		;83b7   ; la otra mitad, una fila mas abajo
	add hl,de			;83ba
	ld a,0f0h		;83bb
	call trozo_pequeno		;83bd   ; medio caracter
	jp dibujado		;83c0   ; ya esta: no hace falta mirar mas lejos
trozo_pequeno:		; medio caracter
	push hl			;83c3
	ld bc,00004h		;83c4
	call 00056h		;83c7   ; BIOS FILVRM - Fills VRAM with value
	pop hl			;83ca
	push hl			;83cb
	ld de,(0e823h)		;83cc   ; de la forma a su color, en la VRAM
	add hl,de			;83d0
	ld a,(0e81fh)		;83d1   ; de que color
	ld bc,00004h		;83d4
	call 00056h		;83d7   ; BIOS FILVRM - Fills VRAM with value
	pop hl			;83da
	ret			;83db
hueco_derecho_4:
	call hay_muro_derecho_4		;83dc
	ret z			;83df
	call color_de_frente		;83e0   ; segun sea muro, puerta secreta o puerta
	call esquina_de_la_vista		;83e3   ; HL, donde empieza el dibujo en tres dimensiones
hueco_derecho_4_trozo:
	ld de,0052ch		;83e6   ; fila 5, punto 44
	add hl,de			;83e9
	ld a,00fh		;83ea
	call mezcla_un_trozo		;83ec   ; medio caracter, sin borrar el otro medio
	ld de,000fch		;83ef   ; la otra mitad, una fila mas abajo
	add hl,de			;83f2
	ld a,00fh		;83f3
	call mezcla_un_trozo		;83f5   ; medio caracter, sin borrar el otro medio
	jp dibujado		;83f8   ; ya esta: no hace falta mirar mas lejos
hay_muro_derecho_4:
	ld a,(0e819h)		;83fb   ; lo que hay detras de los huecos de la derecha
	or a			;83fe
	ret			;83ff
hueco_izquierdo_1:
	ld a,(0e81ah)		;8400   ; lo que hay detras de los huecos de la izquierda
	or a			;8403
	ret z			;8404
	call color_de_frente		;8405   ; segun sea muro, puerta secreta o puerta
	call esquina_de_la_vista		;8408   ; HL, donde empieza el dibujo en tres dimensiones
	ld de,00800h		;840b   ; fila 8, punto 0
	add hl,de			;840e
	call un_caracter_lleno		;840f   ; ocho lineas del color del muro
	call una_fila_mas_abajo		;8412   ; HL, una fila mas abajo
	call un_caracter_lleno		;8415   ; ocho lineas del color del muro
	ld de,00200h		;8418
	ld bc,00601h		;841b
	ld a,053h		;841e
	call pinta_un_muro		;8420   ; C columnas por B filas
	jp dibujado		;8423   ; ya esta: no hace falta mirar mas lejos
hueco_izquierdo_2:
	call hay_muro_izquierdo_2		;8426
	ret z			;8429
	call color_de_frente		;842a   ; segun sea muro, puerta secreta o puerta
	ld de,00408h		;842d
	ld bc,00402h		;8430
	ld a,094h		;8433
	call pinta_un_muro		;8435   ; C columnas por B filas
	jp dibujado		;8438   ; ya esta: no hace falta mirar mas lejos
hueco_izquierdo_1_lejos:
	call hay_muro_izquierdo_2		;843b
	ret z			;843e
	call color_de_frente		;843f   ; segun sea muro, puerta secreta o puerta
	ld de,00400h		;8442
	ld bc,00401h		;8445
	ld a,093h		;8448
	call pinta_un_muro		;844a   ; C columnas por B filas
	ret			;844d
hay_muro_izquierdo_2:
	ld a,(0e81bh)		;844e   ; lo que hay detras de los huecos de la izquierda
	or a			;8451
	ret			;8452
hueco_izquierdo_3:
	call hay_muro_izquierdo_3		;8453
	ret z			;8456
	call color_de_frente		;8457   ; segun sea muro, puerta secreta o puerta
	ld de,00518h		;845a
	ld bc,00201h		;845d
	ld a,0b6h		;8460
	call pinta_un_muro		;8462   ; C columnas por B filas
	jp dibujado		;8465   ; ya esta: no hace falta mirar mas lejos
hueco_izquierdo_2_lejos:
	call hay_muro_izquierdo_3		;8468
	ret z			;846b
	call color_de_frente		;846c   ; segun sea muro, puerta secreta o puerta
	ld de,00510h		;846f
	ld bc,00201h		;8472
	ld a,0b5h		;8475
	call pinta_un_muro		;8477   ; C columnas por B filas
	ret			;847a
hay_muro_izquierdo_3:
	ld a,(0e81ch)		;847b   ; lo que hay detras de los huecos de la izquierda
	or a			;847e
	ret			;847f
hueco_izquierdo_4:
	call hay_muro_izquierdo_4		;8480
	ret z			;8483
	call color_de_frente		;8484   ; segun sea muro, puerta secreta o puerta
	call esquina_de_la_vista		;8487   ; HL, donde empieza el dibujo en tres dimensiones
hueco_izquierdo_4_trozo:
	ld de,00524h		;848a   ; fila 5, punto 36
	add hl,de			;848d
	ld a,0f0h		;848e
	call mezcla_un_trozo		;8490   ; medio caracter, sin borrar el otro medio
	ld de,000fch		;8493   ; la otra mitad, una fila mas abajo
	add hl,de			;8496
	ld a,0f0h		;8497
	call mezcla_un_trozo		;8499   ; medio caracter, sin borrar el otro medio
	jp dibujado		;849c   ; ya esta: no hace falta mirar mas lejos
hueco_izquierdo_4_trozo_p1:
	ret			;849f
hueco_izquierdo_3_lejos:
	call hay_muro_izquierdo_4		;84a0
	ret z			;84a3
	call color_de_frente		;84a4   ; segun sea muro, puerta secreta o puerta
	call esquina_de_la_vista		;84a7   ; HL, donde empieza el dibujo en tres dimensiones
	ld de,0051ch		;84aa   ; fila 5, punto 28
	add hl,de			;84ad
	ld a,00fh		;84ae
	call trozo_pequeno		;84b0   ; medio caracter
	ld de,000fch		;84b3   ; la otra mitad, una fila mas abajo
	add hl,de			;84b6
	ld a,00fh		;84b7
	call trozo_pequeno		;84b9   ; medio caracter
	jp dibujado		;84bc   ; ya esta: no hace falta mirar mas lejos
hay_muro_izquierdo_4:
	ld a,(0e81dh)		;84bf   ; lo que hay detras de los huecos de la izquierda
	or a			;84c2
	ret			;84c3
una_fila_mas_abajo:		; HL, una fila mas abajo
	ld de,00100h		;84c4   ; una fila mas abajo
	add hl,de			;84c7
	ret			;84c8
un_caracter_lleno:		; ocho lineas del color del muro
	push hl			;84c9
	ld a,0ffh		;84ca
	ld bc,00008h		;84cc
	call 00056h		;84cf   ; BIOS FILVRM - Fills VRAM with value
	pop hl			;84d2
	push hl			;84d3
	ld de,(0e823h)		;84d4   ; de la forma a su color, en la VRAM
	add hl,de			;84d8
	ld a,(0e81fh)		;84d9   ; de que color
	ld bc,00008h		;84dc
	call 00056h		;84df   ; BIOS FILVRM - Fills VRAM with value
	pop hl			;84e2
	ret			;84e3
cuesta_izquierda_arriba:		; un caracter en cuesta
	ld de,08501h		;84e4   ; cuesta A
pinta_la_cuesta:
	push hl			;84e7
	ex de,hl			;84e8
	ld bc,00008h		;84e9
	call 0005ch		;84ec   ; BIOS LDIRVM - Block transfers to VRAM from memory
	pop hl			;84ef
	push hl			;84f0
	ld de,(0e823h)		;84f1   ; de la forma a su color, en la VRAM
	add hl,de			;84f5
	ld a,(0e81fh)		;84f6   ; de que color
	ld bc,00008h		;84f9
	call 00056h		;84fc   ; BIOS FILVRM - Fills VRAM with value
	pop hl			;84ff
	ret			;8500

; ----------------------------------------------------------------------
; DATOS cuesta_A: Un caracter en diagonal
;   0x8501..0x8509  (8 bytes)
DATA_cuesta_A:
	defb 080h,0c0h,0e0h,0f0h,0f8h,0fch,0feh,0ffh	; 8501  ........

; ======================================================================
; CODIGO 0x8509..0x850e  (5 bytes)
; ======================================================================


cuesta_izquierda_abajo:		; un caracter en cuesta
	ld de,0850eh		;8509   ; cuesta B
	jr $-37		;850c

; ----------------------------------------------------------------------
; DATOS cuesta_B: Un caracter en diagonal
;   0x850e..0x8516  (8 bytes)
DATA_cuesta_B:
	defb 0ffh,0feh,0fch,0f8h,0f0h,0e0h,0c0h,080h	; 850e  ........

; ======================================================================
; CODIGO 0x8516..0x851b  (5 bytes)
; ======================================================================


cuesta_derecha_arriba:		; un caracter en cuesta
	ld de,0851bh		;8516   ; cuesta C
	jr $-50		;8519

; ----------------------------------------------------------------------
; DATOS cuesta_C: Un caracter en diagonal
;   0x851b..0x8523  (8 bytes)
DATA_cuesta_C:
	defb 001h,003h,007h,00fh,01fh,03fh,07fh,0ffh	; 851b  .....?..

; ======================================================================
; CODIGO 0x8523..0x8528  (5 bytes)
; ======================================================================


cuesta_derecha_abajo:		; un caracter en cuesta
	ld de,08528h		;8523   ; cuesta D
	jr $-63		;8526

; ----------------------------------------------------------------------
; DATOS cuesta_D: Un caracter en diagonal
;   0x8528..0x8530  (8 bytes)
DATA_cuesta_D:
	defb 0ffh,07fh,03fh,01fh,00fh,007h,003h,001h	; 8528  ..?.....

; ======================================================================
; CODIGO 0x8530..0x8869  (825 bytes)
; ======================================================================


esquina_de_la_vista:		; HL, donde empieza el dibujo en tres dimensiones
	push de			;8530
	ld hl,(0f3cbh)		;8531   ; la tabla de los dibujos de los caracteres
	ld de,00098h		;8534
	add hl,de			;8537
	pop de			;8538
	ret			;8539
dibujado:		; ya esta: no hace falta mirar mas lejos
	ld a,0ffh		;853a
	or a			;853c
	ret			;853d
color_de_frente:		; segun sea muro, puerta secreta o puerta
	cp 003h		;853e
	jr z,color_de_frente_p2		;8540
	cp 001h		;8542
	jr z,color_de_frente_p3		;8544
	ld a,(0e836h)		;8546   ; el color de los muros de frente
color_de_frente_p1:
	ld (0e81fh),a		;8549   ; de que color
	ret			;854c
color_de_frente_p2:
	ld a,(0e839h)		;854d   ; el color de las puertas
	jr color_de_frente_p1		;8550
color_de_frente_p3:
	ld a,(0e837h)		;8552   ; el color de las puertas secretas
	jr color_de_frente_p1		;8555
color_de_lado:		; segun sea muro, puerta secreta o puerta
	cp 003h		;8557
	jr z,color_de_frente_p2		;8559
	cp 001h		;855b
	jr z,color_de_frente_p3		;855d
	ld a,(0e838h)		;855f   ; el color de los muros de lado
	jr color_de_frente_p1		;8562

; ----------------------------------------------------------------------
; ===== LOS ENCUENTROS =====
; ----------------------------------------------------------------------
azar_hasta_C:		; A, un azar menor que C
	push de			;8564
	push hl			;8565
	push bc			;8566
	call azar		;8567   ; un byte
	pop bc			;856a
	push bc			;856b
	ld e,c			;856c
	call multiplica		;856d   ; HL, A por E
	ld a,h			;8570
	pop bc			;8571
	pop hl			;8572
	pop de			;8573
	ret			;8574
azar_hasta_C_p1:
	call azar_hasta_C		;8575   ; A, un azar menor que C
	add a,c			;8578
	ret			;8579
azar_hasta_C_p2:
	xor a			;857a   ; a cero
	ld (0e848h),a		;857b   ; cuantos han muerto
	call dos_golpes		;857e   ; dos ruidos
	call borra_lo_de_abajo		;8581   ; limpia el texto y los mensajes
	ld hl,089fah		;8584   ; "なにか ちかづいてきた !!"
	call escribe_un_mensaje		;8587   ; el primer byte es la fila
	call espera_de_lectura		;858a   ; mas larga cuanto mas alto el numero
	call borra_lo_de_abajo		;858d   ; limpia el texto y los mensajes
	xor a			;8590   ; a cero
	ld (0e8b7h),a		;8591   ; que bicho es; 0, gente
	jr viene_gente		;8594   ; uno o mas, con su nombre
empieza_la_pelea:
	call pinta_a_los_enemigos		;8596
	ld hl,00000h		;8599
	ld (0e84dh),hl		;859c   ; la vida de los tuyos
	ld a,(0e8b4h)		;859f   ; cuantos son en el grupo
	ld b,a			;85a2
suma_la_vida_de_los_tuyos:
	push bc			;85a3
	ld a,(0e8b4h)		;85a4   ; cuantos son en el grupo
	inc a			;85a7
	sub b			;85a8   ; del primero al ultimo
	call ficha_de		;85a9   ; IX, los datos del numero A
	ld e,(ix+00ch)		;85ac   ; su vida
	ld d,000h		;85af
	ld hl,(0e84dh)		;85b1   ; la vida de los tuyos
	add hl,de			;85b4
	ld (0e84dh),hl		;85b5   ; la vida de los tuyos
	pop bc			;85b8
	djnz suma_la_vida_de_los_tuyos		;85b9
	ld a,001h		;85bb
	ld (0e841h),a		;85bd   ; 1, hay pelea
no_hay_nadie:
	ret			;85c0
viene_gente:		; uno o mas, con su nombre
	ld a,001h		;85c1
	ld (0e8b5h),a		;85c3   ; cuantos son ellos
	ld a,003h		;85c6
	ld (0e847h),a		;85c8   ; quien lleva la lampara encendida; en el pueblo, lo que llevan los bichos
	call azar		;85cb   ; un byte
	and 002h		;85ce
	ld (0e851h),a		;85d0   ; distinto de cero, no quieren hablar
uno_mas:
	call azar		;85d3   ; un byte
	and 002h		;85d6
	or a			;85d8
	jr z,uno_mas_p1		;85d9
	ld a,(0e8b5h)		;85db   ; cuantos son ellos
	inc a			;85de
	ld (0e8b5h),a		;85df   ; cuantos son ellos
	cp 005h		;85e2
	jr nz,uno_mas		;85e4
uno_mas_p1:
	ld a,(0e8b5h)		;85e6   ; cuantos son ellos
	ld (0e8b6h),a		;85e9   ; cuantos de ellos se ven
	ld b,a			;85ec
inventa_a_una_persona:		; nombre, cabeza, ropa, nivel y numeros
	push bc			;85ed
	ld a,(0e8b5h)		;85ee   ; cuantos son ellos
	add a,006h		;85f1
	sub b			;85f3   ; las fichas de ellos empiezan en la seis
	call ficha_de		;85f4   ; IX, los datos del numero A
	push ix		;85f7
	pop hl			;85f9
	ld b,039h		;85fa   ; 57 veces
inventa_a_una_persona_p1:
	ld (hl),000h		;85fc
	inc hl			;85fe
	djnz inventa_a_una_persona_p1		;85ff
	call inventa_un_nombre		;8601   ; de dos a cuatro silabas
	ld c,003h		;8604   ; del 0 al 2
	call azar_hasta_C		;8606   ; A, un azar menor que C
	ld c,a			;8609
	ld a,(0e830h)		;860a   ; el piso: 0 la ciudad, 1 a 5 bajo tierra, 6 los colores, 7 la torre
	inc a			;860d
	sub c			;860e
	jr c,inventa_a_una_persona_p2		;860f
	jr z,inventa_a_una_persona_p2		;8611
	jr inventa_a_una_persona_p3		;8613
inventa_a_una_persona_p2:
	ld a,001h		;8615
inventa_a_una_persona_p3:
	ld (ix+01bh),a		;8617   ; su nivel de guerrero
	ld c,096h		;861a   ; del 0 al 149
	call azar_hasta_C		;861c   ; A, un azar menor que C
	ld (ix+01ch),a		;861f   ; su experiencia
	ld c,03ch		;8622   ; del 0 al 59
	call azar_hasta_C		;8624   ; A, un azar menor que C
	ld (ix+020h),a		;8627   ; su dinero, byte bajo
	ld c,032h		;862a   ; del 0 al 49
	call azar_hasta_C		;862c   ; A, un azar menor que C
	ld e,a			;862f
	ld a,(ix+01bh)		;8630   ; su nivel de guerrero
	call multiplica		;8633   ; HL, A por E
	ld e,(ix+020h)		;8636   ; su dinero, byte bajo
	ld d,000h		;8639
	add hl,de			;863b
	ld (ix+020h),l		;863c   ; su dinero, byte bajo
	ld (ix+021h),h		;863f   ; su dinero, byte alto
	ld c,009h		;8642
	ld a,(0e830h)		;8644   ; el piso: 0 la ciudad, 1 a 5 bajo tierra, 6 los colores, 7 la torre
	inc a			;8647
	ld b,a			;8648
	push bc			;8649
	call suma_de_azares		;864a   ; B veces un azar hasta C
	inc a			;864d
	ld (ix+00dh),a		;864e   ; su vida, entera
	ld (ix+00ch),a		;8651   ; su vida
	pop bc			;8654
	push bc			;8655
	call suma_de_azares		;8656   ; B veces un azar hasta C
	inc a			;8659
	ld (ix+00eh),a		;865a   ; su destreza
	pop bc			;865d
	ld c,005h		;865e
	call suma_de_azares		;8660   ; B veces un azar hasta C
	inc a			;8663
	ld (ix+00fh),a		;8664   ; su fuerza
	xor a			;8667
	ld (ix+010h),a		;8668   ; su arma; FFh, es el genio
	ld (ix+011h),a		;866b   ; su defensa
	ld c,014h		;866e   ; del 0 al 19
	call azar_hasta_C		;8670   ; A, un azar menor que C
	ld (ix+012h),a		;8673   ; su cabeza
	ld (ix+015h),a		;8676   ; su casco
	ld c,006h		;8679   ; del 0 al 5
	call azar_hasta_C		;867b   ; A, un azar menor que C
	or a			;867e
	jr nz,inventa_a_una_persona_p4		;867f
	ld c,005h		;8681   ; del 0 al 4
	call azar_hasta_C		;8683   ; A, un azar menor que C
	inc a			;8686
	ld (ix+016h),a		;8687   ; su armadura
	jr inventa_a_una_persona_p5		;868a
inventa_a_una_persona_p4:
	xor a			;868c
	ld (ix+016h),a		;868d   ; su armadura
	ld c,00ah		;8690   ; del 0 al 9
	call azar_hasta_C		;8692   ; A, un azar menor que C
	ld (ix+013h),a		;8695   ; su ropa
inventa_a_una_persona_p5:
	xor a			;8698
	ld (ix+014h),a		;8699   ; su escudo
	pop bc			;869c
	dec b			;869d
	jp nz,inventa_a_una_persona		;869e   ; nombre, cabeza, ropa, nivel y numeros
	ld a,005h		;86a1
	ld (0e846h),a		;86a3   ; de que lado han echado Doubler: menos de 6, los tuyos
	ld c,014h		;86a6   ; del 0 al 19
	call azar_hasta_C		;86a8   ; A, un azar menor que C
	or a			;86ab
	jr z,suma_la_vida_de_ellos		;86ac   ; lo que les queda entre todos
	ld a,(0e830h)		;86ae   ; el piso: 0 la ciudad, 1 a 5 bajo tierra, 6 los colores, 7 la torre
	or a			;86b1
	jr nz,gente_armada		;86b2
suma_la_vida_de_ellos:
	ld hl,00000h		;86b4
	ld (0e849h),hl		;86b7   ; la vida de todos ellos, al empezar
	ld a,(0e8b5h)		;86ba   ; cuantos son ellos
	ld b,a			;86bd
suma_la_vida_de_ellos_p1:
	push bc			;86be
	ld a,(0e8b5h)		;86bf   ; cuantos son ellos
	add a,006h		;86c2
	sub b			;86c4   ; las fichas de ellos empiezan en la seis
	call ficha_de		;86c5   ; IX, los datos del numero A
	ld a,(ix+00dh)		;86c8   ; su vida, entera
	ld e,a			;86cb
	ld d,000h		;86cc
	ld hl,(0e849h)		;86ce   ; la vida de todos ellos, al empezar
	add hl,de			;86d1
	ld (0e849h),hl		;86d2   ; la vida de todos ellos, al empezar
	pop bc			;86d5
	djnz suma_la_vida_de_ellos_p1		;86d6
	ld a,001h		;86d8
	ld (0e841h),a		;86da   ; 1, hay pelea
	ld hl,(0e849h)		;86dd   ; la vida de todos ellos, al empezar
	ld (0e84bh),hl		;86e0   ; la vida que les queda
	jp empieza_la_pelea		;86e3   ; los mide y los dibuja
gente_armada:
	ld a,(0e8b5h)		;86e6   ; cuantos son ellos
	ld b,a			;86e9
arma_a_uno:		; arma, escudo, casco y armadura, segun su nivel
	push bc			;86ea
	ld a,(0e8b5h)		;86eb   ; cuantos son ellos
	add a,006h		;86ee
	sub b			;86f0   ; las fichas de ellos empiezan en la seis
	call ficha_de		;86f1   ; IX, los datos del numero A
	ld c,009h		;86f4   ; del 0 al 8
	call azar_hasta_C		;86f6   ; A, un azar menor que C
	add a,(ix+00eh)		;86f9   ; su destreza
	ld (ix+00eh),a		;86fc   ; su destreza
	call azar_hasta_C		;86ff   ; A, un azar menor que C
	add a,(ix+00fh)		;8702   ; su fuerza
	ld (ix+00fh),a		;8705   ; su fuerza
	ld c,003h		;8708   ; del 0 al 2
	call azar_hasta_C		;870a   ; A, un azar menor que C
	ld c,a			;870d
	ld a,003h		;870e
	sub c			;8710
	add a,(ix+01bh)		;8711   ; su nivel de guerrero
	cp 00ah		;8714
	jr c,arma_a_uno_p1		;8716
	ld a,009h		;8718
arma_a_uno_p1:
	ld (ix+010h),a		;871a   ; su arma; FFh, es el genio
	cp 006h		;871d   ; lanza
	jr z,arma_a_uno_p3		;871f
	cp 008h		;8721   ; mandoble
	jr z,arma_a_uno_p3		;8723
	cp 009h		;8725   ; o hacha: sin escudo
	jr z,arma_a_uno_p3		;8727
	ld a,002h		;8729
	add a,(ix+01bh)		;872b   ; su nivel de guerrero
	ld c,a			;872e
	call azar_hasta_C		;872f   ; A, un azar menor que C
	cp 004h		;8732
	jr c,arma_a_uno_p2		;8734
	ld a,003h		;8736
arma_a_uno_p2:
	ld (ix+014h),a		;8738   ; su escudo
	add a,(ix+011h)		;873b   ; su defensa
	ld (ix+011h),a		;873e   ; su defensa
arma_a_uno_p3:
	ld a,(ix+01bh)		;8741   ; su nivel de guerrero
	ld c,a			;8744
	call azar_hasta_C		;8745   ; A, un azar menor que C
	ld l,a			;8748
	ld h,000h		;8749
	ld a,003h		;874b
	call divide		;874d   ; C, HL entre A
	cp 004h		;8750
	jr c,arma_a_uno_p4		;8752
	ld a,003h		;8754
arma_a_uno_p4:
	or a			;8756
	jr z,arma_a_uno_p5		;8757
	add a,014h		;8759
arma_a_uno_p5:
	ld (ix+015h),a		;875b   ; su casco
	ld c,004h		;875e   ; del 0 al 3
	call azar_hasta_C		;8760   ; A, un azar menor que C
	ld c,a			;8763
	ld a,(ix+01bh)		;8764   ; su nivel de guerrero
	inc a			;8767
	sub c			;8768
	jr nc,arma_a_uno_p6		;8769
	ld a,000h		;876b   ; ¿es cero?
arma_a_uno_p6:
	cp 006h		;876d
	jr c,arma_a_uno_p7		;876f
	ld a,005h		;8771
arma_a_uno_p7:
	add a,a			;8773   ; por 2
	add a,(ix+011h)		;8774   ; su defensa
	ld (ix+011h),a		;8777   ; su defensa
	srl a		;877a   ; entre 2
	cp 006h		;877c
	jr c,arma_a_uno_p8		;877e
	ld a,005h		;8780
arma_a_uno_p8:
	ld (ix+016h),a		;8782   ; su armadura
	pop bc			;8785
	dec b			;8786
	jp nz,arma_a_uno		;8787   ; arma, escudo, casco y armadura, segun su nivel
	ld a,00ah		;878a
	ld (0e846h),a		;878c   ; de que lado han echado Doubler: menos de 6, los tuyos
	ld c,014h		;878f   ; del 0 al 19
	call azar_hasta_C		;8791   ; A, un azar menor que C
	or a			;8794
	jr z,arma_a_uno_p9		;8795
	jp suma_la_vida_de_ellos		;8797   ; lo que les queda entre todos
arma_a_uno_p9:
	ld c,004h		;879a   ; del 0 al 3
	call azar_hasta_C		;879c   ; A, un azar menor que C
	or a			;879f
	jr nz,gente_hostil		;87a0
	ld a,(0e8b5h)		;87a2   ; cuantos son ellos
	ld b,a			;87a5
mas_fuertes:
	push bc			;87a6
	ld a,(0e8b5h)		;87a7   ; cuantos son ellos
	add a,006h		;87aa
	sub b			;87ac   ; las fichas de ellos empiezan en la seis
	call ficha_de		;87ad   ; IX, los datos del numero A
	ld a,(ix+00eh)		;87b0   ; su destreza
	call un_poco_mas		;87b3   ; por doce y entre diez
	ld (ix+00eh),a		;87b6   ; su destreza
	ld a,(ix+00fh)		;87b9   ; su fuerza
	call un_poco_mas		;87bc   ; por doce y entre diez
	ld (ix+00eh),a		;87bf   ; su destreza
	pop bc			;87c2
	djnz mas_fuertes		;87c3
	ld a,005h		;87c5
	ld (0e846h),a		;87c7   ; de que lado han echado Doubler: menos de 6, los tuyos
	jp suma_la_vida_de_ellos		;87ca   ; lo que les queda entre todos
gente_hostil:
	ld a,(0e8b5h)		;87cd   ; cuantos son ellos
	ld b,a			;87d0
mas_debiles:
	push bc			;87d1
	ld a,(0e8b5h)		;87d2   ; cuantos son ellos
	add a,006h		;87d5
	sub b			;87d7   ; las fichas de ellos empiezan en la seis
	call ficha_de		;87d8   ; IX, los datos del numero A
	ld a,(ix+00eh)		;87db   ; su destreza
	ld e,009h		;87de
	call multiplica		;87e0   ; HL, A por E
	ld a,00ah		;87e3
	call divide		;87e5   ; C, HL entre A
	ld a,c			;87e8
	ld (ix+00eh),a		;87e9   ; su destreza
	ld a,(ix+00fh)		;87ec   ; su fuerza
	call un_poco_mas		;87ef   ; por doce y entre diez
	ld (ix+00fh),a		;87f2   ; su fuerza
	pop bc			;87f5
	djnz mas_debiles		;87f6
	xor a			;87f8   ; a cero
	ld (0e846h),a		;87f9   ; de que lado han echado Doubler: menos de 6, los tuyos
	ld a,001h		;87fc
	ld (0e851h),a		;87fe   ; distinto de cero, no quieren hablar
	jp suma_la_vida_de_ellos		;8801   ; lo que les queda entre todos
un_poco_mas:		; por doce y entre diez
	ld e,00ch		;8804
	call multiplica		;8806   ; HL, A por E
	ld a,00ah		;8809
	call divide		;880b   ; C, HL entre A
	ld a,c			;880e
	ret			;880f
inventa_un_nombre:		; de dos a cuatro silabas
	ld hl,0e8b9h		;8810   ; una ficha suelta: la que se hace, se carga o se guarda
	ld c,003h		;8813   ; una de cada tres, acabado en "son"
	call azar_hasta_C		;8815   ; A, un azar menor que C
	add a,002h		;8818
	ld b,a			;881a
otra_silaba:
	call una_consonante		;881b   ; una de veintiuna
	call una_vocal		;881e   ; a, i, u, e, o
	djnz otra_silaba		;8821
	ld c,003h		;8823   ; del 0 al 2
	call azar_hasta_C		;8825   ; A, un azar menor que C
	or a			;8828
	call z,acaba_en_son		;8829   ; le pone "son"
	xor a			;882c
	ld (hl),a			;882d
	push ix		;882e
	ld hl,0e8b9h		;8830   ; una ficha suelta: la que se hace, se carga o se guarda
	ld a,(hl)			;8833   ; una ficha suelta: la que se hace, se carga o se guarda
	sub 020h		;8834   ; la primera, mayuscula
	ld (ix+000h),a		;8836   ; su nombre
	inc hl			;8839
	inc ix		;883a
otra_silaba_p1:
	ld a,(hl)			;883c
	ld (ix+000h),a		;883d   ; su nombre
	inc hl			;8840
	inc ix		;8841
	or a			;8843
	jr nz,otra_silaba_p1		;8844
	pop ix		;8846
	ret			;8848
acaba_en_son:		; le pone "son"
	dec hl			;8849
	ld a,073h		;884a   ; "s"
	ld (hl),a			;884c
	inc hl			;884d
	ld a,06fh		;884e   ; "o"
	ld (hl),a			;8850
	inc hl			;8851
	ld a,06eh		;8852   ; "n"
	ld (hl),a			;8854
	inc hl			;8855
	ret			;8856
una_vocal:		; a, i, u, e, o
	push hl			;8857
	ld c,005h		;8858   ; del 0 al 4
	call azar_hasta_C		;885a   ; A, un azar menor que C
	ld e,a			;885d
	ld d,000h		;885e
	ld hl,08869h		;8860   ; vocales
	add hl,de			;8863   ; el que toca
	ld a,(hl)			;8864
	pop hl			;8865
	ld (hl),a			;8866
	inc hl			;8867
	ret			;8868

; ----------------------------------------------------------------------
; DATOS vocales: Para inventar nombres
;   0x8869..0x886f  (6 bytes)
DATA_vocales:
	defb 061h,069h,075h,065h,06fh,000h	; 8869

; ======================================================================
; CODIGO 0x886f..0x8881  (18 bytes)
; ======================================================================


una_consonante:		; una de veintiuna
	push hl			;886f
	ld c,015h		;8870   ; del 0 al 20
	call azar_hasta_C		;8872   ; A, un azar menor que C
	ld e,a			;8875
	ld d,000h		;8876
	ld hl,08881h		;8878   ; consonantes
	add hl,de			;887b   ; el que toca
	ld a,(hl)			;887c
	pop hl			;887d
	ld (hl),a			;887e
	inc hl			;887f
	ret			;8880

; ----------------------------------------------------------------------
; DATOS consonantes: Para inventar nombres
;   0x8881..0x8896  (21 bytes)
DATA_consonantes:
	defb 071h,077h,072h,074h,079h,070h,073h,064h,066h,067h,068h,06ah,06bh,06ch,07ah,078h	; 8881  qwrtypsdfghjklzx
	defb 063h,076h,062h,06eh,06dh	; 8891

; ======================================================================
; CODIGO 0x8896..0x8943  (173 bytes)
; ======================================================================


suma_de_azares:		; B veces un azar hasta C
	ld d,000h		;8896
suma_de_azares_p1:
	call azar_hasta_C		;8898   ; A, un azar menor que C
	add a,d			;889b
	ld d,a			;889c
	djnz suma_de_azares_p1		;889d
	ret			;889f
dos_golpes:		; dos ruidos
	push af			;88a0
	push bc			;88a1
	push de			;88a2
	push hl			;88a3
	call un_golpe		;88a4   ; el ruido
	ld hl,00b00h		;88a7
dos_golpes_p1:
	dec hl			;88aa
	ld a,h			;88ab
	or l			;88ac
	jr nz,dos_golpes_p1		;88ad
	call un_golpe		;88af   ; el ruido
	pop hl			;88b2
	pop de			;88b3
	pop bc			;88b4
	pop af			;88b5
	ret			;88b6
un_golpe:		; el ruido
	ld a,000h		;88b7   ; tono de la voz A, parte fina
	ld e,055h		;88b9
	call 00093h		;88bb   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,001h		;88be   ; tono de la voz A, parte gruesa
	ld e,000h		;88c0
	call 00093h		;88c2   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,007h		;88c5   ; que voces suenan, y cual lleva ruido
	ld e,0beh		;88c7
	call 00093h		;88c9   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,008h		;88cc   ; volumen de la voz A
	ld e,007h		;88ce
	call 00093h		;88d0   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,00dh		;88d3   ; forma de la envolvente
	ld e,00ah		;88d5
	call 00093h		;88d7   ; BIOS WRTPSG - Writes data to PSG-register
	ld hl,00900h		;88da
un_golpe_p1:
	dec hl			;88dd
	ld a,l			;88de
	or h			;88df
	jr nz,un_golpe_p1		;88e0
	ld a,007h		;88e2   ; que voces suenan, y cual lleva ruido
	ld e,0bfh		;88e4
	call 00093h		;88e6   ; BIOS WRTPSG - Writes data to PSG-register
	ret			;88e9

; ----------------------------------------------------------------------
; ===== LA PELEA =====
; ----------------------------------------------------------------------
pelea:		; Attack, Run o Talk
	ld a,(0e8b4h)		;88ea   ; cuantos son en el grupo
	ld b,a			;88ed
	ld a,(0e8b5h)		;88ee   ; cuantos son ellos
	add a,b			;88f1
	ld (0e84fh),a		;88f2   ; cuantos son entre todos
	ld a,(0e8b5h)		;88f5   ; cuantos son ellos
	add a,005h		;88f8
	ld (0e852h),a		;88fa   ; cuantos son ellos, mas cinco
	xor a			;88fd   ; a cero
	ld (0e853h),a		;88fe   ; 1, los tuyos no pegan en este asalto
	call borra_los_mensajes		;8901   ; cinco filas
	ld hl,089bdh		;8904   ; "どうしますか ? [A] Attack [R] Run [T] Talk"
	call escribe_un_mensaje		;8907   ; el primer byte es la fila
que_hace:
	call 00156h		;890a   ; BIOS KILBUF - Clears keyboard buffer
	call 0009fh		;890d   ; BIOS CHGET - One character input (waiting)
	cp 041h		;8910   ; A
	jp z,no_puede_huir		;8912
	cp 061h		;8915   ; ¿"a"?
	jp z,no_puede_huir		;8917
	cp 054h		;891a   ; T
	jp z,el_manto_magico		;891c   ; solo lo lleva el bicho 29
	cp 074h		;891f   ; ¿"t"?
	jp z,el_manto_magico		;8921   ; solo lo lleva el bicho 29
	cp 052h		;8924   ; R
	jp z,que_hace_p1		;8926
	cp 072h		;8929   ; ¿"r"?
	jp z,que_hace_p1		;892b
	jr que_hace		;892e
que_hace_p1:
	call borra_los_mensajes		;8930   ; cinco filas
	ld hl,08943h		;8933   ; "つぎも うまく にげれるとは かぎりませんよ..."
	call escribe_un_mensaje		;8936   ; el primer byte es la fila
	call espera_de_lectura		;8939   ; mas larga cuanto mas alto el numero
	call un_paso		;893c   ; X e Y, una casilla adelante
	call borra_lo_de_abajo		;893f   ; limpia el texto y los mensajes
	ret			;8942

; ----------------------------------------------------------------------
; DATOS mensaje_8943: "つぎも うまく にげれるとは かぎりませんよ..."
;   0x8943..0x8969  (38 bytes)
DATA_mensaje_8943:
	defb 013h,020h,020h,020h,0c2h,0b7h,0deh,0d3h,020h,0b3h,0cfh,0b8h,020h,0c6h,0b9h,0deh	; 8943  .   .... ... ...
	defb 0dah,0d9h,0c4h,0cah,00dh,00dh,020h,020h,020h,020h,0b6h,0b7h,0deh,0d8h,0cfh,0beh	; 8953  ......    ......
	defb 0ddh,0d6h,02eh,02eh,02eh,000h	; 8963

; ======================================================================
; CODIGO 0x8969..0x8979  (16 bytes)
; ======================================================================


el_manto_magico:		; solo lo lleva el bicho 29
	call borra_los_mensajes		;8969   ; cinco filas
	ld hl,08979h		;896c   ; "まかいの ちからを あなどるな !!"
	call escribe_un_mensaje		;896f   ; el primer byte es la fila
	call espera_de_lectura		;8972   ; mas larga cuanto mas alto el numero
	call borra_lo_de_abajo		;8975   ; limpia el texto y los mensajes
	ret			;8978

; ----------------------------------------------------------------------
; DATOS mensaje_8979: "まかいの ちからを あなどるな !!"
;   0x8979..0x8991  (24 bytes)
DATA_mensaje_8979:
	defb 014h,020h,020h,020h,0cfh,0b6h,0b2h,0c9h,020h,0c1h,0b6h,0d7h,0a6h,020h,0b1h,0c5h	; 8979  .   .... .... ..
	defb 0c4h,0deh,0d9h,0c5h,020h,021h,021h,000h	; 8989  .... !!.

; ======================================================================
; CODIGO 0x8991..0x899f  (14 bytes)
; ======================================================================


no_puede_huir:
	call borra_los_mensajes		;8991   ; cinco filas
	ld hl,0899fh		;8994   ; "にげて いった..."
	call escribe_un_mensaje		;8997   ; el primer byte es la fila
	call espera_de_lectura		;899a   ; mas larga cuanto mas alto el numero
	jr $+19		;899d

; ----------------------------------------------------------------------
; DATOS mensaje_899f: "にげて いった..."
;   0x899f..0x89b0  (17 bytes)
DATA_mensaje_899f:
	defb 014h,020h,020h,020h,020h,0c6h,0b9h,0deh,0c3h,020h,0b2h,0afh,0c0h,02eh,02eh,02eh	; 899f  .    .... ......
	defb 000h	; 89af

; ======================================================================
; CODIGO 0x89b0..0x89bd  (13 bytes)
; ======================================================================


se_acaba_la_pelea:
	call borra_el_dibujo		;89b0   ; diez filas de doce caracteres
	call borra_lo_de_abajo		;89b3   ; limpia el texto y los mensajes
	call suma_la_defensa		;89b6   ; casco, escudo y dos veces la armadura
	call pinta_el_grupo		;89b9   ; nombres, vidas y figuras
	ret			;89bc

; ----------------------------------------------------------------------
; DATOS mensaje_89bd: "どうしますか ? [A] Attack [R] Run [T] Talk"
;   0x89bd..0x89fa  (61 bytes)
DATA_mensaje_89bd:
	defb 012h,020h,020h,020h,0c4h,0deh,0b3h,0bch,0cfh,0bdh,0b6h,020h,03fh,00dh,00dh,020h	; 89bd  .   ....... ?.. 
	defb 020h,020h,020h,020h,020h,05bh,041h,05dh,020h,041h,074h,074h,061h,063h,06bh,00dh	; 89cd       [A] Attack.
	defb 020h,020h,020h,020h,020h,020h,05bh,052h,05dh,020h,052h,075h,06eh,00dh,020h,020h	; 89dd        [R] Run.  
	defb 020h,020h,020h,020h,05bh,054h,05dh,020h,054h,061h,06ch,06bh,000h	; 89ed      [T] Talk.

; ----------------------------------------------------------------------
; DATOS mensaje_89fa: "なにか ちかづいてきた !!"
;   0x89fa..0x8a0e  (20 bytes)
DATA_mensaje_89fa:
	defb 014h,020h,020h,020h,0c5h,0c6h,0b6h,020h,0c1h,0b6h,0c2h,0deh,0b2h,0c3h,0b7h,0c0h	; 89fa  .   ... ........
	defb 020h,021h,021h,000h	; 8a0a

; ======================================================================
; CODIGO 0x8a0e..0x8a4c  (62 bytes)
; ======================================================================


pinta_a_los_enemigos:
	ld a,(0e8b6h)		;8a0e   ; cuantos de ellos se ven
	or a			;8a11
	jr nz,pinta_a_los_enemigos_p1		;8a12
	call borra_el_dibujo		;8a14   ; diez filas de doce caracteres
	call borra_el_texto		;8a17   ; espacios encima
	ret			;8a1a
pinta_a_los_enemigos_p1:
	call dibuja_a_los_enemigos		;8a1b
	ld hl,08a4ch		;8a1e   ; Un texto corto: fila, huecos o signos
	call escribe_un_mensaje		;8a21   ; el primer byte es la fila
	ld a,(0e8b6h)		;8a24   ; cuantos de ellos se ven
	ld b,a			;8a27
nombre_y_vida_de_uno:
	push bc			;8a28
	ld a,(0e8b6h)		;8a29   ; cuantos de ellos se ven
	add a,006h		;8a2c
	sub b			;8a2e   ; las fichas de ellos empiezan en la seis
	call ficha_de		;8a2f   ; IX, los datos del numero A
	ld a,090h		;8a32   ; columna 144
	ld (0fcb7h),a		;8a34
	push ix		;8a37
	pop hl			;8a39
	call escribe_hasta_el_cero_2		;8a3a   ; lo escribe
	ld hl,08a4fh		;8a3d
	call escribe_hasta_el_cero_2		;8a40   ; lo escribe
	pop bc			;8a43
	push bc			;8a44
	call barra_de_vida_del_enemigo		;8a45
	pop bc			;8a48
	djnz nombre_y_vida_de_uno		;8a49
	ret			;8a4b

; ----------------------------------------------------------------------
; DATOS mensaje_8a4c: Un texto corto: fila, huecos o signos
;   0x8a4c..0x8a52  (6 bytes)
DATA_mensaje_8a4c:
	defb 001h,020h,000h,00dh,00dh,000h	; 8a4c

; ======================================================================
; CODIGO 0x8a52..0x8ae7  (149 bytes)
; ======================================================================


nombre_y_vida_de_uno_p1:
	ld a,(0e8b6h)		;8a52   ; cuantos de ellos se ven
	ld b,a			;8a55
nombre_y_vida_de_uno_p2:
	push bc			;8a56
	call barra_de_vida_del_enemigo		;8a57
	pop bc			;8a5a
	djnz nombre_y_vida_de_uno_p2		;8a5b
	ret			;8a5d
barra_de_vida_del_enemigo:
	ld a,001h		;8a5e
	ld (0e844h),a		;8a60   ; que mitad de la barra
	push bc			;8a63
	ld hl,(0f3cbh)		;8a64   ; la tabla de los dibujos de los caracteres
	ld a,(0e8b6h)		;8a67   ; cuantos de ellos se ven
	inc a			;8a6a
	sub b			;8a6b   ; del primero al ultimo
	ld b,a			;8a6c
	ld de,00200h		;8a6d   ; dos filas mas abajo
barra_de_vida_del_enemigo_p1:
	add hl,de			;8a70
	djnz barra_de_vida_del_enemigo_p1		;8a71
	push af			;8a73
	add a,005h		;8a74
	call barra_de_vida		;8a76   ; la que tiene, sobre la que puede tener
	pop af			;8a79
	call sprite_de_la_barra		;8a7a
	pop bc			;8a7d
	ret			;8a7e
sprite_de_la_barra:
	push bc			;8a7f
	push hl			;8a80
	dec a			;8a81
	push af			;8a82
	ld hl,(0f3cdh)		;8a83   ; la tabla de los sprites
	ld de,00014h		;8a86   ; los sprites de ellos, del cinco en adelante
	add hl,de			;8a89
	ld c,a			;8a8a
	ld b,a			;8a8b
	ld a,010h		;8a8c   ; cada uno, dieciseis lineas mas abajo
	ld d,010h		;8a8e
	inc b			;8a90
sprite_de_la_barra_p1:
	dec b			;8a91
	jr z,sprite_de_la_barra_p2		;8a92
	inc hl			;8a94
	inc hl			;8a95
	inc hl			;8a96
	inc hl			;8a97
	add a,d			;8a98   ; otros cuatro bytes, y otra linea
	jr sprite_de_la_barra_p1		;8a99
sprite_de_la_barra_p2:
	call 0004dh		;8a9b   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;8a9e
	ld a,(ix+00dh)		;8a9f   ; su vida, entera
	srl a		;8aa2   ; entre 2
	cp 058h		;8aa4
	jr c,sprite_de_la_barra_p3		;8aa6
	ld a,058h		;8aa8
sprite_de_la_barra_p3:
	add a,090h		;8aaa   ; a la derecha
	call 0004dh		;8aac   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;8aaf
	ld a,c			;8ab0
	add a,005h		;8ab1
	call 0004dh		;8ab3   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;8ab6
	ld a,001h		;8ab7   ; negro
	call 0004dh		;8ab9   ; BIOS WRTVRM - Writes data in VRAM
	pop af			;8abc
	ld hl,(0f3cfh)		;8abd   ; los dibujos de los sprites
	ld de,00028h		;8ac0   ; cuarenta bytes: la ficha siguiente
	add hl,de			;8ac3
	ld de,00008h		;8ac4   ; un caracter a la derecha
sprite_de_la_barra_p4:
	or a			;8ac7
	jr z,sprite_de_la_barra_p5		;8ac8
	add hl,de			;8aca
	dec a			;8acb
	jr sprite_de_la_barra_p4		;8acc
sprite_de_la_barra_p5:
	ex de,hl			;8ace
	ld hl,08ae7h		;8acf   ; raya de la vida 1
	ld bc,00008h		;8ad2
	call 0005ch		;8ad5   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,(0f3cdh)		;8ad8   ; la tabla de los sprites
	ld de,00028h		;8adb   ; cuarenta bytes: la ficha siguiente
	add hl,de			;8ade
	ld a,0d0h		;8adf
	call 0004dh		;8ae1   ; BIOS WRTVRM - Writes data in VRAM
	pop hl			;8ae4
	pop bc			;8ae5
	ret			;8ae6

; ----------------------------------------------------------------------
; DATOS raya_de_la_vida_1: El sprite que tapa la barra
;   0x8ae7..0x8aef  (8 bytes)
DATA_raya_de_la_vida_1:
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; 8ae7  ........

; ======================================================================
; CODIGO 0x8aef..0x8b7f  (144 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LOS DIBUJOS DE LA PELEA =====
; ----------------------------------------------------------------------
dibuja_a_los_enemigos:
	call borra_el_dibujo		;8aef   ; diez filas de doce caracteres
	call borra_el_texto		;8af2   ; espacios encima
	call dibuja_a_una_persona		;8af5   ; con su cabeza y su ropa
	call dibuja_a_los_de_detras		;8af8   ; en pequeno
	ret			;8afb
dibuja_a_una_persona:		; con su cabeza y su ropa
	ld a,006h		;8afc
	ld (0e8b2h),a		;8afe   ; cual se dibuja, o en que fila esta la flecha
	ld hl,(0f3cbh)		;8b01   ; la tabla de los dibujos de los caracteres
	ld de,00da0h		;8b04   ; fila 13, punto 160
	add hl,de			;8b07
	call dibuja_la_cabeza		;8b08   ; o el casco
	call dibuja_el_cuerpo		;8b0b   ; ropa o armadura
	call dibuja_el_cuerpo_p6		;8b0e
	ret			;8b11
pinta_varios_caracteres:		; b filas de c
	push bc			;8b12
	push de			;8b13
uno_mas_alla:
	push bc			;8b14
	call pinta_un_caracter		;8b15   ; forma y color
	ld bc,00008h		;8b18   ; ocho bytes de pantalla
	ex de,hl			;8b1b
	add hl,bc			;8b1c
	ex de,hl			;8b1d
	ld bc,00010h		;8b1e   ; y dieciseis de dibujo
	add hl,bc			;8b21
	pop bc			;8b22
	dec c			;8b23
	jr nz,uno_mas_alla		;8b24
	pop de			;8b26
	push hl			;8b27
	ld hl,00100h		;8b28   ; la fila de abajo
	add hl,de			;8b2b
	ex de,hl			;8b2c
	pop hl			;8b2d
	pop bc			;8b2e
	djnz pinta_varios_caracteres		;8b2f
	ret			;8b31
dibuja_a_los_de_detras:		; en pequeno
	ld a,(0e8b5h)		;8b32   ; cuantos son ellos
	dec a			;8b35
	ret z			;8b36
	ld l,a			;8b37
	ld h,000h		;8b38
	ld a,006h		;8b3a
	call divide		;8b3c   ; C, HL entre A
	ld b,a			;8b3f
	ld a,(0e8b7h)		;8b40   ; que bicho es; 0, gente
	ld l,a			;8b43
	ld h,000h		;8b44
	add hl,hl			;8b46   ; por 16
	add hl,hl			;8b47
	add hl,hl			;8b48
	add hl,hl			;8b49
	push bc			;8b4a
	ld hl,08b7fh		;8b4b   ; el pozo
	ex de,hl			;8b4e
	ld hl,(0f3cbh)		;8b4f   ; la tabla de los dibujos de los caracteres
	ld bc,00cb8h		;8b52
	add hl,bc			;8b55
	ex de,hl			;8b56
	pop bc			;8b57
	push hl			;8b58
	push de			;8b59
	push bc			;8b5a
	ld a,c			;8b5b
	or a			;8b5c
	jr z,dibuja_a_los_de_detras_p1		;8b5d
	ld b,006h		;8b5f
	call pinta_en_pequeno		;8b61   ; de un caracter de ancho
dibuja_a_los_de_detras_p1:
	pop bc			;8b64
	pop de			;8b65
	push bc			;8b66
	ex de,hl			;8b67
	ld de,00100h		;8b68
dibuja_a_los_de_detras_p2:
	ld a,c			;8b6b
	or a			;8b6c
	jr z,dibuja_a_los_de_detras_p3		;8b6d
	add hl,de			;8b6f   ; por cada fila
	dec c			;8b70
	jr dibuja_a_los_de_detras_p2		;8b71
dibuja_a_los_de_detras_p3:
	ex de,hl			;8b73
	pop bc			;8b74
	pop hl			;8b75
	ld a,b			;8b76
	or a			;8b77
	ret z			;8b78
	ld c,001h		;8b79
	call pinta_en_pequeno		;8b7b   ; de un caracter de ancho
	ret			;8b7e

; ----------------------------------------------------------------------
; DATOS el_pozo: Un caracter
;   0x8b7f..0x8b8f  (16 bytes)
DATA_el_pozo:
	defb 01ch,01ch,008h,03eh,05dh,05dh,0ebh,036h,051h,0b1h,091h,081h,091h,081h,01bh,0b1h	; 8b7f  ...>]].6Q.......

; ======================================================================
; CODIGO 0x8b8f..0x8c16  (135 bytes)
; ======================================================================


pinta_en_pequeno:		; de un caracter de ancho
	push bc			;8b8f
	push de			;8b90
pinta_en_pequeno_p1:
	push bc			;8b91
	call pinta_un_caracter		;8b92   ; forma y color
	ld bc,00100h		;8b95   ; una fila mas abajo
	ex de,hl			;8b98
	add hl,bc			;8b99
	ex de,hl			;8b9a
	pop bc			;8b9b
	dec c			;8b9c
	jr nz,pinta_en_pequeno_p1		;8b9d
	pop de			;8b9f
	push hl			;8ba0
	ld hl,00008h		;8ba1
	add hl,de			;8ba4
	ex de,hl			;8ba5
	pop hl			;8ba6
	pop bc			;8ba7
	djnz pinta_en_pequeno		;8ba8
	ret			;8baa
multiplica:		; HL, A por E
	push bc			;8bab
	ld b,008h		;8bac   ; ocho bits
	ld d,000h		;8bae
	ld hl,00000h		;8bb0
multiplica_p1:
	sla a		;8bb3   ; con ese bit, suma
	jr nc,multiplica_p2		;8bb5
	add hl,de			;8bb7
multiplica_p2:
	dec b			;8bb8
	jr z,multiplica_p3		;8bb9
	sla l		;8bbb   ; HL por 2
	rl h		;8bbd
	jr multiplica_p1		;8bbf
multiplica_p3:
	pop bc			;8bc1
	ret			;8bc2
divide:		; C, HL entre A
	push de			;8bc3
	ld e,a			;8bc4
	ld a,h			;8bc5
	ld h,e			;8bc6
	ld bc,00900h		;8bc7   ; nueve vueltas
divide_p1:
	ld e,a			;8bca
	sub h			;8bcb
	jr c,divide_p2		;8bcc
	ld e,a			;8bce
divide_p2:
	ccf			;8bcf
	rl c		;8bd0
	ld a,e			;8bd2
	bit 7,a		;8bd3
	jr nz,divide_p5		;8bd5
	and 07fh		;8bd7
	sla l		;8bd9   ; HL por 2
	rl a		;8bdb
	djnz divide_p1		;8bdd
divide_p3:
	ld a,e			;8bdf
	pop de			;8be0
	ret			;8be1
divide_p4:
	ld e,a			;8be2
	sub h			;8be3
	or a			;8be4
	jr divide_p2		;8be5
divide_p5:
	and 07fh		;8be7
	sla a		;8be9
	djnz divide_p4		;8beb
	jr divide_p3		;8bed
pantalla_del_menu:
	call pantalla_en_blanco		;8bef   ; SCREEN 2, todo negro
	ld hl,08c26h		;8bf2   ; "THE BLACK ONYX *** MENU *** [1] なかまを つくる [2] ウツロの まちへ いく"
	call escribe_un_mensaje		;8bf5   ; el primer byte es la fila
	ld hl,(0f3cbh)		;8bf8   ; la tabla de los dibujos de los caracteres
	ld de,005b8h		;8bfb   ; fila 5, punto 184
	add hl,de			;8bfe
	ex de,hl			;8bff
	ld hl,08c16h		;8c00   ; raya del menu
	call pinta_un_caracter		;8c03   ; forma y color
	call 00156h		;8c06   ; BIOS KILBUF - Clears keyboard buffer
pantalla_del_menu_p1:
	call 0009fh		;8c09   ; BIOS CHGET - One character input (waiting)
	cp 031h		;8c0c   ; 1: hacer uno
	jp z,hace_un_personaje		;8c0e
	cp 032h		;8c11   ; 2: a la ciudad
	ret z			;8c13
	jr pantalla_del_menu_p1		;8c14

; ----------------------------------------------------------------------
; DATOS raya_del_menu: Un caracter
;   0x8c16..0x8c26  (16 bytes)
DATA_raya_del_menu:
	defb 0ffh,024h,024h,024h,024h,024h,0ffh,000h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 8c16  .$$$$$..........

; ----------------------------------------------------------------------
; DATOS mensaje_8c26: "THE BLACK ONYX *** MENU *** [1] なかまを つくる [2] ウツロの まちへ
;   いく"
;   0x8c26..0x8c8b  (101 bytes)
DATA_mensaje_8c26:
	defb 005h,020h,020h,020h,020h,020h,020h,020h,054h,048h,045h,020h,042h,04ch,041h,043h	; 8c26  .       THE BLAC
	defb 04bh,020h,04fh,04eh,059h,058h,00dh,00dh,00dh,020h,020h,020h,020h,020h,020h,020h	; 8c36  K ONYX...       
	defb 020h,020h,020h,02ah,02ah,02ah,020h,04dh,045h,04eh,055h,020h,02ah,02ah,02ah,00dh	; 8c46     *** MENU ***.
	defb 00dh,00dh,00dh,020h,020h,020h,020h,020h,020h,020h,020h,020h,05bh,031h,05dh,020h	; 8c56  ...         [1] 
	defb 0c5h,0b6h,0cfh,0a6h,020h,0c2h,0b8h,0d9h,00dh,00dh,020h,020h,020h,020h,020h,020h	; 8c66  .... .....      
	defb 020h,020h,020h,05bh,032h,05dh,020h,05ch,0b3h,0c2h,0dbh,05ch,0c9h,020h,0cfh,0c1h	; 8c76     [2] \...\. ..
	defb 0cdh,020h,0b2h,0b8h,000h	; 8c86

; ----------------------------------------------------------------------
; DATOS mensaje_8c8b: "カセットの じゅんびを してください [RET]"
;   0x8c8b..0x8cac  (33 bytes)
DATA_mensaje_8c8b:
	defb 00fh,020h,020h,05ch,0b6h,0beh,0afh,0c4h,05ch,0c9h,020h,0bch,0deh,0adh,0ddh,0cbh	; 8c8b  .  \....\. .....
	defb 0deh,0a6h,020h,0bch,0c3h,0b8h,0c0h,0deh,0bbh,0b2h,020h,05bh,052h,045h,054h,05dh	; 8c9b  .. ....... [RET]
	defb 000h	; 8cab

; ----------------------------------------------------------------------
; DATOS mensaje_8cac: "Saving..."
;   0x8cac..0x8cba  (14 bytes)
DATA_mensaje_8cac:
	defb 00fh,020h,020h,020h,053h,061h,076h,069h,06eh,067h,02eh,02eh,02eh,000h	; 8cac  .   Saving....

; ----------------------------------------------------------------------
; DATOS mensaje_8cba: "もうひとり つくりますか ? [Y/N]"
;   0x8cba..0x8cd3  (25 bytes)
DATA_mensaje_8cba:
	defb 00fh,020h,020h,020h,0d3h,0b3h,0cbh,0c4h,0d8h,020h,0c2h,0b8h,0d8h,0cfh,0bdh,0b6h	; 8cba  .   ..... ......
	defb 020h,03fh,020h,05bh,059h,02fh,04eh,05dh,000h	; 8cca   ? [Y/N].

; ======================================================================
; CODIGO 0x8cd3..0x8dde  (267 bytes)
; ======================================================================


empieza_el_azar:
	ld a,r		;8cd3
	or 001h		;8cd5
	ld (0e803h),a		;8cd7   ; el numero de antes, para el azar
	ret			;8cda
azar:		; un byte
	ld c,000h		;8cdb
	ld a,(0e803h)		;8cdd   ; el numero de antes, para el azar
	ld b,a			;8ce0
	and 080h		;8ce1
	call nz,cuenta_un_bit		;8ce3   ; C, uno mas
	ld a,002h		;8ce6
	and b			;8ce8
	call nz,cuenta_un_bit		;8ce9   ; C, uno mas
	ld a,004h		;8cec
	and b			;8cee
	call nz,cuenta_un_bit		;8cef   ; C, uno mas
	ld a,008h		;8cf2
	and b			;8cf4
	call nz,cuenta_un_bit		;8cf5   ; C, uno mas
	ld a,001h		;8cf8
	and c			;8cfa
	sla b		;8cfb
	add a,b			;8cfd
	ld (0e803h),a		;8cfe   ; el numero de antes, para el azar
	ld b,a			;8d01
	ld a,r		;8d02
	add a,b			;8d04
	ret			;8d05
cuenta_un_bit:		; C, uno mas
	inc c			;8d06
	ret			;8d07
hace_un_personaje:
	call marco_de_la_ficha		;8d08
otro_personaje:
	call borra_la_ficha		;8d0b
	ld a,0e0h		;8d0e   ; columna 224
	ld (0fcb7h),a		;8d10
	ld a,018h		;8d13   ; fila 24
	ld (0fcb9h),a		;8d15
	call ficha_en_blanco		;8d18   ; cuarenta ceros
	call teclea_el_nombre		;8d1b   ; hasta diez letras; Z, si ninguna
	jp z,pantalla_del_menu		;8d1e
	call ya_esta		;8d21   ; Z, si hay uno con el mismo nombre
	jp z,ya_esta_en_el_grupo		;8d24
	call elige_la_cabeza_y_la_ropa		;8d27
	call borra_el_mensaje_de_la_ficha		;8d2a   ; limpia las tres filas de abajo
	ld hl,0030ah		;8d2d
	ld (0e8d0h),hl		;8d30   ; una ficha suelta: la que se hace, se carga o se guarda
	ld hl,00000h		;8d33
	ld (0e8d2h),hl		;8d36   ; una ficha suelta: la que se hace, se carga o se guarda
	ld a,0ffh		;8d39   ; FFh: si
	ld (0e8dfh),a		;8d3b   ; una ficha suelta: la que se hace, se carga o se guarda
	ld a,001h		;8d3e
	ld (0e8d4h),a		;8d40   ; una ficha suelta: la que se hace, se carga o se guarda
	ld a,032h		;8d43
	ld (0e8e1h),a		;8d45   ; una ficha suelta: la que se hace, se carga o se guarda
otro_personaje_p1:
	call un_dado		;8d48   ; del 1 al 16
	add a,a			;8d4b   ; por 4
	add a,a			;8d4c
	ld (0e8c5h),a		;8d4d   ; una ficha suelta: la que se hace, se carga o se guarda
	ld (0e8c6h),a		;8d50   ; una ficha suelta: la que se hace, se carga o se guarda
	ld b,a			;8d53
	call un_dado		;8d54   ; del 1 al 16
	add a,a			;8d57   ; por 2
	ld (0e8c7h),a		;8d58   ; una ficha suelta: la que se hace, se carga o se guarda
	add a,b			;8d5b
	ld b,a			;8d5c
	call un_dado		;8d5d   ; del 1 al 16
	add a,a			;8d60   ; por 4
	add a,a			;8d61
	ld (0e8c8h),a		;8d62   ; una ficha suelta: la que se hace, se carga o se guarda
	add a,b			;8d65
	cp 078h		;8d66
	jr c,otro_personaje_p1		;8d68
	ld a,001h		;8d6a   ; un cuchillo
	ld (0e8c9h),a		;8d6c   ; una ficha suelta: la que se hace, se carga o se guarda
	xor a			;8d6f   ; a cero
	ld (0e8cah),a		;8d70   ; una ficha suelta: la que se hace, se carga o se guarda
	call azar		;8d73   ; un byte
	or 0f0h		;8d76
	ld (0e8d9h),a		;8d78   ; una ficha suelta: la que se hace, se carga o se guarda
	ld c,00ch		;8d7b   ; del 0 al 11
	call azar_hasta_C		;8d7d   ; A, un azar menor que C
	inc a			;8d80
	inc a			;8d81
	inc a			;8d82
	ld (0e8dah),a		;8d83   ; una ficha suelta: la que se hace, se carga o se guarda
	ld hl,(0e8b0h)		;8d86   ; la cabeza escogida
	ld (0e8cbh),hl		;8d89   ; una ficha suelta: la que se hace, se carga o se guarda
	ld a,l			;8d8c
	ld (0e8ceh),a		;8d8d   ; una ficha suelta: la que se hace, se carga o se guarda
	ld hl,08c8bh		;8d90   ; "カセットの じゅんびを してください [RET]"
	call escribe_un_mensaje		;8d93   ; el primer byte es la fila
	call 00156h		;8d96   ; BIOS KILBUF - Clears keyboard buffer
	call 0009fh		;8d99   ; BIOS CHGET - One character input (waiting)
	cp 00dh		;8d9c
	jr z,otro_personaje_p3		;8d9e
otro_personaje_p2:
	call borra_el_mensaje_de_la_ficha		;8da0   ; limpia las tres filas de abajo
	ld hl,08cbah		;8da3   ; "もうひとり つくりますか ? [Y/N]"
	call escribe_un_mensaje		;8da6   ; el primer byte es la fila
	call si_o_no		;8da9   ; Z, si
	jp z,otro_personaje		;8dac
	jp pantalla_del_menu		;8daf
otro_personaje_p3:
	call borra_el_mensaje_de_la_ficha		;8db2   ; limpia las tres filas de abajo
	ld hl,08cach		;8db5   ; "Saving..."
	call escribe_un_mensaje		;8db8   ; el primer byte es la fila
	call lo_apunta_y_lo_guarda		;8dbb
	jr otro_personaje_p2		;8dbe
ya_esta_en_el_grupo:
	call borra_el_mensaje_de_la_ficha		;8dc0   ; limpia las tres filas de abajo
	ld hl,08ddeh		;8dc3   ; un texto vacio
	call escribe_un_mensaje		;8dc6   ; el primer byte es la fila
	ld hl,0e8b9h		;8dc9   ; una ficha suelta: la que se hace, se carga o se guarda
	call escribe_hasta_el_cero_2		;8dcc   ; lo escribe
	ld hl,08de2h		;8dcf   ; "は すでに います。 [ANY KEY]"
	call escribe_hasta_el_cero_2		;8dd2   ; lo escribe
	call 0009fh		;8dd5   ; BIOS CHGET - One character input (waiting)
	call borra_el_mensaje_de_la_ficha		;8dd8   ; limpia las tres filas de abajo
	jp otro_personaje		;8ddb

; ----------------------------------------------------------------------
; DATOS mensaje_8dde: un texto vacio
;   0x8dde..0x8de2  (4 bytes)
DATA_mensaje_8dde:
	defb 00eh,020h,020h,000h	; 8dde

; ----------------------------------------------------------------------
; DATOS mensaje_8de2: "は すでに います。 [ANY KEY]"
;   0x8de2..0x8dfc  (26 bytes)
DATA_mensaje_8de2:
	defb 0cah,020h,0bdh,0c3h,0deh,0c6h,020h,0b2h,0cfh,0bdh,0a1h,00dh,00dh,020h,020h,020h	; 8de2  . .... ......   
	defb 05bh,041h,04eh,059h,020h,04bh,045h,059h,05dh,000h	; 8df2  [ANY KEY].

; ======================================================================
; CODIGO 0x8dfc..0x8ead  (177 bytes)
; ======================================================================


un_dado:		; del 1 al 16
	push bc			;8dfc
	call azar		;8dfd   ; un byte
	pop bc			;8e00
	and 00fh		;8e01
	inc a			;8e03
	ret			;8e04
apunta_en_el_grupo:		; la ficha suelta, al grupo
	ld a,(0e8b4h)		;8e05   ; cuantos son en el grupo
	cp 006h		;8e08   ; cinco
	ret nc			;8e0a
	inc a			;8e0b
	ld (0e8b4h),a		;8e0c   ; cuantos son en el grupo
	dec a			;8e0f
	ld hl,0e8f2h		;8e10   ; las fichas del grupo, de 57 bytes
	ld bc,00039h		;8e13
apunta_en_el_grupo_p1:
	or a			;8e16
	jr z,copia_al_grupo		;8e17   ; cuarenta bytes
	add hl,bc			;8e19
	dec a			;8e1a
	jr apunta_en_el_grupo_p1		;8e1b
copia_al_grupo:		; cuarenta bytes
	ex de,hl			;8e1d
	ld hl,0e8b9h		;8e1e   ; una ficha suelta: la que se hace, se carga o se guarda
	ldir		;8e21
	ret			;8e23
ficha_en_blanco:		; cuarenta ceros
	ld hl,0e8b9h		;8e24   ; una ficha suelta: la que se hace, se carga o se guarda
	ld b,039h		;8e27   ; 57 veces
ficha_en_blanco_p1:
	ld (hl),000h		;8e29   ; una ficha suelta: la que se hace, se carga o se guarda
	inc hl			;8e2b
	djnz ficha_en_blanco_p1		;8e2c
	ret			;8e2e
ficha_en_blanco_p2:
	ld a,(0e8b4h)		;8e2f   ; cuantos son en el grupo
	cp 006h		;8e32
	jr c,ficha_en_blanco_p3		;8e34
	ld a,005h		;8e36
ficha_en_blanco_p3:
	ld b,a			;8e38
mira_si_ya_lo_vio:
	push bc			;8e39
	ld a,(0e8b4h)		;8e3a   ; cuantos son en el grupo
	inc a			;8e3d
	sub b			;8e3e   ; del primero al ultimo
	call ficha_de		;8e3f   ; IX, los datos del numero A
	ld a,(ix+031h)		;8e42   ; 1 y 2, la lampara; 4, rubi; 8, zafiro; 10h, es un clon
	bit 4,a		;8e45
	jr nz,mira_si_ya_lo_vio_p1		;8e47
	ld a,(ix+02ch)		;8e49   ; su magia
	ld (ix+02ah),a		;8e4c   ; su magia, al grabarlo
	ld a,(ix+02dh)		;8e4f   ; su magia, entera
	ld (ix+027h),a		;8e52   ; su magia, entera, al grabarlo
	call borra_lo_de_abajo		;8e55   ; limpia el texto y los mensajes
	ld hl,08eadh		;8e58   ; un texto vacio
	call escribe_un_mensaje		;8e5b   ; el primer byte es la fila
	push ix		;8e5e
	pop hl			;8e60
	call escribe_hasta_el_cero_2		;8e61   ; lo escribe
	ld hl,08eb1h		;8e64   ; "の データを セーブしますか ? [Y/N]"
	call escribe_hasta_el_cero_2		;8e67   ; lo escribe
	call si_o_no		;8e6a   ; Z, si
	jr nz,mira_si_ya_lo_vio_p1		;8e6d
	call borra_lo_de_abajo		;8e6f   ; limpia el texto y los mensajes
	ld hl,0971ah		;8e72   ; "カセットの じゅんびを してください [RET]"
	call escribe_un_mensaje		;8e75   ; el primer byte es la fila
	call espera_RETURN_2		;8e78
	call borra_lo_de_abajo		;8e7b   ; limpia el texto y los mensajes
	ld hl,08ed2h		;8e7e   ; "Saving"
	call escribe_un_mensaje		;8e81   ; el primer byte es la fila
	push ix		;8e84
	pop hl			;8e86
	call escribe_hasta_el_cero_2		;8e87   ; lo escribe
	push ix		;8e8a
	pop hl			;8e8c
	ld de,0e8b9h		;8e8d   ; una ficha suelta: la que se hace, se carga o se guarda
	ld bc,00039h		;8e90
	ldir		;8e93   ; 57 bytes
	ld hl,0e82eh		;8e95   ; la X
	ld de,0e8d0h		;8e98   ; una ficha suelta: la que se hace, se carga o se guarda
	ld bc,00004h		;8e9b
	ldir		;8e9e   ; 4 bytes
	ld a,(0e83ah)		;8ea0   ; el color que llevan encima
	ld (0e8dfh),a		;8ea3   ; una ficha suelta: la que se hace, se carga o se guarda
	call guarda_una_ficha		;8ea6   ; la graba en la cinta
mira_si_ya_lo_vio_p1:
	pop bc			;8ea9
	djnz mira_si_ya_lo_vio		;8eaa
	ret			;8eac

; ----------------------------------------------------------------------
; DATOS mensaje_8ead: un texto vacio
;   0x8ead..0x8eb1  (4 bytes)
DATA_mensaje_8ead:
	defb 013h,020h,020h,000h	; 8ead

; ----------------------------------------------------------------------
; DATOS mensaje_8eb1: "の データを セーブしますか ? [Y/N]"
;   0x8eb1..0x8ed2  (33 bytes)
DATA_mensaje_8eb1:
	defb 0c9h,020h,05ch,0c3h,0deh,0b0h,0c0h,05ch,0a6h,00dh,00dh,020h,020h,020h,05ch,0beh	; 8eb1  . \....\...   \.
	defb 0b0h,0cch,0deh,05ch,0bch,0cfh,0bdh,0b6h,020h,03fh,020h,05bh,059h,02fh,04eh,05dh	; 8ec1  ...\.... ? [Y/N]
	defb 000h	; 8ed1

; ----------------------------------------------------------------------
; DATOS mensaje_8ed2: "Saving"
;   0x8ed2..0x8edd  (11 bytes)
DATA_mensaje_8ed2:
	defb 014h,020h,020h,053h,061h,076h,069h,06eh,067h,020h,000h	; 8ed2  .  Saving .

; ======================================================================
; CODIGO 0x8edd..0x8f7a  (157 bytes)
; ======================================================================


lo_apunta_y_lo_guarda:
	ld a,(0e8b4h)		;8edd   ; cuantos son en el grupo
	cp 005h		;8ee0
	call nz,apunta_en_el_grupo		;8ee2   ; la ficha suelta, al grupo
guarda_una_ficha:		; la graba en la cinta
	ld hl,0e8b9h		;8ee5   ; una ficha suelta: la que se hace, se carga o se guarda
	ld b,038h		;8ee8   ; 56 veces
	ld c,000h		;8eea
suma_la_ficha:
	ld a,(hl)			;8eec   ; una ficha suelta: la que se hace, se carga o se guarda
	add a,c			;8eed
	ld c,a			;8eee
	inc hl			;8eef
	djnz suma_la_ficha		;8ef0
	ld (hl),c			;8ef2
	ld hl,0e8b9h		;8ef3   ; una ficha suelta: la que se hace, se carga o se guarda
	ld b,039h		;8ef6
	call graba_en_la_cinta		;8ef8
	ret			;8efb
suma_la_ficha_p1:
	call borra_lo_de_abajo		;8efc   ; limpia el texto y los mensajes
	ld hl,096a9h		;8eff   ; "Loading..."
	call escribe_un_mensaje		;8f02   ; el primer byte es la fila
	call ficha_en_blanco		;8f05   ; cuarenta ceros
	ld a,032h		;8f08
	ld (0e8e1h),a		;8f0a   ; una ficha suelta: la que se hace, se carga o se guarda
	ld hl,0e8b9h		;8f0d   ; una ficha suelta: la que se hace, se carga o se guarda
	ld b,039h		;8f10
	call lee_de_la_cinta		;8f12
	jp c,error_de_la_cinta		;8f15
	ld hl,0e8b9h		;8f18   ; una ficha suelta: la que se hace, se carga o se guarda
	ld b,038h		;8f1b   ; 56 veces
	ld a,(0e8b8h)		;8f1d   ; un hueco
	cp 0ffh		;8f20
	jr z,suma_la_ficha_p2		;8f22
	ld a,038h		;8f24
	ld b,011h		;8f26   ; 17 veces
	sub b			;8f28
	ld b,a			;8f29
suma_la_ficha_p2:
	ld c,000h		;8f2a
suma_la_ficha_p3:
	ld a,(hl)			;8f2c
	add a,c			;8f2d
	ld c,a			;8f2e
	inc hl			;8f2f
	djnz suma_la_ficha_p3		;8f30
	ld a,(0e8b8h)		;8f32   ; un hueco
	cp 0ffh		;8f35
	jr z,suma_la_ficha_p4		;8f37
	ld a,(0e8e0h)		;8f39   ; una ficha suelta: la que se hace, se carga o se guarda
	push af			;8f3c
	xor a			;8f3d   ; a cero
	ld (0e8e0h),a		;8f3e   ; una ficha suelta: la que se hace, se carga o se guarda
	pop af			;8f41
	jr suma_la_ficha_p5		;8f42
suma_la_ficha_p4:
	ld a,(0e8f1h)		;8f44   ; una ficha suelta: la que se hace, se carga o se guarda
suma_la_ficha_p5:
	cp c			;8f47
	jp nz,error_de_la_cinta		;8f48
	call borra_lo_de_abajo		;8f4b   ; limpia el texto y los mensajes
	ld hl,096b7h		;8f4e   ; "この データは"
	call escribe_un_mensaje		;8f51   ; el primer byte es la fila
	ld hl,0e8b9h		;8f54   ; una ficha suelta: la que se hace, se carga o se guarda
	call escribe_hasta_el_cero_2		;8f57   ; lo escribe
	ld hl,096c5h		;8f5a   ; "の ものです。"
	call escribe_hasta_el_cero_2		;8f5d   ; lo escribe
	call ya_esta		;8f60   ; Z, si hay uno con el mismo nombre
	jr nz,$+51		;8f63
	ld hl,096e5h		;8f65   ; un texto vacio
	call escribe_un_mensaje		;8f68   ; el primer byte es la fila
	ld hl,0e8b9h		;8f6b   ; una ficha suelta: la que se hace, se carga o se guarda
	call escribe_hasta_el_cero_2		;8f6e   ; lo escribe
	ld hl,096eah		;8f71   ; "は すでに います。"
	call escribe_hasta_el_cero_2		;8f74   ; lo escribe
	jp otro_mas		;8f77

; ----------------------------------------------------------------------
; DATOS mensaje_8f7a: "Templeのまえで saveしてください。"
;   0x8f7a..0x8f96  (28 bytes)
DATA_mensaje_8f7a:
	defb 014h,020h,020h,054h,065h,06dh,070h,06ch,065h,0c9h,0cfh,0b4h,0c3h,0deh,020h,073h	; 8f7a  .  Temple..... s
	defb 061h,076h,065h,0bch,0c3h,0b8h,0c0h,0deh,0bbh,0b2h,0a1h,000h	; 8f8a  ave.........

; ======================================================================
; CODIGO 0x8f96..0x90d9  (323 bytes)
; ======================================================================


suma_la_ficha_p6:
	ld a,(0e8b8h)		;8f96   ; un hueco
	cp 0ffh		;8f99
	jr z,no_esta_en_el_grupo		;8f9b   ; z si ya hay uno con ese nombre
	ld a,(0e8d1h)		;8f9d   ; una ficha suelta: la que se hace, se carga o se guarda
	cp 003h		;8fa0
	jr nz,suma_la_ficha_p7		;8fa2
	ld a,(0e8d2h)		;8fa4   ; una ficha suelta: la que se hace, se carga o se guarda
	or a			;8fa7
	jr nz,suma_la_ficha_p7		;8fa8
	ld a,(0e8d0h)		;8faa   ; una ficha suelta: la que se hace, se carga o se guarda
	cp 00ah		;8fad
	jr z,no_esta_en_el_grupo		;8faf   ; z si ya hay uno con ese nombre
	cp 00bh		;8fb1
	jr z,no_esta_en_el_grupo		;8fb3   ; z si ya hay uno con ese nombre
suma_la_ficha_p7:
	ld hl,08f7ah		;8fb5   ; "Templeのまえで saveしてください。"
	call escribe_un_mensaje		;8fb8   ; el primer byte es la fila
	call espera_ANY_KEY		;8fbb   ; pone [ANY KEY] y espera una tecla
	jp otro_mas_p1		;8fbe
no_esta_en_el_grupo:
	ld a,(0e8b4h)		;8fc1   ; cuantos son en el grupo
	or a			;8fc4
	jr z,el_primero_manda		;8fc5   ; donde se grabo el, empieza el grupo
	call esta_en_el_mismo_sitio		;8fc7   ; Z, si se grabo donde esta el grupo
	jr z,le_hace_sitio		;8fca
	ld hl,096e5h		;8fcc   ; un texto vacio
	call escribe_un_mensaje		;8fcf   ; el primer byte es la fila
	ld hl,0e8b9h		;8fd2   ; una ficha suelta: la que se hace, se carga o se guarda
	call escribe_hasta_el_cero_2		;8fd5   ; lo escribe
	ld hl,096f6h		;8fd8   ; "は ここには いません。"
	call escribe_hasta_el_cero_2		;8fdb   ; lo escribe
	jr otro_mas		;8fde
el_primero_manda:		; donde se grabo el, empieza el grupo
	ld hl,0e8d0h		;8fe0   ; una ficha suelta: la que se hace, se carga o se guarda
	ld de,0e82eh		;8fe3   ; la X
	ld bc,00004h		;8fe6
	ldir		;8fe9   ; 4 bytes
le_hace_sitio:
	ld a,(0e8b4h)		;8feb   ; cuantos son en el grupo
	or a			;8fee
	jr z,le_hace_sitio_p1		;8fef
	ld hl,096ceh		;8ff1   ; "なかまに くわえますか ? [Y/N]"
	call escribe_un_mensaje		;8ff4   ; el primer byte es la fila
	call si_o_no		;8ff7   ; Z, si
	jr nz,le_hace_sitio_p2		;8ffa
le_hace_sitio_p1:
	call apunta_en_el_grupo		;8ffc   ; la ficha suelta, al grupo
	ld a,(0e8b4h)		;8fff   ; cuantos son en el grupo
	call ficha_de		;9002   ; IX, los datos del numero A
	ld a,(ix+02ah)		;9005   ; su magia, al grabarlo
	ld (ix+02ch),a		;9008   ; su magia
	ld a,(ix+027h)		;900b   ; su magia, entera, al grabarlo
	ld (ix+02dh),a		;900e   ; su magia, entera
	call pinta_el_grupo		;9011   ; nombres, vidas y figuras
le_hace_sitio_p2:
	ld a,(0e8b4h)		;9014   ; cuantos son en el grupo
	cp 005h		;9017
	jr z,otro_mas_p2		;9019
otro_mas:
	ld hl,09703h		;901b   ; "もうひとり くわえますか ? [Y/N]"
	call escribe_un_mensaje		;901e   ; el primer byte es la fila
	call si_o_no		;9021   ; Z, si
	jr nz,otro_mas_p2		;9024
otro_mas_p1:
	call borra_lo_de_abajo		;9026   ; limpia el texto y los mensajes
	ld hl,0971ah		;9029   ; "カセットの じゅんびを してください [RET]"
	call escribe_un_mensaje		;902c   ; el primer byte es la fila
	call espera_RETURN_2		;902f
	jp suma_la_ficha_p1		;9032
otro_mas_p2:
	ret			;9035
error_de_la_cinta:
	call 000e7h		;9036   ; BIOS TAPIOF - Stops reading from the tape
	ld hl,0973bh		;9039   ; "ロード エラーです [ANY KEY]"
	call escribe_un_mensaje		;903c   ; el primer byte es la fila
	call 0009fh		;903f   ; BIOS CHGET - One character input (waiting)
	call borra_lo_de_abajo		;9042   ; limpia el texto y los mensajes
	jr otro_mas		;9045
esta_en_el_mismo_sitio:		; Z, si se grabo donde esta el grupo
	ld hl,0e8d0h		;9047   ; una ficha suelta: la que se hace, se carga o se guarda
	ld de,0e82eh		;904a   ; la X
	ld b,003h		;904d   ; 3 veces
esta_en_el_mismo_sitio_p1:
	ld a,(de)			;904f
	cp (hl)			;9050   ; una ficha suelta: la que se hace, se carga o se guarda
	ret nz			;9051
	inc hl			;9052
	inc de			;9053
	djnz esta_en_el_mismo_sitio_p1		;9054
	ld a,001h		;9056
	call ficha_de		;9058   ; IX, los datos del numero A
	ld a,(0e8efh)		;905b   ; si el nombre ya esta
	cp (ix+036h)		;905e   ; 1, entra en el laberinto
	ret			;9061
pinta_el_grupo:		; nombres, vidas y figuras
	ld a,(0e8b4h)		;9062   ; cuantos son en el grupo
	ld b,a			;9065
	ld hl,09641h		;9066   ; Un texto corto: fila, huecos o signos
	call escribe_un_mensaje		;9069   ; el primer byte es la fila
	ld hl,0e8f2h		;906c   ; las fichas del grupo, de 57 bytes
pinta_a_uno:
	push hl			;906f
	call escribe_hasta_el_cero_2		;9070   ; lo escribe
	ld hl,09646h		;9073   ; Un texto corto: fila, huecos o signos
	call escribe_hasta_el_cero_2		;9076   ; lo escribe
	call barras_de_uno		;9079
	pop hl			;907c
	ld de,00039h		;907d
	add hl,de			;9080
	djnz pinta_a_uno		;9081
	call acabado_el_grupo		;9083   ; no queda nadie
	ret			;9086
sprite_de_su_barra:
	push bc			;9087
	push hl			;9088
	dec a			;9089
	push af			;908a
	ld c,a			;908b
	ld b,a			;908c
	ld a,010h		;908d
	ld d,010h		;908f
	ld hl,(0f3cdh)		;9091   ; la tabla de los sprites
	inc b			;9094
sprite_de_su_barra_p1:
	dec b			;9095
	jr z,sprite_de_su_barra_p2		;9096
	inc hl			;9098
	inc hl			;9099
	inc hl			;909a
	inc hl			;909b
	add a,d			;909c   ; cuatro bytes, y dieciseis lineas mas abajo
	jr sprite_de_su_barra_p1		;909d
sprite_de_su_barra_p2:
	call 0004dh		;909f   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;90a2
	ld a,(ix+00dh)		;90a3   ; su vida, entera
	srl a		;90a6   ; entre 2
	cp 058h		;90a8
	jr c,sprite_de_su_barra_p3		;90aa
	ld a,058h		;90ac
sprite_de_su_barra_p3:
	add a,010h		;90ae
	call 0004dh		;90b0   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;90b3
	ld a,c			;90b4
	call 0004dh		;90b5   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;90b8
	ld a,001h		;90b9
	call 0004dh		;90bb   ; BIOS WRTVRM - Writes data in VRAM
	pop af			;90be
	ld hl,(0f3cfh)		;90bf   ; los dibujos de los sprites
	ld de,00008h		;90c2   ; un caracter a la derecha
sprite_de_su_barra_p4:
	or a			;90c5
	jr z,sprite_de_su_barra_p5		;90c6
	add hl,de			;90c8
	dec a			;90c9
	jr sprite_de_su_barra_p4		;90ca
sprite_de_su_barra_p5:
	ex de,hl			;90cc
	ld hl,090d9h		;90cd   ; raya de la vida 1 2
	ld bc,00008h		;90d0
	call 0005ch		;90d3   ; BIOS LDIRVM - Block transfers to VRAM from memory
	pop hl			;90d6
	pop bc			;90d7
	ret			;90d8

; ----------------------------------------------------------------------
; DATOS raya_de_la_vida_1_2: El sprite que tapa la barra
;   0x90d9..0x90e1  (8 bytes)
DATA_raya_de_la_vida_1_2:
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; 90d9  ........

; ======================================================================
; CODIGO 0x90e1..0x91d4  (243 bytes)
; ======================================================================


barras_de_uno:
	xor a			;90e1   ; a cero
	ld (0e844h),a		;90e2   ; que mitad de la barra
	push bc			;90e5
	ld hl,(0f3cbh)		;90e6   ; la tabla de los dibujos de los caracteres
	ld a,(0e8b4h)		;90e9   ; cuantos son en el grupo
	inc a			;90ec
	sub b			;90ed   ; del primero al ultimo
	ld b,a			;90ee
	ld de,00200h		;90ef   ; dos filas mas abajo
barras_de_uno_p1:
	add hl,de			;90f2
	djnz barras_de_uno_p1		;90f3
	push af			;90f5
	call barra_de_vida		;90f6   ; la vida
	pop af			;90f9
	push af			;90fa
	call barra_de_experiencia		;90fb   ; la experiencia
	pop af			;90fe
	call sprite_de_su_barra		;90ff
	pop bc			;9102
	ret			;9103
barra_de_vida:		; la que tiene, sobre la que puede tener
	push hl			;9104
	push bc			;9105
	call ficha_de		;9106   ; IX, los datos del numero A
	ld a,099h		;9109
	ld (0e8b3h),a		;910b   ; el color de la barra, o en que columna esta la flecha
	ld a,(ix+00dh)		;910e   ; su vida, entera
	srl a		;9111   ; entre 2
	call pinta_una_barra		;9113   ; una barra de A puntos
	pop bc			;9116
	pop hl			;9117
	push hl			;9118
	ld a,059h		;9119
	ld (0e8b3h),a		;911b   ; el color de la barra, o en que columna esta la flecha
	ld a,(ix+00ch)		;911e   ; su vida
	srl a		;9121   ; entre 2
	call pinta_una_barra		;9123   ; una barra de A puntos
	pop hl			;9126
	ret			;9127
pinta_una_barra:		; una barra de A puntos
	cp 058h		;9128   ; no pasa de 88 puntos
	jr c,pinta_una_barra_p1		;912a
	ld a,058h		;912c
pinta_una_barra_p1:
	push hl			;912e
	call entre_ocho		;912f   ; B, los enteros; C, lo que sobra en puntos
	pop hl			;9132
	ld a,(0e844h)		;9133   ; que mitad de la barra
	or a			;9136
	jr z,pinta_una_barra_p2		;9137
	ld de,00080h		;9139
	add hl,de			;913c
pinta_una_barra_p2:
	ld de,00011h		;913d
	add hl,de			;9140
pinta_una_barra_p3:
	inc b			;9141
	dec b			;9142
	jr z,pinta_una_barra_p4		;9143
	ld a,0ffh		;9145
	push bc			;9147
	ld bc,00004h		;9148
	call 00056h		;914b   ; BIOS FILVRM - Fills VRAM with value
	push hl			;914e
	ld de,(0e823h)		;914f   ; de la forma a su color, en la VRAM
	add hl,de			;9153
	ld a,(0e8b3h)		;9154   ; el color de la barra, o en que columna esta la flecha
	ld bc,00004h		;9157
	call 00056h		;915a   ; BIOS FILVRM - Fills VRAM with value
	pop hl			;915d
	pop bc			;915e
	ld de,00008h		;915f   ; un caracter a la derecha
	add hl,de			;9162
	dec b			;9163
	jr pinta_una_barra_p3		;9164
pinta_una_barra_p4:
	ld a,c			;9166
	or a			;9167
	jr z,pinta_una_barra_p5		;9168
	ld bc,00004h		;916a
	call 00056h		;916d   ; BIOS FILVRM - Fills VRAM with value
	ld de,(0e823h)		;9170   ; de la forma a su color, en la VRAM
	add hl,de			;9174
	ld a,(0e8b3h)		;9175   ; el color de la barra, o en que columna esta la flecha
	ld bc,00004h		;9178
	call 00056h		;917b   ; BIOS FILVRM - Fills VRAM with value
pinta_una_barra_p5:
	ret			;917e
barra_de_experiencia:
	push hl			;917f
	call ficha_de		;9180   ; IX, los datos del numero A
	ld a,(ix+01ch)		;9183   ; su experiencia
	srl a		;9186   ; entre 2
	inc a			;9188
	call entre_ocho		;9189   ; B, los enteros; C, lo que sobra en puntos
	pop hl			;918c
	push hl			;918d
	ld de,00016h		;918e
	add hl,de			;9191
barra_de_experiencia_p1:
	inc b			;9192
	dec b			;9193
	jr z,barra_de_experiencia_p2		;9194
	ld a,0ffh		;9196
	call 0004dh		;9198   ; BIOS WRTVRM - Writes data in VRAM
	push hl			;919b
	ld de,(0e823h)		;919c   ; de la forma a su color, en la VRAM
	add hl,de			;91a0
	ld a,070h		;91a1
	call 0004dh		;91a3   ; BIOS WRTVRM - Writes data in VRAM
	pop hl			;91a6
	ld de,00008h		;91a7   ; un caracter a la derecha
	add hl,de			;91aa
	dec b			;91ab
	jr barra_de_experiencia_p1		;91ac
barra_de_experiencia_p2:
	ld a,c			;91ae
	call 0004dh		;91af   ; BIOS WRTVRM - Writes data in VRAM
	ld de,(0e823h)		;91b2   ; de la forma a su color, en la VRAM
	add hl,de			;91b6
	ld a,070h		;91b7
	call 0004dh		;91b9   ; BIOS WRTVRM - Writes data in VRAM
	pop hl			;91bc
	ret			;91bd
entre_ocho:		; B, los enteros; C, lo que sobra en puntos
	push af			;91be
	and 007h		;91bf
	ld c,000h		;91c1
entre_ocho_p1:
	or a			;91c3
	jr z,entre_ocho_p2		;91c4
	scf			;91c6
	rr c		;91c7   ; un punto mas
	dec a			;91c9
	jr entre_ocho_p1		;91ca
entre_ocho_p2:
	pop af			;91cc
	and 0f8h		;91cd
	rrca			;91cf   ; entre ocho
	rrca			;91d0
	rrca			;91d1
	ld b,a			;91d2
	ret			;91d3

; ----------------------------------------------------------------------
; DATOS mensaje_91d4: "+++ ぜんめつ しました +++"
;   0x91d4..0x91ef  (27 bytes)
DATA_mensaje_91d4:
	defb 014h,020h,020h,020h,020h,020h,020h,020h,02bh,02bh,02bh,020h,0beh,0deh,0ddh,0d2h	; 91d4  .       +++ ....
	defb 0c2h,020h,0bch,0cfh,0bch,0c0h,020h,02bh,02bh,02bh,000h	; 91e4  . .... +++.

; ======================================================================
; CODIGO 0x91ef..0x9267  (120 bytes)
; ======================================================================


entre_ocho_p3:
	call borra_los_nombres		;91ef   ; las diez filas de los nombres
	call borra_el_dibujo		;91f2   ; diez filas de doce caracteres
	call borra_lo_de_abajo		;91f5   ; limpia el texto y los mensajes
	call borra_las_figuras		;91f8   ; las cinco filas de las figuras
	ld a,0f0h		;91fb
	ld (0e8a8h),a		;91fd   ; el color de las letras
	ld hl,091d4h		;9200   ; "+++ ぜんめつ しました +++"
	call escribe_un_mensaje		;9203   ; el primer byte es la fila
	call 00156h		;9206   ; BIOS KILBUF - Clears keyboard buffer
	call 0009fh		;9209   ; BIOS CHGET - One character input (waiting)
	jp L_4010		;920c
entre_ocho_p4:
	ld b,a			;920f   ; cuantos son
	ld a,(0e8b4h)		;9210   ; cuantos son en el grupo
	cp 001h		;9213
	jr z,entre_ocho_p3		;9215
	dec b			;9217
	ld de,00039h		;9218   ; 57 bytes cada ficha
	ld hl,0e8f2h		;921b   ; las fichas del grupo, de 57 bytes
	ld a,b			;921e
entre_ocho_p5:
	or a			;921f
	jr z,entre_ocho_p6		;9220
	add hl,de			;9222
	dec a			;9223
	jr entre_ocho_p5		;9224
entre_ocho_p6:
	push hl			;9226
	add hl,de			;9227
	push hl			;9228
	ld a,004h		;9229
	sub b			;922b   ; cuantos hay detras de el
	or a			;922c
	jr z,entre_ocho_p9		;922d
	ld hl,00000h		;922f
entre_ocho_p7:
	add hl,de			;9232
	dec a			;9233   ; 57 bytes por cada uno
	jr nz,entre_ocho_p7		;9234
	ld c,l			;9236
	ld b,h			;9237
	pop hl			;9238
	pop de			;9239
	ldir		;923a
entre_ocho_p8:
	ld a,(0e8b4h)		;923c   ; cuantos son en el grupo
	dec a			;923f
	ld (0e8b4h),a		;9240   ; cuantos son en el grupo
	call borra_los_nombres		;9243   ; las diez filas de los nombres
	call pinta_el_grupo		;9246   ; nombres, vidas y figuras
	ret			;9249
entre_ocho_p9:
	pop hl			;924a
	pop hl			;924b
	jr entre_ocho_p8		;924c
acabado_el_grupo:		; no queda nadie
	call borra_las_figuras		;924e   ; las cinco filas de las figuras
	ld a,(0e8b4h)		;9251   ; cuantos son en el grupo
	dec a			;9254
	add a,a			;9255   ; por 2
	ld hl,09267h		;9256   ; segun cuantos sean
	ld e,a			;9259
	ld d,000h		;925a
	add hl,de			;925c
	ld e,(hl)			;925d
	inc hl			;925e
	ld d,(hl)			;925f
	ex de,hl			;9260
	ld a,001h		;9261
	ld (0e8b2h),a		;9263   ; cual se dibuja, o en que fila esta la flecha
	jp (hl)			;9266

; ----------------------------------------------------------------------
; DATOS segun_cuantos_sean: Cinco rutinas
;   0x9267..0x9271  (10 bytes)
DATA_segun_cuantos_sean:
	defb 071h,092h,075h,092h,07ch,092h,086h,092h,093h,092h	; 9267  q.u.|.....

; ======================================================================
; CODIGO 0x9271..0x938b  (282 bytes)
; ======================================================================


si_es_uno:
	call sitio_A		;9271
	ret			;9274
si_son_dos:
	call sitio_E		;9275
	call sitio_C		;9278
	ret			;927b
si_son_tres:
	call sitio_F		;927c
	call sitio_B		;927f
	call sitio_D		;9282
	ret			;9285
si_son_cuatro:
	call sitio_L		;9286
	call sitio_K		;9289
	call sitio_J		;928c
	call sitio_I		;928f
	ret			;9292
si_son_cinco:
	call sitio_H		;9293
	call si_son_tres		;9296
	call sitio_G		;9299
	ret			;929c
sitio_A:
	ld de,00d48h		;929d
	jr dibuja_uno_ahi		;92a0   ; una figura, en ese sitio
sitio_B:
	ld de,00c48h		;92a2
	jr dibuja_uno_ahi		;92a5   ; una figura, en ese sitio
sitio_C:
	ld de,00d60h		;92a7
	jr dibuja_uno_ahi		;92aa   ; una figura, en ese sitio
sitio_D:
	ld de,00e60h		;92ac
	jr dibuja_uno_ahi		;92af   ; una figura, en ese sitio
sitio_E:
	ld de,00d30h		;92b1
	jr dibuja_uno_ahi		;92b4   ; una figura, en ese sitio
sitio_F:
	ld de,00e30h		;92b6
	jr dibuja_uno_ahi		;92b9   ; una figura, en ese sitio
sitio_G:
	ld de,00c78h		;92bb
	jr dibuja_uno_ahi		;92be   ; una figura, en ese sitio
sitio_H:
	ld de,00c18h		;92c0
	jr dibuja_uno_ahi		;92c3   ; una figura, en ese sitio
sitio_I:
	ld de,00c70h		;92c5
	jr dibuja_uno_ahi		;92c8   ; una figura, en ese sitio
sitio_J:
	ld de,00e58h		;92ca
	jr dibuja_uno_ahi		;92cd   ; una figura, en ese sitio
sitio_K:
	ld de,00c40h		;92cf
	jr dibuja_uno_ahi		;92d2   ; una figura, en ese sitio
sitio_L:
	ld de,00e28h		;92d4   ; fila 14, punto 40
	jr dibuja_uno_ahi		;92d7   ; una figura, en ese sitio
dibuja_uno_ahi:		; una figura, en ese sitio
	ld hl,(0f3cbh)		;92d9   ; la tabla de los dibujos de los caracteres
	add hl,de			;92dc
	call dibuja_la_cabeza		;92dd   ; o el casco
	call dibuja_el_cuerpo		;92e0   ; ropa o armadura
	call dibuja_el_cuerpo_p6		;92e3
	ld a,(0e8b2h)		;92e6   ; cual se dibuja, o en que fila esta la flecha
	inc a			;92e9
	ld (0e8b2h),a		;92ea   ; cual se dibuja, o en que fila esta la flecha
	ret			;92ed
por_dieciseis:		; HL por dieciseis
	add hl,hl			;92ee   ; por 16
	add hl,hl			;92ef
	add hl,hl			;92f0
	add hl,hl			;92f1
	ret			;92f2
dibuja_la_cabeza:		; o el casco
	push hl			;92f3
	ld a,(0e8b2h)		;92f4   ; cual se dibuja, o en que fila esta la flecha
	call ficha_de		;92f7   ; IX, los datos del numero A
	ld a,(ix+02bh)		;92fa   ; su nivel de mago: 0, es guerrero
	cp 008h		;92fd
	jr nc,dibuja_la_cabeza_p4		;92ff
	ld a,(ix+015h)		;9301   ; su casco
	cp 015h		;9304   ; de ahi en adelante, cascos
	jr c,dibuja_la_cabeza_p1		;9306
	cp 018h		;9308
	jr z,dibuja_la_cabeza_p3		;930a
	sub 015h		;930c
	ld de,09f9ch		;930e   ; caras y cuerpos 9f9c
	jr dibuja_la_cabeza_p2		;9311
dibuja_la_cabeza_p1:
	ld a,(ix+015h)		;9313   ; su casco
	ld de,09abch		;9316   ; caras y cuerpos 9abc
dibuja_la_cabeza_p2:
	ld l,a			;9319
	ld h,000h		;931a
	call por_dieciseis		;931c   ; HL por dieciseis
	add hl,de			;931f
	ex de,hl			;9320
	pop hl			;9321
	push hl			;9322
	ex de,hl			;9323
	call pinta_un_caracter		;9324   ; forma y color
dibuja_la_cabeza_p3:
	pop hl			;9327
	ret			;9328
dibuja_la_cabeza_p4:
	ld de,0948bh		;9329
	xor a			;932c
	jr dibuja_la_cabeza_p2		;932d
dibuja_el_cuerpo:		; ropa o armadura
	push hl			;932f
	ld a,(0e8b2h)		;9330   ; cual se dibuja, o en que fila esta la flecha
	call ficha_de		;9333   ; IX, los datos del numero A
	ld a,(ix+016h)		;9336   ; su armadura
	or a			;9339
	jr nz,dibuja_el_cuerpo_p2		;933a
	ld a,(ix+02bh)		;933c   ; su nivel de mago: 0, es guerrero
	or a			;933f
	jr nz,dibuja_el_cuerpo_p4		;9340
	ld a,(ix+013h)		;9342   ; su ropa
	ld de,09d3ch		;9345   ; ropas
	ld l,a			;9348
	ld h,000h		;9349
	call por_dieciseis		;934b   ; HL por dieciseis
	add hl,de			;934e
	ex de,hl			;934f
	pop hl			;9350
	push hl			;9351
	ld bc,00100h		;9352
	add hl,bc			;9355
	ex de,hl			;9356
	call pinta_un_caracter		;9357   ; forma y color
	pop hl			;935a
	call dibuja_las_piernas		;935b
	push hl			;935e
dibuja_el_cuerpo_p1:
	pop hl			;935f
	ret			;9360
dibuja_el_cuerpo_p2:
	cp 006h		;9361
	jr z,dibuja_el_cuerpo_p1		;9363
	ld de,09ebch		;9365   ; caras y cuerpos 9ebc
dibuja_el_cuerpo_p3:
	dec a			;9368
	ld l,a			;9369
	ld h,000h		;936a
	call por_dieciseis		;936c   ; HL por dieciseis
	add hl,hl			;936f   ; por 2
	add hl,de			;9370
	ex de,hl			;9371
	pop hl			;9372
	push hl			;9373
	ld bc,00100h		;9374
	add hl,bc			;9377
	ex de,hl			;9378
	ld b,002h		;9379
	call pinta_varios_caracteres_b		;937b   ; uno debajo de otro
	jr dibuja_el_cuerpo_p1		;937e
dibuja_el_cuerpo_p4:
	cp 008h		;9380
	jr c,dibuja_el_cuerpo_p5		;9382
	ld a,008h		;9384
dibuja_el_cuerpo_p5:
	ld de,0938bh		;9386   ; caras y cuerpos 938b
	jr dibuja_el_cuerpo_p3		;9389

; ----------------------------------------------------------------------
; DATOS caras_y_cuerpos_938b: Ocho bytes de forma y ocho de color por caracter
;   0x938b..0x9392  (7 bytes)
DATA_caras_y_cuerpos_938b:
	defb 063h,0fbh,0fbh,0f7h,0b6h,036h,03eh	; 938b

; ----------------------------------------------------------------------
; DATOS mensaje_9392: ">むむむむむむ!む333wffw"
;   0x9392..0x93a3  (17 bytes)
DATA_mensaje_9392:
	defb 03eh,0d1h,0d1h,0d1h,0d1h,0d1h,0d1h,021h,0d1h,033h,033h,033h,077h,066h,066h,077h	; 9392  >......!.333wffw
	defb 000h	; 93a2

; ----------------------------------------------------------------------
; DATOS caras_y_cuerpos_93a3: Ocho bytes de forma y ocho de color por caracter
;   0x93a3..0x93b2  (15 bytes)
DATA_caras_y_cuerpos_93a3:
	defb 0d1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,063h,0fbh,0fbh,0f7h,0b6h,036h,03eh	; 93a3  ........c....6>

; ----------------------------------------------------------------------
; DATOS mensaje_93b2: ">ちちちちちちaち333wffw"
;   0x93b2..0x93c3  (17 bytes)
DATA_mensaje_93b2:
	defb 03eh,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,061h,0c1h,033h,033h,033h,077h,066h,066h,077h	; 93b2  >......a.333wffw
	defb 000h	; 93c2

; ----------------------------------------------------------------------
; DATOS caras_y_cuerpos_93c3: Ocho bytes de forma y ocho de color por caracter
;   0x93c3..0x93dd  (26 bytes)
DATA_caras_y_cuerpos_93c3:
	defb 0c1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,063h,0fbh,0fbh,0f7h,0b6h,036h,03eh,03eh	; 93c3  ........c....6>>
	defb 041h,041h,041h,041h,041h,041h,0a1h,041h,033h,033h	; 93d3  AAAAAA.A33

; ----------------------------------------------------------------------
; DATOS mensaje_93dd: "3wffw"
;   0x93dd..0x93e3  (6 bytes)
DATA_mensaje_93dd:
	defb 033h,077h,066h,066h,077h,000h	; 93dd

; ----------------------------------------------------------------------
; DATOS caras_y_cuerpos_93e3: Ocho bytes de forma y ocho de color por caracter
;   0x93e3..0x93fd  (26 bytes)
DATA_caras_y_cuerpos_93e3:
	defb 041h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,063h,0f7h,0f7h,0feh,0b6h,03eh,036h,03eh	; 93e3  A.......c....>6>
	defb 051h,051h,051h,051h,051h,051h,081h,051h,03eh,07fh	; 93f3  QQQQQQ.Q>.

; ----------------------------------------------------------------------
; DATOS mensaje_93fd: "wffw"
;   0x93fd..0x9403  (6 bytes)
DATA_mensaje_93fd:
	defb 07fh,077h,066h,066h,077h,000h	; 93fd

; ----------------------------------------------------------------------
; DATOS caras_y_cuerpos_9403: Ocho bytes de forma y ocho de color por caracter
;   0x9403..0x941d  (26 bytes)
DATA_caras_y_cuerpos_9403:
	defb 051h,051h,051h,071h,0b1h,0b1h,0b1h,0b1h,063h,0f7h,0f7h,0feh,0b6h,03eh,036h,03eh	; 9403  QQQq....c....>6>
	defb 0d1h,0d1h,0d1h,0d1h,0d1h,0d1h,0c1h,0d1h,03eh,07fh	; 9413  ........>.

; ----------------------------------------------------------------------
; DATOS mensaje_941d: "wffw"
;   0x941d..0x9423  (6 bytes)
DATA_mensaje_941d:
	defb 07fh,077h,066h,066h,077h,000h	; 941d

; ----------------------------------------------------------------------
; DATOS caras_y_cuerpos_9423: Ocho bytes de forma y ocho de color por caracter
;   0x9423..0x947d  (90 bytes)
DATA_caras_y_cuerpos_9423:
	defb 0d1h,0d1h,0d1h,091h,0b1h,0b1h,0b1h,0b1h,063h,0f7h,0e3h,0f7h,0f7h,03eh,036h,03eh	; 9423  ........c....>6>
	defb 0e1h,0e4h,0e4h,0e4h,0e4h,0e1h,081h,0e1h,03eh,07eh,07fh,07fh,0fbh,0f7h,077h,000h	; 9433  ........>~....w.
	defb 0e1h,0e1h,0e1h,0e1h,0e1h,051h,0b1h,0b1h,063h,0f7h,0e3h,0f7h,0f7h,03eh,036h,03eh	; 9443  .....Q..c....>6>
	defb 081h,08fh,08fh,08fh,08fh,081h,0a1h,081h,03eh,07eh,07fh,07fh,0fbh,0f7h,077h,000h	; 9453  ........>~....w.
	defb 081h,081h,081h,081h,081h,061h,0b1h,0b1h,062h,0f7h,0c1h,0f7h,0f7h,07eh,03eh,03eh	; 9463  .....a..b....~>>
	defb 0f1h,0f8h,0f8h,0f8h,0f8h,0f1h,021h,0f1h,055h,02ah	; 9473  ......!.U*

; ----------------------------------------------------------------------
; DATOS mensaje_947d: "3wffw"
;   0x947d..0x9483  (6 bytes)
DATA_mensaje_947d:
	defb 033h,077h,066h,066h,077h,000h	; 947d

; ----------------------------------------------------------------------
; DATOS caras_y_cuerpos_9483: Ocho bytes de forma y ocho de color por caracter
;   0x9483..0x94c3  (64 bytes)
DATA_caras_y_cuerpos_9483:
	defb 0f1h,01fh,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,008h,03ch,07eh,076h,0c9h,076h,0c1h,09dh	; 9483  .........<~v.v..
	defb 0f1h,0f1h,0f1h,0f1h,0f8h,0f1h,0fbh,0b1h,000h,000h,038h,044h,044h,024h,004h,008h	; 9493  ..........8DD$..
	defb 061h,061h,061h,061h,061h,061h,061h,061h,008h,008h,008h,01dh,01fh,00eh,008h,008h	; 94a3  aaaaaaaa........
	defb 061h,061h,061h,0b1h,0b1h,0b1h,061h,061h,004h,004h,004h,004h,004h,000h,000h,000h	; 94b3  aaa...aa........

; ----------------------------------------------------------------------
; DATOS mensaje_94c3: "aaaaaaaa"
;   0x94c3..0x94cc  (9 bytes)
DATA_mensaje_94c3:
	defb 061h,061h,061h,061h,061h,061h,061h,061h,000h	; 94c3  aaaaaaaa.

; ----------------------------------------------------------------------
; DATOS caras_y_cuerpos_94cc: Ocho bytes de forma y ocho de color por caracter
;   0x94cc..0x94eb  (31 bytes)
DATA_caras_y_cuerpos_94cc:
	defb 000h,000h,000h,000h,000h,09ah,07dh,011h,011h,011h,011h,011h,0a1h,0a1h,0a1h,03fh	; 94cc  ......}........?
	defb 03ch,000h,01dh,01fh,00eh,008h,008h,0a1h,0a1h,0a1h,0b1h,0b1h,0b1h,011h,011h	; 94dc  <..............

; ======================================================================
; CODIGO 0x94eb..0x9641  (342 bytes)
; ======================================================================


dibuja_el_cuerpo_p6:
	ld a,(ix+031h)		;94eb   ; 1 y 2, la lampara; 4, rubi; 8, zafiro; 10h, es un clon
	and 003h		;94ee
	jr nz,dibuja_el_cuerpo_p7		;94f0
	ld a,(ix+010h)		;94f2   ; su arma; FFh, es el genio
	or a			;94f5
	jr nz,con_arma_p1		;94f6
	ld a,(ix+02bh)		;94f8   ; su nivel de mago: 0, es guerrero
	or a			;94fb
	jr nz,con_arma		;94fc
dibuja_el_cuerpo_p7:
	push hl			;94fe
	ld de,000f8h		;94ff   ; una fila mas abajo y un caracter a la izquierda
	add hl,de			;9502
	ex de,hl			;9503
	ld hl,09e7ch		;9504   ; caras y cuerpos 9e7c
	call pinta_un_caracter		;9507   ; forma y color
	ld a,(ix+031h)		;950a   ; 1 y 2, la lampara; 4, rubi; 8, zafiro; 10h, es un clon
	and 003h		;950d
	jr z,dibuja_el_cuerpo_p8		;950f
	pop hl			;9511
	push hl			;9512
	ld de,0fff8h		;9513   ; fila 255, punto 248
	add hl,de			;9516
	ex de,hl			;9517
	ld hl,094cbh		;9518
	call pinta_un_caracter		;951b   ; forma y color
dibuja_el_cuerpo_p8:
	pop hl			;951e
dibuja_el_escudo:
	ld a,(ix+014h)		;951f   ; su escudo
	or a			;9522
	jr nz,con_escudo		;9523
	ld a,(ix+016h)		;9525   ; su armadura
	cp 006h		;9528
	ret z			;952a
	push hl			;952b
	ld de,00108h		;952c   ; una fila mas abajo y un caracter a la derecha
	add hl,de			;952f
	ex de,hl			;9530
	ld hl,09e8ch		;9531
	call pinta_un_caracter		;9534   ; forma y color
	pop hl			;9537
	ret			;9538
con_escudo:
	push hl			;9539
	ld de,0a17ch		;953a
	dec a			;953d
	ld l,a			;953e
	ld h,000h		;953f
	call por_dieciseis		;9541   ; HL por dieciseis
	add hl,hl			;9544   ; por 2
	add hl,de			;9545
	ex de,hl			;9546
	pop hl			;9547
	push hl			;9548
	ld bc,00108h		;9549
	add hl,bc			;954c
	ex de,hl			;954d
	ld b,002h		;954e
	call pinta_varios_caracteres_b		;9550   ; uno debajo de otro
	pop hl			;9553
	ret			;9554
con_arma:
	push hl			;9555
	ld de,00008h		;9556
	or a			;9559   ; sin acarreo, para restar
	sbc hl,de		;955a
	ex de,hl			;955c
	push de			;955d
	ld de,0949bh		;955e
	xor a			;9561
	jr con_arma_p2		;9562
con_arma_p1:
	push hl			;9564
	ld de,00008h		;9565
	or a			;9568   ; sin acarreo, para restar
	sbc hl,de		;9569
	ex de,hl			;956b
	push de			;956c
	dec a			;956d
	ld de,09fcch		;956e
con_arma_p2:
	ld l,a			;9571
	ld h,000h		;9572
	push hl			;9574
	call por_dieciseis		;9575   ; HL por dieciseis
	add hl,hl			;9578   ; por 2
	push hl			;9579
	pop bc			;957a
	pop hl			;957b
	call por_dieciseis		;957c   ; HL por dieciseis
	add hl,bc			;957f
	add hl,de			;9580
	pop de			;9581
	ld b,003h		;9582
	call pinta_varios_caracteres_b		;9584   ; uno debajo de otro
	pop hl			;9587
	jr dibuja_el_escudo		;9588
dibuja_las_piernas:
	push hl			;958a
	ld de,00200h		;958b   ; dos filas mas abajo
	add hl,de			;958e
	ex de,hl			;958f
	ld hl,09each		;9590
	call pinta_un_caracter		;9593   ; forma y color
	pop hl			;9596
	ret			;9597
pinta_varios_caracteres_b:		; uno debajo de otro
	push bc			;9598
	call pinta_un_caracter		;9599   ; forma y color
	ld bc,00010h		;959c   ; el dibujo siguiente
	add hl,bc			;959f
	ex de,hl			;95a0
	ld bc,00100h		;95a1   ; una fila mas abajo
	add hl,bc			;95a4
	ex de,hl			;95a5
	pop bc			;95a6
	djnz pinta_varios_caracteres_b		;95a7
	ret			;95a9
ficha_de:		; IX, los datos del numero A
	push hl			;95aa
	push bc			;95ab
	cp 00bh		;95ac
	jr nc,ficha_de_los_demas		;95ae   ; los otros bichos, de dieciocho
	ld hl,0e8b9h		;95b0   ; los once primeros, de 40 bytes
	ld de,00039h		;95b3
ficha_de_p1:
	or a			;95b6
	jr z,ficha_de_p2		;95b7
	add hl,de			;95b9
	dec a			;95ba
	jr ficha_de_p1		;95bb
ficha_de_p2:
	push hl			;95bd
	pop ix		;95be
	pop bc			;95c0
	pop hl			;95c1
	ret			;95c2
ficha_de_los_demas:		; los otros bichos, de dieciocho
	ld hl,0eb2ch		;95c3   ; las de los demas, de dieciocho
	ld b,00bh		;95c6
	sub b			;95c8
	ld de,00031h		;95c9
	jr ficha_de_p1		;95cc
borra_los_nombres:		; las diez filas de los nombres
	ld hl,(0f3cbh)		;95ce   ; la tabla de los dibujos de los caracteres
	ld de,00110h		;95d1   ; fila 1, punto 16
	add hl,de			;95d4
	push hl			;95d5
	ld b,00ah		;95d6
	ld de,00100h		;95d8
borra_los_nombres_p1:
	push bc			;95db
	ld bc,00078h		;95dc
	xor a			;95df   ; nada
	call 00056h		;95e0   ; BIOS FILVRM - Fills VRAM with value
	push hl			;95e3
	push de			;95e4
	ld de,(0e823h)		;95e5   ; de la forma a su color, en la VRAM
	add hl,de			;95e9
	ld bc,00078h		;95ea
	ld a,0f0h		;95ed
	call 00056h		;95ef   ; BIOS FILVRM - Fills VRAM with value
	pop de			;95f2
	pop hl			;95f3
	pop bc			;95f4
	add hl,de			;95f5
	djnz borra_los_nombres_p1		;95f6
	pop hl			;95f8
	ld de,(0e823h)		;95f9   ; de la forma a su color, en la VRAM
	add hl,de			;95fd
	ld b,00ah		;95fe   ; 10 veces
	ld de,00100h		;9600
borra_los_nombres_p2:
	push bc			;9603
	ld bc,00078h		;9604
	xor a			;9607   ; nada
	call 00056h		;9608   ; BIOS FILVRM - Fills VRAM with value
	pop bc			;960b
	add hl,de			;960c
	djnz borra_los_nombres_p2		;960d
	ret			;960f
borra_las_figuras:		; las cinco filas de las figuras
	ld hl,(0f3cbh)		;9610   ; la tabla de los dibujos de los caracteres
	ld de,00c10h		;9613   ; fila 12, punto 16
	add hl,de			;9616
	push hl			;9617
	ld b,005h		;9618   ; 5 veces
	ld de,00100h		;961a
borra_las_figuras_p1:
	push bc			;961d
	ld bc,00078h		;961e
	xor a			;9621   ; nada
	call 00056h		;9622   ; BIOS FILVRM - Fills VRAM with value
	pop bc			;9625
	add hl,de			;9626
	djnz borra_las_figuras_p1		;9627
	pop hl			;9629
	ld de,(0e823h)		;962a   ; de la forma a su color, en la VRAM
	add hl,de			;962e
	ld b,005h		;962f   ; 5 veces
	ld de,00100h		;9631
borra_las_figuras_p2:
	push bc			;9634
	ld bc,00078h		;9635
	xor a			;9638   ; nada
	call 00056h		;9639   ; BIOS FILVRM - Fills VRAM with value
	pop bc			;963c
	add hl,de			;963d
	djnz borra_las_figuras_p2		;963e
	ret			;9640

; ----------------------------------------------------------------------
; DATOS mensaje_9641: Un texto corto: fila, huecos o signos
;   0x9641..0x9643  (2 bytes)
DATA_mensaje_9641:
	defb 000h,00dh	; 9641

; ----------------------------------------------------------------------
; DATOS mensaje_9643: un texto vacio
;   0x9643..0x9646  (3 bytes)
DATA_mensaje_9643:
	defb 020h,020h,000h	; 9643

; ----------------------------------------------------------------------
; DATOS mensaje_9646: Un texto corto: fila, huecos o signos
;   0x9646..0x9648  (2 bytes)
DATA_mensaje_9646:
	defb 00dh,00dh	; 9646

; ----------------------------------------------------------------------
; DATOS mensaje_9648: un texto vacio
;   0x9648..0x964b  (3 bytes)
DATA_mensaje_9648:
	defb 020h,020h,000h	; 9648

; ======================================================================
; CODIGO 0x964b..0x96a9  (94 bytes)
; ======================================================================


ya_esta:		; Z, si hay uno con el mismo nombre
	ld a,(0e8b4h)		;964b   ; cuantos son en el grupo
	or a			;964e
	jr z,ya_esta_p6		;964f
	ld b,a			;9651
	ld de,0e8f2h		;9652   ; las fichas del grupo, de 57 bytes
ya_esta_p1:
	push de			;9655
	ld hl,0e8b9h		;9656   ; una ficha suelta: la que se hace, se carga o se guarda
ya_esta_p2:
	ld a,(de)			;9659
	or a			;965a
	jr z,ya_esta_p3		;965b
	cp (hl)			;965d   ; una ficha suelta: la que se hace, se carga o se guarda
	jr nz,ya_esta_p4		;965e
	inc hl			;9660
	inc de			;9661
	jr ya_esta_p2		;9662
ya_esta_p3:
	pop de			;9664
	ld a,(hl)			;9665
	or a			;9666
	ret z			;9667
	jr ya_esta_p5		;9668
ya_esta_p4:
	pop de			;966a
ya_esta_p5:
	ex de,hl			;966b
	ld de,00039h		;966c
	add hl,de			;966f
	ex de,hl			;9670
	djnz ya_esta_p1		;9671
ya_esta_p6:
	call no_es_cero		;9673
	ret			;9676
no_es_cero:
	ld a,0ffh		;9677
	or a			;9679
	ret			;967a
espera_RETURN_2:
	call 00156h		;967b   ; BIOS KILBUF - Clears keyboard buffer
espera_RETURN_2_p1:
	call 0009fh		;967e   ; BIOS CHGET - One character input (waiting)
	cp 00dh		;9681
	jr nz,espera_RETURN_2_p1		;9683
	ret			;9685
si_o_no:		; Z, si
	call 00156h		;9686   ; BIOS KILBUF - Clears keyboard buffer
	call 0009fh		;9689   ; BIOS CHGET - One character input (waiting)
	cp 079h		;968c   ; ¿"y"?
	ret z			;968e
	cp 059h		;968f   ; ¿"Y"?
	ret z			;9691
	cp 06eh		;9692   ; ¿"n"?
	jr z,si_o_no_p1		;9694
	cp 04eh		;9696   ; ¿"N"?
	jr z,si_o_no_p1		;9698
	jr si_o_no		;969a   ; Z, si
si_o_no_p1:
	call no_es_cero		;969c
	ret			;969f
escribe_hasta_el_cero_2:		; lo escribe
	ld a,(hl)			;96a0
	or a			;96a1
	ret z			;96a2
	call escribe_una_letra		;96a3   ; una letra, donde toque
	inc hl			;96a6
	jr escribe_hasta_el_cero_2		;96a7   ; lo escribe

; ----------------------------------------------------------------------
; DATOS mensaje_96a9: "Loading..."
;   0x96a9..0x96b7  (14 bytes)
DATA_mensaje_96a9:
	defb 014h,020h,020h,04ch,06fh,061h,064h,069h,06eh,067h,02eh,02eh,02eh,000h	; 96a9  .  Loading....

; ----------------------------------------------------------------------
; DATOS mensaje_96b7: "この データは"
;   0x96b7..0x96c5  (14 bytes)
DATA_mensaje_96b7:
	defb 012h,020h,0bah,0c9h,020h,05ch,0c3h,0deh,0b0h,0c0h,05ch,0cah,020h,000h	; 96b7  . .. \....\. .

; ----------------------------------------------------------------------
; DATOS mensaje_96c5: "の ものです。"
;   0x96c5..0x96ce  (9 bytes)
DATA_mensaje_96c5:
	defb 0c9h,020h,0d3h,0c9h,0c3h,0deh,0bdh,0a1h,000h	; 96c5  . .......

; ----------------------------------------------------------------------
; DATOS mensaje_96ce: "なかまに くわえますか ? [Y/N]"
;   0x96ce..0x96e5  (23 bytes)
DATA_mensaje_96ce:
	defb 014h,020h,0c5h,0b6h,0cfh,0c6h,020h,0b8h,0dch,0b4h,0cfh,0bdh,0b6h,020h,020h,03fh	; 96ce  . .... ......  ?
	defb 020h,05bh,059h,02fh,04eh,05dh,000h	; 96de

; ----------------------------------------------------------------------
; DATOS mensaje_96e5: un texto vacio
;   0x96e5..0x96ea  (5 bytes)
DATA_mensaje_96e5:
	defb 014h,020h,020h,020h,000h	; 96e5

; ----------------------------------------------------------------------
; DATOS mensaje_96ea: "は すでに います。"
;   0x96ea..0x96f6  (12 bytes)
DATA_mensaje_96ea:
	defb 0cah,020h,0bdh,0c3h,0deh,0c6h,020h,0b2h,0cfh,0bdh,0a1h,000h	; 96ea  . .... .....

; ----------------------------------------------------------------------
; DATOS mensaje_96f6: "は ここには いません。"
;   0x96f6..0x9703  (13 bytes)
DATA_mensaje_96f6:
	defb 0cah,020h,0bah,0bah,0c6h,0cah,020h,0b2h,0cfh,0beh,0ddh,0a1h,000h	; 96f6  . .... ......

; ----------------------------------------------------------------------
; DATOS mensaje_9703: "もうひとり くわえますか ? [Y/N]"
;   0x9703..0x971a  (23 bytes)
DATA_mensaje_9703:
	defb 016h,020h,0d3h,0b3h,0cbh,0c4h,0d8h,020h,0b8h,0dch,0b4h,0cfh,0bdh,0b6h,020h,03fh	; 9703  . ..... ...... ?
	defb 020h,05bh,059h,02fh,04eh,05dh,000h	; 9713

; ----------------------------------------------------------------------
; DATOS mensaje_971a: "カセットの じゅんびを してください [RET]"
;   0x971a..0x973b  (33 bytes)
DATA_mensaje_971a:
	defb 014h,020h,020h,05ch,0b6h,0beh,0afh,0c4h,05ch,0c9h,020h,0bch,0deh,0adh,0ddh,0cbh	; 971a  .  \....\. .....
	defb 0deh,0a6h,020h,0bch,0c3h,0b8h,0c0h,0deh,0bbh,0b2h,020h,05bh,052h,045h,054h,05dh	; 972a  .. ....... [RET]
	defb 000h	; 973a

; ----------------------------------------------------------------------
; DATOS mensaje_973b: "ロード エラーです [ANY KEY]"
;   0x973b..0x9756  (27 bytes)
DATA_mensaje_973b:
	defb 016h,020h,020h,05ch,0dbh,0b0h,0c4h,0deh,020h,0b4h,0d7h,0b0h,05ch,0c3h,0deh,0bdh	; 973b  .  \.... ...\...
	defb 020h,05bh,041h,04eh,059h,020h,04bh,045h,059h,05dh,000h	; 974b   [ANY KEY].

; ======================================================================
; CODIGO 0x9756..0x97d8  (130 bytes)
; ======================================================================


borra_la_ficha:
	ld hl,(0f3cbh)		;9756   ; la tabla de los dibujos de los caracteres
	push hl			;9759
	ld de,00348h		;975a   ; fila 3, punto 72
	add hl,de			;975d
	xor a			;975e   ; nada
	ld bc,000a0h		;975f
	call 00056h		;9762   ; BIOS FILVRM - Fills VRAM with value
	pop hl			;9765
	ld de,00828h		;9766   ; fila 8, punto 40
	add hl,de			;9769
	ld bc,00008h		;976a
	xor a			;976d   ; nada
	call 00056h		;976e   ; BIOS FILVRM - Fills VRAM with value
	push hl			;9771
	ld de,(0e823h)		;9772   ; de la forma a su color, en la VRAM
	add hl,de			;9776
	ld bc,00008h		;9777
	xor a			;977a   ; nada
	call 00056h		;977b   ; BIOS FILVRM - Fills VRAM with value
	pop hl			;977e
	ld de,000f8h		;977f   ; una fila mas abajo y un caracter a la izquierda
	add hl,de			;9782
	ld bc,00018h		;9783
	xor a			;9786   ; nada
	call 00056h		;9787   ; BIOS FILVRM - Fills VRAM with value
	ld de,00108h		;978a   ; una fila mas abajo y un caracter a la derecha
	add hl,de			;978d
	ld bc,00008h		;978e
	xor a			;9791   ; nada
	call 00056h		;9792   ; BIOS FILVRM - Fills VRAM with value
	ret			;9795
marco_de_la_ficha:
	call pantalla_en_blanco		;9796   ; SCREEN 2, todo negro
	ld de,00f0fh		;9799
	ld c,098h		;979c
	call raya_vertical		;979e   ; una raya, en la columna D
	ld de,0f10fh		;97a1
	ld c,098h		;97a4
	call raya_vertical		;97a6   ; una raya, en la columna D
	ld de,04828h		;97a9
	ld c,068h		;97ac
	call raya_vertical		;97ae   ; una raya, en la columna D
	ld de,00f0fh		;97b1
	ld c,0f1h		;97b4
	call raya_horizontal		;97b6   ; una raya, en la linea E
	ld de,00f28h		;97b9
	ld c,0f1h		;97bc
	call raya_horizontal		;97be   ; una raya, en la linea E
	ld de,00f68h		;97c1
	ld c,0f1h		;97c4
	call raya_horizontal		;97c6   ; una raya, en la linea E
	ld de,00f90h		;97c9
	ld c,0f1h		;97cc
	call raya_horizontal		;97ce   ; una raya, en la linea E
	ld hl,097d8h		;97d1   ; "NAME:"
	call escribe_un_mensaje		;97d4   ; el primer byte es la fila
	ret			;97d7

; ----------------------------------------------------------------------
; DATOS mensaje_97d8: "NAME:"
;   0x97d8..0x97e2  (10 bytes)
DATA_mensaje_97d8:
	defb 003h,020h,020h,020h,04eh,041h,04dh,045h,03ah,000h	; 97d8  .   NAME:.

; ======================================================================
; CODIGO 0x97e2..0x9891  (175 bytes)
; ======================================================================


teclea_el_nombre:		; hasta diez letras; Z, si ninguna
	call 00156h		;97e2   ; BIOS KILBUF - Clears keyboard buffer
	call borra_el_mensaje_de_la_ficha		;97e5   ; limpia las tres filas de abajo
	ld hl,09891h		;97e8   ; "なまえを いれて ください (10もじ まで)"
	call escribe_un_mensaje		;97eb   ; el primer byte es la fila
	ld hl,0e8b9h		;97ee   ; una ficha suelta: la que se hace, se carga o se guarda
	xor a			;97f1   ; a cero
	ld (0e8afh),a		;97f2   ; cuantas letras o cifras lleva
teclea_el_nombre_p1:
	call 0009fh		;97f5   ; BIOS CHGET - One character input (waiting)
	cp 05ch		;97f8   ; ¿"\"?
	jr z,teclea_el_nombre_p1		;97fa
	cp 00dh		;97fc
	jr z,teclea_el_nombre_p2		;97fe
	cp 008h		;9800
	jr z,borra_la_ultima		;9802   ; letra
	cp 07fh		;9804
	jr z,borra_la_ultima		;9806   ; letra
	cp 01dh		;9808
	jr z,borra_la_ultima		;980a   ; letra
	cp 030h		;980c   ; ¿"0"?
	jr c,teclea_el_nombre_p1		;980e
	ld (hl),a			;9810
	inc hl			;9811
	call escribe_una_letra		;9812   ; una letra, donde toque
	ld a,(0e8afh)		;9815   ; cuantas letras o cifras lleva
	inc a			;9818
	ld (0e8afh),a		;9819   ; cuantas letras o cifras lleva
	cp 00ah		;981c   ; diez
	jr z,teclea_el_nombre_p2		;981e
	jr teclea_el_nombre_p1		;9820
teclea_el_nombre_p2:
	ld (hl),000h		;9822
	ld a,(0e8afh)		;9824   ; cuantas letras o cifras lleva
	or a			;9827
	ret z			;9828
	ld hl,0e8b9h		;9829   ; una ficha suelta: la que se hace, se carga o se guarda
	ld a,050h		;982c   ; columna 80
	ld (0fcb7h),a		;982e
	ld a,018h		;9831   ; fila 24
	ld (0fcb9h),a		;9833
teclea_el_nombre_p3:
	ld a,(hl)			;9836   ; una ficha suelta: la que se hace, se carga o se guarda
	or a			;9837
	jr z,teclea_el_nombre_p4		;9838
	call escribe_una_letra		;983a   ; una letra, donde toque
	inc hl			;983d
	jr teclea_el_nombre_p3		;983e
teclea_el_nombre_p4:
	call no_es_cero		;9840
	ret			;9843
borra_la_ultima:
	ld a,(0e8afh)		;9844   ; cuantas letras o cifras lleva
	or a			;9847
	jr z,teclea_el_nombre_p1		;9848
	dec a			;984a
	ld (0e8afh),a		;984b   ; cuantas letras o cifras lleva
	push hl			;984e
	call borra_una_letra		;984f
	pop hl			;9852
	dec hl			;9853
	jr teclea_el_nombre_p1		;9854
borra_una_letra:
	ld a,(0fcb9h)		;9856
	and 0f8h		;9859
	rrca			;985b
	rrca			;985c
	rrca			;985d
	ld h,a			;985e
	ld a,(0fcb7h)		;985f
	and 0f8h		;9862
	sub 008h		;9864
	ld (0fcb7h),a		;9866
	ld l,a			;9869
	xor a			;986a   ; nada
	ld bc,00008h		;986b
	call 00056h		;986e   ; BIOS FILVRM - Fills VRAM with value
	ret			;9871
borra_el_mensaje_de_la_ficha:		; limpia las tres filas de abajo
	ld hl,00e18h		;9872
	ld bc,000d8h		;9875
	xor a			;9878   ; nada
	call 00056h		;9879   ; BIOS FILVRM - Fills VRAM with value
	ld hl,00f18h		;987c
	ld bc,000d8h		;987f
	xor a			;9882   ; nada
	call 00056h		;9883   ; BIOS FILVRM - Fills VRAM with value
	ld hl,01018h		;9886
	ld bc,000d8h		;9889
	xor a			;988c   ; nada
	call 00056h		;988d   ; BIOS FILVRM - Fills VRAM with value
	ret			;9890

; ----------------------------------------------------------------------
; DATOS mensaje_9891: "なまえを いれて ください (10もじ まで)"
;   0x9891..0x98b4  (35 bytes)
DATA_mensaje_9891:
	defb 00eh,020h,020h,0c5h,0cfh,0b4h,0a6h,020h,0b2h,0dah,0c3h,020h,0b8h,0c0h,0deh,0bbh	; 9891  .  .... ... ....
	defb 0b2h,020h,028h,031h,030h,0d3h,0bch,0deh,020h,0cfh,0c3h,0deh,029h,00dh,00dh,020h	; 98a1  . (10... ...).. 
	defb 020h,020h,000h	; 98b1

; ----------------------------------------------------------------------
; DATOS mensaje_98b4: "あたま と ふくを えらんで ください。"
;   0x98b4..0x98ce  (26 bytes)
DATA_mensaje_98b4:
	defb 00fh,020h,020h,0b1h,0c0h,0cfh,020h,0c4h,020h,0cch,0b8h,0a6h,020h,0b4h,0d7h,0ddh	; 98b4  .  ... . ... ...
	defb 0c3h,0deh,020h,0b8h,0c0h,0deh,0bbh,0b2h,0a1h,000h	; 98c4  .. .......

; ----------------------------------------------------------------------
; DATOS mensaje_98ce: "これで いいですか ? [Y/N]"
;   0x98ce..0x98e5  (23 bytes)
DATA_mensaje_98ce:
	defb 00fh,020h,020h,0bah,0dah,0c3h,0deh,020h,0b2h,0b2h,0c3h,0deh,0bdh,0b6h,020h,03fh	; 98ce  .  .... ...... ?
	defb 020h,05bh,059h,02fh,04eh,05dh,000h	; 98de

; ======================================================================
; CODIGO 0x98e5..0x9ab4  (463 bytes)
; ======================================================================


elige_la_cabeza_y_la_ropa:
	ld a,0ffh		;98e5   ; FFh: si
	ld (0e8b0h),a		;98e7   ; la cabeza escogida
	ld (0e8b1h),a		;98ea   ; la ropa escogida
	xor a			;98ed   ; a cero
	ld (0e8b2h),a		;98ee   ; cual se dibuja, o en que fila esta la flecha
	ld (0e8b3h),a		;98f1   ; el color de la barra, o en que columna esta la flecha
	ld hl,(0f3cdh)		;98f4   ; la tabla de los sprites
	inc hl			;98f7
	inc hl			;98f8
	xor a			;98f9
	call 0004dh		;98fa   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;98fd
	ld a,00fh		;98fe
	call 0004dh		;9900   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;9903
	ld a,0d0h		;9904
	call 0004dh		;9906   ; BIOS WRTVRM - Writes data in VRAM
	ld hl,09ab4h		;9909   ; flecha
	ld de,(0f3cfh)		;990c
	ld bc,00008h		;9910
	call 0005ch		;9913   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld de,00650h		;9916
	ld hl,09abch		;9919   ; caras y cuerpos 9abc
	call diez_dibujos		;991c   ; diez seguidos
	ld de,00850h		;991f
	call diez_dibujos		;9922   ; diez seguidos
	ld de,00a50h		;9925
	ld hl,09d3ch		;9928   ; ropas
	call diez_dibujos		;992b   ; diez seguidos
elige_la_cabeza_y_la_ropa_p1:
	call borra_el_mensaje_de_la_ficha		;992e   ; limpia las tres filas de abajo
	ld hl,098b4h		;9931   ; "あたま と ふくを えらんで ください。"
	call escribe_un_mensaje		;9934   ; el primer byte es la fila
	call mueve_la_flecha		;9937   ; otra tecla
	call borra_el_mensaje_de_la_ficha		;993a   ; limpia las tres filas de abajo
	ld hl,098ceh		;993d   ; "これで いいですか ? [Y/N]"
	call escribe_un_mensaje		;9940   ; el primer byte es la fila
	call si_o_no		;9943   ; Z, si
	jr z,elige_la_cabeza_y_la_ropa_p2		;9946
	jr elige_la_cabeza_y_la_ropa_p1		;9948
elige_la_cabeza_y_la_ropa_p2:
	ret			;994a
mueve_la_flecha:		; otra tecla
	call pinta_la_flecha		;994b
	call 0009fh		;994e   ; BIOS CHGET - One character input (waiting)
	cp 00dh		;9951
	jr z,ya_ha_escogido		;9953
	cp 020h		;9955   ; la barra: esa
	call z,escoge_lo_senalado		;9957
	cp 01eh		;995a
	jr z,mueve_la_flecha_p1		;995c
	cp 01ch		;995e
	jr z,mueve_la_flecha_p2		;9960
	cp 01fh		;9962
	jr z,flecha_abajo		;9964
	cp 01dh		;9966
	jr z,flecha_abajo_p1		;9968
	jr mueve_la_flecha		;996a   ; otra tecla
mueve_la_flecha_p1:
	ld a,(0e8b2h)		;996c   ; cual se dibuja, o en que fila esta la flecha
	or a			;996f
	jr z,mueve_la_flecha		;9970   ; otra tecla
	dec a			;9972
	ld (0e8b2h),a		;9973   ; cual se dibuja, o en que fila esta la flecha
	jr mueve_la_flecha		;9976   ; otra tecla
mueve_la_flecha_p2:
	ld a,(0e8b3h)		;9978   ; el color de la barra, o en que columna esta la flecha
	cp 009h		;997b
	jr z,mueve_la_flecha		;997d   ; otra tecla
	inc a			;997f
	ld (0e8b3h),a		;9980   ; el color de la barra, o en que columna esta la flecha
	jr mueve_la_flecha		;9983   ; otra tecla
flecha_abajo:
	ld a,(0e8b2h)		;9985   ; cual se dibuja, o en que fila esta la flecha
	cp 002h		;9988
	jr z,mueve_la_flecha		;998a   ; otra tecla
	inc a			;998c
	ld (0e8b2h),a		;998d   ; cual se dibuja, o en que fila esta la flecha
	jr mueve_la_flecha		;9990   ; otra tecla
flecha_abajo_p1:
	ld a,(0e8b3h)		;9992   ; el color de la barra, o en que columna esta la flecha
	or a			;9995
	jr z,mueve_la_flecha		;9996   ; otra tecla
	dec a			;9998
	ld (0e8b3h),a		;9999   ; el color de la barra, o en que columna esta la flecha
	jr mueve_la_flecha		;999c   ; otra tecla
ya_ha_escogido:
	ld a,(0e8b0h)		;999e   ; la cabeza escogida
	inc a			;99a1
	jr z,mueve_la_flecha		;99a2   ; otra tecla
	ld a,(0e8b1h)		;99a4   ; la ropa escogida
	inc a			;99a7
	jr z,mueve_la_flecha		;99a8   ; otra tecla
	ret			;99aa
pinta_la_flecha:
	ld hl,(0f3cdh)		;99ab   ; la tabla de los sprites
	ld a,(0e8b2h)		;99ae   ; cual se dibuja, o en que fila esta la flecha
	rlca			;99b1   ; los bits altos, abajo
	rlca			;99b2
	rlca			;99b3
	rlca			;99b4
	add a,038h		;99b5
	call 0004dh		;99b7   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;99ba
	ld a,(0e8b3h)		;99bb   ; el color de la barra, o en que columna esta la flecha
	rlca			;99be   ; los bits altos, abajo
	rlca			;99bf
	rlca			;99c0
	rlca			;99c1
	add a,050h		;99c2
	call 0004dh		;99c4   ; BIOS WRTVRM - Writes data in VRAM
	ret			;99c7
escoge_lo_senalado:
	ld a,(0e8b2h)		;99c8   ; cual se dibuja, o en que fila esta la flecha
	cp 002h		;99cb
	jr z,escoge_la_ropa		;99cd
	or a			;99cf
	ld a,(0e8b3h)		;99d0   ; el color de la barra, o en que columna esta la flecha
	jr z,escoge_lo_senalado_p1		;99d3
	add a,00ah		;99d5
escoge_lo_senalado_p1:
	ld (0e8b0h),a		;99d7   ; la cabeza escogida
	rlca			;99da   ; los bits altos, abajo
	rlca			;99db
	rlca			;99dc
	ld l,a			;99dd
	ld h,000h		;99de
	add hl,hl			;99e0   ; por 2
	ex de,hl			;99e1
	ld hl,09abch		;99e2   ; caras y cuerpos 9abc
	add hl,de			;99e5   ; el que toca
	ld de,00828h		;99e6
	call pinta_un_caracter		;99e9   ; forma y color
	ret			;99ec
escoge_la_ropa:
	ld a,(0e8b3h)		;99ed   ; el color de la barra, o en que columna esta la flecha
	ld (0e8b1h),a		;99f0   ; la ropa escogida
	rlca			;99f3   ; los bits altos, abajo
	rlca			;99f4
	rlca			;99f5
	ld l,a			;99f6
	ld h,000h		;99f7
	add hl,hl			;99f9   ; por 2
	ex de,hl			;99fa
	ld hl,09d3ch		;99fb   ; ropas
	add hl,de			;99fe   ; el que toca
	ld de,00928h		;99ff
	call pinta_un_caracter		;9a02   ; forma y color
	ld hl,09e7ch		;9a05   ; caras y cuerpos 9e7c
	ld de,00920h		;9a08
	call pinta_un_caracter		;9a0b   ; forma y color
	ld hl,09e8ch		;9a0e
	ld de,00930h		;9a11
	call pinta_un_caracter		;9a14   ; forma y color
	ld hl,09each		;9a17
	ld de,00a28h		;9a1a
	call pinta_un_caracter		;9a1d   ; forma y color
	ret			;9a20
diez_dibujos:		; diez seguidos
	ld b,00ah		;9a21
diez_dibujos_p1:
	push bc			;9a23
	push de			;9a24
	push hl			;9a25
	call pinta_un_caracter		;9a26   ; forma y color
	pop hl			;9a29
	ld de,00010h		;9a2a
	add hl,de			;9a2d
	pop de			;9a2e
	push hl			;9a2f
	ld hl,00010h		;9a30   ; dos caracteres a la derecha
	add hl,de			;9a33
	ex de,hl			;9a34
	pop hl			;9a35
	pop bc			;9a36
	djnz diez_dibujos_p1		;9a37
	ret			;9a39
pinta_un_caracter:		; forma y color
	push hl			;9a3a
	push de			;9a3b
	push hl			;9a3c
	push de			;9a3d
	ld bc,00008h		;9a3e
	call 0005ch		;9a41   ; BIOS LDIRVM - Block transfers to VRAM from memory
	pop de			;9a44
	ld hl,(0e823h)		;9a45   ; de la forma a su color, en la VRAM
	add hl,de			;9a48
	ex de,hl			;9a49
	pop hl			;9a4a
	push de			;9a4b
	ld de,00008h		;9a4c   ; un caracter a la derecha
	add hl,de			;9a4f
	pop de			;9a50
	ld bc,00008h		;9a51
	call 0005ch		;9a54   ; BIOS LDIRVM - Block transfers to VRAM from memory
	pop de			;9a57
	pop hl			;9a58
	ret			;9a59
graba_en_la_cinta:
	xor a			;9a5a
	push hl			;9a5b
	push bc			;9a5c
	call 000eah		;9a5d   ; BIOS TAPOON - Turns on the cassette motor and writes the header
	jr c,lee_de_la_cinta_p3		;9a60
	ld a,0ffh		;9a62
	call 000edh		;9a64   ; BIOS TAPOUT - Writes data on the tape
	jr c,lee_de_la_cinta_p3		;9a67
	pop bc			;9a69
	pop hl			;9a6a
graba_en_la_cinta_p1:
	push bc			;9a6b
	push hl			;9a6c
	ld a,(hl)			;9a6d
	call 000edh		;9a6e   ; BIOS TAPOUT - Writes data on the tape
	jr c,lee_de_la_cinta_p3		;9a71
	pop hl			;9a73
	inc hl			;9a74
	pop bc			;9a75
	djnz graba_en_la_cinta_p1		;9a76
	call 000f0h		;9a78   ; BIOS TAPOOF - Stops writing on the tape
	ret			;9a7b
lee_de_la_cinta:
	push hl			;9a7c
	push bc			;9a7d
	call 000e1h		;9a7e   ; BIOS TAPION - Reads the header block after turning the cassette motor on
	pop bc			;9a81
	pop hl			;9a82
	jr c,fallo_la_cinta		;9a83   ; con acarreo: ha fallado
	push bc			;9a85
	push hl			;9a86
	call 000e4h		;9a87   ; BIOS TAPIN - Reads data from the tape
	jr c,lee_de_la_cinta_p3		;9a8a
	ld (0e8b8h),a		;9a8c   ; un hueco
	cp 0ffh		;9a8f
	jr z,lee_de_la_cinta_p2		;9a91
	pop hl			;9a93
	pop bc			;9a94
	ld (hl),a			;9a95
	inc hl			;9a96
	ld a,038h		;9a97
	ld b,011h		;9a99   ; 17 veces
	sub b			;9a9b
	ld b,a			;9a9c
lee_de_la_cinta_p1:
	push bc			;9a9d
	push hl			;9a9e
lee_de_la_cinta_p2:
	call 000e4h		;9a9f   ; BIOS TAPIN - Reads data from the tape
	jr c,lee_de_la_cinta_p3		;9aa2
	pop hl			;9aa4
	ld (hl),a			;9aa5
	inc hl			;9aa6
	pop bc			;9aa7
	djnz lee_de_la_cinta_p1		;9aa8
	call 000e7h		;9aaa   ; BIOS TAPIOF - Stops reading from the tape
	ret			;9aad
lee_de_la_cinta_p3:
	pop hl			;9aae
	pop bc			;9aaf
fallo_la_cinta:		; con acarreo: ha fallado
	call 000f0h		;9ab0   ; BIOS TAPOOF - Stops writing on the tape
	ret			;9ab3

; ----------------------------------------------------------------------
; DATOS flecha: El sprite con el que se escoge la cabeza
;   0x9ab4..0x9abc  (8 bytes)
DATA_flecha:
	defb 000h,010h,038h,054h,092h,010h,010h,010h	; 9ab4  ..8T....

; ----------------------------------------------------------------------
; DATOS caras_y_cuerpos_9abc: Ocho bytes de forma y ocho de color por caracter
;   0x9abc..0x9ac3  (7 bytes)
DATA_caras_y_cuerpos_9abc:
	defb 07eh,0ffh,0e3h,0d5h,0c9h,07eh,036h	; 9abc

; ----------------------------------------------------------------------
; DATOS mensaje_9ac3: "AAKKKあああ~"
;   0x9ac3..0x9ace  (11 bytes)
DATA_mensaje_9ac3:
	defb 01ch,041h,041h,04bh,04bh,04bh,0b1h,0b1h,0b1h,07eh,000h	; 9ac3  .AAKKK...~.

; ----------------------------------------------------------------------
; DATOS caras_y_cuerpos_9ace: Ocho bytes de forma y ocho de color por caracter
;   0x9ace..0x9d3c  (622 bytes)
DATA_caras_y_cuerpos_9ace:
	defb 0e3h,0d5h,0c9h,07eh,036h,01ch,061h,016h,06bh,06bh,06bh,0b1h,0b1h,0b1h,081h,0c3h	; 9ace  ...~6.a.kkk.....
	defb 0e3h,0d5h,0c9h,07eh,036h,01ch,041h,041h,04bh,04bh,04bh,0b1h,0b1h,0b1h,081h,03ch	; 9ade  ...~6.AAKKK....<
	defb 0e3h,0d5h,0c9h,07eh,036h,01ch,061h,016h,06bh,06bh,06bh,0b1h,0b1h,0b1h,076h,09dh	; 9aee  ...~6.a.kkk...v.
	defb 0c1h,0d5h,088h,03eh,036h,01ch,041h,041h,01bh,01bh,01bh,0b1h,0b1h,0b1h,076h,062h	; 9afe  ...>6.AA......vb
	defb 0c1h,0d5h,088h,03eh,036h,01ch,061h,016h,01bh,01bh,01bh,0b1h,0b1h,0b1h,01ch,01ch	; 9b0e  ...>6.a.........
	defb 0c1h,0d5h,088h,03eh,022h,01ch,041h,041h,01bh,01bh,01bh,0b1h,0b1h,0b1h,01ch,0e3h	; 9b1e  ...>".AA........
	defb 0c1h,0d5h,088h,03eh,022h,01ch,061h,016h,01bh,01bh,01bh,0b1h,0b1h,0b1h,03eh,07fh	; 9b2e  ...>".a.......>.
	defb 0e3h,0d5h,0c9h,07fh,036h,01ch,041h,041h,04bh,04bh,04bh,041h,041h,041h,03eh,080h	; 9b3e  ....6.AAKKKAAA>.
	defb 0e3h,0d5h,0c9h,07eh,036h,01ch,061h,016h,06bh,06bh,06bh,061h,061h,061h,008h,09dh	; 9b4e  ...~6.a.kkkaaa..
	defb 0c1h,0d5h,0c9h,07fh,036h,01ch,041h,041h,04bh,04bh,04bh,041h,041h,041h,008h,062h	; 9b5e  ....6.AAKKKAAA.b
	defb 0c1h,0d5h,0c9h,07eh,036h,01ch,061h,016h,06bh,06bh,06bh,061h,061h,061h,095h,07fh	; 9b6e  ...~6.a.kkkaaa..
	defb 0c1h,0d5h,088h,03eh,022h,01ch,041h,041h,04bh,04bh,01bh,0b1h,0b1h,0b1h,095h,080h	; 9b7e  ...>".AAKK......
	defb 0c1h,0d5h,088h,03eh,022h,01ch,061h,016h,06bh,06bh,01bh,0b1h,0b1h,0b1h,03eh,07fh	; 9b8e  ...>".a.kk....>.
	defb 0e3h,0d5h,088h,0c1h,0c9h,0e3h,041h,041h,04bh,04bh,04bh,04bh,04bh,04bh,03eh,080h	; 9b9e  ......AAKKKKKK>.
	defb 0e3h,0d5h,088h,0c1h,0c9h,0e3h,061h,016h,06bh,06bh,06bh,06bh,06bh,06bh,049h,03eh	; 9bae  ......a.kkkkkkI>
	defb 0e3h,0d5h,088h,03eh,022h,01ch,041h,041h,04bh,01bh,01bh,041h,041h,041h,049h,0c1h	; 9bbe  ...>".AAK..AAAI.
	defb 0e3h,0d5h,088h,03eh,022h,01ch,061h,016h,06bh,01bh,01bh,061h,061h,061h,008h,01ch	; 9bce  ...>".a.k..aaa..
	defb 0c1h,0d5h,088h,03eh,036h,01ch,041h,041h,01bh,01bh,01bh,041h,041h,041h,008h,0e3h	; 9bde  ...>6.AA...AAA..
	defb 0c1h,0d5h,088h,03eh,036h,01ch,061h,016h,01bh,01bh,01bh,061h,061h,061h,07eh,0bfh	; 9bee  ...>6.a....aaa~.
	defb 0e3h,0d5h,0c9h,07eh,036h,01ch,0d1h,0d0h,0dbh,0dbh,0dbh,0b1h,0b1h,0b1h,07eh,0ffh	; 9bfe  ...~6.........~.
	defb 0e3h,0d5h,0c9h,07eh,036h,01ch,0c1h,0c1h,0cbh,0cbh,0cbh,0b1h,0b1h,0b1h,081h,0c3h	; 9c0e  ...~6...........
	defb 0e3h,0d5h,0c9h,07eh,036h,01ch,0d1h,0d1h,0dbh,0dbh,0dbh,0b1h,0b1h,0b1h,081h,0c3h	; 9c1e  ...~6...........
	defb 0e3h,0d5h,0c9h,07eh,036h,01ch,001h,0c1h,0cbh,0cbh,0cbh,0b1h,0b1h,0b1h,076h,09dh	; 9c2e  ...~6.........v.
	defb 0c1h,0d5h,088h,03eh,036h,01ch,0d1h,0d1h,01bh,01bh,01bh,0b1h,0b1h,0b1h,076h,09dh	; 9c3e  ...>6.........v.
	defb 0c1h,0d5h,088h,03eh,036h,01ch,0c1h,0c1h,01bh,01bh,01bh,0b1h,0b1h,0b1h,01ch,01ch	; 9c4e  ...>6...........
	defb 0c1h,0d5h,088h,03eh,022h,01ch,0d1h,0d1h,01bh,01bh,01bh,0b1h,0b1h,0b1h,01ch,01ch	; 9c5e  ...>"...........
	defb 0c1h,0d5h,088h,03eh,022h,01ch,0c1h,0c1h,01bh,01bh,01bh,0b1h,0b1h,0b1h,03eh,07fh	; 9c6e  ...>".........>.
	defb 0e3h,0d5h,0c9h,07fh,036h,01ch,0d1h,0d1h,0dbh,0dbh,0dbh,0d1h,0d1h,0d1h,03eh,07fh	; 9c7e  ....6.........>.
	defb 0e3h,0d5h,0c9h,07fh,036h,01ch,0c1h,0c1h,0cbh,0cbh,0cbh,0c1h,0c1h,0c1h,008h,09dh	; 9c8e  ....6...........
	defb 0c1h,0d5h,0c9h,07fh,036h,01ch,0d1h,0d1h,0dbh,0dbh,0dbh,0d1h,0d1h,0d1h,008h,09dh	; 9c9e  ....6...........
	defb 0c1h,0d5h,0c9h,07fh,036h,01ch,0c1h,0c1h,0cbh,0cbh,0cbh,0c1h,0c1h,0c1h,095h,07fh	; 9cae  ....6...........
	defb 0c1h,0d5h,088h,03eh,022h,01ch,0d1h,0d1h,0dbh,0dbh,01bh,0b1h,0b1h,0b1h,095h,07fh	; 9cbe  ...>"...........
	defb 0c1h,0d5h,088h,03eh,022h,01ch,0c1h,0c1h,0cbh,0cbh,01bh,0b1h,0b1h,0b1h,03eh,07fh	; 9cce  ...>".........>.
	defb 0e3h,0d5h,088h,0c1h,0c9h,0e3h,0d1h,0d1h,0dbh,0dbh,0dbh,0dbh,0dbh,0dbh,03eh,07fh	; 9cde  ..............>.
	defb 0e3h,0d5h,088h,0c1h,0c9h,0e3h,0c1h,0c1h,0cbh,0cbh,0cbh,0cbh,0cbh,0cbh,049h,03eh	; 9cee  ..............I>
	defb 0c1h,0d5h,088h,03eh,022h,01ch,0d1h,0d1h,0dbh,01bh,01bh,0d1h,0d1h,0d1h,049h,03eh	; 9cfe  ...>".........I>
	defb 0e1h,0d5h,088h,03eh,022h,01ch,0c1h,0c1h,0cbh,01bh,01bh,0c1h,0c1h,0c1h,008h,01ch	; 9d0e  ...>"...........
	defb 0c1h,0d5h,088h,03eh,036h,01ch,0d1h,0d1h,01bh,01bh,01bh,0d1h,0d1h,0d1h,008h,01ch	; 9d1e  ...>6...........
	defb 0c1h,0d5h,088h,03eh,036h,01ch,0c1h,0c1h,01bh,01bh,01bh,0c1h,0c1h,0c1h	; 9d2e  ...>6.........

; ----------------------------------------------------------------------
; DATOS ropas: Veinte
;   0x9d3c..0x9e7c  (320 bytes)
DATA_ropas:
	defb 063h,0fbh,0f7h,0afh,01eh,03eh,03eh,07fh,091h,091h,091h,091h,091h,0c1h,091h,091h	; 9d3c  c....>>.........
	defb 063h,0fbh,0f7h,0afh,01eh,03eh,03eh,07fh,051h,051h,051h,051h,051h,061h,051h,051h	; 9d4c  c....>>.QQQQQaQQ
	defb 063h,0fbh,0f7h,0afh,01eh,03eh,03eh,07fh,031h,031h,031h,031h,031h,0f1h,031h,031h	; 9d5c  c....>>.11111.11
	defb 063h,0fbh,0f7h,0afh,01eh,03eh,03eh,07fh,0e1h,0e1h,0e1h,0e1h,0e1h,091h,0e1h,0e1h	; 9d6c  c....>>.........
	defb 063h,0fbh,0f7h,0afh,01eh,03eh,03eh,07fh,0d1h,0d1h,0d1h,0d1h,0d1h,0a1h,0d1h,0d1h	; 9d7c  c....>>.........
	defb 063h,0ddh,0ebh,0b7h,036h,03eh,036h,07fh,091h,091h,091h,091h,091h,0c1h,091h,091h	; 9d8c  c...6>6.........
	defb 063h,0ddh,0ebh,0b7h,036h,03eh,036h,07fh,051h,051h,051h,051h,051h,061h,051h,051h	; 9d9c  c...6>6.QQQQQaQQ
	defb 063h,0ddh,0ebh,0b7h,036h,03eh,036h,07fh,031h,031h,031h,031h,031h,0f1h,031h,031h	; 9dac  c...6>6.11111.11
	defb 063h,0ddh,0ebh,0b7h,036h,03eh,036h,07fh,0e1h,0e1h,0e1h,0e1h,0e1h,091h,0e1h,0e1h	; 9dbc  c...6>6.........
	defb 063h,0ddh,0ebh,0b7h,036h,03eh,036h,07fh,0d1h,0d1h,0d1h,0d1h,0d1h,0a1h,0d1h,0d1h	; 9dcc  c...6>6.........
	defb 063h,0f7h,0ebh,0b7h,02ah,03eh,03eh,07fh,091h,091h,091h,091h,091h,0c1h,091h,091h	; 9ddc  c...*>>.........
	defb 063h,0f7h,0ebh,0b7h,02ah,03eh,03eh,07fh,051h,051h,051h,051h,051h,061h,051h,051h	; 9dec  c...*>>.QQQQQaQQ
	defb 063h,0f7h,0ebh,0b7h,02ah,03eh,03eh,07fh,031h,031h,031h,031h,031h,0f1h,031h,031h	; 9dfc  c...*>>.11111.11
	defb 063h,0f7h,0ebh,0b7h,02ah,03eh,03eh,07fh,0e1h,0e1h,0e1h,0e1h,0e1h,091h,0e1h,0e1h	; 9e0c  c...*>>.........
	defb 063h,0f7h,0ebh,0b7h,02ah,03eh,03eh,07fh,0d1h,0d1h,0d1h,0d1h,0d1h,0a1h,0d1h,0d1h	; 9e1c  c...*>>.........
	defb 063h,0ffh,0ffh,0bfh,03eh,03eh,03eh,07fh,091h,091h,091h,091h,091h,0c1h,091h,091h	; 9e2c  c...>>>.........
	defb 063h,000h,000h,0bfh,03eh,03eh,03eh,07fh,051h,075h,075h,051h,051h,061h,051h,051h	; 9e3c  c...>>>.QuuQQaQQ
	defb 063h,0ffh,0ffh,0bfh,03eh,03eh,03eh,07fh,031h,031h,031h,031h,031h,0f1h,031h,031h	; 9e4c  c...>>>.11111.11
	defb 063h,0ffh,0ffh,0bfh,03eh,03eh,03eh,07fh,0e1h,0e1h,0e1h,0e1h,0e1h,091h,0e1h,0e1h	; 9e5c  c...>>>.........
	defb 063h,0ffh,0ffh,040h,03eh,03eh,03eh,07fh,0d1h,0d1h,0d1h,01dh,0d1h,0a1h,0d1h,0d1h	; 9e6c  c..@>>>.........

; ----------------------------------------------------------------------
; DATOS caras_y_cuerpos_9e7c: Ocho bytes de forma y ocho de color por caracter
;   0x9e7c..0x9ea3  (39 bytes)
DATA_caras_y_cuerpos_9e7c:
	defb 008h,01ch,00dh,007h,003h,000h,000h,000h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,001h	; 9e7c  ................
	defb 000h,080h,0c0h,060h,060h,0c0h,080h,000h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,071h	; 9e8c  ...``..........q
	defb 07fh,0ffh,0ffh,0bfh,03eh,03eh,03eh	; 9e9c

; ----------------------------------------------------------------------
; DATOS mensaje_9ea3: ">ああああああああ633cffw"
;   0x9ea3..0x9eb4  (17 bytes)
DATA_mensaje_9ea3:
	defb 03eh,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,036h,033h,033h,063h,066h,066h,077h	; 9ea3  >........633cffw
	defb 000h	; 9eb3

; ----------------------------------------------------------------------
; DATOS caras_y_cuerpos_9eb4: Ocho bytes de forma y ocho de color por caracter
;   0x9eb4..0x9ebc  (8 bytes)
DATA_caras_y_cuerpos_9eb4:
	defb 0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h	; 9eb4  ........

; ----------------------------------------------------------------------
; DATOS caras_y_cuerpos_9ebc: Ocho bytes de forma y ocho de color por caracter
;   0x9ebc..0x9ecd  (17 bytes)
DATA_caras_y_cuerpos_9ebc:
	defb 063h,008h,014h,0f7h,0b6h,02ah,036h,077h,081h,018h,018h,081h,081h,0b1h,081h,081h	; 9ebc  c....*6w........
	defb 06bh	; 9ecc

; ----------------------------------------------------------------------
; DATOS mensaje_9ecd: "6bffw"
;   0x9ecd..0x9ed4  (7 bytes)
DATA_mensaje_9ecd:
	defb 07fh,036h,062h,066h,066h,077h,000h	; 9ecd

; ----------------------------------------------------------------------
; DATOS caras_y_cuerpos_9ed4: Ocho bytes de forma y ocho de color por caracter
;   0x9ed4..0x9ed5  (1 bytes)
DATA_caras_y_cuerpos_9ed4:
	defb 081h	; 9ed4

; ----------------------------------------------------------------------
; DATOS mensaje_9ed5: "あああああq"UぇUぇ>*Uqqqqqqqq*U6bffw"
;   0x9ed5..0x9ef4  (31 bytes)
DATA_mensaje_9ed5:
	defb 081h,0b1h,0b1h,0b1h,0b1h,0b1h,071h,022h,055h,0aah,055h,0aah,03eh,02ah,055h,071h	; 9ed5  ......q"U.U.>*Uq
	defb 071h,071h,071h,071h,071h,071h,071h,02ah,055h,036h,062h,066h,066h,077h,000h	; 9ee5  qqqqqqq*U6bffw.

; ----------------------------------------------------------------------
; DATOS mensaje_9ef4: "qqああああああcん"
;   0x9ef4..0x9eff  (11 bytes)
DATA_mensaje_9ef4:
	defb 071h,071h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,063h,0ddh,000h	; 9ef4  qq......c..

; ----------------------------------------------------------------------
; DATOS caras_y_cuerpos_9eff: Ocho bytes de forma y ocho de color por caracter
;   0x9eff..0x9f06  (7 bytes)
DATA_caras_y_cuerpos_9eff:
	defb 0d5h,0beh,03eh,03eh,055h,071h,075h	; 9eff

; ----------------------------------------------------------------------
; DATOS mensaje_9f06: "qQqQq~~6bffw"
;   0x9f06..0x9f14  (14 bytes)
DATA_mensaje_9f06:
	defb 015h,071h,051h,071h,051h,071h,07eh,07eh,036h,062h,066h,066h,077h,000h	; 9f06  .qQqQq~~6bffw.

; ----------------------------------------------------------------------
; DATOS mensaje_9f14: "Wqあああああqcん"
;   0x9f14..0x9f1f  (11 bytes)
DATA_mensaje_9f14:
	defb 057h,071h,0b1h,0b1h,0b1h,0b1h,0b1h,071h,063h,0ddh,000h	; 9f14  Wq.....qc..

; ----------------------------------------------------------------------
; DATOS caras_y_cuerpos_9f1f: Ocho bytes de forma y ocho de color por caracter
;   0x9f1f..0x9f2d  (14 bytes)
DATA_caras_y_cuerpos_9f1f:
	defb 0d5h,0beh,03eh,07eh,055h,071h,075h,015h,071h,051h,071h,051h,071h,03eh	; 9f1f  ..>~Uqu.qQqQq>

; ----------------------------------------------------------------------
; DATOS mensaje_9f2d: "vvffw"
;   0x9f2d..0x9f34  (7 bytes)
DATA_mensaje_9f2d:
	defb 081h,076h,076h,066h,066h,077h,000h	; 9f2d

; ----------------------------------------------------------------------
; DATOS caras_y_cuerpos_9f34: Ocho bytes de forma y ocho de color por caracter
;   0x9f34..0x9f4e  (26 bytes)
DATA_caras_y_cuerpos_9f34:
	defb 057h,047h,041h,071h,051h,071h,071h,071h,063h,0f7h,0c1h,0f7h,0b6h,03eh,036h,06bh	; 9f34  WGAqQqqqc....>6k
	defb 081h,087h,087h,087h,081h,071h,081h,081h,0d5h,07eh	; 9f44  .....q...~

; ----------------------------------------------------------------------
; DATOS mensaje_9f4e: "~vffw"
;   0x9f4e..0x9f54  (6 bytes)
DATA_mensaje_9f4e:
	defb 07eh,076h,066h,066h,077h,000h	; 9f4e

; ----------------------------------------------------------------------
; DATOS caras_y_cuerpos_9f54: Ocho bytes de forma y ocho de color por caracter
;   0x9f54..0x9f59  (5 bytes)
DATA_caras_y_cuerpos_9f54:
	defb 081h,087h,071h,061h,081h	; 9f54

; ----------------------------------------------------------------------
; DATOS mensaje_9f59: "qq"
;   0x9f59..0x9f5d  (4 bytes)
DATA_mensaje_9f59:
	defb 081h,071h,071h,000h	; 9f59

; ----------------------------------------------------------------------
; DATOS caras_y_cuerpos_9f5d: Ocho bytes de forma y ocho de color por caracter
;   0x9f5d..0x9f9c  (63 bytes)
DATA_caras_y_cuerpos_9f5d:
	defb 000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h,000h	; 9f5d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h,063h	; 9f6d  ...............c
	defb 0ffh,0f7h,0ffh,0b6h,03eh,036h,03eh,0f1h,0f5h,0f1h,0f1h,0f1h,0a1h,0f1h,0f1h,077h	; 9f7d  ....>6>........w
	defb 07fh,0f7h,07eh,036h,036h,077h,000h,0f1h,0f1h,0f1h,0f1h,0b1h,0b1h,0b1h,071h	; 9f8d  ..~66w........q

; ----------------------------------------------------------------------
; DATOS caras_y_cuerpos_9f9c: Ocho bytes de forma y ocho de color por caracter
;   0x9f9c..0x9fc8  (44 bytes)
DATA_caras_y_cuerpos_9f9c:
	defb 02ah,0aah,041h,094h,049h,07fh,049h,0e3h,0b4h,04bh,04bh,04bh,04bh,0b4h,04bh,01bh	; 9f9c  *.A.I.I..KKKK.K.
	defb 081h,09dh,07eh,0c9h,088h,077h,03eh,01ch,0f1h,0f1h,03fh,0f1h,013h,031h,031h,0b1h	; 9fac  ..~..w>...?..11.
	defb 042h,09dh,07eh,0c9h,063h,077h,077h,03eh,0f1h,0f1h,07fh,0f1h	; 9fbc  B.~.cww>....

; ----------------------------------------------------------------------
; DATOS mensaje_9fc8: "qqq"
;   0x9fc8..0x9fcd  (5 bytes)
DATA_mensaje_9fc8:
	defb 0f1h,071h,071h,071h,000h	; 9fc8

; ----------------------------------------------------------------------
; DATOS caras_y_cuerpos_9fcd: Ocho bytes de forma y ocho de color por caracter
;   0x9fcd..0xa139  (364 bytes)
DATA_caras_y_cuerpos_9fcd:
	defb 000h,000h,000h,000h,000h,008h,008h,0a1h,0a1h,0a1h,0a1h,071h,061h,071h,071h,008h	; 9fcd  ...........qaqq.
	defb 008h,01ch,01dh,01fh,00eh,000h,000h,071h,071h,081h,0b1h,0b1h,0b1h,0b1h,081h,000h	; 9fdd  .......qq.......
	defb 000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h,000h	; 9fed  ................
	defb 000h,000h,008h,01ch,014h,01ch,014h,0a1h,091h,0a1h,0a1h,091h,0a1h,091h,0a1h,01ch	; 9ffd  ................
	defb 008h,008h,01dh,01fh,00eh,000h,000h,091h,0a1h,091h,0b1h,0b1h,0b1h,0b1h,081h,000h	; a00d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h,000h	; a01d  ................
	defb 000h,000h,02ah,01ch,036h,01ch,02ah,071h,051h,071h,071h,051h,071h,051h,071h,008h	; a02d  ..*.6.*qQqqQqQq.
	defb 008h,008h,01dh,01fh,00eh,000h,000h,081h,081h,081h,0b1h,0b1h,0b1h,0b1h,081h,000h	; a03d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h,000h	; a04d  ................
	defb 000h,000h,008h,008h,008h,008h,008h,071h,071h,071h,071h,071h,071h,071h,071h,008h	; a05d  .......qqqqqqqq.
	defb 008h,01ch,01dh,01fh,00eh,000h,000h,071h,071h,081h,0b1h,0b1h,0b1h,0b1h,081h,000h	; a06d  .......qq.......
	defb 000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h,000h	; a07d  ................
	defb 000h,008h,048h,068h,074h,068h,048h,071h,081h,061h,051h,051h,071h,051h,051h,008h	; a08d  ..HhthHq.aQQqQQ.
	defb 008h,008h,01dh,01fh,00eh,000h,000h,061h,091h,061h,0b1h,0b1h,0b1h,0b1h,081h,000h	; a09d  .......a.a......
	defb 000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h,008h	; a0ad  ................
	defb 008h,008h,008h,008h,008h,008h,008h,071h,071h,071h,071h,061h,091h,061h,091h,008h	; a0bd  .......qqqqa.a..
	defb 008h,008h,01dh,01fh,00eh,008h,008h,061h,091h,061h,0b1h,0b1h,0b1h,061h,091h,008h	; a0cd  .......a.a...a..
	defb 008h,008h,008h,008h,008h,008h,000h,061h,091h,061h,091h,061h,091h,061h,081h,008h	; a0dd  .......a.a.a.a..
	defb 008h,008h,008h,008h,008h,008h,008h,071h,071h,071h,071h,071h,071h,071h,071h,008h	; a0ed  .......qqqqqqqq.
	defb 008h,01ch,01dh,01fh,00eh,000h,000h,071h,071h,081h,0b1h,0b1h,0b1h,0b1h,081h,000h	; a0fd  .......qq.......
	defb 000h,000h,000h,040h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h,080h	; a10d  ...@............
	defb 080h,040h,040h,020h,020h,010h,010h,071h,071h,071h,071h,071h,071h,071h,071h,008h	; a11d  .@@  ..qqqqqqqq.
	defb 008h,004h,004h,003h,006h,003h,001h,071h,071h,071h,071h,081h	; a12d  .......qqqq.

; ----------------------------------------------------------------------
; DATOS mensaje_a139: "ああ"
;   0xa139..0xa13d  (4 bytes)
DATA_mensaje_a139:
	defb 081h,0b1h,0b1h,000h	; a139

; ----------------------------------------------------------------------
; DATOS caras_y_cuerpos_a13d: Ocho bytes de forma y ocho de color por caracter
;   0xa13d..0xa17c  (63 bytes)
DATA_caras_y_cuerpos_a13d:
	defb 000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h,008h	; a13d  ................
	defb 048h,048h,0e8h,0f4h,0f4h,0e8h,048h,091h,051h,091h,051h,071h,071h,051h,091h,048h	; a14d  HH....H.Q.QqqQ.H
	defb 008h,008h,01dh,01fh,00eh,008h,008h,051h,091h,061h,0b1h,0b1h,0b1h,061h,091h,008h	; a15d  .......Q.a...a..
	defb 008h,008h,008h,008h,008h,008h,000h,061h,091h,061h,091h,061h,091h,061h,001h	; a16d  .......a.a.a.a.

; ----------------------------------------------------------------------
; DATOS mensaje_a17c: Un texto corto: fila, huecos o signos
;   0xa17c..0xa17e  (2 bytes)
DATA_mensaje_a17c:
	defb 000h,07ch	; a17c

; ----------------------------------------------------------------------
; DATOS mensaje_a17e: "DTTD|"
;   0xa17e..0xa184  (6 bytes)
DATA_mensaje_a17e:
	defb 044h,054h,054h,044h,07ch,000h	; a17e

; ----------------------------------------------------------------------
; DATOS mensaje_a184: "qqqqqqqq"
;   0xa184..0xa18d  (9 bytes)
DATA_mensaje_a184:
	defb 071h,071h,071h,071h,071h,071h,071h,071h,000h	; a184  qqqqqqqq.

; ----------------------------------------------------------------------
; DATOS caras_y_cuerpos_a18d: Ocho bytes de forma y ocho de color por caracter
;   0xa18d..0xa1dc  (79 bytes)
DATA_caras_y_cuerpos_a18d:
	defb 000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h,01ch	; a18d  ................
	defb 077h,049h,049h,077h,049h,049h,02ah,071h,071h,071h,071h,071h,071h,071h,071h,014h	; a19d  wIIwII*qqqqqqqq.
	defb 008h,000h,000h,000h,000h,000h,000h,071h,071h,071h,001h,091h,0b1h,001h,001h,01ch	; a1ad  .......qqq......
	defb 06bh,055h,055h,055h,063h,055h,055h,071h,071h,071h,071h,071h,071h,071h,071h,055h	; a1bd  kUUUcUUqqqqqqqqU
	defb 055h,02ah,014h,008h,000h,000h,000h,071h,071h,071h,071h,071h,0b1h,001h,001h	; a1cd  U*.....qqqqq...

; ======================================================================
; CODIGO 0xa1dc..0xa1e6  (10 bytes)
; ======================================================================


salta_al_laberinto:
	ld a,002h		;a1dc   ; el banco 2
	ld (067f8h),a		;a1de   ; en 4000h: el laberinto esta en el mismo sitio que el pueblo
	nop			;a1e1   ; le da tiempo al chip de video
	nop			;a1e2
	jp 04000h		;a1e3   ; y se queda con el banco 1 hasta que ponga el 3

; ----------------------------------------------------------------------
; DATOS relleno: FFh
;   0xa1e6..0xc000  (7706 bytes)
DATA_relleno:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a1e6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a1f6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a206  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a216  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a226  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a236  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a246  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a256  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a266  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a276  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a286  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a296  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a2a6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a2b6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a2c6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a2d6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a2e6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a2f6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a306  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a316  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a326  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a336  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a346  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a356  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a366  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a376  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a386  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a396  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a3a6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a3b6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a3c6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a3d6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a3e6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a3f6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a406  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a416  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a426  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a436  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a446  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a456  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a466  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a476  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a486  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a496  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a4a6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a4b6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a4c6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a4d6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a4e6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a4f6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a506  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a516  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a526  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a536  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a546  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a556  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a566  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a576  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a586  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a596  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a5a6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a5b6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a5c6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a5d6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a5e6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a5f6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a606  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a616  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a626  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a636  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a646  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a656  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a666  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a676  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a686  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a696  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6a6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6b6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6c6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6d6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6e6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6f6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a706  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a716  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a726  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a736  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a746  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a756  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a766  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a776  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a786  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a796  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a7a6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a7b6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a7c6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a7d6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a7e6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a7f6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a806  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a816  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a826  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a836  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a846  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a856  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a866  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a876  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a886  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a896  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a8a6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a8b6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a8c6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a8d6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a8e6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a8f6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a906  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a916  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a926  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a936  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a946  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a956  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a966  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a976  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a986  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a996  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a9a6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a9b6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a9c6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a9d6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a9e6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a9f6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa06  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa16  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa26  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa36  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa46  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa56  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa66  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa76  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa86  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa96  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aaa6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aab6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aac6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aad6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aae6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aaf6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab06  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab16  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab26  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab36  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab46  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab56  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab66  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab76  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab86  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab96  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aba6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; abb6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; abc6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; abd6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; abe6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; abf6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac06  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac16  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac26  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac36  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac46  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac56  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac66  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac76  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac86  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac96  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aca6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; acb6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; acc6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; acd6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ace6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; acf6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad06  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad16  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad26  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad36  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad46  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad56  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad66  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad76  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad86  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad96  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ada6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; adb6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; adc6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; add6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ade6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; adf6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae06  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae16  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae26  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae36  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae46  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae56  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae66  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae76  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae86  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae96  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aea6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aeb6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aec6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aed6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aee6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aef6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af06  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af16  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af26  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af36  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af46  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af56  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af66  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af76  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af86  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af96  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; afa6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; afb6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; afc6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; afd6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; afe6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aff6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b006  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b016  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b026  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b036  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b046  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b056  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b066  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b076  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b086  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b096  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b0a6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b0b6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b0c6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b0d6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b0e6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b0f6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b106  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b116  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b126  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b136  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b146  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b156  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b166  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b176  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b186  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b196  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b1a6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b1b6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b1c6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b1d6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b1e6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b1f6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b206  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b216  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b226  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b236  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b246  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b256  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b266  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b276  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b286  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b296  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b2a6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b2b6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b2c6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b2d6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b2e6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b2f6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b306  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b316  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b326  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b336  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b346  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b356  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b366  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b376  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b386  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b396  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b3a6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b3b6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b3c6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b3d6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b3e6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b3f6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b406  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b416  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b426  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b436  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b446  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b456  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b466  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b476  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b486  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b496  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b4a6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b4b6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b4c6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b4d6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b4e6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b4f6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b506  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b516  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b526  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b536  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b546  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b556  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b566  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b576  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b586  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b596  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b5a6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b5b6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b5c6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b5d6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b5e6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b5f6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b606  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b616  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b626  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b636  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b646  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b656  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b666  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b676  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b686  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b696  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b6a6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b6b6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b6c6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b6d6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b6e6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b6f6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b706  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b716  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b726  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b736  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b746  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b756  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b766  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b776  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b786  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b796  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b7a6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b7b6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b7c6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b7d6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b7e6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b7f6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b806  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b816  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b826  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b836  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b846  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b856  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b866  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b876  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b886  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b896  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b8a6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b8b6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b8c6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b8d6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b8e6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b8f6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b906  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b916  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b926  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b936  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b946  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b956  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b966  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b976  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b986  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b996  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b9a6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b9b6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b9c6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b9d6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b9e6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b9f6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba06  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba16  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba26  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba36  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba46  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba56  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba66  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba76  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba86  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba96  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; baa6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bab6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bac6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bad6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bae6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; baf6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb06  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb16  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb26  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb36  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb46  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb56  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb66  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb76  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb86  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb96  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bba6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbb6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbc6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbd6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbe6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbf6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc06  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc16  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc26  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc36  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc46  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc56  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc66  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc76  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc86  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc96  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bca6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bcb6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bcc6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bcd6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bce6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bcf6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd06  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd16  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd26  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd36  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd46  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd56  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd66  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd76  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd86  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd96  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bda6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bdb6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bdc6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bdd6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bde6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bdf6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be06  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be16  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be26  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be36  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be46  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be56  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be66  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be76  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be86  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be96  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bea6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; beb6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bec6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bed6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bee6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bef6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf06  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf16  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf26  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf36  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf46  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf56  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf66  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf76  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf86  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf96  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfa6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfb6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfc6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfd6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfe6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bff6  ..........
