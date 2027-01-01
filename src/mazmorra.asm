; ==========================================================================
; The Black Onyx II (mazmorra) - ROM de 32 KB
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x04000


; ----------------------------------------------------------------------
; Etiquetas que no caen en ninguna posicion emitida del listado
; (destinos fuera del binario o dentro de una instruccion).
; ----------------------------------------------------------------------
L_4010:	equ 0x04010
L_7EDD:	equ 0x07edd

; ======================================================================
; CODIGO 0x4000..0x4215  (533 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== ENTRA EN EL TEMPLO =====
; ----------------------------------------------------------------------
inicio:
	xor a			;4000
	ld (0e847h),a		;4001   ; quien lleva la lampara encendida; en el pueblo, lo que llevan los bichos
	ld a,003h		;4004   ; el banco 3, en 8000h: el pueblo lo ha llamado con el 2 puesto en 4000h
	ld (077f8h),a		;4006
	ld hl,0b800h		;4009   ; los sucesos de los ocho pisos
	ld de,0e000h		;400c   ; a la memoria, que van cambiando
	ld bc,00800h		;400f
	ldir		;4012   ; 2048 bytes
	ld a,001h		;4014   ; la sala por la que se entra a los colores
	ld (0ec83h),a		;4016   ; en que sala de los colores: de oeste a este
	ld a,005h		;4019   ; y su fila
	ld (0ec84h),a		;401b   ; en que sala de los colores: de norte a sur
	ld a,050h		;401e   ; sus dos colores
	ld (0e83ah),a		;4020   ; el color que llevan encima
	ld a,070h		;4023
	ld (0e83bh),a		;4025   ; el color de los muros de lado, en el laberinto
	ld hl,00000h		;4028   ; aun no se ven los secretos
	ld (0ec88h),hl		;402b   ; hasta que paso se ven los muros secretos
	ld hl,00002h		;402e   ; los pasos
	ld (0ec86h),hl		;4031   ; los pasos dados
	inc hl			;4034
	ld (0ec8dh),hl		;4035   ; en que paso se recupera la magia
	ld hl,00005h		;4038   ; luz para cinco
	ld (0ec8ah),hl		;403b   ; hasta que paso dura la luz
	xor a			;403e
	ld (0ec96h),a		;403f   ; 1, se acaba de mover
	ld (0ec8ch),a		;4042   ; los pasos que le quedan al alma fuera del cuerpo
	call dibuja_el_marco		;4045
	call dibuja_los_nombres		;4048
vuelta:
	ld a,(0e847h)		;404b   ; quien lleva la lampara encendida; en el pueblo, lo que llevan los bichos
	or a			;404e   ; alguien lleva la lampara encendida
	jr z,otro_paso		;404f
	call ficha_de		;4051   ; IX, los datos del numero A
	ld a,(ix+031h)		;4054   ; 1 y 2, la lampara; 4, rubi; 8, zafiro; 10h, es un clon
	and 003h		;4057   ; aun le queda
	jr z,se_ha_roto		;4059
	ld hl,0eca5h		;405b   ; donde esta cada uno en la pantalla
	ld a,(0e847h)		;405e   ; quien lleva la lampara encendida; en el pueblo, lo que llevan los bichos
	dec a			;4061
	add a,a			;4062   ; donde esta en la pantalla
	ld e,a			;4063
	ld d,000h		;4064
	add hl,de			;4066
	ld e,(hl)			;4067
	inc hl			;4068
	ld d,(hl)			;4069
	ld hl,0fff8h		;406a
	add hl,de			;406d
	ld de,(0f3cbh)		;406e   ; la tabla de los dibujos de los caracteres
	add hl,de			;4072
	ex de,hl			;4073
	ld hl,0a5a6h		;4074   ; la lampara
	call escribe_hasta_el_cero_2_p2		;4077   ; al lado de quien la lleva
	jr lampara_apagada		;407a
se_ha_roto:
	call se_rompe_la_lampara		;407c
lampara_apagada:
	xor a			;407f   ; a cero
	ld (0e847h),a		;4080   ; quien lleva la lampara encendida; en el pueblo, lo que llevan los bichos
otro_paso:
	ld hl,(0ec86h)		;4083   ; los pasos dados
	inc hl			;4086   ; un paso mas
	ld (0ec86h),hl		;4087   ; los pasos dados
	call dibuja_lo_que_ve		;408a   ; lo que se ve
	ld a,(0e858h)		;408d   ; el truco: 0 a 9, la cifra apretada con las del 0 al 7
	cp 001h		;4090   ; con la cifra 1
	call z,coordenadas_a_la_vista		;4092   ; las coordenadas, siempre a la vista
	ld a,(0ec8ch)		;4095   ; los pasos que le quedan al alma fuera del cuerpo
	or a			;4098   ; con el alma fuera, otra cosa
	jp nz,alma_fuera		;4099
	xor a			;409c   ; a cero
	ld (0e841h),a		;409d   ; 1, hay pelea
	ld (0e801h),a		;40a0   ; 1, aqui se puede subir
	ld (0e802h),a		;40a3   ; 1, aqui se puede bajar
	ld (0e850h),a		;40a6   ; 1, ya se ha empezado a pelear
	ld a,(0e830h)		;40a9   ; con una puerta secreta al lado, la casilla no cuenta
	or a			;40ac
	jr nz,mira_la_luz		;40ad
	ld hl,(0ec86h)		;40af   ; los pasos dados
	inc hl			;40b2   ; en el piso del templo siempre hay luz
	inc hl			;40b3
	ld (0ec8ah),hl		;40b4   ; hasta que paso dura la luz
mira_la_luz:
	ld hl,(0ec86h)		;40b7   ; los pasos dados
	ld de,(0ec8ah)		;40ba   ; hasta que paso dura la luz
	or a			;40be   ; sin acarreo, para restar
	sbc hl,de		;40bf   ; se ha acabado
	call z,a_oscuras		;40c1   ; todo en negro
	ld hl,(0ec86h)		;40c4   ; los pasos dados
	ld de,(0ec8dh)		;40c7   ; en que paso se recupera la magia
	or a			;40cb   ; sin acarreo, para restar
	sbc hl,de		;40cc   ; toca recuperar magia
	call z,recupera_la_magia		;40ce
	ld a,(0e834h)		;40d1   ; 1, hay una puerta secreta al lado
	or a			;40d4   ; al lado de un muro secreto no pasa nada
	jr nz,puede_venir_alguien		;40d5
	ld a,(0e833h)		;40d7   ; algo pasa en esta casilla
	or a			;40da   ; lo que hay en la casilla
	call nz,que_trampa		;40db
	ld a,(0e832h)		;40de   ; o alguien espera en ella
	or a			;40e1   ; y quien
	jr z,puede_venir_alguien		;40e2
	call que_hay_aqui		;40e4   ; una sola vez
	jr pelea_o_sigue		;40e7
puede_venir_alguien:
	ld a,(0e842h)		;40e9   ; 1, puede venir alguien; 0, en casa del medico
	or a			;40ec
	jr z,pelea_o_sigue		;40ed
	ld a,(0e843h)		;40ef   ; uno de cada cuantos pasos viene alguien
	ld c,a			;40f2   ; uno de cada tantos pasos
	call azar_hasta_C		;40f3   ; A, un azar menor que C
	cp 002h		;40f6   ; ha tocado
	call z,viene_un_bicho		;40f8
pelea_o_sigue:
	ld a,(0e841h)		;40fb   ; 1, hay pelea
	or a			;40fe
	jr z,las_teclas		;40ff
	call pelea		;4101   ; la pelea
	jp vuelta		;4104
a_oscuras:
	ld a,010h		;4107   ; negro
	ld (0e836h),a		;4109   ; el color de los muros de frente
	ld (0e838h),a		;410c   ; el color de los muros de lado
	ld (0e839h),a		;410f   ; el color de las puertas
	ret			;4112
las_teclas:
	ld a,006h		;4113   ; la fila de MAYUSCULAS
	call 00141h		;4115   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 0,a		;4118   ; SHIFT: parado
	jr z,espera_un_poco		;411a
	xor a			;411c
	call 000d5h		;411d   ; BIOS GTSTCK - Returns the joystick status
	or a			;4120
	jr nz,pelea_o_sigue		;4121
	jr que_tecla		;4123
espera_un_poco:
	call espera_corta		;4125   ; un momento
que_tecla:
	ld a,023h		;4128
	ld (0e843h),a		;412a   ; uno de cada cuantos pasos viene alguien
	ld a,(0ec8ch)		;412d   ; los pasos que le quedan al alma fuera del cuerpo
	or a			;4130   ; fuera del cuerpo solo se anda
	jr nz,andar		;4131
	call 00156h		;4133   ; BIOS KILBUF - Clears keyboard buffer
	ld a,005h		;4136   ; la fila 5 del teclado
	call 00141h		;4138   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 1,a		;413b   ; T: el tiempo de los mensajes
	jp z,velocidad_de_los_mensajes		;413d
	bit 4,a		;4140   ; W: el casco
	jp z,se_cambia_el_casco		;4142   ; con la W
	bit 0,a		;4145   ; S: un hechizo
	jp z,un_hechizo		;4147   ; con la S
	bit 5,a		;414a   ; X: el Oraculo
	jp z,llama_al_Oraculo		;414c   ; con la X
	ld a,003h		;414f   ; la fila 3 del teclado
	call 00141h		;4151   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 5,a		;4154   ; H: lo que lleva cada uno
	jp z,dinero_de_cada_uno		;4156
	bit 0,a		;4159   ; C: una pocima
	jp z,apartalo_p1		;415b
	ld a,004h		;415e   ; de la K a la R
	call 00141h		;4160   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 6,a		;4163   ; Q: dejarlo
	jp z,dejarlo		;4165
	bit 4,a		;4168   ; O: el orden del grupo
	jp z,cambia_el_orden		;416a
	bit 1,a		;416d   ; L: la lampara
	jp z,usa_la_lampara		;416f   ; con la L
	ld a,002h		;4172   ; la de la A y la B
	call 00141h		;4174   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 6,a		;4177   ; A: meter a otro
	jp z,uno_mas_al_grupo		;4179
	and 08dh		;417c   ; las cuatro del truco
	jp z,el_truco		;417e   ; ':', ',', '.' y 'B' a la vez, si se encendio con la cifra 2
andar:
	ld a,005h		;4181   ; la fila 5 del teclado
	call 00141h		;4183   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 2,a		;4186   ; U: subir
	jr z,sube		;4188
	ld a,003h		;418a   ; la fila 3 del teclado
	call 00141h		;418c   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 1,a		;418f   ; D: bajar
	jr z,baja		;4191
	xor a			;4193
	call 000d5h		;4194   ; BIOS GTSTCK - Returns the joystick status
	bit 0,a		;4197   ; en diagonal, no
	jr z,espera_un_poco		;4199
	srl a		;419b   ; de las ocho direcciones, cuatro
	ld (0e800h),a		;419d   ; hacia donde quiere ir
	or a			;41a0   ; adelante
	jp z,adelante		;41a1
	ld b,a			;41a4
	ld a,(0e831h)		;41a5   ; hacia donde mira: norte, este, sur, oeste
	add a,b			;41a8   ; o gira
	ld (0e831h),a		;41a9   ; hacia donde mira: norte, este, sur, oeste
sigue:
	jp vuelta		;41ac
sube:
	ld a,(0e801h)		;41af   ; aqui no hay por donde
	or a			;41b2   ; hay por donde
	jr z,sigue		;41b3
	ld a,001h		;41b5   ; se ha movido
	ld (0ec96h),a		;41b7   ; 1, se acaba de mover
	ld a,(0e830h)		;41ba   ; el piso: 0 la ciudad, 1 a 5 bajo tierra, 6 los colores, 7 la torre
	dec a			;41bd   ; un piso menos
	and 007h		;41be
	ld (0e830h),a		;41c0   ; el piso: 0 la ciudad, 1 a 5 bajo tierra, 6 los colores, 7 la torre
	ld a,(0ec8ch)		;41c3   ; los pasos que le quedan al alma fuera del cuerpo
	or a			;41c6   ; el alma no cambia de colores
	jp nz,vuelta		;41c7
	jp llega_a_un_piso		;41ca
baja:
	ld a,(0e802h)		;41cd   ; 1, aqui se puede bajar
	or a			;41d0   ; hay por donde
	jr z,sigue		;41d1
	ld a,001h		;41d3   ; se ha movido
	ld (0ec96h),a		;41d5   ; 1, se acaba de mover
	ld a,(0e830h)		;41d8   ; el piso: 0 la ciudad, 1 a 5 bajo tierra, 6 los colores, 7 la torre
	inc a			;41db   ; un piso mas
	and 007h		;41dc
	ld (0e830h),a		;41de   ; el piso: 0 la ciudad, 1 a 5 bajo tierra, 6 los colores, 7 la torre
	ld a,(0ec8ch)		;41e1   ; los pasos que le quedan al alma fuera del cuerpo
	or a			;41e4   ; el alma no cambia de colores
	jp nz,vuelta		;41e5
	jp llega_a_un_piso		;41e8
dejarlo:
	ld a,(0e842h)		;41eb   ; en casa del medico, no
	or a			;41ee
	jp z,sigue		;41ef
	call borra_lo_de_abajo		;41f2   ; limpia el texto y los mensajes
	ld hl,0422eh		;41f5   ; "¿Guardas aquí?"
	call escribe_un_mensaje		;41f8   ; el primer byte es la fila
	call si_o_no		;41fb   ; Z, si
	jr nz,sigue_o_no		;41fe
	call ficha_en_blanco_p2		;4200
sigue_o_no:
	call borra_lo_de_abajo		;4203   ; limpia el texto y los mensajes
	ld hl,04215h		;4206   ; "¿Seguimos jugando?"
	call escribe_un_mensaje		;4209   ; el primer byte es la fila
	call si_o_no		;420c   ; Z, si
	jp z,sigue		;420f
	jp al_menu		;4212

; ----------------------------------------------------------------------
; DATOS mensaje_4215: "Gameを つづけますか ? [Y/N]"
;   0x4215..0x422e  (25 bytes)
DATA_mensaje_4215:
	defb 014h,020h,020h,047h,061h,06dh,065h,0a6h,020h,0c2h,0c2h,0deh,0b9h,0cfh,0bdh,0b6h	; 4215  .  Game. .......
	defb 020h,03fh,020h,05bh,059h,02fh,04eh,05dh,000h	; 4225   ? [Y/N].

; ----------------------------------------------------------------------
; DATOS mensaje_422e: "ここで セーブ しますか ? [Y/N]"
;   0x422e..0x424a  (28 bytes)
DATA_mensaje_422e:
	defb 014h,020h,020h,0bah,0bah,0c3h,0deh,020h,05ch,0beh,0b0h,0cch,0deh,05ch,020h,0bch	; 422e  .  .... \....\ .
	defb 0cfh,0bdh,0b6h,020h,03fh,020h,05bh,059h,02fh,04eh,05dh,000h	; 423e  ... ? [Y/N].

; ======================================================================
; CODIGO 0x424a..0x435c  (274 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL ORDEN DEL GRUPO =====
; ----------------------------------------------------------------------
cambia_el_orden:
	call borra_lo_de_abajo		;424a   ; limpia el texto y los mensajes
	ld hl,0435ch		;424d   ; "¿Quién cambia de puesto?"
	call escribe_un_mensaje		;4250   ; el primer byte es la fila
	call lista_de_enemigos		;4253   ; uno por linea
	ld (0e805h),a		;4256   ; cual del grupo
	or a			;4259   ; nadie
	jp z,vuelta		;425a
	call ficha_de		;425d   ; IX, los datos del numero A
	call borra_los_mensajes		;4260   ; cinco filas
	ld hl,04381h		;4263
	call escribe_un_mensaje		;4266   ; el primer byte es la fila
	push ix		;4269   ; su nombre
	pop hl			;426b
	call escribe_hasta_el_cero_2		;426c   ; lo escribe
	ld hl,04384h		;426f   ; "¿A qué puesto va?"
	call escribe_hasta_el_cero_2		;4272   ; lo escribe
quien_de_vosotros:		; los nombres del grupo, y escoger uno
	ld hl,04381h		;4275
	call escribe_un_mensaje		;4278   ; el primer byte es la fila
	ld a,(0e8b4h)		;427b   ; cuantos son en el grupo
	ld b,a			;427e
un_puesto:
	push bc			;427f
	ld a,(0e8b4h)		;4280   ; cuantos son en el grupo
	inc a			;4283
	sub b			;4284   ; del primero al ultimo
	add a,030h		;4285   ; en cifra
	push af			;4287
	ld a,080h		;4288   ; columna 128
	ld (0fcb7h),a		;428a
	ld a,028h		;428d
	call escribe_una_letra		;428f   ; una letra, donde toque
	pop af			;4292
	push af			;4293
	call escribe_una_letra		;4294   ; una letra, donde toque
	ld hl,0439fh		;4297   ; ")Position #"
	call escribe_hasta_el_cero_2		;429a   ; lo escribe
	pop af			;429d
	call escribe_una_letra		;429e   ; una letra, donde toque
	ld a,00dh		;42a1
	call escribe_una_letra		;42a3   ; una letra, donde toque
	pop bc			;42a6
	djnz un_puesto		;42a7
	call 00156h		;42a9   ; BIOS KILBUF - Clears keyboard buffer
que_puesto:
	call 0009fh		;42ac   ; BIOS CHGET - One character input (waiting) | la BIOS
	cp 031h		;42af   ; del 1
	jr c,que_puesto		;42b1
	sub 030h		;42b3   ; de la tecla al numero
	ld b,a			;42b5
	ld a,(0e8b4h)		;42b6   ; cuantos son en el grupo
	cp b			;42b9   ; hasta los que sean
	jr c,que_puesto		;42ba
	ld a,b			;42bc
	ld (0e8b2h),a		;42bd   ; cual se dibuja, o en que fila esta la flecha
	ld a,(0e805h)		;42c0   ; cual del grupo
	cp b			;42c3
	jp z,vuelta		;42c4
	jr nc,mas_atras		;42c7   ; hacia atras
	call adelanta_a_uno		;42c9   ; de E805 a E8B2
dibuja_y_sigue:
	call borra_los_nombres		;42cc   ; las diez filas de los nombres
	call dibuja_los_nombres		;42cf
	jp vuelta		;42d2
mas_atras:
	call atrasa_a_uno		;42d5   ; de E805 a E8B2
	jr dibuja_y_sigue		;42d8
adelanta_a_uno:		; de E805 a E8B2
	call apartalo		;42da   ; lo aparta
	ld a,(0e805h)		;42dd   ; cual del grupo
	call ficha_de		;42e0   ; IX, los datos del numero A
	push ix		;42e3
	ld a,(0e805h)		;42e5   ; cual del grupo
	inc a			;42e8
	call ficha_de		;42e9   ; IX, los datos del numero A
	push ix		;42ec
	ld a,(0e805h)		;42ee   ; cual del grupo
	ld b,a			;42f1   ; cuantos se corren
	ld a,(0e8b2h)		;42f2   ; cual se dibuja, o en que fila esta la flecha
	sub b			;42f5
	ld b,a			;42f6
	ld hl,00000h		;42f7
	ld de,00039h		;42fa   ; 57 bytes cada ficha
cuenta_bytes:
	add hl,de			;42fd
	djnz cuenta_bytes		;42fe
	ld c,l			;4300
	ld b,h			;4301
	pop hl			;4302
	pop de			;4303
	ldir		;4304   ; un puesto mas alla
	jr y_al_hueco		;4306
atrasa_a_uno:		; de E805 a E8B2
	call apartalo		;4308   ; lo aparta
	ld a,(0e805h)		;430b   ; cual del grupo
	call ficha_de		;430e   ; IX, los datos del numero A
	push ix		;4311
	ld a,(0e805h)		;4313   ; cual del grupo
	inc a			;4316
	call ficha_de		;4317   ; IX, los datos del numero A
	push ix		;431a
	ld a,(0e8b2h)		;431c   ; cual se dibuja, o en que fila esta la flecha
	ld b,a			;431f   ; cuantos se corren
	ld a,(0e805h)		;4320   ; cual del grupo
	sub b			;4323
	ld b,a			;4324
	ld hl,00000h		;4325
	ld de,00039h		;4328   ; 57 bytes cada ficha
cuenta_bytes_2:
	add hl,de			;432b
	djnz cuenta_bytes_2		;432c
	ld c,l			;432e
	ld b,h			;432f
	pop de			;4330
	pop hl			;4331
	dec de			;4332
	dec hl			;4333
	lddr		;4334   ; un puesto mas aca
y_al_hueco:
	xor a			;4336
	call ficha_de		;4337   ; IX, los datos del numero A
	push ix		;433a
	ld a,(0e8b2h)		;433c   ; cual se dibuja, o en que fila esta la flecha
	call ficha_de		;433f   ; IX, los datos del numero A
	push ix		;4342
	pop de			;4344
	pop hl			;4345
	ld bc,00039h		;4346   ; 57 bytes
	ldir		;4349   ; 57 bytes
	ret			;434b
apartalo:		; en la ficha suelta
	push ix		;434c
	xor a			;434e
	call ficha_de		;434f   ; IX, los datos del numero A
	push ix		;4352
	pop de			;4354
	pop hl			;4355
	ld bc,00039h		;4356   ; 57 bytes
	ldir		;4359   ; 57 bytes
	ret			;435b

; ----------------------------------------------------------------------
; DATOS mensaje_435c: "だれが いちを かえますか ? [N] Nobody"
;   0x435c..0x4381  (37 bytes)
DATA_mensaje_435c:
	defb 012h,020h,0c0h,0deh,0dah,0b6h,0deh,020h,0b2h,0c1h,0a6h,00dh,00dh,020h,020h,0b6h	; 435c  . ..... .....  .
	defb 0b4h,0cfh,0bdh,0b6h,020h,03fh,00dh,00dh,020h,020h,05bh,04eh,05dh,020h,04eh,06fh	; 436c  .... ?..  [N] No
	defb 062h,06fh,064h,079h,000h	; 437c

; ----------------------------------------------------------------------
; DATOS mensaje_4381: Un texto corto: fila, huecos o signos
;   0x4381..0x4384  (3 bytes)
DATA_mensaje_4381:
	defb 012h,020h,000h	; 4381

; ----------------------------------------------------------------------
; DATOS mensaje_4384: "は どのいちに いどうしますか ?"
;   0x4384..0x439f  (27 bytes)
DATA_mensaje_4384:
	defb 0cah,020h,00dh,00dh,020h,020h,0c4h,0deh,0c9h,0b2h,0c1h,0c6h,00dh,00dh,020h,020h	; 4384  . ..  ........  
	defb 0b2h,0c4h,0deh,0b3h,0bch,0cfh,0bdh,0b6h,020h,03fh,000h	; 4394  ........ ?.

; ----------------------------------------------------------------------
; DATOS mensaje_439f: ")Position #"
;   0x439f..0x43ab  (12 bytes)
DATA_mensaje_439f:
	defb 029h,050h,06fh,073h,069h,074h,069h,06fh,06eh,020h,023h,000h	; 439f  )Position #.

; ======================================================================
; CODIGO 0x43ab..0x45b1  (518 bytes)
; ======================================================================


apartalo_p1:
	call borra_lo_de_abajo		;43ab   ; limpia el texto y los mensajes
	ld hl,045b1h		;43ae   ; "¿La poción de quién?"
	call escribe_un_mensaje		;43b1   ; el primer byte es la fila
	call lista_de_enemigos		;43b4   ; uno por linea
	or a			;43b7
	jr z,una_pocima_menos_p1		;43b8
	ld (0e804h),a		;43ba   ; cual del grupo
	call ficha_de		;43bd   ; IX, los datos del numero A
	ld a,(ix+024h)		;43c0   ; sus pocimas: 0, ni frasco
	cp 002h		;43c3
	jr c,no_tiene_pocima		;43c5
	call borra_lo_de_abajo		;43c7   ; limpia el texto y los mensajes
	ld hl,045e7h		;43ca   ; "¿Quién la usa?"
	call escribe_un_mensaje		;43cd   ; el primer byte es la fila
	call lista_de_enemigos		;43d0   ; uno por linea
	or a			;43d3
	jr z,una_pocima_menos_p1		;43d4
	call ficha_de		;43d6   ; IX, los datos del numero A
	ld c,00ah		;43d9   ; del 0 al 9
	call azar_mas_C		;43db   ; A, un azar menor que C, mas C
	add a,(ix+00ch)		;43de   ; su vida
	ld (ix+00ch),a		;43e1   ; su vida
	cp (ix+00dh)		;43e4   ; su vida, entera
	jr c,una_pocima_menos		;43e7
	ld a,(ix+00dh)		;43e9   ; su vida, entera
	ld (ix+00ch),a		;43ec   ; su vida
una_pocima_menos:
	ld a,(0e804h)		;43ef   ; cual del grupo
	call ficha_de		;43f2   ; IX, los datos del numero A
	dec (ix+024h)		;43f5   ; sus pocimas: 0, ni frasco
	call dibuja_los_nombres		;43f8
una_pocima_menos_p1:
	jp sigue		;43fb
no_tiene_pocima:
	call borra_lo_de_abajo		;43fe   ; limpia el texto y los mensajes
	ld hl,045d8h		;4401
	call escribe_un_mensaje		;4404   ; el primer byte es la fila
	push ix		;4407
	pop hl			;4409
	call escribe_hasta_el_cero_2		;440a   ; lo escribe
	ld hl,045dch		;440d   ; "…no tiene"
	call escribe_hasta_el_cero_2		;4410   ; lo escribe
	call teclea_un_numero		;4413   ; hasta cinco cifras; Z, si ninguna
	jr una_pocima_menos_p1		;4416
elige_a_uno:		; A, del 1 al 5, o 0 si nadie
	call 00156h		;4418   ; BIOS KILBUF - Clears keyboard buffer
	call 0009fh		;441b   ; BIOS CHGET - One character input (waiting)
	cp 06eh		;441e   ; n
	jr z,a_nadie		;4420
	cp 04eh		;4422   ; N
	jr z,a_nadie		;4424
	cp 031h		;4426   ; "1"
	jr c,elige_a_uno		;4428   ; A, del 1 al 5, o 0 si nadie
	cp 036h		;442a   ; "5"
	jr nc,elige_a_uno		;442c   ; A, del 1 al 5, o 0 si nadie
	sub 030h		;442e   ; de la tecla al numero
	ld b,a			;4430
	ld a,(0e8b4h)		;4431   ; cuantos son en el grupo
	cp b			;4434
	jr c,elige_a_uno		;4435   ; A, del 1 al 5, o 0 si nadie
	ld a,b			;4437
	ret			;4438
a_nadie:
	xor a			;4439
	ret			;443a

; ----------------------------------------------------------------------
; ===== EL ALMA, FUERA DEL CUERPO =====
; ----------------------------------------------------------------------
alma_fuera:
	ld hl,(0ec86h)		;443b   ; los pasos dados
	dec hl			;443e   ; no gasta pasos
	ld (0ec86h),hl		;443f   ; los pasos dados
	ld a,(0ec8ch)		;4442   ; los pasos que le quedan al alma fuera del cuerpo
	dec a			;4445   ; le queda uno menos
	ld (0ec8ch),a		;4446   ; los pasos que le quedan al alma fuera del cuerpo
	jr z,vuelve_al_cuerpo		;4449   ; se acabo: vuelve
	ld a,(0ec96h)		;444b   ; 1, se acaba de mover
	or a			;444e   ; no se ha movido
	jr z,sigue_fuera		;444f
	ld hl,0e82eh		;4451   ; la X
	ld a,(0ec8fh)		;4454   ; donde se quedo el cuerpo: X
	cp (hl)			;4457   ; esta donde el cuerpo: la X
	jr nz,en_el_sitio_del_Cristal		;4458
	inc hl			;445a
	ld a,(0ec90h)		;445b   ; donde se quedo el cuerpo: Y
	cp (hl)			;445e   ; la Y
	jr nz,en_el_sitio_del_Cristal		;445f
	inc hl			;4461
	ld a,(0ec91h)		;4462   ; donde se quedo el cuerpo: el piso
	cp (hl)			;4465   ; y el piso
	jr z,vuelve_al_cuerpo		;4466
en_el_sitio_del_Cristal:
	ld a,(0e830h)		;4468   ; el piso: 0 la ciudad, 1 a 5 bajo tierra, 6 los colores, 7 la torre
	or a			;446b   ; en el piso del templo
	jr nz,sigue_fuera		;446c
	ld a,(0e82eh)		;446e   ; la X
	cp 00ah		;4471   ; columna 10
	jr nz,sigue_fuera		;4473
	ld a,(0e82fh)		;4475   ; la Y
	cp 008h		;4478   ; fila 8
	jr nz,sigue_fuera		;447a
	ld a,001h		;447c
	call ficha_de		;447e   ; el que ha salido es el primero
	ld a,(ix+025h)		;4481   ; 1, ya ha visto la joya; 2, ya ha oido la leyenda
	bit 1,a		;4484   ; ya lo sabe
	jr nz,sigue_fuera		;4486
	set 1,a		;4488   ; ya lo sabe todo
	ld (ix+025h),a		;448a   ; 1, ya ha visto la joya; 2, ya ha oido la leyenda
	ld (ix+029h),0c9h		;448d   ; su experiencia de mago, a punto de subir
	ld a,(ix+034h)		;4491   ; sus amuletos, segunda mitad
	or 01ch		;4494   ; y tres amuletos: curar, golpear y proteger
	ld (ix+034h),a		;4496   ; sus amuletos, segunda mitad
	jp la_leyenda		;4499   ; la leyenda
sigue_fuera:
	jp las_teclas		;449c
vuelve_al_cuerpo:
	ld b,01eh		;449f   ; treinta sitios al azar
un_sitio_cualquiera:
	push bc			;44a1
	call de_0_a_15		;44a2
	ld (0e82eh),a		;44a5   ; la X
	call de_0_a_15		;44a8
	ld (0e82fh),a		;44ab   ; la Y
	call de_0_a_15		;44ae
	and 007h		;44b1   ; ocho pisos
	ld (0e830h),a		;44b3   ; el piso: 0 la ciudad, 1 a 5 bajo tierra, 6 los colores, 7 la torre
	call dibuja_lo_que_ve		;44b6   ; techo, suelo y muros
	ld hl,00800h		;44b9   ; un momento
espera_1:
	dec hl			;44bc
	ld a,h			;44bd
	or l			;44be
	jr nz,espera_1		;44bf
	pop bc			;44c1
	djnz un_sitio_cualquiera		;44c2
	ld hl,0ec8fh		;44c4   ; donde se quedo el cuerpo
	ld de,0e82eh		;44c7   ; la X
	ld bc,00004h		;44ca
	ldir		;44cd   ; 4 bytes
	ld a,001h		;44cf
	call ficha_de		;44d1   ; IX, los datos del numero A
	ld a,(0ec8ch)		;44d4   ; los pasos que le quedan al alma fuera del cuerpo
	ld (ix+02ch),a		;44d7   ; la magia que le queda son los pasos
	xor a			;44da
	ld (0ec8ch),a		;44db   ; los pasos que le quedan al alma fuera del cuerpo
	ld a,(0ec95h)		;44de   ; cuantos eran antes de salir el alma
	cp 001h		;44e1   ; iba solo
	jp z,ya_en_el_cuerpo		;44e3
	ld (0e8b4h),a		;44e6   ; vuelven los demas
	ld a,001h		;44e9
	ld (0e805h),a		;44eb   ; cual del grupo
	ld a,(0ec97h)		;44ee   ; en que puesto iba el que ha salido del cuerpo
	cp 001h		;44f1   ; iba el primero
	jp z,ya_en_el_cuerpo		;44f3
	ld (0e8b2h),a		;44f6   ; cual se dibuja, o en que fila esta la flecha
	call adelanta_a_uno		;44f9   ; y el, a su puesto
ya_en_el_cuerpo:
	call borra_los_nombres		;44fc   ; las diez filas de los nombres
	call dibuja_los_nombres		;44ff
	jp llega_a_un_piso		;4502
de_0_a_15:
	ld c,020h		;4505   ; 32 unidades por punto
	call azar_hasta_C		;4507   ; A, un azar menor que C
	and 00fh		;450a
	ret			;450c

; ----------------------------------------------------------------------
; ===== AL CABO DE UNOS PASOS =====
; ----------------------------------------------------------------------
recupera_la_magia:
	ld c,00ah		;450d   ; del 0 al 9
	call azar_mas_C		;450f   ; A, un azar menor que C, mas C
	ld e,a			;4512
	ld d,000h		;4513
	ld hl,(0ec86h)		;4515   ; los pasos dados
	add hl,de			;4518   ; dentro de otros diez, como mucho
	ld (0ec8dh),hl		;4519   ; en que paso se recupera la magia
	ld a,(0e8b4h)		;451c   ; cuantos son en el grupo
	ld b,a			;451f
la_de_uno:
	push bc			;4520
	ld a,b			;4521
	call ficha_de		;4522   ; IX, los datos del numero A
	ld a,(ix+02bh)		;4525   ; su nivel de mago: 0, es guerrero
	or a			;4528   ; es guerrero
	jr z,amuleto_de_curar		;4529
	ld a,(ix+02ch)		;452b   ; su magia
	ld b,a			;452e
	ld a,(ix+02dh)		;452f   ; su magia, entera
	cp b			;4532   ; la tiene entera
	jr z,amuleto_de_curar		;4533
	ld c,(ix+02bh)		;4535   ; su nivel de mago: 0, es guerrero
	ld a,(ix+025h)		;4538   ; 1, ya ha visto la joya; 2, ya ha oido la leyenda
	inc a			;453b
	inc a			;453c
	add a,c			;453d   ; segun su nivel
	ld c,a			;453e
	call azar_mas_C		;453f   ; A, un azar menor que C, mas C
	ld b,(ix+02ch)		;4542   ; su magia
	add a,b			;4545
	ld c,(ix+02dh)		;4546   ; su magia, entera
	call entre_dos		;4549   ; sin pasarse
	ld (ix+02ch),a		;454c   ; su magia
amuleto_de_curar:
	ld a,(ix+034h)		;454f   ; sus amuletos, segunda mitad
	bit 2,a		;4552   ; lo lleva
	jr z,otro_mas		;4554
	ld c,00ah		;4556   ; del 0 al 9
	call azar_mas_C		;4558   ; A, un azar menor que C, mas C
	add a,(ix+00ch)		;455b   ; hasta diez de vida
	ld (ix+00ch),a		;455e   ; su vida
	cp (ix+00dh)		;4561   ; sin pasarse
	jr c,otro_mas		;4564
	ld a,(ix+00dh)		;4566   ; su vida, entera
	ld (ix+00ch),a		;4569   ; su vida
otro_mas:
	pop bc			;456c
	djnz la_de_uno		;456d
	call dibuja_los_nombres		;456f
	ret			;4572
lista_de_enemigos:
	ld hl,045ceh		;4573
	call escribe_un_mensaje		;4576   ; el primer byte es la fila
	ld a,(0e8b4h)		;4579   ; cuantos son en el grupo
	ld b,a			;457c
lista_de_enemigos_p1:
	push bc			;457d
	ld a,(0e8b4h)		;457e   ; cuantos son en el grupo
	inc a			;4581
	sub b			;4582   ; del primero al ultimo
	push af			;4583
	call ficha_de		;4584   ; IX, los datos del numero A
	ld a,078h		;4587   ; columna 120
	ld (0fcb7h),a		;4589
	ld hl,045d1h		;458c
	call escribe_hasta_el_cero_2		;458f   ; lo escribe
	pop af			;4592
	add a,030h		;4593   ; del numero a la tecla
	call escribe_una_letra		;4595   ; una letra, donde toque
	ld hl,045d3h		;4598   ; ")"
	call escribe_hasta_el_cero_2		;459b   ; lo escribe
	push ix		;459e
	pop hl			;45a0
	call escribe_hasta_el_cero_2		;45a1   ; lo escribe
	ld hl,045d6h		;45a4
	call escribe_hasta_el_cero_2		;45a7   ; lo escribe
	pop bc			;45aa
	djnz lista_de_enemigos_p1		;45ab
	call elige_a_uno		;45ad   ; A, del 1 al 5, o 0 si nadie
	ret			;45b0

; ----------------------------------------------------------------------
; DATOS mensaje_45b1: "だれの くすり ? [N] nobody"
;   0x45b1..0x45ce  (29 bytes)
DATA_mensaje_45b1:
	defb 013h,020h,020h,0c0h,0deh,0dah,0c9h,020h,0b8h,0bdh,0d8h,020h,03fh,00dh,00dh,020h	; 45b1  .  .... ... ?.. 
	defb 020h,020h,05bh,04eh,05dh,020h,06eh,06fh,062h,06fh,064h,079h,000h	; 45c1    [N] nobody.

; ----------------------------------------------------------------------
; DATOS mensaje_45ce: Un texto corto: fila, huecos o signos
;   0x45ce..0x45d3  (5 bytes)
DATA_mensaje_45ce:
	defb 012h,020h,000h,028h,000h	; 45ce

; ----------------------------------------------------------------------
; DATOS mensaje_45d3: ")"
;   0x45d3..0x45d6  (3 bytes)
DATA_mensaje_45d3:
	defb 029h,020h,000h	; 45d3

; ----------------------------------------------------------------------
; DATOS mensaje_45d6: Un texto corto: fila, huecos o signos
;   0x45d6..0x45d8  (2 bytes)
DATA_mensaje_45d6:
	defb 00dh,000h	; 45d6

; ----------------------------------------------------------------------
; DATOS mensaje_45d8: un texto vacio
;   0x45d8..0x45dc  (4 bytes)
DATA_mensaje_45d8:
	defb 013h,020h,020h,000h	; 45d8

; ----------------------------------------------------------------------
; DATOS mensaje_45dc: "は もっていません。"
;   0x45dc..0x45e7  (11 bytes)
DATA_mensaje_45dc:
	defb 0cah,020h,0d3h,0afh,0c3h,0b2h,0cfh,0beh,0ddh,0a1h,000h	; 45dc  . .........

; ----------------------------------------------------------------------
; DATOS mensaje_45e7: "だれが つかう ? [N] nobody"
;   0x45e7..0x4605  (30 bytes)
DATA_mensaje_45e7:
	defb 013h,020h,020h,0c0h,0deh,0dah,0b6h,0deh,020h,0c2h,0b6h,0b3h,020h,03fh,00dh,00dh	; 45e7  .  ..... ... ?..
	defb 020h,020h,020h,05bh,04eh,05dh,020h,06eh,06fh,062h,06fh,064h,079h,000h	; 45f7     [N] nobody.

; ======================================================================
; CODIGO 0x4605..0x4632  (45 bytes)
; ======================================================================


velocidad_de_los_mensajes:
	call borra_lo_de_abajo		;4605   ; limpia el texto y los mensajes
	ld hl,04632h		;4608   ; "¿Cuánto tiempo dejo los mensajes en pantalla?"
	call escribe_un_mensaje		;460b   ; el primer byte es la fila
	ld a,(0e83fh)		;460e   ; la velocidad de los mensajes
	add a,030h		;4611   ; del numero a la tecla
	call escribe_una_letra		;4613   ; una letra, donde toque
	ld hl,04661h		;4616
	call escribe_hasta_el_cero_2		;4619   ; lo escribe
	call 00156h		;461c   ; BIOS KILBUF - Clears keyboard buffer
velocidad_de_los_mensajes_p1:
	call 0009fh		;461f   ; BIOS CHGET - One character input (waiting)
	cp 03ah		;4622   ; ¿":"?
	jr nc,velocidad_de_los_mensajes_p1		;4624
	cp 030h		;4626   ; ¿"0"?
	jr c,velocidad_de_los_mensajes_p1		;4628
	sub 030h		;462a   ; de la tecla al numero
	ld (0e83fh),a		;462c   ; la velocidad de los mensajes
	jp sigue		;462f

; ----------------------------------------------------------------------
; DATOS mensaje_4632: "メッセージの ひょうじ じかんを どれくらいに しますか [0-("
;   0x4632..0x4661  (47 bytes)
DATA_mensaje_4632:
	defb 013h,020h,020h,05ch,0d2h,0afh,0beh,0b0h,0bch,0deh,05ch,0c9h,020h,0cbh,0aeh,0b3h	; 4632  .  \......\. ...
	defb 0bch,0deh,020h,0bch,0deh,0b6h,0ddh,0a6h,00dh,00dh,020h,020h,020h,0c4h,0deh,0dah	; 4642  .. .......   ...
	defb 0b8h,0d7h,0b2h,0c6h,020h,0bch,0cfh,0bdh,0b6h,020h,05bh,030h,02dh,028h,000h	; 4652  .... .... [0-(.

; ----------------------------------------------------------------------
; DATOS mensaje_4661: Un texto corto: fila, huecos o signos
;   0x4661..0x4663  (2 bytes)
DATA_mensaje_4661:
	defb 029h,02dh	; 4661

; ----------------------------------------------------------------------
; DATOS mensaje_4663: "9] ?"
;   0x4663..0x4668  (5 bytes)
DATA_mensaje_4663:
	defb 039h,05dh,020h,03fh,000h	; 4663

; ======================================================================
; CODIGO 0x4668..0x4723  (187 bytes)
; ======================================================================


espera_de_lectura:		; mas larga cuanto mas alto el numero
	ld a,(0e83fh)		;4668   ; la velocidad de los mensajes
	add a,a			;466b   ; por 2
	ld b,a			;466c
	inc b			;466d
una_espera:
	ld hl,02000h		;466e
una_espera_p1:
	dec hl			;4671
	ld a,h			;4672   ; hasta que HL llega a cero
	or l			;4673
	jr nz,una_espera_p1		;4674
	djnz una_espera		;4676
	ret			;4678
dinero_de_cada_uno:
	call borra_lo_de_abajo		;4679   ; limpia el texto y los mensajes
	ld hl,04723h		;467c
	call escribe_un_mensaje		;467f   ; el primer byte es la fila
	ld a,(0e8b4h)		;4682   ; cuantos son en el grupo
	ld b,a			;4685
	ld c,001h		;4686
dinero_de_cada_uno_p1:
	push bc			;4688
	ld a,c			;4689
	call ficha_de		;468a   ; IX, los datos del numero A
	push ix		;468d
	pop hl			;468f
	call escribe_hasta_el_cero_2		;4690   ; lo escribe
	ld a,070h		;4693   ; columna 112
	ld (0fcb7h),a		;4695
	call escribe_su_dinero		;4698   ; en cinco cifras
	ld c,(ix+035h)		;469b   ; sus piedras
	ld b,000h		;469e   ; 0 veces
	call un_byte		;46a0
	ld a,0bah		;46a3
	call escribe_una_letra		;46a5   ; una letra, donde toque
	ld hl,0472ch		;46a8
	call escribe_hasta_el_cero_2		;46ab   ; lo escribe
	pop bc			;46ae
	inc c			;46af
	djnz dinero_de_cada_uno_p1		;46b0
	call 00156h		;46b2   ; BIOS KILBUF - Clears keyboard buffer
	call 0009fh		;46b5   ; BIOS CHGET - One character input (waiting)
	jp sigue		;46b8
escribe_su_dinero:		; en cinco cifras
	ld c,(ix+020h)		;46bb   ; su dinero, byte bajo
	ld b,(ix+021h)		;46be   ; su dinero, byte alto
	ld l,c			;46c1
	ld h,b			;46c2
	ld de,02710h		;46c3   ; diez mil
	or a			;46c6   ; sin acarreo, para restar
	sbc hl,de		;46c7
	jr c,escribe_su_dinero_p1		;46c9
	ld c,l			;46cb
	ld b,h			;46cc
	ld a,031h		;46cd
	call escribe_una_letra		;46cf   ; una letra, donde toque
	ld a,001h		;46d2
	jr escribe_su_dinero_p2		;46d4
escribe_su_dinero_p1:
	ld a,020h		;46d6
	call escribe_una_letra		;46d8   ; una letra, donde toque
	xor a			;46db
escribe_su_dinero_p2:
	call a_cifras		;46dc   ; BC, a cuatro cifras; con acarreo, si pasa de diez mil
	ld c,a			;46df
	ld a,d			;46e0
	call cifra_sin_ceros		;46e1   ; los de delante, en blanco
	ld a,e			;46e4
	call cifra_sin_ceros		;46e5   ; los de delante, en blanco
	ld a,h			;46e8
	call cifra_sin_ceros		;46e9   ; los de delante, en blanco
	ld a,l			;46ec
	call escribe_una_letra		;46ed   ; una letra, donde toque
	ld hl,04727h		;46f0   ; "GP"
	call escribe_hasta_el_cero_2		;46f3   ; lo escribe
	ret			;46f6
cifra_sin_ceros:		; los de delante, en blanco
	ld b,a			;46f7
	cp 030h		;46f8   ; "0"
	jr nz,cifra_sin_ceros_p1		;46fa
	ld a,c			;46fc
	or a			;46fd
	jr nz,cifra_sin_ceros_p2		;46fe
	ld b,020h		;4700   ; en blanco
	jr cifra_sin_ceros_p2		;4702
cifra_sin_ceros_p1:
	ld c,001h		;4704
cifra_sin_ceros_p2:
	ld a,b			;4706
	call escribe_una_letra		;4707   ; una letra, donde toque
	ret			;470a
cifra_sin_ceros_p3:
	call 00156h		;470b   ; BIOS KILBUF - Clears keyboard buffer
	ld hl,04731h		;470e
	call escribe_un_mensaje		;4711   ; el primer byte es la fila
	ld a,0c8h		;4714   ; columna 200
	ld (0fcb7h),a		;4716
	ld hl,04734h		;4719   ; "[ANY]"
	call escribe_hasta_el_cero_2		;471c   ; lo escribe
	call 0009fh		;471f   ; BIOS CHGET - One character input (waiting)
	ret			;4722

; ----------------------------------------------------------------------
; DATOS mensaje_4723: un texto vacio
;   0x4723..0x4727  (4 bytes)
DATA_mensaje_4723:
	defb 012h,020h,020h,000h	; 4723

; ----------------------------------------------------------------------
; DATOS mensaje_4727: "GP"
;   0x4727..0x472c  (5 bytes)
DATA_mensaje_4727:
	defb 020h,047h,050h,020h,000h	; 4727

; ----------------------------------------------------------------------
; DATOS mensaje_472c: un texto vacio
;   0x472c..0x4731  (5 bytes)
DATA_mensaje_472c:
	defb 00dh,020h,020h,020h,000h	; 472c

; ----------------------------------------------------------------------
; DATOS mensaje_4731: Un texto corto: fila, huecos o signos
;   0x4731..0x4734  (3 bytes)
DATA_mensaje_4731:
	defb 016h,020h,000h	; 4731

; ----------------------------------------------------------------------
; DATOS mensaje_4734: "[ANY]"
;   0x4734..0x473a  (6 bytes)
DATA_mensaje_4734:
	defb 05bh,041h,04eh,059h,05dh,000h	; 4734

; ======================================================================
; CODIGO 0x473a..0x4791  (87 bytes)
; ======================================================================


a_cifras:		; BC, a cuatro cifras; con acarreo, si pasa de diez mil
	push bc			;473a
	push af			;473b
	ld hl,0d8f0h		;473c   ; menos diez mil
	add hl,bc			;473f   ; acarreo: no cabe en cuatro cifras
	jr c,suma_potencias_p7		;4740
	ld hl,00000h		;4742
	ld de,04791h		;4745
suma_potencias:
	ld a,c			;4748
suma_potencias_p1:
	or a			;4749   ; ya no quedan bits
	jr nz,suma_potencias_p2		;474a
	or b			;474c
	jr z,suma_potencias_p4		;474d
	ld b,000h		;474f
	ld de,047a1h		;4751
suma_potencias_p2:
	rra			;4754   ; el bit mas bajo
	jr nc,suma_potencias_p3		;4755
	ld c,a			;4757
	ld a,(de)			;4758
	add a,l			;4759
	daa			;475a   ; en decimal
	ld l,a			;475b
	inc de			;475c
	ld a,(de)			;475d
	adc a,h			;475e
	daa			;475f   ; en decimal
	ld h,a			;4760
	inc de			;4761
	jr suma_potencias		;4762
suma_potencias_p3:
	inc de			;4764
	inc de			;4765
	jr suma_potencias_p1		;4766
suma_potencias_p4:
	ld b,002h		;4768
suma_potencias_p5:
	ld a,h			;476a
	push hl			;476b
	and 0f0h		;476c
	rra			;476e   ; la cifra alta, abajo
	rra			;476f
	rra			;4770
	rra			;4771
	or 0f0h		;4772   ; y a letra: 30h y la cifra
	and 03fh		;4774
	ld d,a			;4776
	pop hl			;4777
	ld a,h			;4778
	and 00fh		;4779
	or 0f0h		;477b
	and 03fh		;477d
	ld e,a			;477f   ; la otra
	dec b			;4780
	jr z,suma_potencias_p6		;4781
	push de			;4783
	ld h,l			;4784
	jr suma_potencias_p5		;4785
suma_potencias_p6:
	ex de,hl			;4787
	pop de			;4788
	pop af			;4789
	pop bc			;478a
	and a			;478b   ; sin acarreo: ha cabido
	ret			;478c
suma_potencias_p7:
	pop af			;478d
	pop bc			;478e
	scf			;478f
	ret			;4790

; ----------------------------------------------------------------------
; DATOS potencias_de_dos: En decimal: 1, 2, 4... para pasar un numero a cifras
;   0x4791..0x47ad  (28 bytes)
DATA_potencias_de_dos:
	defb 001h,000h,002h,000h,004h,000h,008h,000h,016h,000h,032h,000h,064h,000h,028h,001h	; 4791  ..........2.d.(.
	defb 056h,002h,012h,005h,024h,010h,048h,020h,096h,040h,092h,081h	; 47a1  V...$.H .@..

; ======================================================================
; CODIGO 0x47ad..0x4880  (211 bytes)
; ======================================================================


uno_mas_al_grupo:
	ld a,(0e8b4h)		;47ad   ; cuantos son en el grupo
	cp 005h		;47b0   ; ya son cinco
	jp z,sigue		;47b2
	call borra_lo_de_abajo		;47b5   ; limpia el texto y los mensajes
	ld hl,09d88h		;47b8   ; "カセットの じゅんびを してください [RET]"
	call escribe_un_mensaje		;47bb   ; el primer byte es la fila
	call espera_RETURN		;47be   ; Z, si era RETURN
	jp nz,sigue		;47c1
	call suma_la_ficha_p1		;47c4
	jp sigue		;47c7
espera_RETURN:		; Z, si era RETURN
	call 00156h		;47ca   ; BIOS KILBUF - Clears keyboard buffer
	call 0009fh		;47cd   ; BIOS CHGET - One character input (waiting)
	cp 00dh		;47d0
	ret			;47d2

; ----------------------------------------------------------------------
; ===== EL TRUCO =====
; ----------------------------------------------------------------------
el_truco:		; ':', ',', '.' y 'B' a la vez, si se encendio con la cifra 2
	ld a,(0e858h)		;47d3   ; sin eso, nada
	cp 002h		;47d6   ; con otra no vale
	jp nz,sigue		;47d8
	ld a,(0e8b4h)		;47db   ; cuantos son en el grupo
uno_de_oro:
	push af			;47de
	call ficha_de		;47df   ; IX, los datos del numero A
	ld (ix+00fh),064h		;47e2   ; cien en todo
	ld (ix+00dh),064h		;47e6   ; su vida, entera
	ld (ix+00ch),064h		;47ea   ; su vida
	ld (ix+012h),017h		;47ee   ; el mejor casco
	ld (ix+020h),098h		;47f2   ; quince mil de oro
	ld (ix+021h),03ah		;47f6   ; su dinero, byte alto
	ld (ix+00eh),064h		;47fa   ; su destreza
	ld (ix+031h),00fh		;47fe   ; la lampara, el rubi y el zafiro
	ld (ix+033h),0ffh		;4802   ; todos los amuletos
	ld (ix+034h),0ffh		;4806   ; sus amuletos, segunda mitad
	ld (ix+028h),064h		;480a   ; el mejor karma
	ld a,(ix+02bh)		;480e   ; su nivel de mago: 0, es guerrero
	or a			;4811   ; los magos, aparte
	jr nz,mago_de_oro		;4812
	ld (ix+014h),003h		;4814   ; el mejor escudo
	ld (ix+016h),005h		;4818   ; la mejor armadura
	ld (ix+010h),009h		;481c   ; y la mejor arma
	jr el_siguiente_de_oro		;4820
mago_de_oro:
	ld (ix+02bh),007h		;4822   ; nivel siete
	ld (ix+02ch),0c8h		;4826   ; y doscientos de magia
	ld (ix+02dh),0c8h		;482a   ; su magia, entera
	ld (ix+029h),0c7h		;482e   ; a un paso de subir
el_siguiente_de_oro:
	pop af			;4832
	dec a			;4833
	jr nz,uno_de_oro		;4834
	call dibuja_los_nombres		;4836
	call suma_la_defensa		;4839   ; casco, escudo y dos veces la armadura
	ld a,001h		;483c
	call ficha_de		;483e   ; el primero
	push ix		;4841
	pop de			;4843
	ld hl,04880h		;4844   ; se llama Higashi?
letra_a_letra:
	ld a,(de)			;4847
	or a			;4848
	jr z,ha_acabado		;4849
	cp (hl)			;484b   ; Higashi
	jr nz,ha_acabado_p1		;484c
	inc hl			;484e
	inc de			;484f
	jr letra_a_letra		;4850
ha_acabado:
	ld a,(hl)			;4852
	or a			;4853   ; no del todo
	jr nz,ha_acabado_p1		;4854
	call 00156h		;4856   ; BIOS KILBUF - Clears keyboard buffer
	call 0009fh		;4859   ; BIOS CHGET - One character input (waiting)
	and 00fh		;485c   ; la X
	ld (0e82eh),a		;485e   ; la X
	call 0009fh		;4861   ; BIOS CHGET - One character input (waiting)
	and 00fh		;4864   ; la Y
	ld (0e82fh),a		;4866   ; la Y
	call 0009fh		;4869   ; BIOS CHGET - One character input (waiting)
	and 007h		;486c   ; y el piso: tres cifras, y alli estan
	ld (0e830h),a		;486e   ; el piso: 0 la ciudad, 1 a 5 bajo tierra, 6 los colores, 7 la torre
	ld a,005h		;4871
	call ficha_de		;4873   ; y el quinto
	ld (ix+031h),00bh		;4876   ; se queda con el zafiro y la lampara
	jp llega_a_un_piso		;487a
ha_acabado_p1:
	jp sigue		;487d

; ----------------------------------------------------------------------
; DATOS nombre_del_truco: "Higashi": con el, el truco ademas lleva a cualquier
;   casilla
;   0x4880..0x4888  (8 bytes)
DATA_nombre_del_truco:
	defb 048h,069h,067h,061h,073h,068h,069h,000h	; 4880  Higashi.

; ======================================================================
; CODIGO 0x4888..0x48c4  (60 bytes)
; ======================================================================


adelante:
	ld a,(0e835h)		;4888   ; lo que tiene delante: 0 nada, 1 puerta secreta, 2 muro, 3 puerta
	cp 001h		;488b   ; un muro secreto se cruza
	jr z,$+101		;488d
	ld a,(0ec8ch)		;488f   ; los pasos que le quedan al alma fuera del cuerpo
	or a			;4892   ; el alma cruza todo
	jr nz,avanza		;4893
	ld a,(0e835h)		;4895   ; lo que tiene delante: 0 nada, 1 puerta secreta, 2 muro, 3 puerta
	cp 002h		;4898   ; un muro
	jr z,no_se_puede		;489a
	or a			;489c   ; libre
	jr z,avanza		;489d
	ld a,00ah		;489f   ; con una puerta, mas facil que salga alguien
	ld (0e843h),a		;48a1   ; uno de cada cuantos pasos viene alguien
avanza:
	call un_paso		;48a4   ; X e Y, una casilla adelante
	ld a,001h		;48a7
	ld (0ec96h),a		;48a9   ; 1, se acaba de mover
	jp vuelta		;48ac
no_se_puede:
	call borra_lo_de_abajo		;48af   ; limpia el texto y los mensajes
	call un_golpe		;48b2   ; el ruido
	ld hl,048c4h		;48b5   ; "¡¡No se puede avanzar!!"
	call letrero_en_el_dibujo		;48b8   ; centrado, dentro de la vista
	call espera_corta		;48bb   ; un momento
	call espera_de_lectura		;48be   ; mas larga cuanto mas alto el numero
	jp vuelta		;48c1

; ----------------------------------------------------------------------
; DATOS mensaje_48c4: "すすめません!!"
;   0x48c4..0x48ce  (10 bytes)
DATA_mensaje_48c4:
	defb 00eh,0bdh,0bdh,0d2h,0cfh,0beh,0ddh,021h,021h,000h	; 48c4  .......!!.

; ======================================================================
; CODIGO 0x48ce..0x4987  (185 bytes)
; ======================================================================


un_paso:		; X e Y, una casilla adelante
	ld hl,049cbh		;48ce
	ld a,(0e831h)		;48d1   ; hacia donde mira: norte, este, sur, oeste
	ld c,a			;48d4
	ld b,000h		;48d5
	add hl,bc			;48d7
	ld c,(hl)			;48d8
	ld a,(0e82eh)		;48d9   ; la X
	add a,c			;48dc
	ld (0e82eh),a		;48dd   ; la X
	ld bc,00004h		;48e0
	add hl,bc			;48e3
	ld c,(hl)			;48e4
	ld a,(0e82fh)		;48e5   ; la Y
	add a,c			;48e8
	ld (0e82fh),a		;48e9   ; la Y
	ld a,001h		;48ec
	ld (0ec85h),a		;48ee   ; 1, acaba de salir de la sala
	ret			;48f1
por_la_puerta_secreta:		; la casilla dice a donde
	ld a,(0e832h)		;48f2   ; quien espera en esta casilla
	ld (0e82eh),a		;48f5   ; la X
	ld a,(0e833h)		;48f8   ; que casilla es
	ld (0e82fh),a		;48fb   ; la Y
	jp vuelta		;48fe

; ----------------------------------------------------------------------
; ===== AL LLEGAR A UN PISO =====
; ----------------------------------------------------------------------
llega_a_un_piso:
	ld a,(0ec8ch)		;4901   ; los pasos que le quedan al alma fuera del cuerpo
	or a			;4904
	jr z,que_colores		;4905
	ld a,001h		;4907
	ld (0ec96h),a		;4909   ; 1, se acaba de mover
	jp vuelta		;490c
que_colores:
	ld a,(0e830h)		;490f   ; el piso: 0 la ciudad, 1 a 5 bajo tierra, 6 los colores, 7 la torre
	cp 006h		;4912   ; el piso de los colores
	jr z,los_de_la_sala		;4914
	call hay_luz		;4916   ; hay luz
	jr nz,sin_luz		;4919
	call colores_normales		;491b   ; los de siempre
	ld a,001h		;491e
	ld (0ec83h),a		;4920   ; en que sala de los colores: de oeste a este
	ld a,005h		;4923
	ld (0ec84h),a		;4925   ; en que sala de los colores: de norte a sur
	ld a,050h		;4928   ; y la sala de la entrada, como al principio
	ld (0e83ah),a		;492a   ; el color que llevan encima
	ld a,070h		;492d
	ld (0e83bh),a		;492f   ; el color de los muros de lado, en el laberinto
	jr dibuja_y_sigue_2		;4932
los_de_la_sala:
	call hay_luz		;4934   ; hay luz
	jr nz,sin_luz		;4937
	ld a,(0e83ah)		;4939   ; el color que llevan encima
	ld (0e836h),a		;493c   ; el color de los muros de frente
	ld a,(0e83bh)		;493f   ; el color de los muros de lado, en el laberinto
	ld (0e838h),a		;4942   ; el color de los muros de lado
dibuja_y_sigue_2:
	jp vuelta		;4945
sin_luz:
	call a_oscuras		;4948
	jp vuelta		;494b
hay_luz:		; z si la hay
	ld a,(0e830h)		;494e   ; el piso: 0 la ciudad, 1 a 5 bajo tierra, 6 los colores, 7 la torre
	or a			;4951
	ret z			;4952   ; en el templo, siempre
	ld hl,(0ec8ah)		;4953   ; hasta que paso dura la luz
	ld a,h			;4956
	or l			;4957   ; con el farol, tambien
	ret z			;4958
	ld hl,(0ec86h)		;4959   ; los pasos dados
	ex de,hl			;495c
	ld hl,(0ec8ah)		;495d   ; hasta que paso dura la luz
	or a			;4960   ; sin acarreo, para restar
	sbc hl,de		;4961   ; cuantos pasos quedan
	jr z,a_oscuras_2		;4963
	jr c,a_oscuras_2		;4965
	xor a			;4967
	ret			;4968
a_oscuras_2:
	ld a,001h		;4969
	or a			;496b
	ret			;496c
parpadea:
	ld b,01eh		;496d   ; 30 veces
parpadea_p1:
	push bc			;496f
	call un_golpe		;4970   ; el ruido
	ld b,000h		;4973   ; 0 veces
espera_2:
	djnz espera_2		;4975
	pop bc			;4977
	djnz parpadea_p1		;4978
	ret			;497a
colores_normales:
	ld hl,04987h		;497b
	ld de,0e836h		;497e   ; el color de los muros de frente
	ld bc,00004h		;4981
	ldir		;4984   ; 4 bytes
	ret			;4986

; ----------------------------------------------------------------------
; DATOS colores_de_los_muros: Muro, puerta secreta, lados y puerta
;   0x4987..0x498b  (4 bytes)
DATA_colores_de_los_muros:
	defb 050h,010h,070h,0a0h	; 4987

; ======================================================================
; CODIGO 0x498b..0x49cb  (64 bytes)
; ======================================================================


letrero_en_el_dibujo:		; centrado, dentro de la vista
	ld b,(hl)			;498b
	inc hl			;498c
	push hl			;498d
	ld c,000h		;498e
letrero_en_el_dibujo_p1:
	ld a,(hl)			;4990
	or a			;4991
	jr z,letrero_en_el_dibujo_p2		;4992
	ld a,008h		;4994   ; ocho puntos por letra
	add a,c			;4996
	ld c,a			;4997
	inc c			;4998
	inc hl			;4999
	jr letrero_en_el_dibujo_p1		;499a
letrero_en_el_dibujo_p2:
	srl c		;499c   ; entre 2
	ld a,c			;499e
	or 007h		;499f
	inc a			;49a1
	ld c,a			;49a2
	ld a,0c8h		;49a3
	sub c			;49a5
	ld (0fcb7h),a		;49a6
	ld a,b			;49a9
	rlca			;49aa   ; los bits altos, abajo
	rlca			;49ab
	rlca			;49ac
	ld (0fcb9h),a		;49ad
	pop hl			;49b0
	call escribe_hasta_el_cero		;49b1   ; sigue escribiendo
	ret			;49b4
escribe_hasta_el_cero:
	ld a,(hl)			;49b5
	or a			;49b6
	ret z			;49b7
	call escribe_una_letra		;49b8   ; una letra, donde toque
	inc hl			;49bb
	jr escribe_hasta_el_cero		;49bc   ; sigue escribiendo
espera_corta:		; un momento
	push af			;49be
	push hl			;49bf
	ld hl,01000h		;49c0
espera_corta_p1:
	dec hl			;49c3
	ld a,h			;49c4   ; hasta cero
	or l			;49c5
	jr nz,espera_corta_p1		;49c6
	pop hl			;49c8
	pop af			;49c9
	ret			;49ca

; ----------------------------------------------------------------------
; DATOS a_donde_mira: Cuanto suma a la X y a la Y cada direccion
;   0x49cb..0x49d3  (8 bytes)
DATA_a_donde_mira:
	defb 000h,001h,000h,00fh,00fh,000h,001h,000h	; 49cb  ........

; ======================================================================
; CODIGO 0x49d3..0x4b71  (414 bytes)
; ======================================================================


coordenadas_a_la_vista:
	push af			;49d3
	push bc			;49d4
	push de			;49d5
	push hl			;49d6
	ld a,020h		;49d7   ; columna 32
	ld (0fcb7h),a		;49d9
	xor a			;49dc
	ld (0fcb9h),a		;49dd
	ld a,058h		;49e0   ; X
	call escribe_una_letra		;49e2   ; una letra, donde toque
	call dos_puntos		;49e5   ; escribe ":"
	ld a,(0e82eh)		;49e8   ; la X
	call escribe_en_hexadecimal		;49eb   ; en hexadecimal
	call un_hueco		;49ee   ; escribe un espacio
	ld a,059h		;49f1   ; Y
	call escribe_una_letra		;49f3   ; una letra, donde toque
	call dos_puntos		;49f6   ; escribe ":"
	ld a,(0e82fh)		;49f9   ; la Y
	call escribe_en_hexadecimal		;49fc   ; en hexadecimal
	call un_hueco		;49ff   ; escribe un espacio
	ld a,05ah		;4a02   ; Z, el piso
	call escribe_una_letra		;4a04   ; una letra, donde toque
	call dos_puntos		;4a07   ; escribe ":"
	ld a,(0e830h)		;4a0a   ; el piso: 0 la ciudad, 1 a 5 bajo tierra, 6 los colores, 7 la torre
	call escribe_en_hexadecimal		;4a0d   ; en hexadecimal
	call un_hueco		;4a10   ; escribe un espacio
	ld a,044h		;4a13   ; D, hacia donde mira
	call escribe_una_letra		;4a15   ; una letra, donde toque
	call dos_puntos		;4a18   ; escribe ":"
	ld a,(0e831h)		;4a1b   ; hacia donde mira: norte, este, sur, oeste
	call escribe_en_hexadecimal		;4a1e   ; en hexadecimal
	call un_hueco		;4a21   ; escribe un espacio
	ld a,054h		;4a24   ; TF, lo que hay en la casilla
	call escribe_una_letra		;4a26   ; una letra, donde toque
	ld a,046h		;4a29   ; la F
	call escribe_una_letra		;4a2b   ; una letra, donde toque
	call dos_puntos		;4a2e   ; escribe ":"
	ld a,(0e832h)		;4a31   ; quien espera en esta casilla
	rrca			;4a34
	rrca			;4a35
	rrca			;4a36
	rrca			;4a37
	ld b,a			;4a38
	ld a,(0e833h)		;4a39   ; que casilla es
	or b			;4a3c   ; quien y que, juntos
	call escribe_en_hexadecimal		;4a3d   ; en hexadecimal
	pop hl			;4a40
	pop de			;4a41
	pop bc			;4a42
	pop af			;4a43
	ret			;4a44
dos_puntos:		; escribe ":"
	ld a,03ah		;4a45
	call escribe_una_letra		;4a47   ; una letra, donde toque
	ret			;4a4a
un_hueco:		; escribe un espacio
	ld a,020h		;4a4b
	call escribe_una_letra		;4a4d   ; una letra, donde toque
	ret			;4a50
espera_larga:
	ld hl,00000h		;4a51
espera_3:
	dec hl			;4a54
	ld a,h			;4a55
	or l			;4a56
	jr nz,espera_3		;4a57
	ret			;4a59

; ----------------------------------------------------------------------
; ===== LA LEYENDA DEL CRISTAL DE FUEGO =====
; ----------------------------------------------------------------------
la_leyenda:
	call 00041h		;4a5a   ; BIOS DISSCR - Inhibits the screen display
	ld a,007h		;4a5d   ; la voz del banco 7
	ld (077f8h),a		;4a5f
	call a_la_cinta_p1		;4a62   ; habla
	ld a,003h		;4a65   ; y vuelve el de siempre
	ld (077f8h),a		;4a67
	call pantalla_en_blanco		;4a6a   ; pantalla limpia
	call 00041h		;4a6d   ; BIOS DISSCR - Inhibits the screen display
	ld hl,(0f3cbh)		;4a70   ; la tabla de los dibujos de los caracteres
	ld de,(0e823h)		;4a73   ; de la forma a su color, en la VRAM
	add hl,de			;4a77
	ld bc,01800h		;4a78   ; los colores de toda la pantalla
	ld a,050h		;4a7b
	call 00056h		;4a7d   ; BIOS FILVRM - Fills VRAM with value | azul
	call espera_larga		;4a80   ; unos dos segundos
	ld a,090h		;4a83   ; letras rojas
	ld (0e8a8h),a		;4a85   ; el color de las letras
	ld hl,04b71h		;4a88   ; "THE LEGEND OF THE FIRE CRYSTAL"
	call escribe_un_mensaje		;4a8b   ; el primer byte es la fila
	ld a,050h		;4a8e   ; y azules
	ld (0e8a8h),a		;4a90   ; el color de las letras
	ld hl,04ba0h		;4a93
	call escribe_un_mensaje		;4a96   ; el primer byte es la fila
	call 00044h		;4a99   ; BIOS ENASCR - Displays the screen
	call espera_larga		;4a9c   ; unos dos segundos
	call espera_larga		;4a9f   ; unos dos segundos
	call espera_larga		;4aa2   ; unos dos segundos
	ld hl,04ba3h		;4aa5   ; lo que dice el Cristal
una_letra_de_la_leyenda:
	ld a,(hl)			;4aa8
	or a			;4aa9   ; se acabo
	jp z,y_su_nombre		;4aaa
	cp 001h		;4aad   ; cambia de linea
	jr z,linea_nueva		;4aaf
	cp 002h		;4ab1   ; y espera mas
	jr z,pausa_larga		;4ab3
	push hl			;4ab5
	push af			;4ab6
	call escribe_una_letra		;4ab7   ; una letra, donde toque
	pop af			;4aba
	cp 020h		;4abb   ; los espacios no tardan
	jr z,la_siguiente		;4abd
	ld hl,08000h		;4abf   ; cada letra, despacio
espera_4:
	dec hl			;4ac2
	ld a,h			;4ac3
	or l			;4ac4
	jr nz,espera_4		;4ac5
la_siguiente:
	pop hl			;4ac7
la_siguiente_p1:
	inc hl			;4ac8
	jr una_letra_de_la_leyenda		;4ac9
pausa_larga:
	push hl			;4acb
	ld b,004h		;4acc   ; cuatro esperas
otra_espera:
	ld hl,00000h		;4ace
espera_5:
	dec hl			;4ad1
	ld a,h			;4ad2
	or l			;4ad3
	jr nz,espera_5		;4ad4
	djnz otra_espera		;4ad6   ; cuatro veces
	call sube_el_texto		;4ad8
	pop hl			;4adb
	jr la_siguiente_p1		;4adc
linea_nueva:
	call sube_el_texto		;4ade
	push hl			;4ae1
	ld hl,08000h		;4ae2   ; una espera
espera_6:
	dec hl			;4ae5
	ld a,h			;4ae6
	or l			;4ae7   ; aun no
	jr nz,espera_6		;4ae8
	pop hl			;4aea
	jr la_siguiente_p1		;4aeb
sube_el_texto:
	push hl			;4aed
	ld hl,(0f3cbh)		;4aee   ; la tabla de los dibujos de los caracteres
	ld de,00800h		;4af1
	add hl,de			;4af4
	push hl			;4af5
	ld de,00200h		;4af6   ; dos lineas mas abajo
	add hl,de			;4af9
	pop de			;4afa
	ld bc,00b00h		;4afb   ; once lineas
un_byte_arriba:
	call 0004ah		;4afe   ; BIOS RDVRM - Reads the content of VRAM | se lee de la pantalla
	ex de,hl			;4b01
	call 0004dh		;4b02   ; BIOS WRTVRM - Writes data in VRAM | y se escribe mas arriba
	ex de,hl			;4b05
	inc hl			;4b06
	inc de			;4b07
	dec bc			;4b08
	ld a,b			;4b09
	or c			;4b0a
	jr nz,un_byte_arriba		;4b0b
	ld hl,00000h		;4b0d
	ld (0fcb7h),hl		;4b10
	pop hl			;4b13
	ld a,020h		;4b14
	ret			;4b16
y_su_nombre:
	ld a,0b0h		;4b17   ; amarillo
	ld (0e8a8h),a		;4b19   ; el color de las letras
	ld hl,04d33h		;4b1c   ; K R A K A T O A
	call escribe_un_mensaje		;4b1f   ; el primer byte es la fila
	call espera_larga		;4b22   ; un buen rato
	call espera_larga		;4b25   ; unos dos segundos
	call espera_larga		;4b28   ; unos dos segundos
	call espera_larga		;4b2b   ; unos dos segundos
	ld hl,0ec8fh		;4b2e   ; donde se quedo el cuerpo
	ld de,0e82eh		;4b31   ; la X
	ld bc,00004h		;4b34
	ldir		;4b37   ; 4 bytes
	ld a,001h		;4b39
	call ficha_de		;4b3b   ; IX, los datos del numero A
	ld a,(0ec8ch)		;4b3e   ; los pasos que le quedan al alma fuera del cuerpo
	ld (ix+02ch),a		;4b41   ; la magia que le queda son los pasos
	xor a			;4b44
	ld (0ec8ch),a		;4b45   ; los pasos que le quedan al alma fuera del cuerpo
	ld a,(0ec95h)		;4b48   ; cuantos eran antes de salir el alma
	cp 001h		;4b4b   ; iba solo
	jp z,a_la_cinta		;4b4d
	ld (0e8b4h),a		;4b50   ; vuelven los demas
	ld a,001h		;4b53
	ld (0e805h),a		;4b55   ; cual del grupo
	ld a,(0ec97h)		;4b58   ; en que puesto iba el que ha salido del cuerpo
	cp 001h		;4b5b   ; iba el primero
	jp z,a_la_cinta		;4b5d
	ld (0e8b2h),a		;4b60   ; cual se dibuja, o en que fila esta la flecha
	call adelanta_a_uno		;4b63   ; y el, a su puesto
a_la_cinta:
	ld a,0f0h		;4b66
	ld (0e8a8h),a		;4b68   ; el color de las letras
	call ficha_en_blanco_p2		;4b6b   ; guarda a todos
	jp al_menu		;4b6e   ; y al menu

; ----------------------------------------------------------------------
; DATOS mensaje_4b71: "THE LEGEND OF THE FIRE CRYSTAL"
;   0x4b71..0x4ba0  (47 bytes)
DATA_mensaje_4b71:
	defb 003h,020h,020h,020h,020h,020h,020h,020h,054h,048h,045h,020h,04ch,045h,047h,045h	; 4b71  .       THE LEGE
	defb 04eh,044h,020h,04fh,046h,00dh,00dh,020h,020h,020h,020h,020h,020h,020h,054h,048h	; 4b81  ND OF..       TH
	defb 045h,020h,046h,049h,052h,045h,020h,043h,052h,059h,053h,054h,041h,04ch,000h	; 4b91  E FIRE CRYSTAL.

; ----------------------------------------------------------------------
; DATOS mensaje_4ba0: Un texto corto: fila, huecos o signos
;   0x4ba0..0x4ba3  (3 bytes)
DATA_mensaje_4ba0:
	defb 008h,020h,000h	; 4ba0

; ----------------------------------------------------------------------
; DATOS mensaje_4ba3: "まきゅうは しんのゆうしへのみちなり なんぢのしれんは いまおわり なんぢのちえとゆうきのあかしは
;   たてられたり わがちからを ひめたる Fire Crystal<01> これを なんぢのてに あたえん<01> このちからは
;   よきことへのものなり<01> もしなんぢ あしきことにわがちから<01> つかいたるとき........<02> だいちは ほのおとかし<01>
;   やがて すべてはみずのしたにしずまん<02> われこそ Oracleをつくりしもの<01> わがなこそ<01> Fire Crystalの<01>
;   ちからの みなもとなり....<02> なんぢ わがなをわするべからず<01>
;   わがなは.........<02><02><02><02><02><02>"
;   0x4ba3..0x4d33  (400 bytes)
DATA_mensaje_4ba3:
	defb 020h,020h,020h,020h,0cfh,0b7h,0adh,0b3h,0cah,020h,0bch,0ddh,0c9h,0d5h,0b3h,0bch	; 4ba3      ..... ......
	defb 0cdh,0c9h,0d0h,0c1h,0c5h,0d8h,00dh,00dh,020h,020h,020h,020h,020h,020h,0c5h,0ddh	; 4bb3  ........      ..
	defb 0c1h,0deh,0c9h,0bch,0dah,0ddh,0cah,020h,0b2h,0cfh,0b5h,0dch,0d8h,00dh,00dh,020h	; 4bc3  ....... ....... 
	defb 020h,020h,020h,020h,020h,0c5h,0ddh,0c1h,0deh,0c9h,0c1h,0b4h,0c4h,0d5h,0b3h,0b7h	; 4bd3       ...........
	defb 0c9h,0b1h,0b6h,0bch,0cah,00dh,00dh,020h,020h,020h,020h,020h,020h,0c0h,0c3h,0d7h	; 4be3  .......      ...
	defb 0dah,0c0h,0d8h,00dh,00dh,020h,020h,020h,020h,020h,020h,0dch,0b6h,0deh,0c1h,0b6h	; 4bf3  .....      .....
	defb 0d7h,0a6h,020h,0cbh,0d2h,0c0h,0d9h,00dh,00dh,020h,020h,020h,020h,020h,020h,046h	; 4c03  .. ......      F
	defb 069h,072h,065h,020h,043h,072h,079h,073h,074h,061h,06ch,001h,020h,020h,020h,020h	; 4c13  ire Crystal.    
	defb 020h,020h,0bah,0dah,0a6h,020h,0c5h,0ddh,0c1h,0deh,0c9h,0c3h,0c6h,020h,0b1h,0c0h	; 4c23    ... ....... ..
	defb 0b4h,0ddh,001h,020h,020h,020h,020h,020h,020h,0bah,0c9h,0c1h,0b6h,0d7h,0cah,020h	; 4c33  ...      ...... 
	defb 0d6h,0b7h,0bah,0c4h,0cdh,0c9h,0d3h,0c9h,0c5h,0d8h,001h,020h,020h,020h,020h,020h	; 4c43  ...........     
	defb 020h,0d3h,0bch,0c5h,0ddh,0c1h,0deh,020h,0b1h,0bch,0b7h,0bah,0c4h,0c6h,0dch,0b6h	; 4c53   ...... ........
	defb 0deh,0c1h,0b6h,0d7h,001h,020h,020h,020h,020h,020h,020h,0c2h,0b6h,0b2h,0c0h,0d9h	; 4c63  .....      .....
	defb 0c4h,0b7h,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,002h,020h,020h,020h,020h,020h	; 4c73  ...........     
	defb 020h,0c0h,0deh,0b2h,0c1h,0cah,020h,0ceh,0c9h,0b5h,0c4h,0b6h,0bch,001h,020h,020h	; 4c83   ..... .......  
	defb 020h,020h,020h,020h,0d4h,0b6h,0deh,0c3h,020h,0bdh,0cdh,0deh,0c3h,0cah,0d0h,0bdh	; 4c93      .... .......
	defb 0deh,0c9h,0bch,0c0h,0c6h,0bch,0bdh,0deh,0cfh,0ddh,002h,020h,020h,020h,020h,020h	; 4ca3  ...........     
	defb 020h,0dch,0dah,0bah,0bfh,020h,04fh,072h,061h,063h,06ch,065h,0a6h,0c2h,0b8h,0d8h	; 4cb3   .... Oracle....
	defb 0bch,0d3h,0c9h,001h,020h,020h,020h,020h,020h,020h,0dch,0b6h,0deh,0c5h,0bah,0bfh	; 4cc3  ....      ......
	defb 001h,020h,020h,020h,020h,020h,020h,046h,069h,072h,065h,020h,043h,072h,079h,073h	; 4cd3  .      Fire Crys
	defb 074h,061h,06ch,0c9h,001h,020h,020h,020h,020h,020h,020h,0c1h,0b6h,0d7h,0c9h,020h	; 4ce3  tal..      .... 
	defb 0d0h,0c5h,0d3h,0c4h,0c5h,0d8h,02eh,02eh,02eh,02eh,002h,020h,020h,020h,020h,020h	; 4cf3  ...........     
	defb 020h,0c5h,0ddh,0c1h,0deh,020h,0dch,0b6h,0deh,0c5h,0a6h,0dch,0bdh,0d9h,0cdh,0deh	; 4d03   .... ..........
	defb 0b6h,0d7h,0bdh,0deh,001h,020h,020h,020h,020h,020h,020h,0dch,0b6h,0deh,0c5h,0cah	; 4d13  .....      .....
	defb 02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,002h,002h,002h,002h,002h,002h,000h	; 4d23  ................

; ----------------------------------------------------------------------
; DATOS mensaje_4d33: "- K R A K A T O A -"
;   0x4d33..0x4d4d  (26 bytes)
DATA_mensaje_4d33:
	defb 008h,020h,020h,020h,020h,020h,02dh,020h,04bh,020h,052h,020h,041h,020h,04bh,020h	; 4d33  .     - K R A K 
	defb 041h,020h,054h,020h,04fh,020h,041h,020h,02dh,000h	; 4d43  A T O A -.

; ======================================================================
; CODIGO 0x4d4d..0x527d  (1328 bytes)
; ======================================================================


a_la_cinta_p1:
	di			;4d4d
	push af			;4d4e
	push bc			;4d4f
	push de			;4d50
	push hl			;4d51
	ld a,(0f3e0h)		;4d52
	and 0dfh		;4d55
	ld b,a			;4d57
	ld c,001h		;4d58
	call 00047h		;4d5a   ; BIOS WRTVDP - Writes data in the VDP-register
	call 0013eh		;4d5d   ; BIOS RDVDP - Reads VDP status register
	ld a,007h		;4d60
	call 00096h		;4d62   ; BIOS RDPSG - Reads value from PSG-register
	push af			;4d65
	ld a,007h		;4d66   ; que voces suenan, y cual lleva ruido
	ld e,0bdh		;4d68
	call 00093h		;4d6a   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,002h		;4d6d   ; tono de la voz B, parte fina
	ld e,000h		;4d6f
	call 00093h		;4d71   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,003h		;4d74   ; tono de la voz B, parte gruesa
	ld e,000h		;4d76
	call 00093h		;4d78   ; BIOS WRTPSG - Writes data to PSG-register
	ld hl,08000h		;4d7b
	ld bc,04000h		;4d7e
	di			;4d81
a_la_cinta_p2:
	ld a,(hl)			;4d82
	rrca			;4d83
	rrca			;4d84
	rrca			;4d85
	rrca			;4d86
	and 00fh		;4d87
	ld e,a			;4d89
	ld a,009h		;4d8a   ; volumen de la voz B
	call 00093h		;4d8c   ; BIOS WRTPSG - Writes data to PSG-register
	call a_la_cinta_p4		;4d8f
	inc de			;4d92
	dec de			;4d93
	ld a,b			;4d94
	or c			;4d95
	jp a_la_cinta_p3		;4d96
a_la_cinta_p3:
	ld a,(hl)			;4d99
	nop			;4d9a   ; le da tiempo al chip de video
	nop			;4d9b
	nop			;4d9c
	nop			;4d9d
	and 00fh		;4d9e
	ld e,a			;4da0
	ld a,009h		;4da1   ; volumen de la voz B
	call 00093h		;4da3   ; BIOS WRTPSG - Writes data to PSG-register
	call a_la_cinta_p4		;4da6
	inc hl			;4da9
	dec bc			;4daa
	ld a,b			;4dab
	or c			;4dac
	jp nz,a_la_cinta_p2		;4dad
	pop af			;4db0
	ld e,a			;4db1
	ld a,007h		;4db2   ; que voces suenan, y cual lleva ruido
	call 00093h		;4db4   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,(0f3e0h)		;4db7
	or 020h		;4dba
	ld b,a			;4dbc
	ld c,001h		;4dbd
	call 00047h		;4dbf   ; BIOS WRTVDP - Writes data in the VDP-register
	ld e,000h		;4dc2
	ld a,009h		;4dc4   ; volumen de la voz B
	call 00093h		;4dc6   ; BIOS WRTPSG - Writes data to PSG-register
	pop hl			;4dc9
	pop de			;4dca
	pop bc			;4dcb
	pop af			;4dcc
	ei			;4dcd
	ret			;4dce
a_la_cinta_p4:
	nop			;4dcf   ; le da tiempo al chip de video
	ret			;4dd0

; ----------------------------------------------------------------------
; ===== AZAR Y PELEAS =====
; ----------------------------------------------------------------------
ranura_sin_usar:
	call 00138h		;4dd1   ; BIOS RSLREG - Reads the primary slot register
	rrca			;4dd4
	rrca			;4dd5
	and 003h		;4dd6
	ld d,000h		;4dd8   ; A, en DE
	ld e,a			;4dda
	ld hl,0fcc1h		;4ddb
	add hl,de			;4dde
	bit 7,(hl)		;4ddf
	ret z			;4de1
	ld hl,0fcc5h		;4de2
	add hl,de			;4de5
	ld a,(hl)			;4de6
	and 00ch		;4de7
	or 080h		;4de9
	or e			;4deb
	ret			;4dec

; ----------------------------------------------------------------------
; ===== LOS ENCUENTROS =====
; ----------------------------------------------------------------------
azar_hasta_C:		; A, un azar menor que C
	push de			;4ded
	push hl			;4dee
	push bc			;4def
	call azar		;4df0   ; un byte
	pop bc			;4df3
	push bc			;4df4
	ld e,c			;4df5
	call multiplica		;4df6   ; a por e, en hl
	ld a,h			;4df9
	pop bc			;4dfa
	pop hl			;4dfb
	pop de			;4dfc
	ret			;4dfd
azar_mas_C:		; A, un azar menor que C, mas C
	call azar_hasta_C		;4dfe   ; A, un azar menor que C
	add a,c			;4e01
	ret			;4e02
color_del_marco:		; a, cual
	ld hl,(0f3cbh)		;4e03   ; la tabla de los dibujos de los caracteres
	ld de,00c88h		;4e06
	add hl,de			;4e09
	push hl			;4e0a
	push af			;4e0b
	cp 011h		;4e0c
	jr z,color_del_marco_p1		;4e0e
	ld a,088h		;4e10
	jr color_del_marco_p2		;4e12
color_del_marco_p1:
	ld a,080h		;4e14
color_del_marco_p2:
	ld bc,00008h		;4e16
	call 00056h		;4e19   ; BIOS FILVRM - Fills VRAM with value
	pop af			;4e1c
	pop hl			;4e1d
	ld de,00100h		;4e1e
	add hl,de			;4e21
	ld de,(0e823h)		;4e22   ; de la forma a su color, en la VRAM
	add hl,de			;4e26
	ld b,004h		;4e27   ; 4 veces
color_del_marco_p3:
	push bc			;4e29
	push hl			;4e2a
	push af			;4e2b
	ld bc,00008h		;4e2c
	call 00056h		;4e2f   ; BIOS FILVRM - Fills VRAM with value
	pop af			;4e32
	pop hl			;4e33
	ld de,00100h		;4e34
	add hl,de			;4e37
	pop bc			;4e38
	djnz color_del_marco_p3		;4e39
	ld bc,00004h		;4e3b
	call 00056h		;4e3e   ; BIOS FILVRM - Fills VRAM with value
	ret			;4e41
alguien_espera:
	ld c,064h		;4e42   ; cien
	call azar_hasta_C		;4e44   ; A, un azar menor que C
	cp 028h		;4e47   ; cuarenta de cada cien, bicho
	jp nc,no_hay_nadie		;4e49
viene_un_bicho:
	xor a			;4e4c   ; sin hechizos a medias
	ld (0e846h),a		;4e4d   ; de que lado han echado Doubler: menos de 6, los tuyos
	ld hl,(0f3cdh)		;4e50   ; la tabla de los sprites
	ld de,00028h		;4e53
	add hl,de			;4e56
	ld a,0d0h		;4e57
	call 0004dh		;4e59   ; BIOS WRTVRM - Writes data in VRAM
	ld hl,(0f3cfh)		;4e5c   ; los dibujos de los sprites
	ld de,00050h		;4e5f
	add hl,de			;4e62
	ld de,05fbbh		;4e63
	ex de,hl			;4e66
	ld bc,00060h		;4e67
	call 0005ch		;4e6a   ; BIOS LDIRVM - Block transfers to VRAM from memory
	xor a			;4e6d   ; a cero
	ld (0e848h),a		;4e6e   ; cuantos han muerto
	call dos_golpes		;4e71   ; dos ruidos
	call borra_lo_de_abajo		;4e74   ; limpia el texto y los mensajes
	ld hl,06a44h		;4e77   ; "¡¡Algo se acerca!!"
	call escribe_un_mensaje		;4e7a   ; el primer byte es la fila
	ld a,011h		;4e7d   ; el marco, negro
	call color_del_marco		;4e7f   ; a, cual
	call espera_de_lectura		;4e82   ; mas larga cuanto mas alto el numero
	call borra_lo_de_abajo		;4e85   ; limpia el texto y los mensajes
	ld c,065h		;4e88   ; del 0 al 100
	call azar_hasta_C		;4e8a   ; A, un azar menor que C
	ld c,a			;4e8d
	ld d,000h		;4e8e
	ld b,00bh		;4e90   ; doce puestos por piso
viene_un_bicho_p1:
	ld a,00bh		;4e92
	sub b			;4e94
	ld e,a			;4e95
	call cuanto_sale		;4e96   ; cuantas veces de cada cien sale
	add a,d			;4e99   ; con las de las clases anteriores
	ld d,a			;4e9a
	cp c			;4e9b
	jr nc,cual_sale		;4e9c
	djnz viene_un_bicho_p1		;4e9e
cual_sale:
	ld a,00bh		;4ea0
	sub b			;4ea2
	ld e,a			;4ea3
cuantos_vienen:
	call que_bicho_es		;4ea4   ; la de ese puesto
	ld (0e8b7h),a		;4ea7   ; que bicho es; 0, gente
	or a			;4eaa   ; gente
	jp z,viene_gente		;4eab
	call cuantos_mas		;4eae   ; de cuantos en cuantos van
	ld c,a			;4eb1   ; lo que ha salido, de cien
	inc c			;4eb2
	call azar_mas_C		;4eb3   ; A, un azar menor que C, mas C
monta_el_grupo:
	ld (0e8b5h),a		;4eb6   ; cuantos son ellos
	cp 006h		;4eb9   ; solo caben cinco a la vista
	jr c,bicho_a_la_vista		;4ebb
	ld a,005h		;4ebd
bicho_a_la_vista:
	ld (0e8b6h),a		;4ebf   ; cuantos de ellos se ven
	ld a,(0e8b7h)		;4ec2   ; que bicho es; 0, gente
	push af			;4ec5
	ld hl,(0ec8ah)		;4ec6   ; hasta que paso dura la luz
	ld a,h			;4ec9
	or l			;4eca   ; con el farol se les ve
	jr z,dibuja_al_bicho		;4ecb
	ld de,(0ec86h)		;4ecd   ; los pasos dados
	or a			;4ed1   ; sin acarreo, para restar
	sbc hl,de		;4ed2   ; hay luz
	jr nc,dibuja_al_bicho		;4ed4
	ld a,028h		;4ed6   ; a oscuras, solo los ojos: el bicho 40
	ld (0e8b7h),a		;4ed8   ; que bicho es; 0, gente
dibuja_al_bicho:
	call nombre_del_bicho		;4edb   ; su nombre
	pop af			;4ede
	ld (0e8b7h),a		;4edf   ; que bicho es; 0, gente
	ld a,(0e8b5h)		;4ee2   ; cuantos son ellos
	ld b,a			;4ee5
nombra_a_uno:
	push bc			;4ee6
	ld a,(0e8b5h)		;4ee7   ; cuantos son ellos
	add a,006h		;4eea
	sub b			;4eec   ; las fichas de ellos empiezan en la seis
	call ficha_de		;4eed   ; IX, los datos del numero A
	ld hl,(0e8a6h)		;4ef0   ; el nombre del bicho
nombra_a_uno_p1:
	ld a,(hl)			;4ef3
	or a			;4ef4
	jr z,nombra_a_uno_p2		;4ef5
	ld (ix+000h),a		;4ef7   ; su nombre
	inc ix		;4efa
	inc hl			;4efc
	jr nombra_a_uno_p1		;4efd
nombra_a_uno_p2:
	ld (ix+000h),020h		;4eff   ; su nombre
	pop bc			;4f03
	ld a,(0e8b5h)		;4f04   ; cuantos son ellos
	cp 001h		;4f07
	jr z,nombra_a_uno_p3		;4f09
	add a,041h		;4f0b   ; A, B, C...
	sub b			;4f0d
	inc ix		;4f0e
	ld (ix+000h),a		;4f10   ; su nombre
nombra_a_uno_p3:
	inc ix		;4f13
	ld (ix+000h),000h		;4f15   ; su nombre
	djnz nombra_a_uno		;4f19
	ld hl,00000h		;4f1b
	ld (0e849h),hl		;4f1e   ; la vida de todos ellos, al empezar
	ld a,(0e8b5h)		;4f21   ; cuantos son ellos
	ld b,a			;4f24
uno_de_ellos:
	push bc			;4f25
	ld a,(0e8b5h)		;4f26   ; cuantos son ellos
	add a,006h		;4f29
	sub b			;4f2b   ; las fichas de ellos empiezan en la seis
	call ficha_de		;4f2c   ; IX, los datos del numero A
	ld a,006h		;4f2f   ; lo que se escapa
	call dato_del_bicho		;4f31   ; el numero A de los siete
	ld (0eca0h),a		;4f34   ; lo que se escapa el bicho
	ld a,005h		;4f37   ; su magia
	call dato_del_bicho		;4f39   ; el numero A de los siete
	ld c,a			;4f3c
	call azar_mas_C		;4f3d   ; A, un azar menor que C, mas C
	ld (ix+02dh),a		;4f40   ; su magia, entera
	ld (ix+02ch),a		;4f43   ; su magia
	ld a,000h		;4f46   ; su vida, a dados
	call dato_del_bicho		;4f48   ; el numero A de los siete
	ld (0ec9ah),a		;4f4b   ; que pasa al acabar el asalto; o lo que tira para la vida
	ld c,a			;4f4e
	call azar_mas_C		;4f4f   ; A, un azar menor que C, mas C
	inc a			;4f52
	add a,a			;4f53   ; por 2
	ld (ix+00dh),a		;4f54   ; su vida, entera
	ld (ix+00ch),a		;4f57   ; su vida
	ld e,a			;4f5a
	ld d,000h		;4f5b
	ld hl,(0e849h)		;4f5d   ; la vida de todos ellos, al empezar
	add hl,de			;4f60
	ld (0e849h),hl		;4f61   ; la vida de todos ellos, al empezar
	ld a,001h		;4f64   ; su destreza
	call dato_del_bicho		;4f66   ; el numero A de los siete
	ld c,a			;4f69
	call azar_mas_C		;4f6a   ; A, un azar menor que C, mas C
	inc a			;4f6d
	add a,a			;4f6e   ; por 2
	ld (ix+00eh),a		;4f6f   ; su destreza
	ld a,002h		;4f72   ; su fuerza
	call dato_del_bicho		;4f74   ; el numero A de los siete
	ld c,a			;4f77
	call azar_mas_C		;4f78   ; A, un azar menor que C, mas C
	inc a			;4f7b
	add a,a			;4f7c   ; por 2
	ld (ix+00fh),a		;4f7d   ; su fuerza
	ld a,003h		;4f80   ; su arma
	call dato_del_bicho		;4f82   ; el numero A de los siete
	ld (ix+010h),a		;4f85   ; su arma; FFh, es el genio
	ld a,004h		;4f88   ; su defensa
	call dato_del_bicho		;4f8a   ; el numero A de los siete
	ld (ix+011h),a		;4f8d   ; su defensa
	ld a,008h		;4f90   ; cuantos hechizos sabe
	call dato_del_bicho		;4f92   ; el numero A de los siete
	ld (0eca2h),a		;4f95   ; cuantos hechizos sabe el bicho
	ld a,009h		;4f98   ; a que es flojo
	call dato_del_bicho		;4f9a   ; el numero A de los siete
	ld (0eca3h),a		;4f9d   ; contra que amuletos es flojo, primera mitad; 80h, los hechizos lo curan
	ld a,00ah		;4fa0   ; la segunda mitad
	call dato_del_bicho		;4fa2   ; el numero A de los siete
	ld (0eca4h),a		;4fa5   ; contra que amuletos es flojo, segunda mitad
	pop bc			;4fa8
	dec b			;4fa9
	jp nz,uno_de_ellos		;4faa
	ld hl,(0e849h)		;4fad   ; la vida de todos ellos, al empezar
	ld (0e84bh),hl		;4fb0   ; la vida que les queda
	ld hl,(0ec8ah)		;4fb3   ; hasta que paso dura la luz
	ld a,h			;4fb6
	or l			;4fb7
	jr z,empieza_la_pelea		;4fb8   ; los mide y los dibuja
	ld de,(0ec86h)		;4fba   ; los pasos dados
	or a			;4fbe   ; sin acarreo, para restar
	sbc hl,de		;4fbf
	jr nc,empieza_la_pelea		;4fc1   ; los mide y los dibuja
	ld a,028h		;4fc3
	ld (0e8b7h),a		;4fc5   ; que bicho es; 0, gente
empieza_la_pelea:
	call pinta_a_los_enemigos		;4fc8
	ld hl,00000h		;4fcb
	ld (0e84dh),hl		;4fce   ; la vida de los tuyos
	ld a,(0e8b4h)		;4fd1   ; cuantos son en el grupo
	ld b,a			;4fd4
suma_la_vida_de_los_tuyos:
	push bc			;4fd5
	ld a,(0e8b4h)		;4fd6   ; cuantos son en el grupo
	inc a			;4fd9
	sub b			;4fda   ; del primero al ultimo
	call ficha_de		;4fdb   ; IX, los datos del numero A
	ld e,(ix+00ch)		;4fde   ; su vida
	ld d,000h		;4fe1
	ld hl,(0e84dh)		;4fe3   ; la vida de los tuyos
	add hl,de			;4fe6
	ld (0e84dh),hl		;4fe7   ; la vida de los tuyos
	pop bc			;4fea
	djnz suma_la_vida_de_los_tuyos		;4feb
	ld a,001h		;4fed
	ld (0e841h),a		;4fef   ; 1, hay pelea
no_hay_nadie:
	ret			;4ff2
viene_gente:
	ld a,00ah		;4ff3   ; como tiran los dados
	ld (0ec9ah),a		;4ff5   ; que pasa al acabar el asalto; o lo que tira para la vida
	call azar		;4ff8   ; un byte
	and 002h		;4ffb   ; la mitad, de buenas
	ld (0e851h),a		;4ffd   ; cuantos son ellos
	xor a			;5000   ; a cero
	ld (0e8b5h),a		;5001   ; cuantos son ellos
	ld a,00ah		;5004
	ld (0eca0h),a		;5006   ; lo que se escapa el bicho
	ld a,003h		;5009
	ld (0eca1h),a		;500b   ; lo que deja: 1, piedras; 2, amuletos
	ld hl,00001h		;500e
	ld (0eca3h),hl		;5011   ; contra que amuletos es flojo, primera mitad; 80h, los hechizos lo curan
	ld a,(0e851h)		;5014   ; cuantos son ellos
	or a			;5017
	jr z,cuantos_son		;5018
	ld e,005h		;501a   ; cinco de cada cien por piso
	ld a,(0e830h)		;501c   ; el piso: 0 la ciudad, 1 a 5 bajo tierra, 6 los colores, 7 la torre
	call multiplica		;501f   ; a por e, en hl
	push hl			;5022
	ld c,064h		;5023   ; del 0 al 99
	call azar_hasta_C		;5025   ; A, un azar menor que C
	pop hl			;5028
	cp l			;5029   ; son vosotros mismos
	jp c,vosotros_mismos		;502a
cuantos_son:
	ld b,001h		;502d
uno_mas:
	push bc			;502f
	call azar		;5030   ; un byte
	pop bc			;5033
	and 002h		;5034   ; la mitad de las veces, otro
	jr z,como_mucho_cinco		;5036
	inc b			;5038
	jr uno_mas		;5039
como_mucho_cinco:
	ld a,b			;503b
	cp 005h		;503c
	jr c,son_tantos		;503e
	call azar		;5040   ; un byte
	and 002h		;5043
	inc a			;5045
	inc a			;5046
son_tantos:
	ld (0e8b5h),a		;5047   ; cuantos son ellos
	ld b,a			;504a
una_persona:
	push bc			;504b
	ld a,(0e8b5h)		;504c   ; cuantos son ellos
	add a,006h		;504f
	sub b			;5051   ; las fichas de ellos empiezan en la seis
	call ficha_de		;5052   ; IX, los datos del numero A
	ld a,001h		;5055   ; guerrero
	ld (0e8b2h),a		;5057   ; cual se dibuja, o en que fila esta la flecha
	ld c,003h		;505a   ; uno de cada tres, mago
	call azar_hasta_C		;505c   ; A, un azar menor que C
	or a			;505f
	jr nz,su_nombre		;5060
	xor a			;5062   ; a cero
	ld (0e8b2h),a		;5063   ; cual se dibuja, o en que fila esta la flecha
su_nombre:
	push ix		;5066
	pop hl			;5068
	ld b,039h		;5069   ; 57 veces
borra_el_de_antes:
	ld (hl),000h		;506b
	inc hl			;506d
	djnz borra_el_de_antes		;506e
	call inventa_un_nombre		;5070   ; se lo inventa

; ----------------------------------------------------------------------
; ===== LA PELEA =====
; ----------------------------------------------------------------------
pelea_b:		; Attack, Run o Talk
	ld a,(0e830h)		;5073   ; el piso: 0 la ciudad, 1 a 5 bajo tierra, 6 los colores, 7 la torre
	ld b,a			;5076
	ld a,(0e851h)		;5077   ; cuantos son ellos
	add a,b			;507a   ; su nivel, segun el piso
	ld (0e8b3h),a		;507b   ; el color de la barra, o en que columna esta la flecha
	ld a,(0e8b2h)		;507e   ; cual se dibuja, o en que fila esta la flecha
	or a			;5081
	jr z,su_nivel		;5082
	ld a,(0e830h)		;5084   ; el piso: 0 la ciudad, 1 a 5 bajo tierra, 6 los colores, 7 la torre
	inc a			;5087   ; los magos, menos
	ld b,a			;5088
	ld a,008h		;5089
	sub b			;508b
	srl a		;508c   ; entre 2
	ld b,a			;508e
	ld a,(0e8b3h)		;508f   ; el color de la barra, o en que columna esta la flecha
	add a,b			;5092
	ld (0e8b3h),a		;5093   ; el color de la barra, o en que columna esta la flecha
su_nivel:
	ld c,003h		;5096   ; algo al azar
	call azar_hasta_C		;5098   ; A, un azar menor que C
	ld b,a			;509b
	ld a,(0e8b3h)		;509c   ; el color de la barra, o en que columna esta la flecha
	add a,b			;509f
	ld (0e8b3h),a		;50a0   ; el color de la barra, o en que columna esta la flecha
	ld b,a			;50a3
	inc b			;50a4
	inc b			;50a5
	ld a,(0e8b2h)		;50a6   ; cual se dibuja, o en que fila esta la flecha
	sla a		;50a9
	sla a		;50ab
	add a,004h		;50ad   ; la vida, a tantos dados
	ld c,a			;50af
	push bc			;50b0
	call suma_de_azares		;50b1   ; B veces un azar hasta C
	add a,004h		;50b4
	ld (ix+00dh),a		;50b6   ; su vida, entera
	ld (ix+00ch),a		;50b9   ; su vida
	pop bc			;50bc
	push bc			;50bd
	call suma_de_azares		;50be   ; B veces un azar hasta C
	ld (ix+00eh),a		;50c1   ; su destreza
	pop bc			;50c4
	ld a,(0e8b2h)		;50c5   ; cual se dibuja, o en que fila esta la flecha
	sla a		;50c8
	add a,002h		;50ca
	call suma_de_azares		;50cc   ; B veces un azar hasta C
	ld (ix+00fh),a		;50cf   ; su fuerza
	ld c,013h		;50d2   ; cualquier peinado
	call azar_hasta_C		;50d4   ; A, un azar menor que C
	ld (ix+012h),a		;50d7   ; su cabeza
	ld (ix+015h),a		;50da   ; su casco
	ld c,023h		;50dd   ; cualquier karma
	call azar_mas_C		;50df   ; A, un azar menor que C, mas C
	ld (ix+028h),a		;50e2   ; su karma
	ld c,032h		;50e5   ; su dinero, por el nivel
	call azar_hasta_C		;50e7   ; A, un azar menor que C
	ld e,a			;50ea
	ld a,(0e8b3h)		;50eb   ; el color de la barra, o en que columna esta la flecha
	call multiplica		;50ee   ; a por e, en hl
	push hl			;50f1
	ld c,03ch		;50f2   ; y algo mas
	call azar_hasta_C		;50f4   ; A, un azar menor que C
	pop hl			;50f7
	ld e,a			;50f8
	ld d,000h		;50f9
	add hl,de			;50fb
	ld (ix+020h),l		;50fc   ; su dinero, byte bajo
	ld (ix+021h),h		;50ff   ; su dinero, byte alto
	ld c,009h		;5102   ; cualquier ropa
	call azar_hasta_C		;5104   ; A, un azar menor que C
	ld (ix+013h),a		;5107   ; su ropa
	ld a,(0e8b2h)		;510a   ; cual se dibuja, o en que fila esta la flecha
	or a			;510d   ; es guerrero
	jp nz,es_guerrero		;510e
	xor a			;5111
	ld (ix+016h),a		;5112   ; su armadura
	ld a,(0e830h)		;5115   ; el piso: 0 la ciudad, 1 a 5 bajo tierra, 6 los colores, 7 la torre
	inc a			;5118
	ld b,a			;5119
	ld c,008h		;511a   ; su magia, a dados de ocho
	call suma_de_azares		;511c   ; B veces un azar hasta C
	push af			;511f
	sla a		;5120
	ld (ix+02dh),a		;5122   ; su magia, entera
	ld a,(0e8b3h)		;5125   ; el color de la barra, o en que columna esta la flecha
	cp 008h		;5128   ; hasta nivel siete
	jr c,es_mago		;512a
	ld a,007h		;512c
es_mago:
	ld (ix+02bh),a		;512e   ; su nivel de mago: 0, es guerrero
	ld c,096h		;5131   ; del 0 al 149
	call azar_hasta_C		;5133   ; A, un azar menor que C
	ld (ix+029h),a		;5136   ; su experiencia de mago
	call azar		;5139   ; un byte
	and 002h		;513c   ; a la mitad ya le falta algo
	jr z,magia_entera		;513e
	pop af			;5140
	ld b,a			;5141
	ld a,(ix+02dh)		;5142   ; su magia, entera
	sub b			;5145
	ld (ix+02ch),a		;5146   ; su magia
	jr magia_entera_p1		;5149
magia_entera:
	pop af			;514b
	ld a,(ix+02dh)		;514c   ; su magia, entera
	ld (ix+02ch),a		;514f   ; su magia
magia_entera_p1:
	jp el_siguiente_2		;5152
es_guerrero:
	ld c,005h		;5155   ; cualquier armadura
	call azar_hasta_C		;5157   ; A, un azar menor que C
	inc a			;515a
	ld (ix+016h),a		;515b   ; su armadura
	call azar		;515e   ; un byte
	and 003h		;5161   ; cualquier escudo
	ld (ix+014h),a		;5163   ; su escudo
	ld c,00ah		;5166   ; cualquier arma
	call azar_hasta_C		;5168   ; A, un azar menor que C
	ld (ix+010h),a		;516b   ; su arma; FFh, es el genio
	cp 006h		;516e   ; estas son de dos manos
	jr z,sin_escudo		;5170
	cp 008h		;5172   ; mandoble
	jr z,sin_escudo		;5174
	cp 009h		;5176   ; o hacha: sin escudo
	jr z,sin_escudo		;5178
	jr su_casco		;517a
sin_escudo:
	xor a			;517c
	ld (ix+014h),a		;517d   ; su escudo
su_casco:
	call azar		;5180   ; un byte
	and 003h		;5183
	add a,014h		;5185
	ld (ix+015h),a		;5187   ; su casco
	ld a,(0e8b3h)		;518a   ; el color de la barra, o en que columna esta la flecha
	ld (ix+01bh),a		;518d   ; su nivel de guerrero
	ld c,096h		;5190   ; algo de experiencia
	call azar_hasta_C		;5192   ; A, un azar menor que C
	ld (ix+01ch),a		;5195   ; su experiencia
	ld a,(ix+015h)		;5198   ; su casco
	sub 014h		;519b
	srl a		;519d   ; entre 2
	inc a			;519f
	ld b,(ix+016h)		;51a0   ; su armadura
	add a,b			;51a3   ; la armadura
	ld b,(ix+014h)		;51a4   ; su escudo
	add a,b			;51a7   ; y el escudo
	ld (ix+011h),a		;51a8   ; su defensa
el_siguiente_2:
	pop bc			;51ab
	dec b			;51ac
	jp nz,una_persona		;51ad
la_vida_de_todos:
	ld hl,00000h		;51b0
	ld a,(0e8b5h)		;51b3   ; cuantos son ellos
	ld (0e8b6h),a		;51b6   ; cuantos de ellos se ven
	ld b,a			;51b9
suma_la_de_uno:
	push bc			;51ba
	push hl			;51bb
	ld a,(0e8b5h)		;51bc   ; cuantos son ellos
	add a,006h		;51bf
	sub b			;51c1   ; las fichas de ellos empiezan en la seis
	call ficha_de		;51c2   ; IX, los datos del numero A
	ld e,(ix+00dh)		;51c5   ; su vida, entera
	ld d,000h		;51c8
	pop hl			;51ca
	add hl,de			;51cb
	pop bc			;51cc
	djnz suma_la_de_uno		;51cd
	ld (0e849h),hl		;51cf   ; la vida de todos ellos, al empezar
	ld (0e84bh),hl		;51d2   ; la vida que les queda
	ld a,001h		;51d5
	ld (0e841h),a		;51d7   ; 1, hay pelea
	jp empieza_la_pelea		;51da   ; los mide y los dibuja
vosotros_mismos:
	ld a,(0e8b4h)		;51dd   ; cuantos son en el grupo
	ld (0e8b5h),a		;51e0   ; cuantos son ellos
	ld b,a			;51e3
copia_a_uno:
	push bc			;51e4
	ld a,(0e8b4h)		;51e5   ; cuantos son en el grupo
	inc a			;51e8
	sub b			;51e9   ; del primero al ultimo
	push af			;51ea
	call ficha_de		;51eb   ; IX, los datos del numero A
	pop af			;51ee
	push ix		;51ef
	add a,005h		;51f1
	call ficha_de		;51f3   ; IX, los datos del numero A
	push ix		;51f6
	pop de			;51f8
	pop hl			;51f9
	ld bc,00039h		;51fa   ; su ficha entera
	ldir		;51fd   ; 57 bytes
	ld (ix+031h),000h		;51ff   ; sin lo que lleva encendido
	pop bc			;5203
	djnz copia_a_uno		;5204
	xor a			;5206
	ld (0eca0h),a		;5207   ; lo que se escapa el bicho
	jr la_vida_de_todos		;520a
sin_usar_12:
	ld e,00ch		;520c   ; por doce
	call multiplica		;520e   ; a por e, en hl
	ld a,00ah		;5211   ; entre diez
	call divide		;5213   ; hl entre a: en c, lo que toca; en a, lo que sobra
	ld a,c			;5216
	ret			;5217
inventa_un_nombre:		; de dos a cuatro silabas
	ld hl,0e8b9h		;5218   ; una ficha suelta: la que se hace, se carga o se guarda
	ld c,003h		;521b   ; una de cada tres, acabado en "son"
	call azar_hasta_C		;521d   ; A, un azar menor que C
	add a,002h		;5220
	ld b,a			;5222
otra_silaba:
	call una_consonante		;5223   ; una de veintiuna
	call una_vocal		;5226   ; a, i, u, e, o
	djnz otra_silaba		;5229
	ld c,003h		;522b   ; del 0 al 2
	call azar_hasta_C		;522d   ; A, un azar menor que C
	cp 001h		;5230
	call z,que_no_acabe_en_falso		;5232
	xor a			;5235
	ld (hl),a			;5236
	push ix		;5237
	ld hl,0e8b9h		;5239   ; una ficha suelta: la que se hace, se carga o se guarda
	ld a,(hl)			;523c   ; una ficha suelta: la que se hace, se carga o se guarda
	sub 020h		;523d   ; la primera, mayuscula
	ld (ix+000h),a		;523f   ; su nombre
	inc hl			;5242
	inc ix		;5243
otra_silaba_p1:
	ld a,(hl)			;5245
	ld (ix+000h),a		;5246   ; su nombre
	inc hl			;5249
	inc ix		;524a
	or a			;524c
	jr nz,otra_silaba_p1		;524d
	pop ix		;524f
	ret			;5251
que_no_acabe_en_falso:
	push hl			;5252
	ld de,0e8b9h		;5253   ; una ficha suelta: la que se hace, se carga o se guarda
	or a			;5256   ; sin acarreo, para restar
	sbc hl,de		;5257
	ld a,l			;5259
	cp 006h		;525a   ; un nombre demasiado corto
	jr c,que_no_acabe_en_falso_p1		;525c
	ld hl,0e8b9h		;525e   ; una ficha suelta: la que se hace, se carga o se guarda
	ld (hl),06dh		;5261   ; pues mac
	inc hl			;5263
	ld (hl),061h		;5264
	inc hl			;5266
	ld (hl),063h		;5267
que_no_acabe_en_falso_p1:
	pop hl			;5269
	ret			;526a
una_vocal:		; a, i, u, e, o
	push hl			;526b
	ld c,005h		;526c   ; del 0 al 4
	call azar_hasta_C		;526e   ; A, un azar menor que C
	ld e,a			;5271
	ld d,000h		;5272
	ld hl,0527dh		;5274   ; "aiueo"
	add hl,de			;5277   ; el que toca
	ld a,(hl)			;5278
	pop hl			;5279
	ld (hl),a			;527a
	inc hl			;527b
	ret			;527c

; ----------------------------------------------------------------------
; DATOS mensaje_527d: "aiueo"
;   0x527d..0x5283  (6 bytes)
DATA_mensaje_527d:
	defb 061h,069h,075h,065h,06fh,000h	; 527d

; ======================================================================
; CODIGO 0x5283..0x5295  (18 bytes)
; ======================================================================


una_consonante:		; una de veintiuna
	push hl			;5283
	ld c,015h		;5284   ; del 0 al 20
	call azar_hasta_C		;5286   ; A, un azar menor que C
	ld e,a			;5289
	ld d,000h		;528a
	ld hl,05295h		;528c
	add hl,de			;528f   ; el que toca
	ld a,(hl)			;5290
	pop hl			;5291
	ld (hl),a			;5292
	inc hl			;5293
	ret			;5294

; ----------------------------------------------------------------------
; DATOS consonantes: Para inventar nombres
;   0x5295..0x52aa  (21 bytes)
DATA_consonantes:
	defb 071h,077h,072h,074h,079h,070h,073h,064h,066h,067h,068h,06ah,06bh,06ch,07ah,078h	; 5295  qwrtypsdfghjklzx
	defb 063h,076h,062h,06eh,06dh	; 52a5

; ======================================================================
; CODIGO 0x52aa..0x53de  (308 bytes)
; ======================================================================


suma_de_azares:		; B veces un azar hasta C
	ld d,000h		;52aa
suma_de_azares_p1:
	call azar_hasta_C		;52ac   ; A, un azar menor que C
	add a,d			;52af
	ld d,a			;52b0
	djnz suma_de_azares_p1		;52b1
	ret			;52b3
dos_golpes:		; dos ruidos
	push af			;52b4
	push bc			;52b5
	push de			;52b6
	push hl			;52b7
	call un_golpe		;52b8   ; el ruido
	ld hl,00b00h		;52bb
dos_golpes_p1:
	dec hl			;52be
	ld a,h			;52bf
	or l			;52c0
	jr nz,dos_golpes_p1		;52c1
	call un_golpe		;52c3   ; el ruido
	pop hl			;52c6
	pop de			;52c7
	pop bc			;52c8
	pop af			;52c9
	ret			;52ca
un_golpe:		; el ruido
	ld a,000h		;52cb   ; tono de la voz A, parte fina
	ld e,055h		;52cd
	call 00093h		;52cf   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,001h		;52d2   ; tono de la voz A, parte gruesa
	ld e,000h		;52d4
	call 00093h		;52d6   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,007h		;52d9   ; que voces suenan, y cual lleva ruido
	ld e,0beh		;52db
	call 00093h		;52dd   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,008h		;52e0   ; volumen de la voz A
	ld e,007h		;52e2
	call 00093h		;52e4   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,00dh		;52e7   ; forma de la envolvente
	ld e,00ah		;52e9
	call 00093h		;52eb   ; BIOS WRTPSG - Writes data to PSG-register
	ld hl,00900h		;52ee
un_golpe_p1:
	dec hl			;52f1
	ld a,l			;52f2
	or h			;52f3
	jr nz,un_golpe_p1		;52f4
	ld a,007h		;52f6   ; que voces suenan, y cual lleva ruido
	ld e,0bfh		;52f8
	call 00093h		;52fa   ; BIOS WRTPSG - Writes data to PSG-register
	ret			;52fd
pelea:
	ld a,(0e8b4h)		;52fe   ; cuantos son en el grupo
	ld b,a			;5301
sin_hechizo_aun:
	push bc			;5302
	ld a,b			;5303
	call ficha_de		;5304   ; IX, los datos del numero A
	ld (ix+02eh),000h		;5307   ; que hechizo echa
	pop bc			;530b
	djnz sin_hechizo_aun		;530c
	ld a,(0e8b4h)		;530e   ; cuantos son en el grupo
	ld b,a			;5311
	ld a,(0e8b5h)		;5312   ; cuantos son ellos
	add a,b			;5315
	ld (0e84fh),a		;5316   ; cuantos son entre todos
	ld a,(0e8b5h)		;5319   ; cuantos son ellos
	add a,005h		;531c
	ld (0e852h),a		;531e   ; cuantos son ellos, mas cinco
	xor a			;5321   ; a cero
	ld (0e853h),a		;5322   ; 1, los tuyos no pegan en este asalto
que_haceis:
	call borra_los_mensajes		;5325   ; cinco filas
	ld hl,069ech		;5328   ; el menu
	call escribe_un_mensaje		;532b   ; el primer byte es la fila
	ld a,(0e8b4h)		;532e   ; cuantos son en el grupo
	ld b,a			;5331
lleva_lampara:
	push bc			;5332
	ld a,b			;5333
	call ficha_de		;5334   ; IX, los datos del numero A
	pop bc			;5337
	ld a,(ix+031h)		;5338   ; 1 y 2, la lampara; 4, rubi; 8, zafiro; 10h, es un clon
	and 003h		;533b   ; alguno
	jr z,no_lleva		;533d
	ld hl,06a2bh		;533f   ; "[L] Lamp"
	call escribe_un_mensaje		;5342   ; el primer byte es la fila
	jr tecla_de_la_pelea		;5345
no_lleva:
	djnz lleva_lampara		;5347
tecla_de_la_pelea:
	call 00156h		;5349   ; BIOS KILBUF - Clears keyboard buffer
	call 0009fh		;534c   ; BIOS CHGET - One character input (waiting)
	cp 041h		;534f   ; A: atacar
	jp z,asalto		;5351
	cp 061h		;5354   ; ¿"a"?
	jp z,asalto		;5356
	cp 054h		;5359   ; T: hablar
	jp z,hablad		;535b
	cp 074h		;535e   ; ¿"t"?
	jp z,hablad		;5360
	cp 052h		;5363   ; R: huir
	jp z,huye		;5365
	cp 072h		;5368   ; ¿"r"?
	jp z,huye		;536a
	cp 073h		;536d   ; S: un hechizo
	jp z,echa_un_hechizo		;536f
	cp 053h		;5372
	jp z,echa_un_hechizo		;5374
	cp 06ch		;5377   ; L: la lampara
	jp z,enciende_la_lampara		;5379
	cp 04ch		;537c
	jp z,enciende_la_lampara		;537e
	jr tecla_de_la_pelea		;5381
enciende_la_lampara:
	ld a,(0e847h)		;5383   ; quien lleva la lampara encendida; en el pueblo, lo que llevan los bichos
	or a			;5386   ; ya lo esta
	jr nz,tecla_de_la_pelea		;5387
	ld a,(0e8b4h)		;5389   ; cuantos son en el grupo
quien_la_lleva:
	push af			;538c
	call ficha_de		;538d   ; IX, los datos del numero A
	ld a,(ix+031h)		;5390   ; 1 y 2, la lampara; 4, rubi; 8, zafiro; 10h, es un clon
	and 003h		;5393   ; este
	jr nz,sale_el_genio		;5395
	pop af			;5397
	dec a			;5398
	jr nz,quien_la_lleva		;5399
	jr que_haceis		;539b
sale_el_genio:
	pop af			;539d
	ld (0ec98h),a		;539e   ; en que puesto va el genio
	ld (0e847h),a		;53a1   ; quien lleva la lampara encendida; en el pueblo, lo que llevan los bichos
	push ix		;53a4
	pop hl			;53a6
	xor a			;53a7
	call ficha_de		;53a8   ; IX, los datos del numero A
	push ix		;53ab
	pop de			;53ad
	ld bc,00039h		;53ae   ; guarda al que la lleva
	ldir		;53b1   ; 57 bytes
	ld a,(0ec98h)		;53b3   ; en que puesto va el genio
	call ficha_de		;53b6   ; IX, los datos del numero A
	push ix		;53b9
	pop de			;53bb
	ld hl,053deh		;53bc   ; Genie
	ld bc,00006h		;53bf
	ldir		;53c2   ; 6 bytes
	ld a,0ffh		;53c4   ; el arma mas grande
	ld (ix+010h),a		;53c6   ; su arma; FFh, es el genio
	ld (ix+00eh),a		;53c9   ; su destreza
	ld (ix+00dh),a		;53cc   ; su vida, entera
	ld (ix+00ch),a		;53cf   ; su vida
	ld (ix+011h),a		;53d2   ; su defensa
	call borra_los_nombres		;53d5   ; las diez filas de los nombres
	call dibuja_los_nombres		;53d8
	jp que_haceis		;53db

; ----------------------------------------------------------------------
; DATOS mensaje_53de: "Genie"
;   0x53de..0x53e4  (6 bytes)
DATA_mensaje_53de:
	defb 047h,065h,06eh,069h,065h,000h	; 53de

; ======================================================================
; CODIGO 0x53e4..0x53f1  (13 bytes)
; ======================================================================


se_rompe_la_lampara:
	call borra_los_mensajes		;53e4   ; cinco filas
	ld hl,053f1h		;53e7   ; "¡¡La lámpara se ha roto!!"
	call escribe_un_mensaje		;53ea   ; el primer byte es la fila
	call espera_de_lectura		;53ed   ; mas larga cuanto mas alto el numero
	ret			;53f0

; ----------------------------------------------------------------------
; DATOS mensaje_53f1: "lampが こわれてしまった!!"
;   0x53f1..0x5406  (21 bytes)
DATA_mensaje_53f1:
	defb 014h,020h,020h,06ch,061h,06dh,070h,0b6h,0deh,020h,0bah,0dch,0dah,0c3h,0bch,0cfh	; 53f1  .  lamp.. ......
	defb 0afh,0c0h,021h,021h,000h	; 5401

; ======================================================================
; CODIGO 0x5406..0x54db  (213 bytes)
; ======================================================================


echa_un_hechizo:
	ld a,(0e8b4h)		;5406   ; cuantos son en el grupo
	ld b,a			;5409
hay_algun_mago:
	push bc			;540a
	ld a,b			;540b
	call ficha_de		;540c   ; IX, los datos del numero A
	pop bc			;540f
	ld a,(ix+02bh)		;5410   ; su nivel de mago: 0, es guerrero
	or a			;5413
	jr nz,quien_lo_echa		;5414
	djnz hay_algun_mago		;5416
	jp tecla_de_la_pelea		;5418
quien_lo_echa:
	call borra_los_mensajes		;541b   ; cinco filas
	ld hl,055d0h		;541e   ; "¿Quién echa el hechizo?"
	call escribe_un_mensaje		;5421   ; el primer byte es la fila
escoge_el_mago:
	call lista_de_enemigos		;5424   ; uno por linea
	or a			;5427
	jr z,nadie_mas		;5428
	ld (0e805h),a		;542a   ; cual del grupo
	call ficha_de		;542d   ; IX, los datos del numero A
	ld a,(ix+010h)		;5430   ; su arma; FFh, es el genio
	cp 0ffh		;5433   ; el genio no sabe
	jp z,escoge_el_mago		;5435
	ld a,(ix+02bh)		;5438   ; su nivel de mago: 0, es guerrero
	or a			;543b   ; un guerrero tampoco
	jr z,escoge_el_mago		;543c
	cp 008h		;543e   ; del siete no se pasa
	jr c,cuantos_sabe		;5440
	ld a,007h		;5442
cuantos_sabe:
	add a,a			;5444   ; dos por nivel
	ld (0ec94h),a		;5445   ; cuantos hechizos sabe
	xor a			;5448   ; a cero
	ld (0e8b2h),a		;5449   ; cual se dibuja, o en que fila esta la flecha
	cp 005h		;544c   ; caben en una pagina
otra_pagina:
	call lista_de_hechizos		;544e
que_hechizo:
	call 00156h		;5451   ; BIOS KILBUF - Clears keyboard buffer
	call 0009fh		;5454   ; BIOS CHGET - One character input (waiting)
	cp 00dh		;5457   ; ninguno
	jr z,se_arrepiente		;5459
	cp 020h		;545b   ; la otra pagina
	jr nz,es_una_letra		;545d
	ld a,(ix+02bh)		;545f   ; su nivel de mago: 0, es guerrero
	cp 005h		;5462
	jr c,que_hechizo		;5464
	jr otra_pagina		;5466
es_una_letra:
	cp 05bh		;5468   ; ¿"["?
	jr c,de_la_A_a_la_N		;546a
	sub 020h		;546c
de_la_A_a_la_N:
	cp 04fh		;546e   ; ¿"O"?
	jr nc,que_hechizo		;5470
	cp 041h		;5472
	jr c,que_hechizo		;5474
	sub 041h		;5476
	ld b,a			;5478
	ld a,(0ec94h)		;5479   ; cuantos hechizos sabe
	inc b			;547c
	cp b			;547d   ; ese aun no lo sabe
	jr c,que_hechizo		;547e
	ld a,b			;5480
	ld (ix+02eh),a		;5481   ; lo tiene pensado
	jp quien_lo_echa		;5484
nadie_mas:
	call borra_los_mensajes		;5487   ; cinco filas
	jp asalto		;548a
se_arrepiente:
	ld (ix+02eh),a		;548d   ; que hechizo echa
	jp que_haceis		;5490
lista_de_hechizos:
	call borra_los_mensajes		;5493   ; cinco filas
	ld hl,054dbh		;5496
	call escribe_un_mensaje		;5499   ; el primer byte es la fila
	ld hl,054deh		;549c   ; "[A] Spinner [B] Terror"
	ld a,(0e8b2h)		;549f   ; cual se dibuja, o en que fila esta la flecha
	or a			;54a2
	jr z,primera_pagina		;54a3
	ld hl,0555ah		;54a5   ; "[I] Aqua [J] Sonic"
	ld a,(ix+02bh)		;54a8   ; su nivel de mago: 0, es guerrero
	sub 004h		;54ab
	cp 004h		;54ad
	jr c,escribe_los		;54af
	ld a,003h		;54b1
	jr escribe_los		;54b3
primera_pagina:
	ld a,(ix+02bh)		;54b5   ; su nivel de mago: 0, es guerrero
	cp 005h		;54b8
	jr c,escribe_los		;54ba
	ld a,004h		;54bc
escribe_los:
	ld b,a			;54be
dos_hechizos:
	push bc			;54bf
	push hl			;54c0
	call escribe_hasta_el_cero_2		;54c1   ; lo escribe
	pop hl			;54c4
busca_el_siguiente:
	ld a,(hl)			;54c5
	inc hl			;54c6
	or a			;54c7
	jr nz,busca_el_siguiente		;54c8
	pop bc			;54ca
	djnz dos_hechizos		;54cb
	ld hl,055b4h		;54cd   ; RET y SPC
	call escribe_un_mensaje		;54d0   ; el primer byte es la fila
	ld a,(0e8b2h)		;54d3   ; cual se dibuja, o en que fila esta la flecha
	cpl			;54d6   ; la proxima, la otra
	ld (0e8b2h),a		;54d7   ; cual se dibuja, o en que fila esta la flecha
	ret			;54da

; ----------------------------------------------------------------------
; DATOS mensaje_54db: Un texto corto: fila, huecos o signos
;   0x54db..0x54de  (3 bytes)
DATA_mensaje_54db:
	defb 012h,020h,000h	; 54db

; ----------------------------------------------------------------------
; DATOS mensaje_54de: "[A] Spinner [B] Terror"
;   0x54de..0x54fd  (31 bytes)
DATA_mensaje_54de:
	defb 05bh,041h,05dh,020h,053h,070h,069h,06eh,06eh,065h,072h,020h,020h,020h,020h,05bh	; 54de  [A] Spinner    [
	defb 042h,05dh,020h,054h,065h,072h,072h,06fh,072h,020h,020h,00dh,020h,020h,000h	; 54ee  B] Terror  .  .

; ----------------------------------------------------------------------
; DATOS mensaje_54fd: "[C] Mallock [D] Cloud"
;   0x54fd..0x551c  (31 bytes)
DATA_mensaje_54fd:
	defb 05bh,043h,05dh,020h,04dh,061h,06ch,06ch,06fh,063h,06bh,020h,020h,020h,020h,05bh	; 54fd  [C] Mallock    [
	defb 044h,05dh,020h,043h,06ch,06fh,075h,064h,020h,020h,020h,00dh,020h,020h,000h	; 550d  D] Cloud   .  .

; ----------------------------------------------------------------------
; DATOS mensaje_551c: "[E] Flame [F] Run"
;   0x551c..0x553b  (31 bytes)
DATA_mensaje_551c:
	defb 05bh,045h,05dh,020h,046h,06ch,061h,06dh,065h,020h,020h,020h,020h,020h,020h,05bh	; 551c  [E] Flame      [
	defb 046h,05dh,020h,052h,075h,06eh,020h,020h,020h,020h,020h,00dh,020h,020h,000h	; 552c  F] Run     .  .

; ----------------------------------------------------------------------
; DATOS mensaje_553b: "[G] Ice [H] Doubler"
;   0x553b..0x555a  (31 bytes)
DATA_mensaje_553b:
	defb 05bh,047h,05dh,020h,049h,063h,065h,020h,020h,020h,020h,020h,020h,020h,020h,05bh	; 553b  [G] Ice        [
	defb 048h,05dh,020h,044h,06fh,075h,062h,06ch,065h,072h,020h,00dh,020h,020h,000h	; 554b  H] Doubler .  .

; ----------------------------------------------------------------------
; DATOS mensaje_555a: "[I] Aqua [J] Sonic"
;   0x555a..0x5579  (31 bytes)
DATA_mensaje_555a:
	defb 05bh,049h,05dh,020h,041h,071h,075h,061h,020h,020h,020h,020h,020h,020h,020h,05bh	; 555a  [I] Aqua       [
	defb 04ah,05dh,020h,053h,06fh,06eh,069h,063h,020h,020h,020h,00dh,020h,020h,000h	; 556a  J] Sonic   .  .

; ----------------------------------------------------------------------
; DATOS mensaje_5579: "[K] Volt [L] Fire"
;   0x5579..0x5598  (31 bytes)
DATA_mensaje_5579:
	defb 05bh,04bh,05dh,020h,056h,06fh,06ch,074h,020h,020h,020h,020h,020h,020h,020h,05bh	; 5579  [K] Volt       [
	defb 04ch,05dh,020h,046h,069h,072h,065h,020h,020h,020h,020h,00dh,020h,020h,000h	; 5589  L] Fire    .  .

; ----------------------------------------------------------------------
; DATOS mensaje_5598: "[M] Sunray [N] Magma"
;   0x5598..0x55b4  (28 bytes)
DATA_mensaje_5598:
	defb 05bh,04dh,05dh,020h,053h,075h,06eh,072h,061h,079h,020h,020h,020h,020h,020h,05bh	; 5598  [M] Sunray     [
	defb 04eh,05dh,020h,04dh,061h,067h,06dh,061h,020h,020h,020h,000h	; 55a8  N] Magma   .

; ----------------------------------------------------------------------
; DATOS mensaje_55b4: "[RET] No spell [SPC] Next"
;   0x55b4..0x55d0  (28 bytes)
DATA_mensaje_55b4:
	defb 016h,020h,05bh,052h,045h,054h,05dh,020h,04eh,06fh,020h,073h,070h,065h,06ch,06ch	; 55b4  . [RET] No spell
	defb 020h,05bh,053h,050h,043h,05dh,020h,04eh,065h,078h,074h,000h	; 55c4   [SPC] Next.

; ----------------------------------------------------------------------
; DATOS mensaje_55d0: "だれが まほうを かけますか ? [N] Nobody"
;   0x55d0..0x55f6  (38 bytes)
DATA_mensaje_55d0:
	defb 012h,020h,0c0h,0deh,0dah,0b6h,0deh,020h,0cfh,0ceh,0b3h,0a6h,00dh,00dh,020h,020h	; 55d0  . ..... ......  
	defb 0b6h,0b9h,0cfh,0bdh,0b6h,020h,03fh,00dh,00dh,020h,020h,05bh,04eh,05dh,020h,04eh	; 55e0  ..... ?..  [N] N
	defb 06fh,062h,06fh,064h,079h,000h	; 55f0

; ======================================================================
; CODIGO 0x55f6..0x568b  (149 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== HABLAR =====
; ----------------------------------------------------------------------
hablad:
	ld a,(0e850h)		;55f6   ; 1, ya se ha empezado a pelear
	ld b,a			;55f9
	ld a,(0e851h)		;55fa   ; estos no quieren hablar
	add a,b			;55fd
	ld b,a			;55fe
	ld a,(0e8b7h)		;55ff   ; que bicho es; 0, gente
	add a,b			;5602
	or a			;5603   ; ya se ha empezado, o es un bicho
	jp nz,pierde_el_turno		;5604
	ld a,(0e8b4h)		;5607   ; cuantos son en el grupo
	ld b,a			;560a
cae_mejor:
	push bc			;560b
	ld a,b			;560c
	call ficha_de		;560d   ; IX, los datos del numero A
	ld a,(ix+028h)		;5610   ; su karma
	inc a			;5613   ; hablar da karma
	cp 064h		;5614   ; cien es lo mas
	jr c,karma		;5616
	ld a,064h		;5618
karma:
	ld (ix+028h),a		;561a   ; su karma
	pop bc			;561d
	djnz cae_mejor		;561e
	call borra_los_mensajes		;5620   ; cinco filas
	ld a,(0e8b5h)		;5623   ; cuantos son ellos
	ld b,a			;5626
	ld a,(0e8b4h)		;5627   ; cuantos son en el grupo
	add a,b			;562a
	cp 006h		;562b   ; no caben en el grupo
	jr c,que_les_dices		;562d
	ld c,01eh		;562f   ; del 0 al 29
	call azar_hasta_C		;5631   ; A, un azar menor que C
	cp 002h		;5634
	jr nz,un_consejo		;5636
	ld hl,056a6h		;5638   ; "¡Hacen falta el rubí y el zafiro!"
	jr di_algo		;563b
un_consejo:
	cp 003h		;563d
	jr nz,otro_consejo		;563f
	ld hl,056c1h		;5641   ; "¡¡Busca el muro rojo!!"
	jr di_algo		;5644
otro_consejo:
	cp 004h		;5646
	jr nz,otro_consejo_p1		;5648
	ld hl,056d3h		;564a   ; "¡¡Practica la magia!!"
	jr di_algo		;564d
otro_consejo_p1:
	ld hl,0568bh		;564f   ; "¡¡Cuidado con los magos malvados!!"
di_algo:
	call escribe_un_mensaje		;5652   ; el primer byte es la fila
	call teclea_un_numero		;5655   ; hasta cinco cifras; Z, si ninguna
se_despiden:
	call se_va_el_genio		;5658
	ld a,041h		;565b
	call color_del_marco		;565d   ; a, cual
	ret			;5660
que_les_dices:
	ld hl,056e7h		;5661   ; "¿Qué les dices?"
	call escribe_un_mensaje		;5664   ; el primer byte es la fila
	call 00156h		;5667   ; BIOS KILBUF - Clears keyboard buffer
tecla_de_hablar:
	call 0009fh		;566a   ; BIOS CHGET - One character input (waiting)
	cp 04ah		;566d   ; J: venios
	jp z,se_unen		;566f
	cp 06ah		;5672   ; ¿"j"?
	jp z,se_unen		;5674
	cp 047h		;5677   ; G: adios
	jr z,se_despiden		;5679
	cp 067h		;567b   ; ¿"g"?
	jr z,se_despiden		;567d
	cp 059h		;567f   ; Y: la bolsa o la vida
	jp z,asalto		;5681
	cp 079h		;5684   ; ¿"y"?
	jp z,asalto		;5686
	jr tecla_de_hablar		;5689

; ----------------------------------------------------------------------
; DATOS mensaje_568b: "きょうあくな まほうつかいには きをつけろ!!"
;   0x568b..0x56a6  (27 bytes)
DATA_mensaje_568b:
	defb 014h,020h,020h,0b7h,0aeh,0b3h,0b1h,0b8h,0c5h,020h,0cfh,0ceh,0b3h,0c2h,0b6h,0b2h	; 568b  .  ...... ......
	defb 0c6h,0cah,020h,0b7h,0a6h,0c2h,0b9h,0dbh,021h,021h,000h	; 569b  .. .....!!.

; ----------------------------------------------------------------------
; DATOS mensaje_56a6: "rubyとsapphireが ひつようだ!"
;   0x56a6..0x56c1  (27 bytes)
DATA_mensaje_56a6:
	defb 014h,020h,020h,072h,075h,062h,079h,0c4h,073h,061h,070h,070h,068h,069h,072h,065h	; 56a6  .  ruby.sapphire
	defb 0b6h,0deh,020h,0cbh,0c2h,0d6h,0b3h,0c0h,0deh,021h,000h	; 56b6  .. ......!.

; ----------------------------------------------------------------------
; DATOS mensaje_56c1: "あかいかべを さがせ!!"
;   0x56c1..0x56d3  (18 bytes)
DATA_mensaje_56c1:
	defb 014h,020h,020h,0b1h,0b6h,0b2h,0b6h,0cdh,0deh,0a6h,020h,0bbh,0b6h,0deh,0beh,021h	; 56c1  .  ....... ....!
	defb 021h,000h	; 56d1

; ----------------------------------------------------------------------
; DATOS mensaje_56d3: "まほうの うでを みがけ!!"
;   0x56d3..0x56e7  (20 bytes)
DATA_mensaje_56d3:
	defb 014h,020h,020h,0cfh,0ceh,0b3h,0c9h,020h,0b3h,0c3h,0deh,0a6h,020h,0d0h,0b6h,0deh	; 56d3  .  .... .... ...
	defb 0b9h,021h,021h,000h	; 56e3

; ----------------------------------------------------------------------
; DATOS mensaje_56e7: "なにを はなしかけますか ? [J] Join us. [G] Good luck & goodbye.
;   [Y] Your money or your life."
;   0x56e7..0x5743  (92 bytes)
DATA_mensaje_56e7:
	defb 012h,020h,020h,0c5h,0c6h,0a6h,020h,0cah,0c5h,0bch,0b6h,0b9h,0cfh,0bdh,0b6h,020h	; 56e7  .  ... ........ 
	defb 03fh,00dh,00dh,020h,020h,05bh,04ah,05dh,020h,04ah,06fh,069h,06eh,020h,075h,073h	; 56f7  ?..  [J] Join us
	defb 02eh,00dh,020h,020h,05bh,047h,05dh,020h,047h,06fh,06fh,064h,020h,06ch,075h,063h	; 5707  ..  [G] Good luc
	defb 06bh,020h,026h,020h,067h,06fh,06fh,064h,062h,079h,065h,02eh,00dh,020h,020h,05bh	; 5717  k & goodbye..  [
	defb 059h,05dh,020h,059h,06fh,075h,072h,020h,06dh,06fh,06eh,065h,079h,020h,06fh,072h	; 5727  Y] Your money or
	defb 020h,079h,06fh,075h,072h,020h,06ch,069h,066h,065h,02eh,000h	; 5737   your life..

; ======================================================================
; CODIGO 0x5743..0x57b9  (118 bytes)
; ======================================================================


se_unen:
	ld a,(0e8b4h)		;5743   ; cuantos son en el grupo
	inc a			;5746
	call ficha_de		;5747   ; IX, los datos del numero A
	push ix		;574a
	ld a,006h		;574c
	call ficha_de		;574e   ; IX, los datos del numero A
	push ix		;5751
	ld hl,00000h		;5753
	ld de,00039h		;5756
	ld a,(0e8b5h)		;5759   ; cuantos son ellos
cuenta_bytes_3:
	add hl,de			;575c
	dec a			;575d
	jr nz,cuenta_bytes_3		;575e
	ld c,l			;5760
	ld b,h			;5761
	pop hl			;5762
	pop de			;5763
	ldir		;5764   ; sus fichas, con las vuestras
	ld a,(0e8b4h)		;5766   ; cuantos son en el grupo
	ld b,a			;5769
	ld a,(0e8b5h)		;576a   ; cuantos son ellos
	add a,b			;576d
	ld (0e8b4h),a		;576e   ; cuantos son en el grupo
	call se_va_el_genio		;5771
	call dibuja_los_nombres		;5774
	ld a,041h		;5777
	call color_del_marco		;5779   ; a, cual
	ret			;577c
huye:
	call borra_los_mensajes		;577d   ; cinco filas
	ld c,003h		;5780   ; hacia cualquier lado
	call azar_hasta_C		;5782   ; A, un azar menor que C
	ld (0e831h),a		;5785   ; hacia donde mira: norte, este, sur, oeste
	call mira_alrededor		;5788
	ld a,(0e834h)		;578b   ; 1, hay una puerta secreta al lado
	or a			;578e   ; donde se pueda
	call z,que_trampa		;578f
	ld a,(0e835h)		;5792   ; lo que tiene delante: 0 nada, 1 puerta secreta, 2 muro, 3 puerta
	or a			;5795
	jr nz,$+72		;5796
	ld c,014h		;5798   ; uno de cada veinte
	call azar_hasta_C		;579a   ; A, un azar menor que C
	cp 002h		;579d   ; no lo consigue
	jr z,$+63		;579f
	ld hl,057b9h		;57a1   ; "¡Habéis escapado!"
	call escribe_un_mensaje		;57a4   ; el primer byte es la fila
	call espera_de_lectura		;57a7   ; mas larga cuanto mas alto el numero
	call un_paso		;57aa   ; X e Y, una casilla adelante
	call borra_lo_de_abajo		;57ad   ; limpia el texto y los mensajes
	call se_va_el_genio		;57b0
	ld a,041h		;57b3
	call color_del_marco		;57b5   ; a, cual
	ret			;57b8

; ----------------------------------------------------------------------
; DATOS mensaje_57b9: "うまく にげられた!"
;   0x57b9..0x57cb  (18 bytes)
DATA_mensaje_57b9:
	defb 014h,020h,020h,020h,020h,020h,0b3h,0cfh,0b8h,020h,0c6h,0b9h,0deh,0d7h,0dah,0c0h	; 57b9  .     ... ......
	defb 021h,000h	; 57c9

; ----------------------------------------------------------------------
; DATOS mensaje_57cb: "しまった! にげられない!"
;   0x57cb..0x57de  (19 bytes)
DATA_mensaje_57cb:
	defb 014h,020h,020h,020h,0bch,0cfh,0afh,0c0h,021h,020h,0c6h,0b9h,0deh,0d7h,0dah,0c5h	; 57cb  .   ....! ......
	defb 0b2h,021h,000h	; 57db

; ======================================================================
; CODIGO 0x57de..0x583c  (94 bytes)
; ======================================================================


no_puede_huir:
	call dos_golpes		;57de   ; dos ruidos
	ld hl,057cbh		;57e1   ; "¡Maldición! ¡No puedo huir!"
	call escribe_un_mensaje		;57e4   ; el primer byte es la fila
	call espera_de_lectura		;57e7   ; mas larga cuanto mas alto el numero
pierde_el_turno:
	ld a,001h		;57ea
	ld (0e853h),a		;57ec   ; 1, los tuyos no pegan en este asalto

; ----------------------------------------------------------------------
; ===== EL ASALTO =====
; ----------------------------------------------------------------------
asalto:
	ld a,(0e851h)		;57ef   ; cuantos son ellos
	or a			;57f2   ; atacar a gente de buenas
	jr nz,nombres_y_fila		;57f3
	ld a,(0e8b7h)		;57f5   ; que bicho es; 0, gente
	or a			;57f8
	jr nz,nombres_y_fila		;57f9
	ld a,(0e8b4h)		;57fb   ; cuantos son en el grupo
	ld b,a			;57fe
pierde_karma:
	push bc			;57ff
	ld a,b			;5800
	call ficha_de		;5801   ; IX, los datos del numero A
	dec (ix+028h)		;5804   ; su karma
	pop bc			;5807
	djnz pierde_karma		;5808
nombres_y_fila:
	call borra_los_mensajes		;580a   ; cinco filas
	ld a,(0e848h)		;580d   ; cuantos han muerto
	inc a			;5810
	ld (0e848h),a		;5811   ; cuantos han muerto
	cp 00ah		;5814   ; a los diez asaltos, o...
	jr z,se_van_b		;5816
	ld hl,(0e84dh)		;5818   ; la vida de los tuyos
	ld a,014h		;581b   ; ...si quedan pocos y los tuyos son mas fuertes
	call divide		;581d   ; hl entre a: en c, lo que toca; en a, lo que sobra
	ld e,c			;5820
	ld a,(0eca0h)		;5821   ; lo que se escapa el bicho
	call multiplica		;5824   ; a por e, en hl
	ex de,hl			;5827
	ld hl,(0e84bh)		;5828   ; la vida que les queda
	or a			;582b   ; sin acarreo, para restar
	sbc hl,de		;582c
	jr nc,$+31		;582e
se_van_b:
	ld hl,0583ch		;5830   ; "Han huido…"
	call escribe_un_mensaje		;5833   ; el primer byte es la fila
	call espera_de_lectura		;5836   ; mas larga cuanto mas alto el numero
	jp habeis_ganado		;5839

; ----------------------------------------------------------------------
; DATOS mensaje_583c: "にげて いった..."
;   0x583c..0x584d  (17 bytes)
DATA_mensaje_583c:
	defb 014h,020h,020h,020h,020h,0c6h,0b9h,0deh,0c3h,020h,0b2h,0afh,0c0h,02eh,02eh,02eh	; 583c  .    .... ......
	defb 000h	; 584c

; ======================================================================
; CODIGO 0x584d..0x5b6b  (798 bytes)
; ======================================================================


reparte_los_golpes:
	ld hl,069d8h		;584d
	call escribe_un_mensaje		;5850   ; el primer byte es la fila
	call espera_de_lectura		;5853   ; mas larga cuanto mas alto el numero
	ld hl,0e85dh		;5856   ; a quien pega cada uno, o que hechizo echa
	ld b,005h		;5859   ; 5 veces
	xor a			;585b
reparte_los_golpes_p1:
	ld (hl),a			;585c   ; a quien pega cada uno, o que hechizo echa
	inc hl			;585d
	djnz reparte_los_golpes_p1		;585e
	ld hl,0e85dh		;5860   ; a quien pega cada uno, o que hechizo echa
	ld a,(0e8b4h)		;5863   ; cuantos son en el grupo
	ld b,a			;5866
apunta_la_destreza_tuya:
	push bc			;5867
	push hl			;5868
	ld a,(0e8b4h)		;5869   ; cuantos son en el grupo
	inc a			;586c
	sub b			;586d   ; del primero al ultimo
	call ficha_de		;586e   ; IX, los datos del numero A
	ld a,(ix+00eh)		;5871   ; su destreza
	pop hl			;5874
	ld (hl),a			;5875
	inc hl			;5876
	pop bc			;5877
	djnz apunta_la_destreza_tuya		;5878
	ld hl,0e862h		;587a   ; a quien pega cada uno, o que hechizo echa
	ld a,(0e8b5h)		;587d   ; cuantos son ellos
	ld b,a			;5880
apunta_la_destreza_tuya_p1:
	push bc			;5881
	push hl			;5882
	ld a,(0e8b5h)		;5883   ; cuantos son ellos
	add a,006h		;5886
	sub b			;5888   ; las fichas de ellos empiezan en la seis
	call ficha_de		;5889   ; IX, los datos del numero A
	ld a,(ix+00eh)		;588c   ; su destreza
	pop hl			;588f
	ld (hl),a			;5890
	inc hl			;5891
	pop bc			;5892
	djnz apunta_la_destreza_tuya_p1		;5893
	ld a,(0e84fh)		;5895   ; cuantos son entre todos
	ld b,a			;5898
orden_de_golpear:		; el mas diestro, primero
	push bc			;5899
	xor a			;589a   ; a cero
	ld (0e854h),a		;589b   ; la destreza mas alta
	ld a,(0e852h)		;589e   ; cuantos son ellos, mas cinco
	ld b,a			;58a1
busca_el_mayor:
	ld a,(0e852h)		;58a2   ; cuantos son ellos, mas cinco
	sub b			;58a5
	call lee_a_quien_pega		;58a6   ; A, a quien pega el numero A
	ld c,a			;58a9
	ld a,(0e854h)		;58aa   ; la destreza mas alta
	cp c			;58ad
	jr nc,busca_el_mayor_p1		;58ae
	ld a,(0e852h)		;58b0   ; cuantos son ellos, mas cinco
	sub b			;58b3
	ld (0e855h),a		;58b4   ; de quien es
	ld a,c			;58b7
busca_el_mayor_p1:
	ld (0e854h),a		;58b8   ; la destreza mas alta
	djnz busca_el_mayor		;58bb
	ld a,(0e855h)		;58bd   ; de quien es
	ld c,a			;58c0
	xor a			;58c1
	call apunta_a_quien_pega		;58c2   ; A, a quien pega el numero C
	pop bc			;58c5
	ld a,(0e84fh)		;58c6   ; cuantos son entre todos
	sub b			;58c9
	ld e,a			;58ca
	ld d,000h		;58cb
	ld hl,0e880h		;58cd   ; en que orden pegan
	add hl,de			;58d0   ; el de ese
	ld a,(0e855h)		;58d1   ; de quien es
	ld (hl),a			;58d4   ; en que orden pegan
	djnz orden_de_golpear		;58d5
	ld a,(0e8b5h)		;58d7   ; cuantos son ellos
	ld b,a			;58da
que_hace_cada_bicho:
	ld a,(0e8b4h)		;58db   ; cuantos son en el grupo
	ld c,a			;58de
	call azar_hasta_C		;58df   ; A, un azar menor que C
	ld hl,0e85dh		;58e2   ; a quien pega cada uno, o que hechizo echa
	ld e,b			;58e5
	ld d,000h		;58e6
	add hl,de			;58e8
	inc hl			;58e9
	inc hl			;58ea
	inc hl			;58eb
	inc hl			;58ec
	ld (hl),a			;58ed
	push bc			;58ee
	ld a,b			;58ef
	add a,005h		;58f0
	call ficha_de		;58f2   ; IX, los datos del numero A
	ld a,(0e8b7h)		;58f5   ; que bicho es; 0, gente
	or a			;58f8   ; un bicho
	jr nz,bicho_mago		;58f9
	ld a,(ix+02bh)		;58fb   ; su nivel de mago: 0, es guerrero
	or a			;58fe   ; un mago
	jr z,pega_sin_mas		;58ff
	add a,a			;5901   ; los hechizos que sabe
	cp 00eh		;5902   ; son catorce
	jr c,uno_cualquiera		;5904
	ld a,00dh		;5906
uno_cualquiera:
	ld c,a			;5908
	call azar_hasta_C		;5909   ; A, un azar menor que C
	inc a			;590c
	jr apunta_el_hechizo		;590d
bicho_mago:
	ld a,(0eca2h)		;590f   ; cuantos hechizos sabe el bicho
	or a			;5912   ; no sabe ninguno
	jr z,pega_sin_mas		;5913
	ld c,007h		;5915   ; cuanto mas hondo, mas veces
	call azar_hasta_C		;5917   ; A, un azar menor que C
	inc a			;591a
	ld c,a			;591b
	ld a,(0e830h)		;591c   ; el piso: 0 la ciudad, 1 a 5 bajo tierra, 6 los colores, 7 la torre
	cp c			;591f
	jr nc,pega_sin_mas		;5920
	ld a,(0eca2h)		;5922   ; cuantos hechizos sabe el bicho
	jr apunta_el_hechizo		;5925
pega_sin_mas:
	xor a			;5927
apunta_el_hechizo:
	ld (ix+02eh),a		;5928   ; que hechizo echa
	pop bc			;592b
	djnz que_hace_cada_bicho		;592c
	ld b,005h		;592e   ; 5 veces
	ld hl,0e85dh		;5930   ; a quien pega cada uno, o que hechizo echa
	ld a,0ffh		;5933   ; FFh: si
apunta_el_hechizo_p1:
	ld (hl),a			;5935   ; a quien pega cada uno, o que hechizo echa
	inc hl			;5936
	djnz apunta_el_hechizo_p1		;5937
	call borra_los_mensajes		;5939   ; cinco filas
	ld a,(0e853h)		;593c   ; 1, los tuyos no pegan en este asalto
	or a			;593f
	jp nz,golpean_todos		;5940
	ld a,(0e8b5h)		;5943   ; cuantos son ellos
	cp 001h		;5946
	jr nz,pregunta_a_quien		;5948
	ld a,(0e8b4h)		;594a   ; cuantos son en el grupo
	ld b,a			;594d
	ld a,005h		;594e
	ld hl,0e85dh		;5950   ; a quien pega cada uno, o que hechizo echa
a_por_el_unico:
	ld (hl),a			;5953   ; a quien pega cada uno, o que hechizo echa
	inc hl			;5954
	djnz a_por_el_unico		;5955
	jr golpean_todos		;5957
pregunta_a_quien:
	ld a,(0e8b4h)		;5959   ; cuantos son en el grupo
	ld b,a			;595c
a_quien_ataca_cada_uno:
	push bc			;595d
	call borra_los_mensajes		;595e   ; cinco filas
	ld hl,06956h		;5961   ; "¿A cuál atacas?"
	call escribe_un_mensaje		;5964   ; el primer byte es la fila
	pop bc			;5967
	push bc			;5968
	ld a,(0e8b4h)		;5969   ; cuantos son en el grupo
	inc a			;596c
	sub b			;596d   ; del primero al ultimo
	call ficha_de		;596e   ; IX, los datos del numero A
	ld a,(ix+02eh)		;5971   ; que hechizo echa
	or a			;5974   ; no echa hechizo
	jr z,a_quien_ataca_cada_uno_p1		;5975
	bit 0,a		;5977   ; los pares van a todos: no hace falta decir a quien
	jr z,a_quien_ataca_cada_uno_p2		;5979
a_quien_ataca_cada_uno_p1:
	push ix		;597b
	pop hl			;597d
	call escribe_hasta_el_cero_2		;597e   ; lo escribe
	ld hl,06974h		;5981   ; "?"
	call escribe_hasta_el_cero_2		;5984   ; lo escribe
	call nombre_del_otro_p1		;5987
	call elige_enemigo		;598a   ; una cifra
	pop bc			;598d
	push bc			;598e
	push af			;598f
	ld a,(0e8b4h)		;5990   ; cuantos son en el grupo
	sub b			;5993
	ld c,a			;5994
	pop af			;5995
	add a,004h		;5996
	call apunta_a_quien_pega		;5998   ; A, a quien pega el numero C
a_quien_ataca_cada_uno_p2:
	pop bc			;599b
	djnz a_quien_ataca_cada_uno		;599c
golpean_todos:
	ld a,(0e84fh)		;599e   ; cuantos son entre todos
	ld b,a			;59a1
uno_por_orden:
	push bc			;59a2
	ld a,(0e84fh)		;59a3   ; cuantos son entre todos
	sub b			;59a6
	call lee_el_orden		;59a7   ; A, quien pega en ese turno
	cp 028h		;59aa   ; no le toca a nadie
	jr nc,el_de_detras		;59ac
	ld (0e857h),a		;59ae   ; quien pega
	call lee_a_quien_pega		;59b1   ; A, a quien pega el numero A
	ld (0e856h),a		;59b4   ; a quien le pegan
	cp 028h		;59b7   ; ya ha caido
	jr c,le_toca		;59b9
	ld a,(0e857h)		;59bb   ; quien pega
	inc a			;59be
	call ficha_de		;59bf   ; IX, los datos del numero A
	ld a,(ix+02eh)		;59c2   ; que hechizo echa
	or a			;59c5   ; no echa hechizo
	jr z,el_de_detras		;59c6
	and 001h		;59c8   ; los impares necesitan a alguien
	jr nz,el_de_detras		;59ca
le_toca:
	call si_son_cinco		;59cc
	ld hl,(0f3cdh)		;59cf   ; la tabla de los sprites
	ld de,00028h		;59d2
	add hl,de			;59d5
	ld a,0d0h		;59d6
	call 0004dh		;59d8   ; BIOS WRTVRM - Writes data in VRAM
el_de_detras:
	pop bc			;59db
	ld a,(0e8b5h)		;59dc   ; cuantos son ellos
	or a			;59df   ; no queda ninguno
	jr z,habeis_ganado		;59e0
	ld a,(0ec9ah)		;59e2   ; que pasa al acabar el asalto; o lo que tira para la vida
	cp 002h		;59e5   ; se los ha llevado un hechizo
	jp z,se_acabo_la_pelea		;59e7
	djnz uno_por_orden		;59ea
	ld a,0f0h		;59ec
	ld (0e8a8h),a		;59ee   ; el color de las letras
	ld a,001h		;59f1
	ld (0e850h),a		;59f3   ; 1, ya se ha empezado a pelear
	jp pelea		;59f6
habeis_ganado:
	ld a,0f0h		;59f9
	ld (0e8a8h),a		;59fb   ; el color de las letras
	call se_va_el_genio		;59fe
	call borra_el_dibujo		;5a01   ; diez filas de doce caracteres
	call borra_lo_de_abajo		;5a04   ; limpia el texto y los mensajes
	call sube_de_nivel		;5a07
	jp que_dejan		;5a0a
busca_al_genio:		; en EC98, su puesto
	ld a,(0e8b4h)		;5a0d   ; cuantos son en el grupo
	ld b,a			;5a10
es_el_genio:
	push bc			;5a11
	ld a,b			;5a12
	call ficha_de		;5a13   ; IX, los datos del numero A
	pop bc			;5a16
	push ix		;5a17
	pop hl			;5a19
	ld de,053deh		;5a1a   ; Genie
es_el_genio_p1:
	ld a,(de)			;5a1d
	or a			;5a1e
	jr z,es_el_genio_p2		;5a1f
	cp (hl)			;5a21   ; letra a letra
	jr nz,no_lo_es		;5a22
	inc hl			;5a24
	inc de			;5a25
	jr es_el_genio_p1		;5a26
es_el_genio_p2:
	ld a,(hl)			;5a28
	jr z,se_llama_asi		;5a29
no_lo_es:
	djnz es_el_genio		;5a2b
	xor a			;5a2d
	ld (0ec98h),a		;5a2e   ; en que puesto va el genio
	ret			;5a31
se_llama_asi:
	ld a,(ix+010h)		;5a32   ; su arma; FFh, es el genio
	cp 0ffh		;5a35   ; y su arma es la del genio
	jr nz,no_lo_es		;5a37
	ld a,b			;5a39
	ld (0ec98h),a		;5a3a   ; en que puesto va el genio
	ret			;5a3d
se_va_el_genio:
	ld a,(0e847h)		;5a3e   ; quien lleva la lampara encendida; en el pueblo, lo que llevan los bichos
	or a			;5a41   ; no habia
	jr z,no_habia_genio		;5a42
	xor a			;5a44   ; a cero
	ld (0e847h),a		;5a45   ; quien lleva la lampara encendida; en el pueblo, lo que llevan los bichos
	call ficha_de		;5a48   ; IX, los datos del numero A
	push ix		;5a4b
	call busca_al_genio		;5a4d   ; donde esta
	call ficha_de		;5a50   ; IX, los datos del numero A
	push ix		;5a53
	pop de			;5a55
	pop hl			;5a56
	ld bc,00039h		;5a57   ; vuelve el que la llevaba
	ldir		;5a5a   ; 57 bytes
	ld a,(ix+031h)		;5a5c   ; 1 y 2, la lampara; 4, rubi; 8, zafiro; 10h, es un clon
	and 003h		;5a5f
	dec a			;5a61   ; le queda un uso menos
	push af			;5a62
	call z,se_rompe_la_lampara		;5a63   ; era el ultimo
	pop af			;5a66
	ld b,a			;5a67
	ld a,(ix+031h)		;5a68   ; 1 y 2, la lampara; 4, rubi; 8, zafiro; 10h, es un clon
	and 0fch		;5a6b
	or b			;5a6d
	ld (ix+031h),a		;5a6e   ; 1 y 2, la lampara; 4, rubi; 8, zafiro; 10h, es un clon
	call borra_los_nombres		;5a71   ; las diez filas de los nombres
	call dibuja_los_nombres		;5a74
no_habia_genio:
	ret			;5a77
sube_de_nivel:
	ld a,(0e8b4h)		;5a78   ; cuantos son en el grupo
	ld b,a			;5a7b
mira_a_uno_2:
	push bc			;5a7c
	ld a,(0e8b4h)		;5a7d   ; cuantos son en el grupo
	inc a			;5a80
	sub b			;5a81   ; del primero al ultimo
	call ficha_de		;5a82   ; IX, los datos del numero A
	ld a,(ix+02bh)		;5a85   ; su nivel de mago: 0, es guerrero
	or a			;5a88
	jr nz,es_mago_2		;5a89
	call nivel_de_guerrero		;5a8b
	jr es_mago_2_p1		;5a8e
es_mago_2:
	call nivel_de_mago		;5a90
es_mago_2_p1:
	pop bc			;5a93
	djnz mira_a_uno_2		;5a94
	ret			;5a96
nivel_de_guerrero:
	ld a,(ix+01ch)		;5a97   ; su experiencia
	cp 0b4h		;5a9a   ; 180 de experiencia
	ret c			;5a9c
	call borra_los_mensajes		;5a9d   ; cinco filas
	call mejora		;5aa0   ; vida y destreza
	ld c,005h		;5aa3   ; del 0 al 4
	call azar_mas_C		;5aa5   ; A, un azar menor que C, mas C
	inc a			;5aa8
	add a,(ix+00fh)		;5aa9   ; su fuerza
	jr nc,nivel_de_guerrero_p1		;5aac
	ld a,0fah		;5aae
nivel_de_guerrero_p1:
	ld (ix+00fh),a		;5ab0   ; su fuerza
	inc (ix+01bh)		;5ab3   ; su nivel de guerrero
	xor a			;5ab6
	ld (ix+01ch),a		;5ab7   ; su experiencia
	call dos_golpes		;5aba   ; dos ruidos
	ld hl,05b6bh		;5abd   ; "*** CONGRATULATIONS ***"
	call escribe_un_mensaje		;5ac0   ; el primer byte es la fila
	push ix		;5ac3
	pop hl			;5ac5
	call escribe_hasta_el_cero_2		;5ac6   ; lo escribe
	ld hl,05b8dh		;5ac9   ; "…nivel"
	call escribe_hasta_el_cero_2		;5acc   ; lo escribe
	ld a,(ix+01bh)		;5acf   ; su nivel de guerrero
	call numero_de_un_byte		;5ad2   ; sin ceros delante
	ld hl,05b9fh		;5ad5   ; "…de guerrero"
	call escribe_hasta_el_cero_2		;5ad8   ; lo escribe
	ld hl,05b96h		;5adb   ; "…ya es"
	call escribe_hasta_el_cero_2		;5ade   ; lo escribe
	call borra_los_nombres		;5ae1   ; las diez filas de los nombres
	call dibuja_los_nombres		;5ae4
	call teclea_un_numero		;5ae7   ; hasta cinco cifras; Z, si ninguna
	ret			;5aea
mejora:		; vida y destreza
	ld c,00ch		;5aeb   ; hasta doce de vida
	call azar_hasta_C		;5aed   ; A, un azar menor que C
	inc a			;5af0
	push af			;5af1
	add a,(ix+00ch)		;5af2   ; su vida
	jr nc,su_vida		;5af5
	ld a,0fah		;5af7
su_vida:
	ld (ix+00ch),a		;5af9   ; su vida
	pop af			;5afc
	add a,(ix+00dh)		;5afd   ; su vida, entera
	jr nc,su_vida_entera		;5b00
	ld a,0fah		;5b02
su_vida_entera:
	ld (ix+00dh),a		;5b04   ; su vida, entera
	ld c,004h		;5b07   ; hasta cuatro de destreza
	call azar_hasta_C		;5b09   ; A, un azar menor que C
	inc a			;5b0c
	add a,(ix+00eh)		;5b0d   ; su destreza
	jr nc,su_destreza		;5b10
	ld a,0fah		;5b12
su_destreza:
	ld (ix+00eh),a		;5b14   ; su destreza
	ret			;5b17
nivel_de_mago:
	ld a,(ix+029h)		;5b18   ; su experiencia de mago
	cp 0c8h		;5b1b   ; doscientos de experiencia
	ret c			;5b1d
	call borra_los_mensajes		;5b1e   ; cinco filas
	call mejora		;5b21   ; vida y destreza
	ld c,008h		;5b24   ; hasta ocho de magia
	call azar_mas_C		;5b26   ; A, un azar menor que C, mas C
	add a,(ix+02dh)		;5b29   ; su magia, entera
	jr nc,su_magia		;5b2c
	ld a,0fah		;5b2e
su_magia:
	ld (ix+02dh),a		;5b30   ; su magia, entera
	inc (ix+02bh)		;5b33   ; su nivel de mago: 0, es guerrero
	xor a			;5b36
	ld (ix+029h),a		;5b37   ; su experiencia de mago
	call dos_golpes		;5b3a   ; dos ruidos
	ld hl,05b6bh		;5b3d   ; "*** CONGRATULATIONS ***"
	call escribe_un_mensaje		;5b40   ; el primer byte es la fila
	push ix		;5b43
	pop hl			;5b45
	call escribe_hasta_el_cero_2		;5b46   ; lo escribe
	ld hl,05b8dh		;5b49   ; "…nivel"
	call escribe_hasta_el_cero_2		;5b4c   ; lo escribe
	ld a,(ix+02bh)		;5b4f   ; su nivel de mago: 0, es guerrero
	call numero_de_un_byte		;5b52   ; sin ceros delante
	ld hl,05babh		;5b55   ; "…de mago"
	call escribe_hasta_el_cero_2		;5b58   ; lo escribe
	ld hl,05b96h		;5b5b   ; "…ya es"
	call escribe_hasta_el_cero_2		;5b5e   ; lo escribe
	call borra_los_nombres		;5b61   ; las diez filas de los nombres
	call dibuja_los_nombres		;5b64
	call teclea_un_numero		;5b67   ; hasta cinco cifras; Z, si ninguna
	ret			;5b6a

; ----------------------------------------------------------------------
; DATOS mensaje_5b6b: "*** CONGRATULATIONS ***"
;   0x5b6b..0x5b8d  (34 bytes)
DATA_mensaje_5b6b:
	defb 012h,020h,020h,020h,02ah,02ah,02ah,020h,043h,04fh,04eh,047h,052h,041h,054h,055h	; 5b6b  .   *** CONGRATU
	defb 04ch,041h,054h,049h,04fh,04eh,053h,020h,02ah,02ah,02ah,00dh,00dh,020h,020h,020h	; 5b7b  LATIONS ***..   
	defb 020h,000h	; 5b8b

; ----------------------------------------------------------------------
; DATOS mensaje_5b8d: "は レベル"
;   0x5b8d..0x5b96  (9 bytes)
DATA_mensaje_5b8d:
	defb 0cah,020h,05ch,0dah,0cdh,0deh,0d9h,05ch,000h	; 5b8d  . \....\.

; ----------------------------------------------------------------------
; DATOS mensaje_5b96: "に なりました。"
;   0x5b96..0x5b9f  (9 bytes)
DATA_mensaje_5b96:
	defb 0c6h,020h,0c5h,0d8h,0cfh,0bch,0c0h,0a1h,000h	; 5b96  . .......

; ----------------------------------------------------------------------
; DATOS mensaje_5b9f: "の せんし"
;   0x5b9f..0x5bab  (12 bytes)
DATA_mensaje_5b9f:
	defb 0c9h,020h,00dh,00dh,020h,020h,020h,020h,0beh,0ddh,0bch,000h	; 5b9f  . ..    ....

; ----------------------------------------------------------------------
; DATOS mensaje_5bab: "の まほうつかい"
;   0x5bab..0x5bba  (15 bytes)
DATA_mensaje_5bab:
	defb 0c9h,020h,00dh,00dh,020h,020h,020h,020h,0cfh,0ceh,0b3h,0c2h,0b6h,0b2h,000h	; 5bab  . ..    .......

; ======================================================================
; CODIGO 0x5bba..0x5bc4  (10 bytes)
; ======================================================================


quien_lo_coge:
	ld hl,05bc4h		;5bba   ; "¿Quién lo usa?"
	call escribe_un_mensaje		;5bbd   ; el primer byte es la fila
	call lista_de_enemigos		;5bc0   ; uno por linea
	ret			;5bc3

; ----------------------------------------------------------------------
; DATOS mensaje_5bc4: "だれが これを つかう? [N] Nobody"
;   0x5bc4..0x5bec  (40 bytes)
DATA_mensaje_5bc4:
	defb 012h,020h,020h,020h,0c0h,0deh,0dah,0b6h,0deh,00dh,00dh,020h,020h,020h,020h,0bah	; 5bc4  .   .......    .
	defb 0dah,0a6h,020h,0c2h,0b6h,0b3h,03fh,00dh,00dh,020h,020h,020h,020h,05bh,04eh,05dh	; 5bd4  .. ...?..    [N]
	defb 020h,04eh,06fh,062h,06fh,064h,079h,000h	; 5be4   Nobody.

; ======================================================================
; CODIGO 0x5bec..0x5c95  (169 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL BOTIN =====
; ----------------------------------------------------------------------
que_dejan:
	call borra_los_mensajes		;5bec   ; cinco filas
reparte_el_oro:
	ld a,(0e830h)		;5bef   ; el piso: 0 la ciudad, 1 a 5 bajo tierra, 6 los colores, 7 la torre
	or a			;5bf2   ; en el templo, nada
	jp z,se_acabo_la_pelea		;5bf3
	ld a,(0e832h)		;5bf6   ; quien espera en esta casilla
	or a			;5bf9   ; ni si no era uno de los de la casilla
	jp z,se_acabo_la_pelea		;5bfa
	ld a,(0eca1h)		;5bfd   ; lo que deja: 1, piedras; 2, amuletos
	bit 0,a		;5c00   ; no llevan piedras
	jp z,un_amuleto		;5c02
	ld a,(0e830h)		;5c05   ; el piso: 0 la ciudad, 1 a 5 bajo tierra, 6 los colores, 7 la torre
	ld e,006h		;5c08   ; hasta seis por piso
	call multiplica		;5c0a   ; a por e, en hl
	ld c,l			;5c0d
	call azar_hasta_C		;5c0e   ; A, un azar menor que C
	inc a			;5c11
	ld (0e8b2h),a		;5c12   ; cual se dibuja, o en que fila esta la flecha
	ld hl,05c95h		;5c15
	call escribe_un_mensaje		;5c18   ; el primer byte es la fila
	ld a,(0e8b4h)		;5c1b   ; cuantos son en el grupo
	cp 001h		;5c1e   ; va solo
	jr z,todas_para_el		;5c20
	ld l,a			;5c22
	ld h,000h		;5c23
	ld a,(0e8b4h)		;5c25   ; cuantos son en el grupo
	call divide		;5c28   ; hl entre a: en c, lo que toca; en a, lo que sobra
	inc a			;5c2b
	ld (0e8b2h),a		;5c2c   ; cual se dibuja, o en que fila esta la flecha
	call numero_de_un_byte		;5c2f   ; sin ceros delante
	ld a,0bah		;5c32
	call escribe_una_letra		;5c34   ; una letra, donde toque
	ld hl,05cc4h		;5c37   ; "…cada uno"
	call escribe_hasta_el_cero_2		;5c3a   ; lo escribe
	jr repartelas		;5c3d
todas_para_el:
	ld a,(0e8b2h)		;5c3f   ; cual se dibuja, o en que fila esta la flecha
	call numero_de_un_byte		;5c42   ; sin ceros delante
	ld a,0bah		;5c45
	call escribe_una_letra		;5c47   ; una letra, donde toque
repartelas:
	ld hl,05cb6h		;5c4a   ; "¡Habéis encontrado piedras!"
	call escribe_hasta_el_cero_2		;5c4d   ; lo escribe
	call teclea_un_numero		;5c50   ; hasta cinco cifras; Z, si ninguna
	ld a,(0e8b4h)		;5c53   ; cuantos son en el grupo
	ld b,a			;5c56
a_uno:
	push bc			;5c57
	ld a,(0e8b4h)		;5c58   ; cuantos son en el grupo
	inc a			;5c5b
	sub b			;5c5c   ; del primero al ultimo
	call ficha_de		;5c5d   ; IX, los datos del numero A
	ld a,(0e8b2h)		;5c60   ; cual se dibuja, o en que fila esta la flecha
	add a,(ix+035h)		;5c63   ; sus piedras
	jr c,no_le_caben		;5c66
	cp 0fah		;5c68   ; caben 250
	jr c,le_caben		;5c6a
no_le_caben:
	ld (ix+035h),0fah		;5c6c   ; sus piedras
	call borra_los_mensajes		;5c70   ; cinco filas
	ld hl,05c95h		;5c73
	call escribe_un_mensaje		;5c76   ; el primer byte es la fila
	push ix		;5c79
	pop hl			;5c7b
	call escribe_hasta_el_cero_2		;5c7c   ; lo escribe
	ld hl,05c9ah		;5c7f   ; "…no puede llevar más piedras"
	call escribe_hasta_el_cero_2		;5c82   ; lo escribe
	call espera_de_lectura		;5c85   ; mas larga cuanto mas alto el numero
	call espera_de_lectura		;5c88   ; mas larga cuanto mas alto el numero
	jr el_siguiente_3		;5c8b
le_caben:
	ld (ix+035h),a		;5c8d   ; sus piedras
el_siguiente_3:
	pop bc			;5c90
	djnz a_uno		;5c91
	jr $+53		;5c93

; ----------------------------------------------------------------------
; DATOS mensaje_5c95: un texto vacio
;   0x5c95..0x5c9a  (5 bytes)
DATA_mensaje_5c95:
	defb 013h,020h,020h,020h,000h	; 5c95

; ----------------------------------------------------------------------
; DATOS mensaje_5c9a: "は これいじょう ほうせきを もてません。"
;   0x5c9a..0x5cb6  (28 bytes)
DATA_mensaje_5c9a:
	defb 0cah,020h,0bah,0dah,0b2h,0bch,0deh,0aeh,0b3h,00dh,00dh,020h,020h,020h,020h,0ceh	; 5c9a  . .........    .
	defb 0b3h,0beh,0b7h,0a6h,020h,0d3h,0c3h,0cfh,0beh,0ddh,0a1h,000h	; 5caa  .... .......

; ----------------------------------------------------------------------
; DATOS mensaje_5cb6: "の ほうせきを みつけた!"
;   0x5cb6..0x5cc4  (14 bytes)
DATA_mensaje_5cb6:
	defb 0c9h,020h,0ceh,0b3h,0beh,0b7h,0a6h,020h,0d0h,0c2h,0b9h,0c0h,021h,000h	; 5cb6  . ..... ....!.

; ----------------------------------------------------------------------
; DATOS mensaje_5cc4: "ずつ"
;   0x5cc4..0x5cc8  (4 bytes)
DATA_mensaje_5cc4:
	defb 0bdh,0deh,0c2h,000h	; 5cc4

; ======================================================================
; CODIGO 0x5cc8..0x5d79  (177 bytes)
; ======================================================================


un_amuleto:
	call borra_los_mensajes		;5cc8   ; cinco filas
	ld c,032h		;5ccb   ; cuanto mas hondo, mas facil
	call azar_hasta_C		;5ccd   ; A, un azar menor que C
	ld b,a			;5cd0
	ld a,(0e830h)		;5cd1   ; el piso: 0 la ciudad, 1 a 5 bajo tierra, 6 los colores, 7 la torre
	cp b			;5cd4
	jp c,se_acabo_la_pelea		;5cd5
	ld a,(0eca1h)		;5cd8   ; lo que deja: 1, piedras; 2, amuletos
	bit 1,a		;5cdb   ; no llevan
	jp z,se_acabo_la_pelea		;5cdd
	ld c,014h		;5ce0   ; uno de cada veinte
	call azar_hasta_C		;5ce2   ; A, un azar menor que C
	cp 001h		;5ce5   ; de los buenos
	jr nz,de_los_otros		;5ce7
	ld c,005h		;5ce9   ; curar, golpear, proteger, correr y fuerza
	call azar_hasta_C		;5ceb   ; A, un azar menor que C
	add a,00ah		;5cee
	jr cual_es		;5cf0
de_los_otros:
	ld c,00ah		;5cf2   ; contra diez clases de bicho
	call azar_hasta_C		;5cf4   ; A, un azar menor que C
cual_es:
	ld (0e8b2h),a		;5cf7   ; cual se dibuja, o en que fila esta la flecha
	ld hl,05c95h		;5cfa
	call escribe_un_mensaje		;5cfd   ; el primer byte es la fila
	ld hl,07bdeh		;5d00   ; sus nombres
	ld a,(0e8b2h)		;5d03   ; cual se dibuja, o en que fila esta la flecha
	ld b,a			;5d06
busca_su_nombre:
	ld a,b			;5d07
	or a			;5d08
	jr z,dilo		;5d09
salta_uno:
	ld a,(hl)			;5d0b
	inc hl			;5d0c
	or a			;5d0d   ; hasta el cero
	jr nz,salta_uno		;5d0e
	dec b			;5d10
	jr busca_su_nombre		;5d11
dilo:
	call escribe_hasta_el_cero_2		;5d13   ; lo escribe
	ld a,(0e8b2h)		;5d16   ; cual se dibuja, o en que fila esta la flecha
	cp 00ah		;5d19   ; los diez primeros
	jr nc,dilo_p1		;5d1b
	ld hl,07bd6h		;5d1d   ; son matadores de algo
	call escribe_hasta_el_cero_2		;5d20   ; lo escribe
dilo_p1:
	ld hl,05d79h		;5d23   ; "¡Un amuleto de…!"
	call escribe_hasta_el_cero_2		;5d26   ; lo escribe
	call teclea_un_numero		;5d29   ; hasta cinco cifras; Z, si ninguna
quien_se_lo_queda:
	call borra_los_mensajes		;5d2c   ; cinco filas
	call quien_lo_coge		;5d2f
	or a			;5d32   ; los magos no pueden tocarlos
	jr z,$+127		;5d33
	call ficha_de		;5d35   ; IX, los datos del numero A
	ld a,(ix+02bh)		;5d38   ; su nivel de mago: 0, es guerrero
	or a			;5d3b
	jr z,se_lo_queda		;5d3c
	call borra_los_mensajes		;5d3e   ; cinco filas
	ld hl,05c95h		;5d41
	call escribe_un_mensaje		;5d44   ; el primer byte es la fila
	push ix		;5d47
	pop hl			;5d49
	call escribe_hasta_el_cero_2		;5d4a   ; lo escribe
	ld hl,05d8fh		;5d4d   ; "…es mago y no puede tocar amuletos"
	call escribe_hasta_el_cero_2		;5d50   ; lo escribe
	call teclea_un_numero		;5d53   ; hasta cinco cifras; Z, si ninguna
	jr quien_se_lo_queda		;5d56
se_lo_queda:
	ld a,(0e8b2h)		;5d58   ; cual se dibuja, o en que fila esta la flecha
	ld l,001h		;5d5b
	ld h,000h		;5d5d
su_bit:
	or a			;5d5f
	jr z,ponselo		;5d60
	sla l		;5d62   ; HL por 2
	rl h		;5d64
	dec a			;5d66
	jr su_bit		;5d67
ponselo:
	ld a,(ix+033h)		;5d69   ; sus amuletos, primera mitad
	or l			;5d6c   ; uno mas
	ld (ix+033h),a		;5d6d   ; sus amuletos, primera mitad
	ld a,(ix+034h)		;5d70   ; sus amuletos, segunda mitad
	or h			;5d73
	ld (ix+034h),a		;5d74   ; sus amuletos, segunda mitad
	jr $+59		;5d77

; ----------------------------------------------------------------------
; DATOS mensaje_5d79: "の amuletを みつけた!"
;   0x5d79..0x5d8f  (22 bytes)
DATA_mensaje_5d79:
	defb 0c9h,020h,00dh,00dh,020h,020h,020h,020h,061h,06dh,075h,06ch,065h,074h,0a6h,020h	; 5d79  . ..    amulet. 
	defb 0d0h,0c2h,0b9h,0c0h,021h,000h	; 5d89

; ----------------------------------------------------------------------
; DATOS mensaje_5d8f: "は まほうつかいなので amuletには さわれません。"
;   0x5d8f..0x5db2  (35 bytes)
DATA_mensaje_5d8f:
	defb 0cah,020h,0cfh,0ceh,0b3h,0c2h,0b6h,0b2h,0c5h,0c9h,0c3h,0deh,00dh,00dh,020h,020h	; 5d8f  . ............  
	defb 020h,020h,061h,06dh,075h,06ch,065h,074h,0c6h,0cah,020h,0bbh,0dch,0dah,0cfh,0beh	; 5d9f    amulet.. .....
	defb 0ddh,0a1h,000h	; 5daf

; ======================================================================
; CODIGO 0x5db2..0x5ece  (284 bytes)
; ======================================================================


se_acabo_la_pelea:
	ld a,0f0h		;5db2
	ld (0e8a8h),a		;5db4   ; el color de las letras
	call se_va_el_genio		;5db7
	ld a,041h		;5dba
si_son_cuatro:
	call color_del_marco		;5dbc   ; a, cual
	call borra_lo_de_abajo		;5dbf   ; limpia el texto y los mensajes
	call suma_la_defensa		;5dc2   ; casco, escudo y dos veces la armadura
	call dibuja_los_nombres		;5dc5
	ret			;5dc8

; ----------------------------------------------------------------------
; ===== LOS HECHIZOS DE LA PELEA =====
; ----------------------------------------------------------------------
si_son_cinco:
	call borra_los_mensajes		;5dc9   ; cinco filas
	call es_de_los_tuyos		;5dcc   ; NZ, si pega uno de los tuyos
	jr z,si_son_cinco_p1		;5dcf
	ld a,0f0h		;5dd1
	jr actua_uno		;5dd3
si_son_cinco_p1:
	ld a,090h		;5dd5
actua_uno:
	ld (0e8a8h),a		;5dd7   ; el color de las letras
	ld a,(0e856h)		;5dda   ; a quien le pegan
	inc a			;5ddd
	call ficha_de		;5dde   ; IX, los datos del numero A
	push ix		;5de1
	pop iy		;5de3
	ld a,(0e857h)		;5de5   ; quien pega
	inc a			;5de8
	call ficha_de		;5de9   ; IX, los datos del numero A
	ld a,(ix+02eh)		;5dec   ; que hechizo echa
	or a			;5def   ; pega con el arma
	jp z,con_el_arma		;5df0
	call borra_los_mensajes		;5df3   ; cinco filas
	ld hl,0688bh		;5df6
	call escribe_un_mensaje		;5df9   ; el primer byte es la fila
	call nombre_del_que_pega		;5dfc   ; lo escribe
	ld hl,068c7h		;5dff   ; "…"
	call escribe_hasta_el_cero_2		;5e02   ; lo escribe
	ld hl,06437h		;5e05   ; los nombres de los hechizos
	ld a,(ix+02eh)		;5e08   ; que hechizo echa
	dec a			;5e0b
	ld b,a			;5e0c
busca_el_suyo:
	ld a,b			;5e0d
	or a			;5e0e
	jr z,dice_cual		;5e0f
salta_uno_2:
	ld a,(hl)			;5e11
	inc hl			;5e12
	or a			;5e13   ; hasta el cero
	jr nz,salta_uno_2		;5e14
	dec b			;5e16
	jr busca_el_suyo		;5e17
dice_cual:
	call escribe_hasta_el_cero_2		;5e19   ; lo escribe
	ld hl,0640fh		;5e1c   ; "…el hechizo"
	call escribe_hasta_el_cero_2		;5e1f   ; lo escribe
	ld a,(ix+02eh)		;5e22   ; que hechizo echa
	bit 0,a		;5e25   ; los impares, a alguien
	jr z,lo_echa		;5e27
	call nombre_del_otro		;5e29   ; lo escribe
	ld hl,0641dh		;5e2c   ; "…a"
	call escribe_hasta_el_cero_2		;5e2f   ; lo escribe
lo_echa:
	ld hl,06420h		;5e32   ; "¡…echa!"
	call escribe_hasta_el_cero_2		;5e35   ; lo escribe
	call espera_de_lectura		;5e38   ; mas larga cuanto mas alto el numero
	ld a,(0e8b7h)		;5e3b   ; que bicho es; 0, gente
	or a			;5e3e   ; contra un bicho valen todos
	jr nz,sale_o_no		;5e3f
	ld a,(ix+02eh)		;5e41   ; que hechizo echa
	cp 004h		;5e44   ; Cloud
	jr z,no_le_hace_nada		;5e46
	cp 00ah		;5e48   ; Sonic
	jr z,no_le_hace_nada		;5e4a
	cp 00ch		;5e4c   ; Fire
	jr z,no_le_hace_nada		;5e4e
	cp 00eh		;5e50   ; Magma
	jr nz,sale_o_no		;5e52
no_le_hace_nada:
	call espera_de_lectura		;5e54   ; mas larga cuanto mas alto el numero
	call borra_los_mensajes		;5e57   ; contra gente, los que van a todos fallan
	ld hl,06425h		;5e5a   ; "¡¡La magia no le hace nada!!"
	call escribe_un_mensaje		;5e5d   ; el primer byte es la fila
	ld a,0f0h		;5e60
	ld (0e8a8h),a		;5e62   ; el color de las letras
	xor a			;5e65   ; a cero
	ld (0e8a4h),a		;5e66   ; lo que le quita
	jp y_aprende		;5e69
sale_o_no:
	call es_de_los_tuyos		;5e6c   ; NZ, si pega uno de los tuyos
	jr nz,segun_el_karma		;5e6f
	ld c,005h		;5e71   ; a los otros les sale cuatro de cada cinco veces
	call azar_hasta_C		;5e73   ; A, un azar menor que C
	cp 001h		;5e76   ; este no
	jr z,no_le_hace_nada		;5e78
	jr el_efecto		;5e7a
segun_el_karma:
	ld c,(ix+028h)		;5e7c   ; su karma
	call azar_hasta_C		;5e7f   ; A, un azar menor que C
	ld l,a			;5e82
	ld h,000h		;5e83
	ld a,005h		;5e85   ; un quinto del karma
	call divide		;5e87   ; hl entre a: en c, lo que toca; en a, lo que sobra
	ld a,(ix+025h)		;5e8a   ; 1, ya ha visto la joya; 2, ya ha oido la leyenda
	and 001h		;5e8d   ; quien ha visto la joya, mas facil
	add a,a			;5e8f   ; por 2
	add a,c			;5e90   ; y su nivel
	ld c,(ix+02bh)		;5e91   ; su nivel de mago: 0, es guerrero
	add a,c			;5e94
	ld c,a			;5e95
	ld a,(ix+010h)		;5e96   ; su arma; FFh, es el genio
	add a,(ix+014h)		;5e99   ; el escudo estorba
	add a,(ix+016h)		;5e9c   ; y la armadura
	sub c			;5e9f
	jr nc,no_le_hace_nada		;5ea0
	ld a,(ix+02eh)		;5ea2   ; que hechizo echa
	ld b,a			;5ea5
	add a,a			;5ea6   ; cuesta tres por el numero del hechizo
	add a,b			;5ea7
	ld b,(ix+02ch)		;5ea8   ; su magia
	cp b			;5eab   ; no tiene tanta magia
	jr nc,no_le_hace_nada		;5eac
	ld b,a			;5eae
	ld a,(ix+02ch)		;5eaf   ; su magia
	sub b			;5eb2   ; la gasta
	ld (ix+02ch),a		;5eb3   ; su magia
	push ix		;5eb6
	call dibuja_al_grupo_2		;5eb8
	pop ix		;5ebb
el_efecto:
	ld a,(ix+02eh)		;5ebd   ; que hechizo echa
	dec a			;5ec0
	add a,a			;5ec1   ; dos bytes cada uno
	ld e,a			;5ec2
	ld d,000h		;5ec3
	ld hl,05eceh		;5ec5
	add hl,de			;5ec8   ; el que toca
	ld e,(hl)			;5ec9
	inc hl			;5eca
	ld d,(hl)			;5ecb
	ex de,hl			;5ecc
	jp (hl)			;5ecd   ; y a ella

; ----------------------------------------------------------------------
; DATOS que_hace_cada_hechizo: Catorce rutinas
;   0x5ece..0x5eea  (28 bytes)
DATA_que_hace_cada_hechizo:
	defb 01bh,060h,041h,060h,0b6h,060h,0c4h,060h,047h,061h,04dh,061h,062h,061h,068h,061h	; 5ece  .`A`.`.`GaMabaha
	defb 070h,061h,076h,061h,00bh,062h,011h,062h,020h,062h,02fh,062h	; 5ede  pava.b.b b/b

; ======================================================================
; CODIGO 0x5eea..0x5fbb  (209 bytes)
; ======================================================================


vuela_el_hechizo:		; los impares: un dibujo que va del uno al otro
	ld a,(ix+02eh)		;5eea   ; que hechizo echa
	cp 001h		;5eed   ; Spinner
	jr nz,no_es_1		;5eef
	ld bc,00a0fh		;5ef1
	jr su_dibujo_y_color		;5ef4
no_es_1:
	cp 003h		;5ef6   ; Mallock
	jr nz,no_es_3		;5ef8
	ld bc,00b04h		;5efa
	jr su_dibujo_y_color		;5efd
no_es_3:
	cp 005h		;5eff   ; Flame
	jr nz,no_es_5		;5f01
	ld bc,00f08h		;5f03
	jr su_dibujo_y_color		;5f06
no_es_5:
	cp 007h		;5f08   ; Ice
	jr nz,no_es_7		;5f0a
	ld bc,0100fh		;5f0c
	jr su_dibujo_y_color		;5f0f
no_es_7:
	cp 009h		;5f11   ; Aqua
	jr nz,no_es_9		;5f13
	ld bc,00e07h		;5f15
	jr su_dibujo_y_color		;5f18
no_es_9:
	cp 00bh		;5f1a   ; Volt
	jr nz,no_es_11		;5f1c
	ld bc,0120ah		;5f1e
	jr su_dibujo_y_color		;5f21
no_es_11:
	cp 00dh		;5f23   ; Sunray
	jr nz,no_es_13		;5f25
	ld bc,0140ah		;5f27
	jr su_dibujo_y_color		;5f2a
no_es_13:
	ret			;5f2c
su_dibujo_y_color:
	ld a,b			;5f2d
	ld (0e8b2h),a		;5f2e   ; cual se dibuja, o en que fila esta la flecha
	ld a,c			;5f31
	ld (0e8b3h),a		;5f32   ; el color de la barra, o en que columna esta la flecha
	call de_uno_a_otro		;5f35
	ret			;5f38
de_uno_a_otro:
	ld hl,(0f3cdh)		;5f39   ; la tabla de los sprites
	ld de,0002ch		;5f3c
	add hl,de			;5f3f
	ld a,0d0h		;5f40   ; se acaban los sprites
	call 0004dh		;5f42   ; BIOS WRTVRM - Writes data in VRAM
	call de_donde_a_donde		;5f45   ; b, desde; c, hasta
un_paso_del_vuelo:
	push bc			;5f48
	ld a,(0e83fh)		;5f49   ; la velocidad de los mensajes
	inc a			;5f4c
	inc a			;5f4d
segun_la_velocidad:
	ld b,000h		;5f4e   ; 0 veces
espera_7:
	djnz espera_7		;5f50
	dec a			;5f52
	jr nz,segun_la_velocidad		;5f53
	pop bc			;5f55
	ld a,b			;5f56
	call pon_el_dibujo		;5f57
	call es_de_los_tuyos		;5f5a   ; NZ, si pega uno de los tuyos
	jr z,hacia_la_izquierda		;5f5d
	inc b			;5f5f   ; hacia la derecha
	jr ha_llegado		;5f60
hacia_la_izquierda:
	dec b			;5f62
ha_llegado:
	ld a,b			;5f63
	cp c			;5f64   ; donde esta el otro
	jr nz,un_paso_del_vuelo		;5f65
	ld hl,(0f3cdh)		;5f67   ; la tabla de los sprites
	ld de,00028h		;5f6a
	add hl,de			;5f6d
	call 0004dh		;5f6e   ; BIOS WRTVRM - Writes data in VRAM
	ld a,0d0h		;5f71   ; fuera
	call 0004dh		;5f73   ; BIOS WRTVRM - Writes data in VRAM
	ret			;5f76
pon_el_dibujo:
	ld hl,(0f3cdh)		;5f77   ; la tabla de los sprites
	ld de,00029h		;5f7a
	add hl,de			;5f7d
	call 0004dh		;5f7e   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;5f81
	ld a,(0e8b2h)		;5f82   ; cual se dibuja, o en que fila esta la flecha
	call 0004dh		;5f85   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;5f88
	ld a,(0e8b3h)		;5f89   ; el color de la barra, o en que columna esta la flecha
	call 0004dh		;5f8c   ; BIOS WRTVRM - Writes data in VRAM
	dec hl			;5f8f
	dec hl			;5f90
	dec hl			;5f91
	ld a,078h		;5f92   ; a la altura del grupo
	call 0004dh		;5f94   ; BIOS WRTVRM - Writes data in VRAM
	ret			;5f97
de_donde_a_donde:		; b, desde; c, hasta
	call es_de_los_tuyos		;5f98   ; NZ, si pega uno de los tuyos
	jr z,lo_echan_ellos		;5f9b
	ld a,(0e857h)		;5f9d   ; quien pega
	call columna_de_uno		;5fa0
	ld b,a			;5fa3
	ld c,098h		;5fa4   ; los bichos, a la derecha
	ret			;5fa6
lo_echan_ellos:
	ld a,(0e856h)		;5fa7   ; a quien le pegan
	call columna_de_uno		;5faa
	ld c,a			;5fad
	ld b,098h		;5fae
	ret			;5fb0
columna_de_uno:
	add a,a			;5fb1   ; dos bytes cada uno
	ld e,a			;5fb2
	ld d,000h		;5fb3
	ld hl,0eca5h		;5fb5   ; donde esta cada uno en la pantalla
	add hl,de			;5fb8   ; el de ese
	ld a,(hl)			;5fb9   ; donde esta cada uno en la pantalla
	ret			;5fba

; ----------------------------------------------------------------------
; DATOS dibujos_de_la_pelea: Doce sprites: la pelota y lo que vuela en cada
;   hechizo
;   0x5fbb..0x601b  (96 bytes)
DATA_dibujos_de_la_pelea:
	defb 000h,000h,000h,000h,0ffh,000h,000h,000h,000h,01ch,03eh,07fh,07fh,07fh,03eh,01ch	; 5fbb  ..........>...>.
	defb 000h,000h,004h,002h,000h,000h,000h,000h,014h,000h,04ah,000h,008h,020h,002h,090h	; 5fcb  ..........J.. ..
	defb 000h,033h,0ffh,0cch,033h,0cch,033h,000h,000h,0cch,033h,0cch,033h,0ffh,033h,000h	; 5fdb  .3..3.3...3.3.3.
	defb 033h,0ffh,0eeh,0eeh,044h,044h,044h,000h,038h,07ah,07bh,0f5h,0edh,06fh,03eh,000h	; 5feb  3...DDD.8z{..o>.
	defb 000h,000h,009h,01eh,03ch,048h,000h,000h,010h,014h,03dh,03eh,07fh,07fh,03eh,01ch	; 5ffb  ....<H....=>..>.
	defb 000h,092h,054h,038h,0feh,038h,054h,092h,014h,010h,0bah,0adh,075h,07ah,05bh,024h	; 600b  ..T8.8T.....uz[$

; ======================================================================
; CODIGO 0x601b..0x6137  (284 bytes)
; ======================================================================


Spinner:		; dano, y la mitad de destreza
	call cuanto_dano		;601b
	call es_de_los_tuyos		;601e   ; NZ, si pega uno de los tuyos
	jr z,de_ellos_a_vosotros		;6021
	ld a,(iy+00eh)		;6023   ; su destreza
	srl a		;6026   ; la mitad
	ld (iy+00eh),a		;6028   ; su destreza
	jr aprende_y_sigue		;602b
de_ellos_a_vosotros:
	ld a,(ix+02ch)		;602d   ; su magia
	ld b,a			;6030
	ld a,(iy+037h)		;6031   ; lo que mejora su rapidez la magia
	sub b			;6034   ; os quita rapidez
	jr nc,no_tiene_mas		;6035
	xor a			;6037
no_tiene_mas:
	ld (iy+037h),a		;6038   ; lo que mejora su rapidez la magia
aprende_y_sigue:
	call aprende_el_mago		;603b
	jp a_quien_le_da		;603e
Terror:		; se escapan el doble
	call es_de_los_tuyos		;6041   ; NZ, si pega uno de los tuyos
	jr z,os_asusta		;6044
	ld hl,(0f3cbh)		;6046   ; la tabla de los dibujos de los caracteres
	ld de,(0e823h)		;6049   ; de la forma a su color, en la VRAM
	add hl,de			;604d
	ld de,00c90h		;604e
	add hl,de			;6051
	ld b,005h		;6052   ; 5 veces
una_linea_de_color:
	push bc			;6054
	push hl			;6055
	ld a,0f0h		;6056
	ld bc,00060h		;6058
	call 00056h		;605b   ; BIOS FILVRM - Fills VRAM with value
	pop hl			;605e
	ld de,00100h		;605f
	add hl,de			;6062
	pop bc			;6063
	djnz una_linea_de_color		;6064
	call un_golpe		;6066   ; el ruido
	call espera_de_lectura		;6069   ; mas larga cuanto mas alto el numero
	ld a,(0e8b7h)		;606c   ; que bicho es; 0, gente
	call dibuja_al_primero		;606f   ; en grande
	call dibuja_a_los_de_detras		;6072   ; en pequeno
	ld a,(0eca0h)		;6075   ; lo que se escapa el bicho
	add a,a			;6078   ; por 2
	ld (0eca0h),a		;6079   ; lo que se escapa el bicho
	xor a			;607c
	ld (0ec9ch),a		;607d   ; el dano que hace el hechizo a todos
	call aprende_el_mago		;6080
	jp a_quien_le_da		;6083
os_asusta:
	ld hl,(0f3cbh)		;6086   ; la tabla de los dibujos de los caracteres
	ld de,(0e823h)		;6089   ; de la forma a su color, en la VRAM
	add hl,de			;608d
	ld de,00e10h		;608e
	add hl,de			;6091
	ld b,003h		;6092   ; 3 veces
os_asusta_p1:
	push bc			;6094
	push hl			;6095
	ld a,0f0h		;6096
	ld bc,00078h		;6098
	call 00056h		;609b   ; BIOS FILVRM - Fills VRAM with value
	pop hl			;609e
	ld de,00100h		;609f
	add hl,de			;60a2
	pop bc			;60a3
	djnz os_asusta_p1		;60a4
	call un_golpe		;60a6   ; el ruido
	call espera_de_lectura		;60a9   ; mas larga cuanto mas alto el numero
	call dibuja_al_grupo_2		;60ac
	xor a			;60af
	ld (0ec9ch),a		;60b0   ; el dano que hace el hechizo a todos
	jp a_quien_le_da		;60b3
Mallock:		; dano, y hasta doce mas
	call cuanto_dano		;60b6
	ld c,00ch		;60b9   ; doce
	call azar_mas_C		;60bb   ; A, un azar menor que C, mas C
	ld (0e8a4h),a		;60be   ; lo que le quita
	jp a_quien_le_da		;60c1
Cloud:		; la mitad de destreza a todos
	call es_de_los_tuyos		;60c4   ; NZ, si pega uno de los tuyos
	jr z,nube_sobre_vosotros		;60c7
	ld b,014h		;60c9   ; veinte motas
una_mota:
	push bc			;60cb
	call azar		;60cc   ; un byte
	and 038h		;60cf
	ld c,a			;60d1
	push bc			;60d2
	call azar		;60d3   ; un byte
	pop bc			;60d6
	and 003h		;60d7
	ld b,a			;60d9
	ld hl,(0f3cbh)		;60da   ; la tabla de los dibujos de los caracteres
	ld de,00d90h		;60dd
	add hl,de			;60e0
	add hl,bc			;60e1
	ex de,hl			;60e2
	ld hl,06137h		;60e3
	call escribe_hasta_el_cero_2_p2		;60e6
	pop bc			;60e9
	djnz una_mota		;60ea
	jr a_todos		;60ec
nube_sobre_vosotros:
	ld b,014h		;60ee
una_mota_2:
	push bc			;60f0
	ld c,00dh		;60f1   ; del 0 al 12
	call azar_hasta_C		;60f3   ; A, un azar menor que C
	add a,a			;60f6   ; por 8
	add a,a			;60f7
	add a,a			;60f8
	ld c,a			;60f9
	push bc			;60fa
	call azar		;60fb   ; un byte
	pop bc			;60fe
	and 001h		;60ff
	ld b,a			;6101
	ld hl,(0f3cbh)		;6102   ; la tabla de los dibujos de los caracteres
	ld de,00e18h		;6105
	add hl,de			;6108
	add hl,bc			;6109
	ex de,hl			;610a
	ld hl,06137h		;610b
	call escribe_hasta_el_cero_2_p2		;610e
	pop bc			;6111
	djnz una_mota_2		;6112
a_todos:
	xor a			;6114   ; a cero
	ld (0e8a4h),a		;6115   ; lo que le quita
	ld (0ec9ch),a		;6118   ; el dano que hace el hechizo a todos
	ld a,(0e8b5h)		;611b   ; cuantos son ellos
	ld b,a			;611e
la_de_uno_2:
	push bc			;611f
	ld a,005h		;6120
	add a,b			;6122
	call ficha_de		;6123   ; IX, los datos del numero A
	ld a,(ix+00eh)		;6126   ; su destreza
	srl a		;6129   ; la mitad
	ld (ix+00eh),a		;612b   ; su destreza
	pop bc			;612e
	djnz la_de_uno_2		;612f
	call aprende_el_mago		;6131
	jp a_quien_le_da		;6134

; ----------------------------------------------------------------------
; DATOS nube: Dos caracteres que se mezclan
;   0x6137..0x6147  (16 bytes)
DATA_nube:
	defb 014h,000h,04ah,000h,008h,020h,002h,090h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 6137  ..J.. ..........

; ======================================================================
; CODIGO 0x6147..0x61fb  (180 bytes)
; ======================================================================


Flame:		; solo dano
	call cuanto_dano		;6147
	jp a_quien_le_da		;614a
Run:		; os saca de la pelea
	ld c,020h		;614d   ; hacia cualquier lado
	call azar_hasta_C		;614f   ; A, un azar menor que C
	and 003h		;6152
	ld (0e831h),a		;6154   ; hacia donde mira: norte, este, sur, oeste
	call un_paso		;6157   ; X e Y, una casilla adelante
	ld a,002h		;615a   ; se acabo
	ld (0ec9ah),a		;615c   ; que pasa al acabar el asalto; o lo que tira para la vida
	jp a_quien_le_da		;615f
Ice:		; solo dano
	call cuanto_dano		;6162
	jp a_quien_le_da		;6165
Doubler:		; los de su lado pegan el doble en este asalto
	ld a,(0e857h)		;6168   ; quien pega
	inc a			;616b
	ld (0e846h),a		;616c   ; de que lado han echado Doubler: menos de 6, los tuyos
	ret			;616f
Aqua:		; solo dano
	call cuanto_dano		;6170
	jp a_quien_le_da		;6173
Sonic:		; dano a todos: la mitad de su magia
	ld hl,(0f3cdh)		;6176   ; la tabla de los sprites
	ld de,0002ch		;6179
	add hl,de			;617c
	ld a,0d0h		;617d
	call 0004dh		;617f   ; BIOS WRTVRM - Writes data in VRAM
	call es_de_los_tuyos		;6182   ; NZ, si pega uno de los tuyos
	jr z,sobre_vosotros		;6185
	ld hl,00c90h		;6187
	jr donde_cae		;618a
sobre_vosotros:
	ld hl,00c28h		;618c
donde_cae:
	ld (0e8b2h),hl		;618f   ; cual se dibuja, o en que fila esta la flecha
	ld b,014h		;6192   ; veinte gotas
una_gota:
	push bc			;6194
	ld c,00ch		;6195   ; del 0 al 11
	call azar_hasta_C		;6197   ; A, un azar menor que C
	add a,a			;619a   ; por 8
	add a,a			;619b
	add a,a			;619c
	ld e,a			;619d
	ld d,000h		;619e
	ld hl,(0e8b2h)		;61a0   ; cual se dibuja, o en que fila esta la flecha
	add hl,de			;61a3
	push hl			;61a4
	ld c,l			;61a5
	ld b,020h		;61a6
cae_un_punto:
	ld hl,(0f3cdh)		;61a8   ; la tabla de los sprites
	ld de,00028h		;61ab
	add hl,de			;61ae
	ld a,080h		;61af
	sub b			;61b1
	call 0004dh		;61b2   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;61b5
	ld a,c			;61b6
	call 0004dh		;61b7   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;61ba
	ld a,011h		;61bb
	call 0004dh		;61bd   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;61c0
	ld a,004h		;61c1
	call 0004dh		;61c3   ; BIOS WRTVRM - Writes data in VRAM
	push bc			;61c6
	ld a,(0e83fh)		;61c7   ; la velocidad de los mensajes
	inc a			;61ca
espera_8:
	ld b,0a0h		;61cb   ; 160 veces
espera_9:
	djnz espera_9		;61cd
	dec a			;61cf
	jr nz,espera_8		;61d0
	pop bc			;61d2
	djnz cae_un_punto		;61d3
	pop hl			;61d5
	ld de,00400h		;61d6
	add hl,de			;61d9
	ex de,hl			;61da
	ld hl,061fbh		;61db
	call escribe_hasta_el_cero_2_p2		;61de
	pop bc			;61e1
	djnz una_gota		;61e2
	ld hl,(0f3cdh)		;61e4   ; la tabla de los sprites
	ld de,00028h		;61e7
	add hl,de			;61ea
	ld a,0d0h		;61eb
	call 0004dh		;61ed   ; BIOS WRTVRM - Writes data in VRAM
	ld a,(ix+02ch)		;61f0   ; su magia
	srl a		;61f3   ; la mitad de su magia
	ld (0ec9ch),a		;61f5   ; el dano que hace el hechizo a todos
	jp a_quien_le_da		;61f8

; ----------------------------------------------------------------------
; DATOS gota: Lo que cae con Sonic
;   0x61fb..0x620b  (16 bytes)
DATA_gota:
	defb 038h,07ah,07bh,0f5h,0edh,06fh,03eh,000h,040h,040h,040h,040h,040h,040h,040h,040h	; 61fb  8z{..o>.@@@@@@@@

; ======================================================================
; CODIGO 0x620b..0x640f  (516 bytes)
; ======================================================================


Volt:		; solo dano
	call cuanto_dano		;620b
	jp a_quien_le_da		;620e
Fire:		; dano a todos: toda su magia
	ld bc,01308h		;6211
	call cuatro_rayos		;6214
	ld a,(ix+02ch)		;6217   ; su magia
	ld (0ec9ch),a		;621a   ; el dano que hace el hechizo a todos
	jp a_quien_le_da		;621d
Sunray:		; dano, y hasta su magia mas
	call cuanto_dano		;6220
	ld c,(ix+02ch)		;6223   ; su magia
	call azar_mas_C		;6226   ; A, un azar menor que C, mas C
	ld (0e8a4h),a		;6229   ; lo que le quita
	jp a_quien_le_da		;622c
Magma:		; dano a todos: el triple de su magia
	ld bc,01508h		;622f
	call cuatro_rayos		;6232
	ld a,(ix+02ch)		;6235   ; su magia
	add a,a			;6238   ; por 2
	add a,(ix+02ch)		;6239   ; por tres
	ld (0ec9ch),a		;623c   ; el dano que hace el hechizo a todos
	jp a_quien_le_da		;623f
cuatro_rayos:
	ld a,b			;6242
	ld (0e8b2h),a		;6243   ; cual se dibuja, o en que fila esta la flecha
	ld a,c			;6246
	ld (0e8b3h),a		;6247   ; el color de la barra, o en que columna esta la flecha
	call es_de_los_tuyos		;624a   ; NZ, si pega uno de los tuyos
	jr z,sobre_vosotros_2		;624d
	ld a,090h		;624f
	jr por_donde		;6251
sobre_vosotros_2:
	ld a,040h		;6253
por_donde:
	ld b,004h		;6255
un_rayo:
	push af			;6257
	ld a,004h		;6258
	sub b			;625a
	add a,a			;625b   ; por 8
	add a,a			;625c
	add a,a			;625d
	ld e,a			;625e
	ld d,000h		;625f
	ld hl,(0f3cdh)		;6261   ; la tabla de los sprites
	add hl,de			;6264
	ld de,00028h		;6265
	add hl,de			;6268
	ld a,078h		;6269
	call 0004dh		;626b   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;626e
	pop af			;626f
	push af			;6270
	call 0004dh		;6271   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;6274
	ld a,(0e8b2h)		;6275   ; cual se dibuja, o en que fila esta la flecha
	call 0004dh		;6278   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;627b
	ld a,(0e8b3h)		;627c   ; el color de la barra, o en que columna esta la flecha
	call 0004dh		;627f   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;6282
	ld a,080h		;6283
	call 0004dh		;6285   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;6288
	pop af			;6289
	push af			;628a
	add a,004h		;628b
	call 0004dh		;628d   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;6290
	ld a,(0e8b2h)		;6291   ; cual se dibuja, o en que fila esta la flecha
	call 0004dh		;6294   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;6297
	ld a,(0e8b3h)		;6298   ; el color de la barra, o en que columna esta la flecha
	call 0004dh		;629b   ; BIOS WRTVRM - Writes data in VRAM
	pop af			;629e
	add a,008h		;629f
	djnz un_rayo		;62a1
	call espera_de_lectura		;62a3   ; mas larga cuanto mas alto el numero
	call espera_de_lectura		;62a6   ; mas larga cuanto mas alto el numero
	ret			;62a9
aprende_el_mago:
	call es_de_los_tuyos		;62aa   ; NZ, si pega uno de los tuyos
	ret z			;62ad
	ld a,(ix+02bh)		;62ae   ; su nivel de mago: 0, es guerrero
	cp 007h		;62b1   ; hasta el nivel siete
	jr c,segun_su_nivel		;62b3
	ld a,007h		;62b5
segun_su_nivel:
	push af			;62b7
	ld c,008h		;62b8   ; hasta ocho, por el numero del hechizo
	call azar_mas_C		;62ba   ; A, un azar menor que C, mas C
	ld e,(ix+02eh)		;62bd   ; que hechizo echa
	call multiplica		;62c0   ; a por e, en hl
	pop af			;62c3
cuanto_mas_sabe_menos_aprende:
	srl l		;62c4   ; entre 2
	dec a			;62c6
	jr nz,cuanto_mas_sabe_menos_aprende		;62c7
	ld a,(ix+029h)		;62c9   ; su experiencia de mago
	add a,l			;62cc
	ld (ix+029h),a		;62cd   ; su experiencia de mago
	ret			;62d0
cuanto_dano:
	ld a,(ix+02ch)		;62d1   ; su magia
	ld e,014h		;62d4   ; su magia por veinte
	call multiplica		;62d6   ; a por e, en hl
	ld a,(ix+02eh)		;62d9   ; que hechizo echa
	call divide		;62dc   ; entre el numero del hechizo
	ld a,c			;62df
	ld b,000h		;62e0
	ld c,03ch		;62e2   ; sesenta como mucho
	call entre_dos		;62e4   ; a, entre b y c
	ld e,(ix+02eh)		;62e7   ; que hechizo echa
	call multiplica		;62ea   ; por el numero del hechizo
	ld a,00ah		;62ed   ; entre diez
	call divide		;62ef   ; hl entre a: en c, lo que toca; en a, lo que sobra
	ld a,c			;62f2
	ld (0e8a4h),a		;62f3   ; lo que le quita
	call es_de_los_tuyos		;62f6   ; NZ, si pega uno de los tuyos
	jr nz,y_vuela		;62f9
	ld a,(ix+034h)		;62fb   ; sus amuletos, segunda mitad
	bit 4,a		;62fe   ; el amuleto de proteger
	jr z,y_vuela		;6300
	ld c,008h		;6302   ; hasta ocho menos
	call azar_mas_C		;6304   ; A, un azar menor que C, mas C
	ld b,a			;6307
	ld a,(0e8a4h)		;6308   ; lo que le quita
	sub b			;630b
	jr nc,algo_le_quita		;630c
	xor a			;630e   ; a cero
algo_le_quita:
	ld (0e8a4h),a		;630f   ; lo que le quita
y_vuela:
	call vuela_el_hechizo		;6312   ; los impares: un dibujo que va del uno al otro
	ret			;6315
a_quien_le_da:
	call borra_los_mensajes		;6316   ; cinco filas
	ld a,(0ec9ah)		;6319   ; que pasa al acabar el asalto; o lo que tira para la vida
	cp 002h		;631c   ; se los ha llevado: ya esta
	ret z			;631e
	ld a,(ix+02eh)		;631f   ; que hechizo echa
	bit 0,a		;6322   ; los impares, a uno
	jr nz,a_uno_solo		;6324
	ld a,(0ec9ch)		;6326   ; el dano que hace el hechizo a todos
	or a			;6329   ; no hace dano
	ret z			;632a
	ld c,a			;632b
	call azar_mas_C		;632c   ; A, un azar menor que C, mas C
	ld (0e8a4h),a		;632f   ; lo que le quita
	call es_de_los_tuyos		;6332   ; NZ, si pega uno de los tuyos
	jr z,a_cada_uno_de_vosotros		;6335
	ld a,(0e8b5h)		;6337   ; cuantos son ellos
	ld b,a			;633a
a_cada_bicho:
	push bc			;633b
	push ix		;633c
	ld a,(0e8b5h)		;633e   ; cuantos son ellos
	sub b			;6341
	add a,005h		;6342
	ld (0e856h),a		;6344   ; a quien le pegan
	inc a			;6347
	call ficha_de		;6348   ; IX, los datos del numero A
	push ix		;634b
	pop iy		;634d
	pop ix		;634f
	push ix		;6351
	ld a,0f0h		;6353
	ld (0e8a8h),a		;6355   ; el color de las letras
	call a_un_bicho		;6358
	pop ix		;635b
	pop bc			;635d
	djnz a_cada_bicho		;635e
	ret			;6360
a_cada_uno_de_vosotros:
	ld a,(0e8b4h)		;6361   ; cuantos son en el grupo
	ld b,a			;6364
a_uno_de_vosotros:
	push bc			;6365
	push ix		;6366
	ld a,(0e8b4h)		;6368   ; cuantos son en el grupo
	sub b			;636b
	ld (0e856h),a		;636c   ; a quien le pegan
	inc a			;636f
	call ficha_de		;6370   ; IX, los datos del numero A
	push ix		;6373
	pop iy		;6375
	pop ix		;6377
	push ix		;6379
	ld a,090h		;637b
	ld (0e8a8h),a		;637d   ; el color de las letras
	call quita_vida		;6380
	pop ix		;6383
	pop bc			;6385
	djnz a_uno_de_vosotros		;6386
	ret			;6388
a_uno_solo:
	call es_de_los_tuyos		;6389   ; NZ, si pega uno de los tuyos
	jr z,quita_vida		;638c
a_un_bicho:
	call lo_cura		;638e   ; le hace dano o lo cura
	jr nz,quita_vida		;6391
	ld a,(0e8a4h)		;6393   ; lo que le quita
	inc a			;6396   ; lo cura
	ld (0e8a4h),a		;6397   ; lo que le quita
	add a,(iy+00dh)		;639a   ; su vida, entera
	jr nc,su_vida_entera_2		;639d
	ld a,0fah		;639f
su_vida_entera_2:
	ld (iy+00dh),a		;63a1   ; su vida, entera
	ld a,(0e8a4h)		;63a4   ; lo que le quita
	add a,(iy+00ch)		;63a7   ; su vida
	jr nc,ya_curado		;63aa
	ld a,0fah		;63ac
ya_curado:
	ld (iy+00ch),a		;63ae   ; su vida
	ld a,(0e8a4h)		;63b1   ; lo que le quita
	neg		;63b4   ; para decirlo con un menos
	ld (0e8a4h),a		;63b6   ; lo que le quita
	jp menos_la_defensa_p6		;63b9
quita_vida:
	ld a,(0eca3h)		;63bc   ; contra que amuletos es flojo, primera mitad; 80h, los hechizos lo curan
	and 080h		;63bf   ; es de los raros
	jr z,menos_su_magia		;63c1
	ld a,(ix+02eh)		;63c3   ; que hechizo echa
	cp 007h		;63c6   ; Ice
	jr nz,menos_su_magia		;63c8
	cp 009h		;63ca   ; Aqua
	jr nz,menos_su_magia		;63cc
	ld a,(0e8a4h)		;63ce   ; lo que le quita
	add a,a			;63d1   ; el doble
	ld (0e8a4h),a		;63d2   ; lo que le quita
menos_su_magia:
	ld b,(iy+02ch)		;63d5   ; su magia
	srl b		;63d8   ; la mitad de la que tenga el otro lo protege
	ld a,(0e8a4h)		;63da   ; lo que le quita
	sub b			;63dd
	ld (0e8a4h),a		;63de   ; lo que le quita
	jp nc,menos_la_defensa_p3		;63e1
	xor a			;63e4   ; a cero
	ld (0e8a4h),a		;63e5   ; lo que le quita
	jp menos_la_defensa_p3		;63e8
lo_cura:		; z si se lo come
	xor a			;63eb
	ld (0ec99h),a		;63ec   ; 1, el hechizo no les hace dano
	ld a,(0eca3h)		;63ef   ; contra que amuletos es flojo, primera mitad; 80h, los hechizos lo curan
	and 080h		;63f2   ; de los que comen magia
	jr nz,segun_el_hechizo		;63f4
	ld a,001h		;63f6
	ld (0ec99h),a		;63f8   ; 1, el hechizo no les hace dano
	or a			;63fb
	ret			;63fc
segun_el_hechizo:
	ld a,(ix+02eh)		;63fd   ; que hechizo echa
	cp 005h		;6400   ; Flame no
	ret z			;6402
	cp 00ch		;6403   ; Fire tampoco
	ret z			;6405
	cp 00eh		;6406   ; ni Magma
	ret z			;6408
	ld a,001h		;6409
	ld (0ec99h),a		;640b   ; 1, el hechizo no les hace dano
	ret			;640e

; ----------------------------------------------------------------------
; DATOS mensaje_640f: "spellを"
;   0x640f..0x641d  (14 bytes)
DATA_mensaje_640f:
	defb 020h,073h,070h,065h,06ch,06ch,0a6h,00dh,00dh,020h,020h,020h,020h,000h	; 640f   spell...    .

; ----------------------------------------------------------------------
; DATOS mensaje_641d: "に"
;   0x641d..0x6420  (3 bytes)
DATA_mensaje_641d:
	defb 0c6h,020h,000h	; 641d

; ----------------------------------------------------------------------
; DATOS mensaje_6420: "かけた!"
;   0x6420..0x6425  (5 bytes)
DATA_mensaje_6420:
	defb 0b6h,0b9h,0c0h,021h,000h	; 6420

; ----------------------------------------------------------------------
; DATOS mensaje_6425: "まほうが ききません!!"
;   0x6425..0x6437  (18 bytes)
DATA_mensaje_6425:
	defb 013h,020h,020h,020h,0cfh,0ceh,0b3h,0b6h,0deh,020h,0b7h,0b7h,0cfh,0beh,0ddh,021h	; 6425  .   ..... .....!
	defb 021h,000h	; 6435

; ----------------------------------------------------------------------
; DATOS mensaje_6437: "Spinner"
;   0x6437..0x643f  (8 bytes)
DATA_mensaje_6437:
	defb 053h,070h,069h,06eh,06eh,065h,072h,000h	; 6437  Spinner.

; ----------------------------------------------------------------------
; DATOS mensaje_643f: "Terror"
;   0x643f..0x6446  (7 bytes)
DATA_mensaje_643f:
	defb 054h,065h,072h,072h,06fh,072h,000h	; 643f

; ----------------------------------------------------------------------
; DATOS mensaje_6446: "Mallock"
;   0x6446..0x644e  (8 bytes)
DATA_mensaje_6446:
	defb 04dh,061h,06ch,06ch,06fh,063h,06bh,000h	; 6446  Mallock.

; ----------------------------------------------------------------------
; DATOS mensaje_644e: "Cloud"
;   0x644e..0x6454  (6 bytes)
DATA_mensaje_644e:
	defb 043h,06ch,06fh,075h,064h,000h	; 644e

; ----------------------------------------------------------------------
; DATOS mensaje_6454: "Flame"
;   0x6454..0x645a  (6 bytes)
DATA_mensaje_6454:
	defb 046h,06ch,061h,06dh,065h,000h	; 6454

; ----------------------------------------------------------------------
; DATOS mensaje_645a: "Run"
;   0x645a..0x645e  (4 bytes)
DATA_mensaje_645a:
	defb 052h,075h,06eh,000h	; 645a

; ----------------------------------------------------------------------
; DATOS mensaje_645e: "Ice"
;   0x645e..0x6462  (4 bytes)
DATA_mensaje_645e:
	defb 049h,063h,065h,000h	; 645e

; ----------------------------------------------------------------------
; DATOS mensaje_6462: "Doubler"
;   0x6462..0x646a  (8 bytes)
DATA_mensaje_6462:
	defb 044h,06fh,075h,062h,06ch,065h,072h,000h	; 6462  Doubler.

; ----------------------------------------------------------------------
; DATOS mensaje_646a: "Aqua"
;   0x646a..0x646f  (5 bytes)
DATA_mensaje_646a:
	defb 041h,071h,075h,061h,000h	; 646a

; ----------------------------------------------------------------------
; DATOS mensaje_646f: "Sonic"
;   0x646f..0x6475  (6 bytes)
DATA_mensaje_646f:
	defb 053h,06fh,06eh,069h,063h,000h	; 646f

; ----------------------------------------------------------------------
; DATOS mensaje_6475: "Volt"
;   0x6475..0x647a  (5 bytes)
DATA_mensaje_6475:
	defb 056h,06fh,06ch,074h,000h	; 6475

; ----------------------------------------------------------------------
; DATOS mensaje_647a: "Fire"
;   0x647a..0x647f  (5 bytes)
DATA_mensaje_647a:
	defb 046h,069h,072h,065h,000h	; 647a

; ----------------------------------------------------------------------
; DATOS mensaje_647f: "Sunray"
;   0x647f..0x6486  (7 bytes)
DATA_mensaje_647f:
	defb 053h,075h,06eh,072h,061h,079h,000h	; 647f

; ----------------------------------------------------------------------
; DATOS mensaje_6486: "Magma"
;   0x6486..0x648c  (6 bytes)
DATA_mensaje_6486:
	defb 04dh,061h,067h,06dh,061h,000h	; 6486

; ======================================================================
; CODIGO 0x648c..0x6886  (1018 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL ARMA =====
; ----------------------------------------------------------------------
el_genio_pega:
	call un_golpe		;648c   ; el ruido
	jp cae		;648f
con_el_arma:
	ld a,(ix+010h)		;6492   ; su arma; FFh, es el genio
	cp 0ffh		;6495   ; es el genio
	jr z,el_genio_pega		;6497
	ld a,(iy+010h)		;6499   ; su arma; FFh, es el genio
	cp 0ffh		;649c   ; le pegan al genio
	jr z,acierta_o_no_p1		;649e
	ld c,064h		;64a0   ; de uno a cien
	call azar_hasta_C		;64a2   ; A, un azar menor que C
	inc a			;64a5
	ld (0e8a3h),a		;64a6   ; un azar del 1 al 100
	ld a,(0e857h)		;64a9   ; quien pega
	cp 005h		;64ac
	jr nc,acierta_o_no		;64ae   ; su destreza por setenta, contra la del otro por un azar
	sub (ix+037h)		;64b0   ; lo que mejora su rapidez la magia
acierta_o_no:		; su destreza por setenta, contra la del otro por un azar
	ld a,(ix+00eh)		;64b3   ; su destreza
	ld e,046h		;64b6   ; setenta
	call multiplica		;64b8   ; a por e, en hl
	push hl			;64bb
	ld e,(iy+00eh)		;64bc   ; su destreza
	ld a,(0e8a3h)		;64bf   ; un azar del 1 al 100
	call multiplica		;64c2   ; a por e, en hl
	pop de			;64c5
	or a			;64c6   ; sin acarreo, para restar
	sbc hl,de		;64c7
	jr c,dano_del_arma		;64c9
acierta_o_no_p1:
	ld hl,06886h		;64cb
	call escribe_un_mensaje		;64ce   ; el primer byte es la fila
	call nombre_del_otro		;64d1   ; lo escribe
	ld hl,0688eh		;64d4   ; "…"
	call escribe_hasta_el_cero_2		;64d7   ; lo escribe
	call nombre_del_que_pega		;64da   ; lo escribe
	ld hl,06898h		;64dd   ; "…lo esquiva"
	call escribe_hasta_el_cero_2		;64e0   ; lo escribe
	jp tiempo_para_leer		;64e3
por_el_doble:
	push af			;64e6
	push de			;64e7
	call es_de_los_tuyos		;64e8   ; NZ, si pega uno de los tuyos
	jr z,es_de_ellos		;64eb
	ld a,(0e846h)		;64ed   ; de que lado han echado Doubler: menos de 6, los tuyos
	cp 006h		;64f0   ; Doubler lo echo uno de los tuyos
	jr nc,tal_cual		;64f2
no_es_el:
	pop af			;64f4
	pop de			;64f5
	sla e		;64f6   ; el arma, por dos
	ret			;64f8
es_de_ellos:
	ld a,(0e846h)		;64f9   ; de que lado han echado Doubler: menos de 6, los tuyos
	cp 006h		;64fc
	jr nc,no_es_el		;64fe
tal_cual:
	pop de			;6500
	pop af			;6501
	ret			;6502
dano_del_arma:
	ld c,005h		;6503   ; algo al azar
	call azar_hasta_C		;6505   ; A, un azar menor que C
	ld e,(ix+010h)		;6508   ; su arma; FFh, es el genio
	call por_el_doble		;650b   ; Doubler
	call multiplica		;650e   ; a por e, en hl
	ld e,l			;6511
	ld a,(ix+00fh)		;6512   ; su fuerza
	call multiplica		;6515   ; a por e, en hl
	ld a,046h		;6518   ; entre setenta
	call divide		;651a   ; hl entre a: en c, lo que toca; en a, lo que sobra
	inc c			;651d
	ld a,c			;651e
	ld (0e8a5h),a		;651f   ; lo que le quitaria sin defensa
	call es_de_los_tuyos		;6522   ; NZ, si pega uno de los tuyos
	jr z,suma_los_amuletos_p1		;6525
	ld a,(0eca3h)		;6527   ; contra que amuletos es flojo, primera mitad; 80h, los hechizos lo curan
	and (ix+033h)		;652a   ; lleva el amuleto que mata a ese bicho
	ld b,a			;652d
	ld a,(0eca4h)		;652e   ; contra que amuletos es flojo, segunda mitad
	and (ix+034h)		;6531   ; o de la otra mitad
	add a,b			;6534
	ld b,000h		;6535
	or a			;6537
	jr z,amuleto_de_golpear		;6538
	ld b,001h		;653a   ; una parte mas
amuleto_de_golpear:
	ld a,(ix+034h)		;653c   ; sus amuletos, segunda mitad
	bit 3,a		;653f   ; dos partes mas
	jr z,suma_los_amuletos		;6541
	inc b			;6543
	inc b			;6544
suma_los_amuletos:
	ld e,b			;6545
	ld a,(0e8a5h)		;6546   ; lo que le quitaria sin defensa
	call multiplica		;6549   ; a por e, en hl
	ld a,(0e8a5h)		;654c   ; lo que le quitaria sin defensa
	add a,l			;654f
	ld (0e8a5h),a		;6550   ; lo que le quitaria sin defensa
suma_los_amuletos_p1:
	ld a,(0e8a3h)		;6553   ; un azar del 1 al 100
	cp 002h		;6556   ; uno de cada cien: golpe bueno
	jr nc,menos_la_defensa		;6558
	ld hl,068d5h		;655a   ; "*** GOOD SHOT!! ***"
	call escribe_un_mensaje		;655d   ; el primer byte es la fila
	ld a,(0e8a5h)		;6560   ; lo que le quitaria sin defensa
	ld e,003h		;6563   ; vez y media
	call multiplica		;6565   ; a por e, en hl
	ld a,002h		;6568
	call divide		;656a   ; hl entre a: en c, lo que toca; en a, lo que sobra
	ld a,c			;656d
	ld (0e8a5h),a		;656e   ; lo que le quitaria sin defensa
menos_la_defensa:
	ld a,(0e8a5h)		;6571   ; lo que le quitaria sin defensa
	sub (iy+011h)		;6574   ; su defensa
	jr nc,menos_la_defensa_p1		;6577
	xor a			;6579   ; a cero
menos_la_defensa_p1:
	ld (0e8a4h),a		;657a   ; lo que le quita
	call es_de_los_tuyos		;657d   ; NZ, si pega uno de los tuyos
	jr z,menos_la_defensa_p2		;6580
	ld a,(0e8a4h)		;6582   ; lo que le quita
	add a,(ix+022h)		;6585   ; lo que mejora su arma la magia
	ld (0e8a4h),a		;6588   ; lo que le quita
	jr menos_la_defensa_p3		;658b
menos_la_defensa_p2:
	ld a,(0e8a4h)		;658d   ; lo que le quita
	sub (iy+023h)		;6590   ; lo que mejora su armadura la magia
	ld (0e8a4h),a		;6593   ; lo que le quita
	jr nc,menos_la_defensa_p3		;6596
	xor a			;6598   ; a cero
	ld (0e8a4h),a		;6599   ; lo que le quita
menos_la_defensa_p3:
	ld a,(0e8a4h)		;659c   ; lo que le quita
	or a			;659f
	jr nz,menos_la_defensa_p4		;65a0
	ld hl,06886h		;65a2
	call escribe_un_mensaje		;65a5   ; el primer byte es la fila
	call nombre_del_otro		;65a8   ; lo escribe
	ld hl,0688eh		;65ab   ; "…"
	call escribe_hasta_el_cero_2		;65ae   ; lo escribe
	call nombre_del_que_pega		;65b1   ; lo escribe
	ld hl,068a0h		;65b4   ; "…lo para"
	call escribe_hasta_el_cero_2		;65b7   ; lo escribe
	jp tiempo_para_leer		;65ba
menos_la_defensa_p4:
	ld a,(0e8a4h)		;65bd   ; lo que le quita
	ld c,a			;65c0
	ld a,(iy+00ch)		;65c1   ; su vida
	sub c			;65c4
	jr nc,menos_la_defensa_p5		;65c5
	xor a			;65c7
menos_la_defensa_p5:
	ld (iy+00ch),a		;65c8   ; su vida
menos_la_defensa_p6:
	call un_golpe		;65cb   ; el ruido
	call es_de_los_tuyos		;65ce   ; NZ, si pega uno de los tuyos
	jr z,menos_la_defensa_p8		;65d1
	ld hl,(0e84bh)		;65d3   ; la vida que les queda
	ld a,(0e8a4h)		;65d6   ; lo que le quita
	ld e,a			;65d9
	ld d,000h		;65da
	or a			;65dc   ; sin acarreo, para restar
	sbc hl,de		;65dd
	jr nc,menos_la_defensa_p7		;65df
	ld hl,00001h		;65e1
menos_la_defensa_p7:
	ld (0e84bh),hl		;65e4   ; la vida que les queda
	jr sigue_en_pie		;65e7
menos_la_defensa_p8:
	ld hl,(0e84dh)		;65e9   ; la vida de los tuyos
	ld a,(0e8a4h)		;65ec   ; lo que le quita
	ld e,a			;65ef
	ld d,000h		;65f0
	or a			;65f2   ; sin acarreo, para restar
	sbc hl,de		;65f3
	jr nc,menos_la_defensa_p9		;65f5
	ld hl,00001h		;65f7
menos_la_defensa_p9:
	ld (0e84dh),hl		;65fa   ; la vida de los tuyos
sigue_en_pie:
	ld a,(iy+00ch)		;65fd   ; su vida
	or a			;6600
	jr z,cae		;6601
	ld hl,06886h		;6603
	call escribe_un_mensaje		;6606   ; el primer byte es la fila
	call nombre_del_que_pega		;6609   ; lo escribe
	ld hl,068c7h		;660c   ; "…"
	call escribe_hasta_el_cero_2		;660f   ; lo escribe
	call nombre_del_otro		;6612   ; lo escribe
	ld hl,068aah		;6615   ; "…a"
	call escribe_hasta_el_cero_2		;6618   ; lo escribe
	call es_de_los_tuyos		;661b   ; NZ, si pega uno de los tuyos
	jr z,sigue_en_pie_p1		;661e
	call lo_cura		;6620   ; z si se lo come
	jr nz,sigue_en_pie_p1		;6623
	ld a,(0e8a4h)		;6625   ; lo que le quita
	neg		;6628   ; cambia de signo
	ld (0e8a4h),a		;662a   ; lo que le quita
	ld a,02dh		;662d
	call escribe_una_letra		;662f   ; una letra, donde toque
sigue_en_pie_p1:
	ld a,(0e8a4h)		;6632   ; lo que le quita
	call numero_de_un_byte		;6635   ; sin ceros delante
	ld hl,068b4h		;6638   ; "¡…de daño!"
	call escribe_hasta_el_cero_2		;663b   ; lo escribe
	ld a,0f0h		;663e
	ld (0e8a8h),a		;6640   ; el color de las letras
	call es_de_los_tuyos		;6643   ; NZ, si pega uno de los tuyos
	jp z,y_aprende		;6646
	call pinta_sus_vidas		;6649
	jp y_aprende		;664c
cae:
	ld hl,06886h		;664f
	call escribe_un_mensaje		;6652   ; el primer byte es la fila
	call nombre_del_que_pega		;6655   ; lo escribe
	ld hl,0688eh		;6658   ; "…"
	call escribe_hasta_el_cero_2		;665b   ; lo escribe
	call nombre_del_otro		;665e   ; lo escribe
	ld hl,068cch		;6661   ; "¡…lo mata!"
	call escribe_hasta_el_cero_2		;6664   ; lo escribe
	ld hl,00300h		;6667
cae_p1:
	dec hl			;666a
	ld a,h			;666b
	or l			;666c
	jr nz,cae_p1		;666d
	call un_golpe		;666f   ; el ruido
	call es_de_los_tuyos		;6672   ; NZ, si pega uno de los tuyos
	jr nz,cae_uno_de_ellos		;6675
	ld a,(0e8b4h)		;6677   ; cuantos son en el grupo
	dec a			;667a
	jr z,cae_uno_de_los_tuyos		;667b
	ld a,005h		;667d
	ld (0e85ah),a		;667f   ; desde cual se corrige
	ld a,(0e8b5h)		;6682   ; cuantos son ellos
	add a,004h		;6685
	ld (0e85bh),a		;6687   ; hasta cual
	ld a,(0e8b4h)		;668a   ; cuantos son en el grupo
	dec a			;668d
	dec a			;668e
	ld (0e85ch),a		;668f   ; hasta cual se corre
	call la_mitad_p1		;6692
	call borra_del_orden		;6695
cae_uno_de_los_tuyos:
	ld a,(0e856h)		;6698   ; a quien le pegan
	inc a			;669b
	call quita_a_uno		;669c   ; los de detras, un sitio adelante
	jr cae_uno_de_ellos_p2		;669f
cae_uno_de_ellos:
	ld a,(0e8b5h)		;66a1   ; cuantos son ellos
	dec a			;66a4
	ld (0e8b5h),a		;66a5   ; cuantos son ellos
	cp 006h		;66a8
	jr c,cae_uno_de_ellos_p1		;66aa
	ld a,005h		;66ac
cae_uno_de_ellos_p1:
	ld (0e8b6h),a		;66ae   ; cuantos de ellos se ven
	or a			;66b1
	jr z,cae_uno_de_ellos_p2		;66b2
	xor a			;66b4   ; a cero
	ld (0e85ah),a		;66b5   ; desde cual se corrige
	ld a,(0e8b4h)		;66b8   ; cuantos son en el grupo
	dec a			;66bb
	ld (0e85bh),a		;66bc   ; hasta cual
	ld a,(0e8b5h)		;66bf   ; cuantos son ellos
	add a,003h		;66c2
	ld (0e85ch),a		;66c4   ; hasta cual se corre
	call la_mitad_p1		;66c7
	call borra_del_orden		;66ca
	call corre_los_datos		;66cd   ; los de detras, un sitio adelante
cae_uno_de_ellos_p2:
	ld a,0f0h		;66d0
	ld (0e8a8h),a		;66d2   ; el color de las letras
	call pinta_a_los_enemigos		;66d5
y_aprende:
	ld a,(0ec99h)		;66d8   ; 1, el hechizo no les hace dano
	or a			;66db
	jr z,y_espera		;66dc
	call es_de_los_tuyos		;66de   ; NZ, si pega uno de los tuyos
	call nz,experiencia_del_que_pega		;66e1
y_espera:
	call dibuja_los_nombres		;66e4
tiempo_para_leer:
	ld b,002h		;66e7   ; 2 veces
espera_10:
	push bc			;66e9
	call espera_de_lectura		;66ea   ; mas larga cuanto mas alto el numero
	pop bc			;66ed
	djnz espera_10		;66ee
	call borra_los_mensajes		;66f0   ; cinco filas
	ret			;66f3
experiencia_del_que_pega:
	ld a,(0e857h)		;66f4   ; quien pega
	inc a			;66f7
	call ficha_de		;66f8   ; IX, los datos del numero A
	ld a,(ix+02bh)		;66fb   ; su nivel de mago: 0, es guerrero
	or a			;66fe   ; es mago
	jr nz,la_del_mago		;66ff
	ld a,(ix+01bh)		;6701   ; su nivel de guerrero
	call segun_el_nivel		;6704
	add a,(ix+01ch)		;6707   ; su experiencia
	jr c,tope_de_guerrero		;670a
	cp 0b4h		;670c   ; 180: al acabar, sube
	jr c,apuntala		;670e
tope_de_guerrero:
	ld a,0b4h		;6710
apuntala:
	ld (ix+01ch),a		;6712   ; su experiencia
	ret			;6715
la_del_mago:
	ld a,(ix+02eh)		;6716   ; que hechizo echa
	or a			;6719   ; con el arma no aprende
	ret z			;671a
	ld a,(ix+02bh)		;671b   ; su nivel de mago: 0, es guerrero
	call segun_el_nivel		;671e
	add a,(ix+029h)		;6721   ; su experiencia de mago
	jr c,tope_de_mago		;6724
	cp 0c8h		;6726   ; doscientos: al acabar, sube
	jr c,apuntala_2		;6728
tope_de_mago:
	ld a,0c8h		;672a
apuntala_2:
	ld (ix+029h),a		;672c   ; su experiencia de mago
	ret			;672f
segun_el_nivel:
	cp 007h		;6730
	jr c,entre_dos_por_nivel		;6732
	ld a,007h		;6734
entre_dos_por_nivel:
	ld b,a			;6736
	ld a,(0e8a4h)		;6737   ; lo que le quita
la_mitad:
	srl a		;673a   ; entre 2
	djnz la_mitad		;673c
	ld b,a			;673e
	add a,a			;673f   ; por 2
	add a,b			;6740   ; por tres
	ret			;6741
la_mitad_p1:
	ld a,(0e85ah)		;6742   ; desde cual se corrige
	ld b,a			;6745
la_mitad_p2:
	push bc			;6746
	ld a,b			;6747
	call lee_a_quien_pega		;6748   ; A, a quien pega el numero A
	ld c,a			;674b
	ld a,(0e856h)		;674c   ; a quien le pegan
	cp c			;674f
	call z,apunta_que_no_hay		;6750
	cp c			;6753
	call c,uno_menos		;6754
	pop bc			;6757
	inc b			;6758
	ld a,(0e85bh)		;6759   ; hasta cual
	cp b			;675c
	jr nc,la_mitad_p2		;675d
	ld a,(0e856h)		;675f   ; a quien le pegan
	ld b,a			;6762
la_mitad_p3:
	push bc			;6763
	ld a,b			;6764
	inc a			;6765
	call lee_a_quien_pega		;6766   ; A, a quien pega el numero A
	ld c,b			;6769
	call apunta_a_quien_pega		;676a   ; A, a quien pega el numero C
	pop bc			;676d
	inc b			;676e
	ld a,(0e85ch)		;676f   ; hasta cual se corre
	cp b			;6772
	jr nc,la_mitad_p3		;6773
	ret			;6775
apunta_que_no_hay:
	push af			;6776
	push bc			;6777
	ld c,b			;6778
	ld a,0ffh		;6779
	call apunta_a_quien_pega		;677b   ; A, a quien pega el numero C
	pop bc			;677e
	pop af			;677f
	ret			;6780
uno_menos:
	push af			;6781
	push bc			;6782
	ld a,c			;6783
	dec a			;6784
	ld c,b			;6785
	call apunta_a_quien_pega		;6786   ; A, a quien pega el numero C
	pop bc			;6789
	pop af			;678a
	ret			;678b
borra_del_orden:
	ld b,000h		;678c
borra_del_orden_p1:
	push bc			;678e
	ld a,b			;678f
	call lee_el_orden		;6790   ; A, quien pega en ese turno
	ld c,a			;6793
	ld a,(0e856h)		;6794   ; a quien le pegan
	cp c			;6797
	call z,apunta_que_no_pega		;6798
	cp 005h		;679b
	jr c,borra_del_orden_p2		;679d
	cp c			;679f
	call c,uno_menos_en_el_orden		;67a0
borra_del_orden_p2:
	cp 005h		;67a3   ; es uno de ellos
	jr nc,borra_del_orden_p3		;67a5
	ld e,a			;67a7
	ld a,004h		;67a8
	cp c			;67aa
	ld a,e			;67ab
	jr c,borra_del_orden_p3		;67ac
	cp c			;67ae
	call c,uno_menos_en_el_orden		;67af
borra_del_orden_p3:
	pop bc			;67b2
	inc b			;67b3
	ld a,(0e852h)		;67b4   ; cuantos son ellos, mas cinco
	dec a			;67b7
	cp b			;67b8
	jr nc,borra_del_orden_p1		;67b9
	ret			;67bb
apunta_que_no_pega:
	push af			;67bc
	push bc			;67bd
	ld c,b			;67be
	ld a,0ffh		;67bf
	call apunta_el_orden		;67c1   ; A, quien pega en el turno C
	pop bc			;67c4
	pop af			;67c5
	ret			;67c6
uno_menos_en_el_orden:
	push af			;67c7
	push bc			;67c8
	ld a,c			;67c9
	dec a			;67ca
	ld c,b			;67cb
	call apunta_el_orden		;67cc   ; A, quien pega en el turno C
	pop bc			;67cf
	pop af			;67d0
	ret			;67d1
corre_los_datos:		; los de detras, un sitio adelante
	ld a,(0e856h)		;67d2   ; a quien le pegan
	ld b,a			;67d5
	ld a,(0e852h)		;67d6   ; cuantos son ellos, mas cinco
	dec a			;67d9
	cp b			;67da
	ret z			;67db
	ld a,(0e856h)		;67dc   ; a quien le pegan
	ld b,a			;67df
	ld a,(0e852h)		;67e0   ; cuantos son ellos, mas cinco
	dec a			;67e3
	sub b			;67e4
	ld b,a			;67e5
	ld a,(0e856h)		;67e6   ; a quien le pegan
	inc a			;67e9
corre_la_fila:		; cuando cae uno de ellos
	push bc			;67ea
	push af			;67eb
	call ficha_de		;67ec   ; IX, los datos del numero A
	push ix		;67ef
	pop iy		;67f1
	pop af			;67f3
	push af			;67f4
	inc a			;67f5
	push af			;67f6
	call ficha_de		;67f7   ; IX, los datos del numero A
	ld a,(ix+00ch)		;67fa   ; su vida
	ld (iy+00ch),a		;67fd   ; su vida
	ld a,(ix+00dh)		;6800   ; su vida, entera
	ld (iy+00dh),a		;6803   ; su vida, entera
	ld a,(ix+00eh)		;6806   ; su destreza
	ld (iy+00eh),a		;6809   ; su destreza
	ld a,(ix+00fh)		;680c   ; su fuerza
	ld (iy+00fh),a		;680f   ; su fuerza
	ld a,(ix+010h)		;6812   ; su arma; FFh, es el genio
	ld (iy+010h),a		;6815   ; su arma; FFh, es el genio
	ld a,(ix+011h)		;6818   ; su defensa
	ld (iy+011h),a		;681b   ; su defensa
	pop af			;681e
	cp 00bh		;681f   ; los de detras tienen ficha corta
	jr nc,corre_al_siguiente		;6821
	ld a,(ix+012h)		;6823   ; su cabeza
	ld (iy+012h),a		;6826   ; su cabeza
	ld a,(ix+015h)		;6829   ; su casco
	ld (iy+015h),a		;682c   ; su casco
	ld a,(ix+013h)		;682f   ; su ropa
	ld (iy+013h),a		;6832   ; su ropa
	ld a,(ix+016h)		;6835   ; su armadura
	ld (iy+016h),a		;6838   ; su armadura
	ld a,(ix+02bh)		;683b   ; su nivel de mago: 0, es guerrero
	ld (iy+02bh),a		;683e   ; su nivel de mago: 0, es guerrero
	ld a,(ix+02eh)		;6841   ; que hechizo echa
	ld (iy+02eh),a		;6844   ; que hechizo echa
	ld a,(ix+01bh)		;6847   ; su nivel de guerrero
	ld (iy+01bh),a		;684a   ; su nivel de guerrero
corre_al_siguiente:
	push ix		;684d
	pop hl			;684f
	push iy		;6850
	pop de			;6852
	ld bc,0000ch		;6853   ; y el nombre
	ldir		;6856   ; 12 bytes
	pop af			;6858
	inc a			;6859
	pop bc			;685a
	djnz corre_la_fila		;685b
	ret			;685d
lee_a_quien_pega:		; A, a quien pega el numero A
	push hl			;685e
	push de			;685f
	ld hl,0e85dh		;6860   ; a quien pega cada uno, o que hechizo echa
lee_a_quien_pega_p1:
	ld e,a			;6863
	ld d,000h		;6864
	add hl,de			;6866
	ld a,(hl)			;6867   ; a quien pega cada uno, o que hechizo echa
	pop de			;6868
	pop hl			;6869
	ret			;686a
lee_el_orden:		; A, quien pega en ese turno
	push hl			;686b
	push de			;686c
	ld hl,0e880h		;686d   ; en que orden pegan
	jr lee_a_quien_pega_p1		;6870
apunta_a_quien_pega:		; A, a quien pega el numero C
	push hl			;6872
	push de			;6873
	ld hl,0e85dh		;6874   ; a quien pega cada uno, o que hechizo echa
apunta_a_quien_pega_p1:
	ld e,c			;6877
	ld d,000h		;6878
	add hl,de			;687a
	ld (hl),a			;687b   ; a quien pega cada uno, o que hechizo echa
	pop de			;687c
	pop hl			;687d
	ret			;687e
apunta_el_orden:		; A, quien pega en el turno C
	push hl			;687f
	push de			;6880
	ld hl,0e880h		;6881   ; en que orden pegan
	jr apunta_a_quien_pega_p1		;6884

; ----------------------------------------------------------------------
; DATOS mensaje_6886: un texto vacio
;   0x6886..0x688b  (5 bytes)
DATA_mensaje_6886:
	defb 013h,020h,020h,020h,000h	; 6886

; ----------------------------------------------------------------------
; DATOS mensaje_688b: Un texto corto: fila, huecos o signos
;   0x688b..0x688e  (3 bytes)
DATA_mensaje_688b:
	defb 013h,020h,000h	; 688b

; ----------------------------------------------------------------------
; DATOS mensaje_688e: "が"
;   0x688e..0x6898  (10 bytes)
DATA_mensaje_688e:
	defb 020h,0b6h,0deh,00dh,00dh,020h,020h,020h,020h,000h	; 688e   ....    .

; ----------------------------------------------------------------------
; DATOS mensaje_6898: "を よけた。"
;   0x6898..0x68a0  (8 bytes)
DATA_mensaje_6898:
	defb 020h,0a6h,020h,0d6h,0b9h,0c0h,0a1h,000h	; 6898   . .....

; ----------------------------------------------------------------------
; DATOS mensaje_68a0: "を うけとめた。"
;   0x68a0..0x68aa  (10 bytes)
DATA_mensaje_68a0:
	defb 020h,0a6h,020h,0b3h,0b9h,0c4h,0d2h,0c0h,0a1h,000h	; 68a0   . .......

; ----------------------------------------------------------------------
; DATOS mensaje_68aa: "に"
;   0x68aa..0x68b4  (10 bytes)
DATA_mensaje_68aa:
	defb 020h,0c6h,020h,00dh,00dh,020h,020h,020h,020h,000h	; 68aa   . ..    .

; ----------------------------------------------------------------------
; DATOS mensaje_68b4: "の ダメージを あたえた!"
;   0x68b4..0x68c7  (19 bytes)
DATA_mensaje_68b4:
	defb 020h,0c9h,020h,05ch,0c0h,0deh,0d2h,0b0h,0bch,0deh,05ch,0a6h,020h,0b1h,0c0h,0b4h	; 68b4   . \......\. ...
	defb 0c0h,021h,000h	; 68c4

; ----------------------------------------------------------------------
; DATOS mensaje_68c7: "が"
;   0x68c7..0x68cc  (5 bytes)
DATA_mensaje_68c7:
	defb 020h,0b6h,0deh,020h,000h	; 68c7

; ----------------------------------------------------------------------
; DATOS mensaje_68cc: "を しとめた!"
;   0x68cc..0x68d5  (9 bytes)
DATA_mensaje_68cc:
	defb 020h,0a6h,020h,0bch,0c4h,0d2h,0c0h,021h,000h	; 68cc   . ....!.

; ----------------------------------------------------------------------
; DATOS mensaje_68d5: "*** GOOD SHOT!! ***"
;   0x68d5..0x68f0  (27 bytes)
DATA_mensaje_68d5:
	defb 012h,020h,020h,020h,020h,020h,020h,02ah,02ah,02ah,020h,047h,04fh,04fh,044h,020h	; 68d5  .      *** GOOD 
	defb 053h,048h,04fh,054h,021h,021h,020h,02ah,02ah,02ah,000h	; 68e5  SHOT!! ***.

; ======================================================================
; CODIGO 0x68f0..0x6956  (102 bytes)
; ======================================================================


pinta_a_los_enemigos:
	ld a,(0e8b6h)		;68f0   ; cuantos de ellos se ven
	or a			;68f3
	jr nz,pinta_a_los_enemigos_p1		;68f4
	call borra_el_dibujo		;68f6   ; diez filas de doce caracteres
	call borra_el_texto		;68f9   ; espacios encima
	ret			;68fc
pinta_a_los_enemigos_p1:
	call dibuja_a_los_enemigos		;68fd
	ld hl,06aaeh		;6900
	call escribe_un_mensaje		;6903   ; el primer byte es la fila
	ld a,(0e8b6h)		;6906   ; cuantos de ellos se ven
	ld b,a			;6909
nombre_y_vida_de_uno:
	push bc			;690a
	ld a,(0e8b6h)		;690b   ; cuantos de ellos se ven
	add a,006h		;690e
	sub b			;6910   ; las fichas de ellos empiezan en la seis
	call ficha_de		;6911   ; IX, los datos del numero A
	ld a,090h		;6914   ; columna 144
	ld (0fcb7h),a		;6916
	push ix		;6919
	pop hl			;691b
	call escribe_hasta_el_cero_2		;691c   ; lo escribe
	ld hl,06ab1h		;691f
	call escribe_hasta_el_cero_2		;6922   ; lo escribe
	pop bc			;6925
	push bc			;6926
	call barra_de_vida_del_enemigo		;6927
	pop bc			;692a
	djnz nombre_y_vida_de_uno		;692b
	ret			;692d
pinta_sus_vidas:
	ld a,(0e8b6h)		;692e   ; cuantos de ellos se ven
	ld b,a			;6931
pinta_sus_vidas_p1:
	push bc			;6932
	call barra_de_vida_del_enemigo		;6933
	pop bc			;6936
	djnz pinta_sus_vidas_p1		;6937
	ret			;6939
es_de_los_tuyos:		; NZ, si pega uno de los tuyos
	ld a,(0e857h)		;693a   ; quien pega
	cp 005h		;693d
	jr nc,es_de_los_tuyos_p1		;693f
	ld a,001h		;6941
	jr es_de_los_tuyos_p2		;6943
es_de_los_tuyos_p1:
	xor a			;6945
es_de_los_tuyos_p2:
	or a			;6946
	ret			;6947
nombre_del_que_pega:
	push ix		;6948
	pop hl			;694a
	call escribe_hasta_el_cero_2		;694b   ; lo escribe
	ret			;694e
nombre_del_otro:
	push iy		;694f
	pop hl			;6951
	call escribe_hasta_el_cero_2		;6952   ; lo escribe
	ret			;6955

; ----------------------------------------------------------------------
; DATOS mensaje_6956: "どれを こうげきしますか"
;   0x6956..0x6974  (30 bytes)
DATA_mensaje_6956:
	defb 012h,020h,020h,020h,0c4h,0deh,0dah,0a6h,00dh,00dh,020h,020h,020h,020h,0bah,0b3h	; 6956  .   ......    ..
	defb 0b9h,0deh,0b7h,0bch,0cfh,0bdh,0b6h,00dh,00dh,020h,020h,020h,020h,000h	; 6966  .........    .

; ----------------------------------------------------------------------
; DATOS mensaje_6974: "?"
;   0x6974..0x6977  (3 bytes)
DATA_mensaje_6974:
	defb 020h,03fh,000h	; 6974

; ======================================================================
; CODIGO 0x6977..0x69b6  (63 bytes)
; ======================================================================


nombre_del_otro_p1:
	ld hl,069b6h		;6977
	call escribe_un_mensaje		;697a   ; el primer byte es la fila
	ld a,(0e8b6h)		;697d   ; cuantos de ellos se ven
	ld b,a			;6980
nombre_del_otro_p2:
	push bc			;6981
	ld a,(0e8b6h)		;6982   ; cuantos de ellos se ven
	add a,006h		;6985
	sub b			;6987   ; las fichas de ellos empiezan en la seis
	push af			;6988
	call ficha_de		;6989   ; IX, los datos del numero A
	ld a,080h		;698c   ; columna 128
	ld (0fcb7h),a		;698e
	ld hl,069b9h		;6991
	call escribe_hasta_el_cero_2		;6994   ; lo escribe
	pop af			;6997
	ld b,005h		;6998   ; 5 veces
	sub b			;699a
	add a,030h		;699b   ; del numero a la tecla
	call escribe_una_letra		;699d   ; una letra, donde toque
	ld hl,069bbh		;69a0
	call escribe_hasta_el_cero_2		;69a3   ; lo escribe
	push ix		;69a6
	pop hl			;69a8
	call escribe_hasta_el_cero_2		;69a9   ; lo escribe
	ld hl,069bdh		;69ac
	call escribe_hasta_el_cero_2		;69af   ; lo escribe
	pop bc			;69b2
	djnz nombre_del_otro_p2		;69b3
	ret			;69b5

; ----------------------------------------------------------------------
; DATOS mensaje_69b6: Un texto corto: fila, huecos o signos
;   0x69b6..0x69bf  (9 bytes)
DATA_mensaje_69b6:
	defb 012h,020h,000h,028h,000h,029h,000h,00dh,000h	; 69b6  . .(.)...

; ======================================================================
; CODIGO 0x69bf..0x69d8  (25 bytes)
; ======================================================================


elige_enemigo:
	call 00156h		;69bf   ; BIOS KILBUF - Clears keyboard buffer
	call 0009fh		;69c2   ; BIOS CHGET - One character input (waiting)
	cp 031h		;69c5   ; ¿"1"?
	jr c,elige_enemigo		;69c7   ; una cifra
	cp 036h		;69c9   ; ¿"6"?
	jr nc,elige_enemigo		;69cb   ; una cifra
	sub 030h		;69cd   ; de la tecla al numero
	ld c,a			;69cf
	ld a,(0e8b5h)		;69d0   ; cuantos son ellos
	cp c			;69d3
	jr c,elige_enemigo		;69d4   ; una cifra
	ld a,c			;69d6
	ret			;69d7

; ----------------------------------------------------------------------
; DATOS rotulo_BATTLE: *** BATTLE ***
;   0x69d8..0x69ec  (20 bytes)
DATA_rotulo_BATTLE:
	defb 014h,020h,020h,020h,020h,02ah,02ah,02ah,020h,042h,041h,054h,054h,04ch,045h,020h	; 69d8  .    *** BATTLE 
	defb 02ah,02ah,02ah,000h	; 69e8

; ----------------------------------------------------------------------
; DATOS mensaje_69ec: "どうしますか ? [A] Attack [S] Spell [R] Run [T] Talk"
;   0x69ec..0x6a2b  (63 bytes)
DATA_mensaje_69ec:
	defb 012h,020h,020h,0c4h,0deh,0b3h,0bch,0cfh,0bdh,0b6h,020h,03fh,00dh,00dh,020h,020h	; 69ec  .  ....... ?..  
	defb 020h,05bh,041h,05dh,020h,041h,074h,074h,061h,063h,06bh,020h,020h,020h,05bh,053h	; 69fc   [A] Attack   [S
	defb 05dh,020h,053h,070h,065h,06ch,06ch,00dh,020h,020h,020h,05bh,052h,05dh,020h,052h	; 6a0c  ] Spell.   [R] R
	defb 075h,06eh,00dh,020h,020h,020h,05bh,054h,05dh,020h,054h,061h,06ch,06bh,000h	; 6a1c  un.   [T] Talk.

; ----------------------------------------------------------------------
; DATOS mensaje_6a2b: "[L] Lamp"
;   0x6a2b..0x6a44  (25 bytes)
DATA_mensaje_6a2b:
	defb 015h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 6a2b  .               
	defb 05bh,04ch,05dh,020h,04ch,061h,06dh,070h,000h	; 6a3b  [L] Lamp.

; ----------------------------------------------------------------------
; DATOS mensaje_6a44: "なにか ちかづいてきた !!"
;   0x6a44..0x6a58  (20 bytes)
DATA_mensaje_6a44:
	defb 014h,020h,020h,020h,0c5h,0c6h,0b6h,020h,0c1h,0b6h,0c2h,0deh,0b2h,0c3h,0b7h,0c0h	; 6a44  .   ... ........
	defb 020h,021h,021h,000h	; 6a54

; ----------------------------------------------------------------------
; DATOS mensaje_6a58: "ONYX を はっけんしました !! Keyword は YGGDRASIL です。 [RETURN]"
;   0x6a58..0x6aae  (86 bytes)
DATA_mensaje_6a58:
	defb 012h,020h,020h,020h,020h,04fh,04eh,059h,058h,020h,0a6h,020h,0cah,0afh,0b9h,0ddh	; 6a58  .    ONYX . ....
	defb 0bch,0cfh,0bch,0c0h,020h,021h,021h,00dh,00dh,020h,020h,020h,020h,020h,04bh,065h	; 6a68  .... !!..     Ke
	defb 079h,077h,06fh,072h,064h,020h,0cah,020h,059h,047h,047h,044h,052h,041h,053h,049h	; 6a78  yword . YGGDRASI
	defb 04ch,020h,0c3h,0deh,0bdh,0a1h,00dh,00dh,020h,020h,020h,020h,020h,020h,020h,020h	; 6a88  L ......        
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,05bh,052h,045h	; 6a98               [RE
	defb 054h,055h,052h,04eh,05dh,000h	; 6aa8

; ----------------------------------------------------------------------
; DATOS mensaje_6aae: Un texto corto: fila, huecos o signos
;   0x6aae..0x6ab4  (6 bytes)
DATA_mensaje_6aae:
	defb 001h,020h,000h,00dh,00dh,000h	; 6aae

; ======================================================================
; CODIGO 0x6ab4..0x6adb  (39 bytes)
; ======================================================================


que_bicho_es:		; el que toque, segun el piso
	push hl			;6ab4
	ld hl,06adbh		;6ab5
lee_la_tabla_del_piso:
	push bc			;6ab8
	push de			;6ab9
	ld a,(0e830h)		;6aba   ; el piso: 0 la ciudad, 1 a 5 bajo tierra, 6 los colores, 7 la torre
	ld bc,0000ch		;6abd
lee_la_tabla_del_piso_p1:
	or a			;6ac0
	jr z,lee_la_tabla_del_piso_p2		;6ac1
	add hl,bc			;6ac3
	dec a			;6ac4
	jr lee_la_tabla_del_piso_p1		;6ac5
lee_la_tabla_del_piso_p2:
	ld d,000h		;6ac7
	add hl,de			;6ac9   ; y el que ha tocado
	ld a,(hl)			;6aca
	pop de			;6acb
	pop bc			;6acc
	pop hl			;6acd
	ret			;6ace
cuanto_sale:
	push hl			;6acf
	ld hl,06b3bh		;6ad0
	jr lee_la_tabla_del_piso		;6ad3
cuantos_mas:
	push hl			;6ad5
	ld hl,06b9bh		;6ad6
	jr lee_la_tabla_del_piso		;6ad9

; ----------------------------------------------------------------------
; DATOS que_bichos_hay: Por piso, doce: el 0 es gente, y el resto, el numero
;   del bicho
;   0x6adb..0x6b3b  (96 bytes)
DATA_que_bichos_hay:
	defb 000h,001h,002h,003h,004h,005h,006h,007h,000h,000h,000h,000h,000h,002h,003h,004h	; 6adb  ................
	defb 005h,006h,007h,008h,009h,00ah,00bh,000h,000h,004h,007h,008h,00ah,00bh,00ch,00eh	; 6aeb  ................
	defb 00fh,010h,014h,000h,000h,006h,007h,009h,00ah,00bh,00dh,00fh,010h,011h,012h,000h	; 6afb  ................
	defb 000h,00ah,00bh,00dh,00fh,011h,013h,014h,015h,017h,019h,000h,000h,00eh,010h,011h	; 6b0b  ................
	defb 012h,014h,015h,016h,018h,019h,01ch,000h,000h,017h,018h,019h,01ah,01bh,01ch,01dh	; 6b1b  ................
	defb 01eh,01fh,020h,000h,000h,01fh,020h,021h,022h,023h,024h,025h,026h,027h,028h,000h	; 6b2b  .. ... !"#$%&'(.

; ----------------------------------------------------------------------
; DATOS cuanto_salen: Por piso, los mismos doce: tantas veces de cada cien
;   0x6b3b..0x6b9b  (96 bytes)
DATA_cuanto_salen:
	defb 01eh,00fh,00ch,008h,008h,00fh,007h,00fh,000h,000h,000h,000h,00ah,00fh,00fh,00fh	; 6b3b  ................
	defb 00ah,008h,005h,004h,00ah,008h,000h,000h,00ah,009h,006h,009h,00ch,006h,00ch,00bh	; 6b4b  ................
	defb 009h,009h,007h,000h,00ah,009h,009h,00ch,006h,009h,009h,009h,00bh,007h,009h,000h	; 6b5b  ................
	defb 00ah,006h,009h,00dh,009h,009h,009h,00ch,005h,009h,009h,000h,00ah,00bh,007h,00bh	; 6b6b  ................
	defb 00ch,006h,009h,009h,007h,009h,009h,000h,00ah,007h,009h,009h,009h,00bh,009h,009h	; 6b7b  ................
	defb 00ch,009h,006h,000h,00ah,00dh,00fh,00bh,006h,00ch,007h,005h,005h,00dh,003h,000h	; 6b8b  ................

; ----------------------------------------------------------------------
; DATOS cuantos_juntos: Por piso, los mismos doce: cuantos mas pueden venir
;   0x6b9b..0x6bfb  (96 bytes)
DATA_cuantos_juntos:
	defb 000h,005h,001h,001h,001h,001h,000h,000h,000h,000h,000h,000h,000h,004h,003h,003h	; 6b9b  ................
	defb 002h,001h,001h,003h,000h,000h,000h,000h,000h,005h,004h,003h,001h,003h,005h,001h	; 6bab  ................
	defb 000h,000h,001h,000h,000h,003h,004h,003h,001h,003h,002h,001h,001h,000h,000h,000h	; 6bbb  ................
	defb 000h,003h,005h,004h,003h,001h,004h,003h,002h,000h,002h,000h,000h,003h,003h,002h	; 6bcb  ................
	defb 001h,003h,003h,004h,001h,003h,001h,000h,000h,001h,003h,005h,005h,005h,003h,005h	; 6bdb  ................
	defb 002h,000h,000h,000h,000h,001h,001h,001h,004h,001h,005h,001h,000h,001h,005h,000h	; 6beb  ................

; ======================================================================
; CODIGO 0x6bfb..0x6c14  (25 bytes)
; ======================================================================


dato_del_bicho:		; el numero A de los siete
	push af			;6bfb
	ld a,(0e8b7h)		;6bfc   ; que bicho es; 0, gente
	dec a			;6bff
	ld hl,06c14h		;6c00
	ld de,0000bh		;6c03
dato_del_bicho_p1:
	or a			;6c06
	jr z,dato_del_bicho_p2		;6c07
	add hl,de			;6c09
	dec a			;6c0a
	jr dato_del_bicho_p1		;6c0b
dato_del_bicho_p2:
	pop af			;6c0d
	ld e,a			;6c0e
	ld d,000h		;6c0f
	add hl,de			;6c11
	ld a,(hl)			;6c12   ; el que se pide
	ret			;6c13

; ----------------------------------------------------------------------
; DATOS como_es_cada_bicho: Cuarenta, de once numeros: vida, destreza, fuerza,
;   arma, defensa, magia, lo que se escapa, lo que deja, hechizos y a que es
;   flojo
;   0x6c14..0x6dcc  (440 bytes)
DATA_como_es_cada_bicho:
	defb 004h,008h,007h,006h,006h,005h,008h,001h,000h,004h,000h,007h,014h,007h,009h,005h	; 6c14  ................
	defb 002h,003h,000h,000h,080h,000h,00ch,00dh,00bh,006h,006h,002h,002h,001h,000h,002h	; 6c24  ................
	defb 000h,00ch,00dh,006h,00ch,007h,005h,000h,000h,000h,000h,002h,00ah,009h,00bh,007h	; 6c34  ................
	defb 00fh,014h,000h,000h,000h,000h,002h,00bh,009h,00ah,009h,009h,01eh,001h,001h,000h	; 6c44  ................
	defb 001h,000h,00ch,010h,00ah,008h,00ah,005h,002h,001h,000h,004h,000h,00dh,014h,006h	; 6c54  ................
	defb 00ah,00bh,005h,002h,003h,003h,001h,000h,00eh,00dh,008h,00ch,009h,014h,001h,002h	; 6c64  ................
	defb 007h,008h,000h,014h,007h,00ah,00ah,014h,028h,000h,000h,00bh,002h,000h,010h,014h	; 6c74  ........(.......
	defb 00bh,009h,00dh,023h,001h,000h,000h,008h,000h,011h,00fh,00ah,00ah,008h,003h,001h	; 6c84  ...#............
	defb 000h,001h,002h,000h,012h,00fh,009h,00ah,00bh,002h,002h,001h,000h,004h,000h,013h	; 6c94  ................
	defb 011h,00bh,008h,019h,001h,007h,000h,000h,002h,000h,014h,014h,008h,00fh,00dh,041h	; 6ca4  ...............A
	defb 002h,002h,005h,040h,000h,01eh,012h,00ch,009h,01eh,008h,002h,000h,000h,041h,000h	; 6cb4  ...@..........A.
	defb 016h,00fh,00ch,009h,00dh,005h,001h,000h,000h,000h,001h,017h,011h,00dh,008h,00bh	; 6cc4  ................
	defb 001h,003h,001h,000h,000h,001h,018h,014h,00ah,009h,00dh,028h,000h,002h,007h,000h	; 6cd4  ...........(....
	defb 002h,019h,014h,00ch,008h,00ah,00fh,002h,002h,003h,001h,000h,01ah,014h,00bh,008h	; 6ce4  ................
	defb 00fh,01eh,001h,000h,00bh,000h,001h,01bh,019h,00bh,00ah,011h,00ah,001h,001h,000h	; 6cf4  ................
	defb 001h,000h,01ch,018h,009h,007h,00eh,050h,001h,001h,005h,020h,000h,01dh,017h,010h	; 6d04  .......P... ....
	defb 008h,01eh,001h,002h,000h,000h,002h,000h,01eh,017h,00fh,009h,00fh,019h,001h,002h	; 6d14  ................
	defb 001h,000h,001h,020h,014h,005h,00ah,00fh,04bh,001h,000h,000h,000h,002h,022h,014h	; 6d24  ... ....K.....".
	defb 013h,007h,005h,046h,001h,000h,000h,000h,002h,024h,014h,00fh,008h,00fh,014h,002h	; 6d34  ...F.....$......
	defb 000h,000h,040h,000h,026h,017h,014h,008h,00fh,03ch,000h,000h,000h,000h,002h,028h	; 6d44  ..@.&....<.....(
	defb 017h,016h,009h,011h,01eh,001h,002h,000h,008h,000h,02bh,00ah,016h,00ah,00fh,03ch	; 6d54  ..........+....<
	defb 002h,000h,001h,040h,000h,02eh,019h,008h,00ah,005h,050h,001h,003h,007h,020h,000h	; 6d64  ...@......P... .
	defb 031h,017h,019h,00bh,011h,032h,001h,002h,000h,020h,000h,034h,019h,016h,00ah,011h	; 6d74  1....2... .4....
	defb 05ah,001h,002h,007h,020h,000h,037h,019h,005h,00bh,00fh,04eh,001h,003h,00dh,020h	; 6d84  Z... .7....N... 
	defb 000h,03ah,017h,01ah,00bh,00fh,03ch,001h,002h,005h,080h,000h,03dh,019h,008h,009h	; 6d94  .:....<.....=...
	defb 00ah,050h,001h,003h,00dh,020h,000h,040h,019h,01dh,00ah,03ch,05fh,001h,002h,00bh	; 6da4  .P... .@...<_...
	defb 008h,000h,04bh,01ch,020h,00bh,00fh,063h,001h,003h,005h,0c0h,000h,041h,028h,019h	; 6db4  ..K. ..c.....A(.
	defb 00ah,01eh,019h,005h,003h,000h,010h,000h	; 6dc4  ........

; ======================================================================
; CODIGO 0x6dcc..0x6de3  (23 bytes)
; ======================================================================


nombre_del_bicho:
	push hl			;6dcc
	ld a,(0e8b7h)		;6dcd   ; que bicho es; 0, gente
	ld b,a			;6dd0
	ld hl,06de3h		;6dd1   ; "Grem"
nombre_del_bicho_p1:
	dec b			;6dd4
	jr z,nombre_del_bicho_p3		;6dd5
nombre_del_bicho_p2:
	ld a,(hl)			;6dd7
	inc hl			;6dd8
	or a			;6dd9
	jr nz,nombre_del_bicho_p2		;6dda
	jr nombre_del_bicho_p1		;6ddc
nombre_del_bicho_p3:
	ld (0e8a6h),hl		;6dde   ; el nombre del bicho
	pop hl			;6de1
	ret			;6de2

; ----------------------------------------------------------------------
; DATOS mensaje_6de3: "Grem"
;   0x6de3..0x6de8  (5 bytes)
DATA_mensaje_6de3:
	defb 047h,072h,065h,06dh,000h	; 6de3

; ----------------------------------------------------------------------
; DATOS mensaje_6de8: "Devdog"
;   0x6de8..0x6def  (7 bytes)
DATA_mensaje_6de8:
	defb 044h,065h,076h,064h,06fh,067h,000h	; 6de8

; ----------------------------------------------------------------------
; DATOS mensaje_6def: "Simian"
;   0x6def..0x6df6  (7 bytes)
DATA_mensaje_6def:
	defb 053h,069h,06dh,069h,061h,06eh,000h	; 6def

; ----------------------------------------------------------------------
; DATOS mensaje_6df6: "Goone"
;   0x6df6..0x6dfc  (6 bytes)
DATA_mensaje_6df6:
	defb 047h,06fh,06fh,06eh,065h,000h	; 6df6

; ----------------------------------------------------------------------
; DATOS mensaje_6dfc: "Undead"
;   0x6dfc..0x6e03  (7 bytes)
DATA_mensaje_6dfc:
	defb 055h,06eh,064h,065h,061h,064h,000h	; 6dfc

; ----------------------------------------------------------------------
; DATOS mensaje_6e03: "Axeman"
;   0x6e03..0x6e0a  (7 bytes)
DATA_mensaje_6e03:
	defb 041h,078h,065h,06dh,061h,06eh,000h	; 6e03

; ----------------------------------------------------------------------
; DATOS mensaje_6e0a: "Grunt"
;   0x6e0a..0x6e10  (6 bytes)
DATA_mensaje_6e0a:
	defb 047h,072h,075h,06eh,074h,000h	; 6e0a

; ----------------------------------------------------------------------
; DATOS mensaje_6e10: "Asasin"
;   0x6e10..0x6e17  (7 bytes)
DATA_mensaje_6e10:
	defb 041h,073h,061h,073h,069h,06eh,000h	; 6e10

; ----------------------------------------------------------------------
; DATOS mensaje_6e17: "Talons"
;   0x6e17..0x6e1e  (7 bytes)
DATA_mensaje_6e17:
	defb 054h,061h,06ch,06fh,06eh,073h,000h	; 6e17

; ----------------------------------------------------------------------
; DATOS mensaje_6e1e: "Slug"
;   0x6e1e..0x6e23  (5 bytes)
DATA_mensaje_6e1e:
	defb 053h,06ch,075h,067h,000h	; 6e1e

; ----------------------------------------------------------------------
; DATOS mensaje_6e23: "Cornus"
;   0x6e23..0x6e2a  (7 bytes)
DATA_mensaje_6e23:
	defb 043h,06fh,072h,06eh,075h,073h,000h	; 6e23

; ----------------------------------------------------------------------
; DATOS mensaje_6e2a: "Tick"
;   0x6e2a..0x6e2f  (5 bytes)
DATA_mensaje_6e2a:
	defb 054h,069h,063h,06bh,000h	; 6e2a

; ----------------------------------------------------------------------
; DATOS mensaje_6e2f: "Trog"
;   0x6e2f..0x6e34  (5 bytes)
DATA_mensaje_6e2f:
	defb 054h,072h,06fh,067h,000h	; 6e2f

; ----------------------------------------------------------------------
; DATOS mensaje_6e34: "Rodent"
;   0x6e34..0x6e3b  (7 bytes)
DATA_mensaje_6e34:
	defb 052h,06fh,064h,065h,06eh,074h,000h	; 6e34

; ----------------------------------------------------------------------
; DATOS mensaje_6e3b: "Gorgon"
;   0x6e3b..0x6e42  (7 bytes)
DATA_mensaje_6e3b:
	defb 047h,06fh,072h,067h,06fh,06eh,000h	; 6e3b

; ----------------------------------------------------------------------
; DATOS mensaje_6e42: "Lizman"
;   0x6e42..0x6e49  (7 bytes)
DATA_mensaje_6e42:
	defb 04ch,069h,07ah,06dh,061h,06eh,000h	; 6e42

; ----------------------------------------------------------------------
; DATOS mensaje_6e49: "Dtetyl"
;   0x6e49..0x6e50  (7 bytes)
DATA_mensaje_6e49:
	defb 044h,074h,065h,074h,079h,06ch,000h	; 6e49

; ----------------------------------------------------------------------
; DATOS mensaje_6e50: "Locus"
;   0x6e50..0x6e56  (6 bytes)
DATA_mensaje_6e50:
	defb 04ch,06fh,063h,075h,073h,000h	; 6e50

; ----------------------------------------------------------------------
; DATOS mensaje_6e56: "Spect"
;   0x6e56..0x6e5c  (6 bytes)
DATA_mensaje_6e56:
	defb 053h,070h,065h,063h,074h,000h	; 6e56

; ----------------------------------------------------------------------
; DATOS mensaje_6e5c: "Triman"
;   0x6e5c..0x6e63  (7 bytes)
DATA_mensaje_6e5c:
	defb 054h,072h,069h,06dh,061h,06eh,000h	; 6e5c

; ----------------------------------------------------------------------
; DATOS mensaje_6e63: "Scree"
;   0x6e63..0x6e69  (6 bytes)
DATA_mensaje_6e63:
	defb 053h,063h,072h,065h,065h,000h	; 6e63

; ----------------------------------------------------------------------
; DATOS mensaje_6e69: "Guard"
;   0x6e69..0x6e6f  (6 bytes)
DATA_mensaje_6e69:
	defb 047h,075h,061h,072h,064h,000h	; 6e69

; ----------------------------------------------------------------------
; DATOS mensaje_6e6f: "Hertic"
;   0x6e6f..0x6e76  (7 bytes)
DATA_mensaje_6e6f:
	defb 048h,065h,072h,074h,069h,063h,000h	; 6e6f

; ----------------------------------------------------------------------
; DATOS mensaje_6e76: "Mantis"
;   0x6e76..0x6e7d  (7 bytes)
DATA_mensaje_6e76:
	defb 04dh,061h,06eh,074h,069h,073h,000h	; 6e76

; ----------------------------------------------------------------------
; DATOS mensaje_6e7d: "Harpy"
;   0x6e7d..0x6e83  (6 bytes)
DATA_mensaje_6e7d:
	defb 048h,061h,072h,070h,079h,000h	; 6e7d

; ----------------------------------------------------------------------
; DATOS mensaje_6e83: "Reaper"
;   0x6e83..0x6e8a  (7 bytes)
DATA_mensaje_6e83:
	defb 052h,065h,061h,070h,065h,072h,000h	; 6e83

; ----------------------------------------------------------------------
; DATOS mensaje_6e8a: "Soul"
;   0x6e8a..0x6e8f  (5 bytes)
DATA_mensaje_6e8a:
	defb 053h,06fh,075h,06ch,000h	; 6e8a

; ----------------------------------------------------------------------
; DATOS mensaje_6e8f: "Reptle"
;   0x6e8f..0x6e96  (7 bytes)
DATA_mensaje_6e8f:
	defb 052h,065h,070h,074h,06ch,065h,000h	; 6e8f

; ----------------------------------------------------------------------
; DATOS mensaje_6e96: "Spirit"
;   0x6e96..0x6e9d  (7 bytes)
DATA_mensaje_6e96:
	defb 053h,070h,069h,072h,069h,074h,000h	; 6e96

; ----------------------------------------------------------------------
; DATOS mensaje_6e9d: "Hupha"
;   0x6e9d..0x6ea3  (6 bytes)
DATA_mensaje_6e9d:
	defb 048h,075h,070h,068h,061h,000h	; 6e9d

; ----------------------------------------------------------------------
; DATOS mensaje_6ea3: "Worm"
;   0x6ea3..0x6ea8  (5 bytes)
DATA_mensaje_6ea3:
	defb 057h,06fh,072h,06dh,000h	; 6ea3

; ----------------------------------------------------------------------
; DATOS mensaje_6ea8: "Shaman"
;   0x6ea8..0x6eaf  (7 bytes)
DATA_mensaje_6ea8:
	defb 053h,068h,061h,06dh,061h,06eh,000h	; 6ea8

; ----------------------------------------------------------------------
; DATOS mensaje_6eaf: "Masque"
;   0x6eaf..0x6eb6  (7 bytes)
DATA_mensaje_6eaf:
	defb 04dh,061h,073h,071h,075h,065h,000h	; 6eaf

; ----------------------------------------------------------------------
; DATOS mensaje_6eb6: "Mystic"
;   0x6eb6..0x6ebd  (7 bytes)
DATA_mensaje_6eb6:
	defb 04dh,079h,073h,074h,069h,063h,000h	; 6eb6

; ----------------------------------------------------------------------
; DATOS mensaje_6ebd: "Kishna"
;   0x6ebd..0x6ec4  (7 bytes)
DATA_mensaje_6ebd:
	defb 04bh,069h,073h,068h,06eh,061h,000h	; 6ebd

; ----------------------------------------------------------------------
; DATOS mensaje_6ec4: "Vulcan"
;   0x6ec4..0x6ecb  (7 bytes)
DATA_mensaje_6ec4:
	defb 056h,075h,06ch,063h,061h,06eh,000h	; 6ec4

; ----------------------------------------------------------------------
; DATOS mensaje_6ecb: "Mage"
;   0x6ecb..0x6ed0  (5 bytes)
DATA_mensaje_6ecb:
	defb 04dh,061h,067h,065h,000h	; 6ecb

; ----------------------------------------------------------------------
; DATOS mensaje_6ed0: "Balrog"
;   0x6ed0..0x6ed7  (7 bytes)
DATA_mensaje_6ed0:
	defb 042h,061h,06ch,072h,06fh,067h,000h	; 6ed0

; ----------------------------------------------------------------------
; DATOS mensaje_6ed7: "Serpet"
;   0x6ed7..0x6ede  (7 bytes)
DATA_mensaje_6ed7:
	defb 053h,065h,072h,070h,065h,074h,000h	; 6ed7

; ----------------------------------------------------------------------
; DATOS mensaje_6ede: "Eyes"
;   0x6ede..0x6ee3  (5 bytes)
DATA_mensaje_6ede:
	defb 045h,079h,065h,073h,000h	; 6ede

; ======================================================================
; CODIGO 0x6ee3..0x6f60  (125 bytes)
; ======================================================================


barra_de_vida_del_enemigo:
	ld a,001h		;6ee3
	ld (0e844h),a		;6ee5   ; que mitad de la barra
	push bc			;6ee8
	ld hl,(0f3cbh)		;6ee9   ; la tabla de los dibujos de los caracteres
	ld a,(0e8b6h)		;6eec   ; cuantos de ellos se ven
	inc a			;6eef
	sub b			;6ef0   ; del primero al ultimo
	ld b,a			;6ef1
	ld de,00200h		;6ef2
barra_de_vida_del_enemigo_p1:
	add hl,de			;6ef5
	djnz barra_de_vida_del_enemigo_p1		;6ef6
	push af			;6ef8
	add a,005h		;6ef9
	call barra_de_vida		;6efb   ; la que tiene, sobre la que puede tener
	pop af			;6efe
	call sprite_de_la_barra		;6eff
	pop bc			;6f02
	ret			;6f03
sprite_de_la_barra:
	push bc			;6f04
	push hl			;6f05
	dec a			;6f06
	push af			;6f07
	ld hl,(0f3cdh)		;6f08   ; la tabla de los sprites
	ld de,00014h		;6f0b   ; los sprites de ellos, del cinco en adelante
	add hl,de			;6f0e
	ld c,a			;6f0f
	ld b,a			;6f10
	ld a,010h		;6f11   ; cada uno, dieciseis lineas mas abajo
	ld d,010h		;6f13
	inc b			;6f15
sprite_de_la_barra_p1:
	dec b			;6f16
	jr z,sprite_de_la_barra_p2		;6f17
	inc hl			;6f19
	inc hl			;6f1a
	inc hl			;6f1b
	inc hl			;6f1c
	add a,d			;6f1d   ; otros cuatro bytes, y otra linea
	jr sprite_de_la_barra_p1		;6f1e
sprite_de_la_barra_p2:
	call 0004dh		;6f20   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;6f23
	ld a,(ix+00dh)		;6f24   ; su vida, entera
	srl a		;6f27   ; entre 2
	cp 058h		;6f29
	jr c,sprite_de_la_barra_p3		;6f2b
	ld a,058h		;6f2d
sprite_de_la_barra_p3:
	add a,090h		;6f2f   ; a la derecha
	call 0004dh		;6f31   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;6f34
	ld a,c			;6f35
	add a,005h		;6f36
	call 0004dh		;6f38   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;6f3b
	ld a,001h		;6f3c   ; negro
	call 0004dh		;6f3e   ; BIOS WRTVRM - Writes data in VRAM
	pop af			;6f41
	ld hl,(0f3cfh)		;6f42   ; los dibujos de los sprites
	ld de,00028h		;6f45
	add hl,de			;6f48
	ld de,00008h		;6f49
sprite_de_la_barra_p4:
	or a			;6f4c
	jr z,sprite_de_la_barra_p5		;6f4d
	add hl,de			;6f4f
	dec a			;6f50
	jr sprite_de_la_barra_p4		;6f51
sprite_de_la_barra_p5:
	ex de,hl			;6f53
	ld hl,06f60h		;6f54
	ld bc,00008h		;6f57
	call 0005ch		;6f5a   ; BIOS LDIRVM - Block transfers to VRAM from memory
	pop hl			;6f5d
	pop bc			;6f5e
	ret			;6f5f

; ----------------------------------------------------------------------
; DATOS raya_de_la_vida_1: El sprite que tapa la barra
;   0x6f60..0x6f68  (8 bytes)
DATA_raya_de_la_vida_1:
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; 6f60  ........

; ======================================================================
; CODIGO 0x6f68..0x70f8  (400 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LOS DIBUJOS DE LA PELEA =====
; ----------------------------------------------------------------------
dibuja_a_los_enemigos:
	call borra_el_dibujo		;6f68   ; diez filas de doce caracteres
	call borra_el_texto		;6f6b   ; espacios encima
	ld a,(0e8b7h)		;6f6e   ; que bicho es; 0, gente
	call dibuja_al_primero		;6f71   ; en grande
	call dibuja_a_los_de_detras		;6f74   ; en pequeno
	ret			;6f77
dibuja_al_primero:		; en grande
	ld a,(0e8b7h)		;6f78   ; que bicho es; 0, gente
	or a			;6f7b
	jp z,dibuja_a_una_persona		;6f7c   ; con su cabeza y su ropa
	dec a			;6f7f
	ld hl,070f8h		;6f80
	ld d,a			;6f83
	add a,a			;6f84   ; por 2
	add a,d			;6f85
	ld e,a			;6f86
	ld d,000h		;6f87
	add hl,de			;6f89
	ld a,(hl)			;6f8a
	and 0f0h		;6f8b
	rrca			;6f8d
	rrca			;6f8e
	rrca			;6f8f
	rrca			;6f90
	ld b,a			;6f91
	ld a,(hl)			;6f92
	and 00fh		;6f93
	ld c,a			;6f95
	ld a,(hl)			;6f96
	inc hl			;6f97
	ld e,(hl)			;6f98
	inc hl			;6f99
	ld d,(hl)			;6f9a
	ex de,hl			;6f9b
	call segun_lo_que_mide		;6f9c   ; para centrarlo
	ret			;6f9f
dibuja_a_una_persona:		; con su cabeza y su ropa
	ld a,006h		;6fa0
	ld (0e8b2h),a		;6fa2   ; cual se dibuja, o en que fila esta la flecha
	ld hl,(0f3cbh)		;6fa5   ; la tabla de los dibujos de los caracteres
	ld de,00ea0h		;6fa8
	add hl,de			;6fab
	call dibuja_la_cara		;6fac
	call dibuja_el_cuerpo		;6faf   ; ropa o armadura
	call dibuja_el_cuerpo_p6		;6fb2
	ret			;6fb5
segun_lo_que_mide:		; para centrarlo
	push hl			;6fb6
	cp 012h		;6fb7   ; lo que mide el dibujo: ancho y alto
	jr z,segun_lo_que_mide_p1		;6fb9
	cp 032h		;6fbb
	jr z,segun_lo_que_mide_p1		;6fbd
	cp 023h		;6fbf   ; mas a la izquierda
	jr z,segun_lo_que_mide_p2		;6fc1
	cp 013h		;6fc3
	jr z,segun_lo_que_mide_p2		;6fc5
	cp 022h		;6fc7
	jr z,segun_lo_que_mide_p2		;6fc9
	cp 033h		;6fcb
	jr z,segun_lo_que_mide_p2		;6fcd
	cp 034h		;6fcf
	jr z,segun_lo_que_mide_p2		;6fd1
	cp 043h		;6fd3
	jr z,segun_lo_que_mide_p1		;6fd5
	cp 044h		;6fd7   ; los mas grandes
	jr z,segun_lo_que_mide_p3		;6fd9
	ld de,00000h		;6fdb
	jr segun_lo_que_mide_p4		;6fde
segun_lo_que_mide_p1:
	ld de,00108h		;6fe0
	jr segun_lo_que_mide_p4		;6fe3
segun_lo_que_mide_p2:
	ld de,00208h		;6fe5
	jr segun_lo_que_mide_p4		;6fe8
segun_lo_que_mide_p3:
	ld de,00100h		;6fea
segun_lo_que_mide_p4:
	push de			;6fed
	ld de,00c90h		;6fee
	ld hl,(0f3cbh)		;6ff1   ; la tabla de los dibujos de los caracteres
	add hl,de			;6ff4
	pop de			;6ff5
	ld hl,00c90h		;6ff6
	add hl,de			;6ff9
	ex de,hl			;6ffa
	pop hl			;6ffb
	call pinta_un_dibujo		;6ffc   ; B columnas de C caracteres
	ret			;6fff
pinta_un_dibujo:		; B columnas de C caracteres
	push bc			;7000
	push de			;7001
pinta_un_dibujo_p1:
	push bc			;7002
	call pinta_del_banco_4		;7003   ; los dibujos de los bichos
	ld bc,00008h		;7006
	ex de,hl			;7009
	add hl,bc			;700a
	ex de,hl			;700b
	ld bc,00010h		;700c   ; dieciseis bytes por caracter
	add hl,bc			;700f
	pop bc			;7010
	dec c			;7011
	jr nz,pinta_un_dibujo_p1		;7012
	pop de			;7014
	push hl			;7015
	ld hl,00100h		;7016
	add hl,de			;7019
	ex de,hl			;701a
	pop hl			;701b
	pop bc			;701c
	djnz pinta_un_dibujo		;701d
	ret			;701f
dibuja_a_los_de_detras:		; en pequeno
	ld a,(0e8b5h)		;7020   ; cuantos son ellos
	dec a			;7023
	ret z			;7024
	ld l,a			;7025
	ld h,000h		;7026
	ld a,006h		;7028
	call divide		;702a   ; hl entre a: en c, lo que toca; en a, lo que sobra
	ld b,a			;702d
	ld a,(0e8b7h)		;702e   ; que bicho es; 0, gente
	ld l,a			;7031
	ld h,000h		;7032
	add hl,hl			;7034   ; por 16
	add hl,hl			;7035
	add hl,hl			;7036
	add hl,hl			;7037
	push bc			;7038
	ld bc,08000h		;7039
	add hl,bc			;703c
	ex de,hl			;703d
	ld hl,(0f3cbh)		;703e   ; la tabla de los dibujos de los caracteres
	ld bc,00db8h		;7041
	add hl,bc			;7044
	ex de,hl			;7045
	pop bc			;7046
	push hl			;7047
	push de			;7048
	push bc			;7049
	ld a,c			;704a
	or a			;704b
	jr z,dibuja_a_los_de_detras_p1		;704c
	ld b,006h		;704e
	call pinta_en_pequeno		;7050   ; de un caracter de ancho
dibuja_a_los_de_detras_p1:
	pop bc			;7053
	pop de			;7054
	push bc			;7055
	ex de,hl			;7056
	ld de,00100h		;7057
dibuja_a_los_de_detras_p2:
	ld a,c			;705a
	or a			;705b
	jr z,dibuja_a_los_de_detras_p3		;705c
	add hl,de			;705e   ; por cada fila
	dec c			;705f
	jr dibuja_a_los_de_detras_p2		;7060
dibuja_a_los_de_detras_p3:
	ex de,hl			;7062
	pop bc			;7063
	pop hl			;7064
	ld a,b			;7065
	or a			;7066
	ret z			;7067
	ld c,001h		;7068
	call pinta_en_pequeno		;706a   ; de un caracter de ancho
	ret			;706d
pinta_en_pequeno:		; de un caracter de ancho
	push bc			;706e
	push de			;706f
pinta_en_pequeno_p1:
	push bc			;7070
	call pinta_del_banco_4		;7071   ; los dibujos de los bichos
	ld bc,00100h		;7074   ; una fila mas abajo
	ex de,hl			;7077
	add hl,bc			;7078
	ex de,hl			;7079
	pop bc			;707a
	dec c			;707b
	jr nz,pinta_en_pequeno_p1		;707c
	pop de			;707e
	push hl			;707f
	ld hl,00008h		;7080
	add hl,de			;7083
	ex de,hl			;7084
	pop hl			;7085
	pop bc			;7086
	djnz pinta_en_pequeno		;7087
	ret			;7089

; ----------------------------------------------------------------------
; ===== PINTAR Y CUENTAS =====
; ----------------------------------------------------------------------
pinta_del_banco_4:		; los dibujos de los bichos
	ld a,004h		;708a
	ld (077f8h),a		;708c
pinta_un_caracter:		; forma y color
	push hl			;708f
	push de			;7090
	push hl			;7091
	push de			;7092
	ld bc,00008h		;7093
	call 0005ch		;7096   ; BIOS LDIRVM - Block transfers to VRAM from memory
	pop de			;7099
	ld hl,(0e823h)		;709a   ; de la forma a su color, en la VRAM
	add hl,de			;709d
	ex de,hl			;709e
	pop hl			;709f
	push de			;70a0
	ld de,00008h		;70a1
	add hl,de			;70a4
	pop de			;70a5
	ld bc,00008h		;70a6
	call 0005ch		;70a9   ; BIOS LDIRVM - Block transfers to VRAM from memory
	pop de			;70ac
	pop hl			;70ad
	ld a,003h		;70ae
	ld (077f8h),a		;70b0
	ret			;70b3
multiplica:		; a por e, en hl
	push bc			;70b4
	ld b,008h		;70b5   ; ocho bits
	ld d,000h		;70b7
	ld hl,00000h		;70b9
otro_bit:
	sla a		;70bc   ; con ese bit, suma
	jr nc,doblalo		;70be
	add hl,de			;70c0
doblalo:
	dec b			;70c1
	jr z,hecho		;70c2
	sla l		;70c4   ; HL por 2
	rl h		;70c6
	jr otro_bit		;70c8
hecho:
	pop bc			;70ca
	ret			;70cb
divide:		; hl entre a: en c, lo que toca; en a, lo que sobra
	push de			;70cc
	ld e,a			;70cd
	ld a,h			;70ce
	ld h,e			;70cf
	ld bc,00900h		;70d0   ; ocho bits y uno de regalo
resta:
	ld e,a			;70d3
	sub h			;70d4
	jr c,apunta_el_bit		;70d5
	ld e,a			;70d7
apunta_el_bit:
	ccf			;70d8
	rl c		;70d9
	ld a,e			;70db
	bit 7,a		;70dc
	jr nz,con_el_bit_de_arriba		;70de
	and 07fh		;70e0
	sla l		;70e2   ; HL por 2
	rl a		;70e4
	djnz resta		;70e6
hecho_2:
	ld a,e			;70e8
	pop de			;70e9
	ret			;70ea
resta_2:
	ld e,a			;70eb
	sub h			;70ec
	or a			;70ed
	jr apunta_el_bit		;70ee
con_el_bit_de_arriba:
	and 07fh		;70f0
	sla a		;70f2
	djnz resta_2		;70f4
	jr hecho_2		;70f6

; ----------------------------------------------------------------------
; DATOS dibujo_de_cada_bicho: Cuarenta: cuanto mide y donde esta, en el banco
;   4
;   0x70f8..0x7170  (120 bytes)
DATA_dibujo_de_cada_bicho:
	defb 033h,0b0h,082h,033h,040h,083h,044h,0d0h,083h,043h,0d0h,084h,043h,090h,085h,043h	; 70f8  3..3@.D..C..C..C
	defb 050h,086h,043h,010h,087h,043h,0d0h,087h,033h,090h,088h,033h,020h,089h,033h,0b0h	; 7108  P.C..C..3..3 .3.
	defb 089h,023h,040h,08ah,043h,0a0h,08ah,033h,060h,08bh,043h,0f0h,08bh,043h,0b0h,08ch	; 7118  .#@.C..3`.C..C..
	defb 044h,070h,08dh,044h,070h,08eh,043h,070h,08fh,033h,030h,090h,033h,0c0h,090h,043h	; 7128  Dp.Dp.Cp.30.3..C
	defb 050h,091h,043h,010h,092h,034h,0d0h,092h,023h,090h,093h,043h,0f0h,093h,043h,0b0h	; 7138  P.C..4..#..C..C.
	defb 094h,043h,070h,095h,043h,030h,096h,044h,0f0h,096h,044h,0f0h,097h,043h,0f0h,098h	; 7148  .Cp.C0.D..D..C..
	defb 033h,0b0h,099h,043h,040h,09ah,043h,000h,09bh,043h,0c0h,09bh,043h,080h,09ch,054h	; 7158  3..C@.C..C..C..T
	defb 040h,09dh,034h,080h,09eh,033h,040h,09fh	; 7168  @.4..3@.

; ======================================================================
; CODIGO 0x7170..0x7194  (36 bytes)
; ======================================================================


entre_dos:		; a, entre b y c
	cp b			;7170
	jr nc,por_arriba		;7171
	ld a,b			;7173
	ret			;7174
por_arriba:
	cp c			;7175
	ret c			;7176
	ld a,c			;7177
	ret			;7178

; ----------------------------------------------------------------------
; ===== LO QUE HAY EN CADA CASILLA =====
; ----------------------------------------------------------------------
que_hay_aqui:
	ld a,(0e833h)		;7179   ; que casilla es
	ld hl,(0e82ch)		;717c   ; donde esta en el mapa
	ld de,03000h		;717f   ; su copia en la memoria
	add hl,de			;7182   ; que se va gastando
	ld (hl),a			;7183
segun_lo_que_sea:
	ld hl,07194h		;7184
	ld a,(0e832h)		;7187   ; quien espera en esta casilla
	add a,a			;718a   ; dos bytes cada cosa
	ld c,a			;718b
	ld b,000h		;718c
	add hl,bc			;718e
	ld e,(hl)			;718f
	inc hl			;7190
	ld d,(hl)			;7191
	ex de,hl			;7192
	jp (hl)			;7193

; ----------------------------------------------------------------------
; DATOS que_hace_cada_casilla: Dieciseis rutinas
;   0x7194..0x71b4  (32 bytes)
DATA_que_hace_cada_casilla:
	defb 0b4h,071h,0b5h,071h,042h,04eh,06eh,084h,0d8h,071h,0e3h,071h,02bh,080h,036h,080h	; 7194  .q.qBNn..q.q+.6.
	defb 0ceh,072h,0b9h,080h,00eh,081h,058h,074h,0e2h,074h,01ah,075h,042h,04eh,042h,04eh	; 71a4  .r....Xt.t.uBNBN

; ======================================================================
; CODIGO 0x71b4..0x71eb  (55 bytes)
; ======================================================================


segun_lo_que_sea_p1:
	ret			;71b4
cualquier_cosa:
	ld c,00eh		;71b5   ; catorce
	call azar_hasta_C		;71b7   ; A, un azar menor que C
	ld bc,0020dh		;71ba
	call entre_dos		;71bd   ; a, entre b y c
	cp 00bh		;71c0   ; las tres ultimas son tesoros
	jr c,pues_un_bicho		;71c2
	ld (0e832h),a		;71c4   ; quien espera en esta casilla
	ld c,004h		;71c7   ; y solo salen una de cada cuatro
	call azar_hasta_C		;71c9   ; A, un azar menor que C
	cp 001h		;71cc
	ret nz			;71ce
	jr $-75		;71cf
pues_un_bicho:
	ld a,002h		;71d1
	ld (0e832h),a		;71d3   ; quien espera en esta casilla
	jr $-82		;71d6
se_hunde_el_suelo:
	ld a,(0e830h)		;71d8   ; el piso: 0 la ciudad, 1 a 5 bajo tierra, 6 los colores, 7 la torre
	inc a			;71db   ; un piso mas abajo
	ld (0e830h),a		;71dc   ; el piso: 0 la ciudad, 1 a 5 bajo tierra, 6 los colores, 7 la torre
	pop hl			;71df
	jp llega_a_un_piso		;71e0
se_apaga_la_luz:
	ld hl,(0ec86h)		;71e3   ; los pasos dados
	inc hl			;71e6   ; solo dura este paso
	ld (0ec8ah),hl		;71e7   ; hasta que paso dura la luz
	ret			;71ea

; ----------------------------------------------------------------------
; DATOS dibujo_del_Oraculo: Cuatro caracteres por tres
;   0x71eb..0x72ab  (192 bytes)
DATA_dibujo_del_Oraculo:
	defb 000h,000h,000h,003h,003h,003h,003h,003h,000h,000h,000h,050h,050h,050h,050h,050h	; 71eb  ...........PPPPP
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,055h,055h,055h,055h,055h,055h	; 71fb  ..........UUUUUU
	defb 000h,000h,000h,03fh,03fh,03fh,03fh,03fh,000h,000h,000h,005h,005h,005h,005h,005h	; 720b  ...?????........
	defb 003h,002h,002h,002h,002h,002h,003h,003h,050h,050h,050h,050h,050h,050h,050h,050h	; 721b  ........PPPPPPPP
	defb 000h,018h,018h,03ch,07eh,018h,018h,03ch,055h,050h,050h,050h,050h,005h,005h,005h	; 722b  ...<~..<UPPPP...
	defb 03fh,040h,040h,040h,040h,040h,03fh,03fh,005h,050h,050h,050h,050h,050h,005h,005h	; 723b  ?@@@@@??.PPPPP..
	defb 003h,003h,003h,003h,003h,003h,002h,002h,050h,050h,050h,050h,050h,050h,050h,050h	; 724b  ........PPPPPPPP
	defb 03ch,07eh,07eh,000h,000h,000h,000h,000h,005h,005h,005h,055h,055h,000h,000h,000h	; 725b  <~~........UU...
	defb 03fh,03fh,03fh,03fh,03fh,03fh,040h,040h,005h,005h,005h,005h,005h,005h,050h,050h	; 726b  ??????@@......PP
	defb 002h,002h,002h,002h,000h,000h,000h,000h,050h,050h,050h,050h,000h,000h,000h,000h	; 727b  ........PPPP....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,055h,055h,055h,055h,000h,000h	; 728b  ..........UUUU..
	defb 040h,040h,040h,040h,000h,000h,000h,000h,050h,050h,050h,050h,000h,000h,000h,000h	; 729b  @@@@....PPPP....

; ======================================================================
; CODIGO 0x72ab..0x733c  (145 bytes)
; ======================================================================


dibuja_al_Oraculo:
	call borra_lo_de_abajo		;72ab   ; limpia el texto y los mensajes
	ld hl,(0f3cbh)		;72ae   ; la tabla de los dibujos de los caracteres
	ld de,00db0h		;72b1
	add hl,de			;72b4
	ex de,hl			;72b5
	ld hl,071ebh		;72b6
	ld bc,00403h		;72b9
	call pinta_un_dibujo		;72bc   ; B columnas de C caracteres
	ret			;72bf
llama_al_Oraculo:		; con la X
	ld a,011h		;72c0   ; el marco, negro
	call color_del_marco		;72c2   ; a, cual
	call dibuja_al_Oraculo		;72c5
	call quien_lo_llama		;72c8
	jp vuelta		;72cb
sale_el_Oraculo:
	call borra_lo_de_abajo		;72ce   ; limpia el texto y los mensajes
	call dibuja_al_Oraculo		;72d1
	ld hl,073b6h		;72d4   ; soy el guardian del Cristal
	call escribe_un_mensaje		;72d7   ; el primer byte es la fila
	call teclea_un_numero		;72da   ; hasta cinco cifras; Z, si ninguna
quien_lo_llama:
	call borra_los_mensajes		;72dd   ; cinco filas
	ld hl,07400h		;72e0   ; "¿Quién ha llamado al Oráculo?"
	call escribe_un_mensaje		;72e3   ; el primer byte es la fila
	call lista_de_enemigos		;72e6   ; uno por linea
	ld (0e805h),a		;72e9   ; cual del grupo
	or a			;72ec   ; ya es mago
	jp z,se_va		;72ed
	call borra_los_mensajes		;72f0   ; cinco filas
	ld a,(0e805h)		;72f3   ; cual del grupo
	call ficha_de		;72f6   ; IX, los datos del numero A
	ld a,(ix+02bh)		;72f9   ; su nivel de mago: 0, es guerrero
	or a			;72fc
	jr z,$+82		;72fd
	ld hl,0733ch		;72ff   ; su karma
	call escribe_un_mensaje		;7302   ; el primer byte es la fila
	push ix		;7305
	pop hl			;7307
	call escribe_hasta_el_cero_2		;7308   ; lo escribe
	ld hl,07340h		;730b   ; "El karma de … es"
	call escribe_hasta_el_cero_2		;730e   ; lo escribe
	ld a,(ix+028h)		;7311   ; su karma
	sub 032h		;7314   ; cincuenta es cero
	jr nz,por_debajo		;7316
	ld a,030h		;7318
	call escribe_una_letra		;731a   ; una letra, donde toque
	jr le_ofrece_ser_mago		;731d
por_debajo:
	jr nc,escribelo		;731f
	neg		;7321   ; cambia de signo
	push af			;7323
	ld a,02dh		;7324   ; un menos
	call escribe_una_letra		;7326   ; una letra, donde toque
	pop af			;7329
escribelo:
	ld c,a			;732a
	ld b,000h		;732b
	call escribe_un_numero		;732d   ; BC, sin ceros delante
le_ofrece_ser_mago:
	ld hl,0734ah		;7330
	call escribe_hasta_el_cero_2		;7333   ; lo escribe
	call teclea_un_numero		;7336   ; hasta cinco cifras; Z, si ninguna
	jp quien_lo_llama		;7339

; ----------------------------------------------------------------------
; DATOS mensaje_733c: un texto vacio
;   0x733c..0x7340  (4 bytes)
DATA_mensaje_733c:
	defb 014h,020h,020h,000h	; 733c

; ----------------------------------------------------------------------
; DATOS mensaje_7340: "の Karmaは"
;   0x7340..0x734a  (10 bytes)
DATA_mensaje_7340:
	defb 0c9h,020h,04bh,061h,072h,06dh,061h,0cah,020h,000h	; 7340  . Karma. .

; ----------------------------------------------------------------------
; DATOS mensaje_734a: Un texto corto: fila, huecos o signos
;   0x734a..0x734f  (5 bytes)
DATA_mensaje_734a:
	defb 0c3h,0deh,0bdh,0a1h,000h	; 734a

; ======================================================================
; CODIGO 0x734f..0x73b6  (103 bytes)
; ======================================================================


le_ofrece_ser_mago_p1:
	ld hl,07429h		;734f   ; "¿Lo darás todo por el Cristal de Fuego?"
	call escribe_un_mensaje		;7352   ; el primer byte es la fila
	call si_o_no		;7355   ; Z, si
	jp nz,se_va		;7358
	ld (ix+02bh),001h		;735b   ; mago de nivel uno
	ld c,01ah		;735f   ; hasta 52 de magia
	call azar_hasta_C		;7361   ; A, un azar menor que C
	inc a			;7364
	add a,a			;7365   ; por 2
	ld (ix+027h),a		;7366   ; su magia, entera, al grabarlo
	ld (ix+02ah),a		;7369   ; su magia, al grabarlo
	ld (ix+02ch),a		;736c   ; su magia
	ld (ix+02dh),a		;736f   ; su magia, entera
	ld (ix+016h),000h		;7372   ; sin armadura
	ld a,(ix+012h)		;7376   ; su cabeza
	ld b,(ix+015h)		;7379   ; su casco
	cp b			;737c
	jr nc,con_el_otro_casco		;737d
	ld (ix+015h),a		;737f   ; su casco
	jr lo_pierde_todo		;7382
con_el_otro_casco:
	ld (ix+012h),b		;7384   ; su cabeza
lo_pierde_todo:
	ld (ix+010h),000h		;7387   ; sin arma
	ld (ix+011h),000h		;738b   ; su defensa
	ld (ix+014h),000h		;738f   ; sin escudo
	ld (ix+037h),000h		;7393   ; lo que mejora su rapidez la magia
	ld (ix+022h),000h		;7397   ; lo que mejora su arma la magia
	ld (ix+023h),002h		;739b   ; y un poco de magia en la armadura
	ld (ix+029h),000h		;739f   ; su experiencia de mago
	ld (ix+033h),000h		;73a3   ; sus amuletos, primera mitad
	call dibuja_los_nombres		;73a7
	jp quien_lo_llama		;73aa
se_va:
	call borra_lo_de_abajo		;73ad   ; limpia el texto y los mensajes
	ld a,041h		;73b0
	call color_del_marco		;73b2   ; a, cual
	ret			;73b5

; ----------------------------------------------------------------------
; DATOS mensaje_73b6: "わたしは Crystalの まもりがみ。 そして まほうの よげんしゃ。 ひつようなら いつでも[X]で
;   よびだしてくれ!"
;   0x73b6..0x7400  (74 bytes)
DATA_mensaje_73b6:
	defb 012h,020h,0dch,0c0h,0bch,0cah,020h,043h,072h,079h,073h,074h,061h,06ch,0c9h,020h	; 73b6  . .... Crystal. 
	defb 0cfh,0d3h,0d8h,0b6h,0deh,0d0h,0a1h,00dh,020h,020h,0bfh,0bch,0c3h,020h,0cfh,0ceh	; 73c6  ........  ... ..
	defb 0b3h,0c9h,020h,0d6h,0b9h,0deh,0ddh,0bch,0ach,0a1h,00dh,020h,020h,0cbh,0c2h,0d6h	; 73d6  .. ........  ...
	defb 0b3h,0c5h,0d7h,020h,0b2h,0c2h,0c3h,0deh,0d3h,05bh,058h,05dh,0c3h,0deh,020h,0d6h	; 73e6  ... .....[X].. .
	defb 0cbh,0deh,0c0h,0deh,0bch,0c3h,0b8h,0dah,021h,000h	; 73f6  ........!.

; ----------------------------------------------------------------------
; DATOS mensaje_7400: "だれがOracleを よびだした? [N] Nobody"
;   0x7400..0x7429  (41 bytes)
DATA_mensaje_7400:
	defb 012h,020h,0c0h,0deh,0dah,0b6h,0deh,04fh,072h,061h,063h,06ch,065h,0a6h,00dh,00dh	; 7400  . .....Oracle...
	defb 020h,020h,0d6h,0cbh,0deh,0c0h,0deh,0bch,0c0h,03fh,00dh,00dh,020h,020h,05bh,04eh	; 7410    .......?..  [N
	defb 05dh,020h,04eh,06fh,062h,06fh,064h,079h,000h	; 7420  ] Nobody.

; ----------------------------------------------------------------------
; DATOS mensaje_7429: "Fire Crystalのために すべてを ささげるか? [y/n]"
;   0x7429..0x7458  (47 bytes)
DATA_mensaje_7429:
	defb 013h,020h,046h,069h,072h,065h,020h,043h,072h,079h,073h,074h,061h,06ch,0c9h,0c0h	; 7429  . Fire Crystal..
	defb 0d2h,0c6h,00dh,00dh,020h,020h,020h,020h,020h,020h,020h,0bdh,0cdh,0deh,0c3h,0a6h	; 7439  ....       .....
	defb 020h,0bbh,0bbh,0b9h,0deh,0d9h,0b6h,03fh,020h,05bh,079h,02fh,06eh,05dh,000h	; 7449   ......? [y/n].

; ======================================================================
; CODIGO 0x7458..0x74ae  (86 bytes)
; ======================================================================


una_lampara:
	ld a,(0e8b4h)		;7458   ; cuantos son en el grupo
	ld b,a			;745b
ya_hay_una:
	push bc			;745c
	ld a,b			;745d
	call ficha_de		;745e   ; IX, los datos del numero A
	ld a,(ix+031h)		;7461   ; 1 y 2, la lampara; 4, rubi; 8, zafiro; 10h, es un clon
	and 003h		;7464
	jr z,no_la_lleva		;7466
	pop bc			;7468
	ret			;7469
no_la_lleva:
	pop bc			;746a
	djnz ya_hay_una		;746b
	ld hl,074b7h		;746d   ; lamp
	call habeis_encontrado		;7470   ; hl, que
quien_la_coge:
	call borra_los_mensajes		;7473   ; cinco filas
	call quien_lo_coge		;7476
	or a			;7479   ; con un arma en la mano no puede
	jr z,nadie_la_coge		;747a
	call ficha_de		;747c   ; IX, los datos del numero A
	call borra_los_mensajes		;747f   ; cinco filas
	ld a,(ix+010h)		;7482   ; su arma; FFh, es el genio
	or a			;7485
	jr z,la_coge		;7486
	ld hl,074c4h		;7488   ; que la guarde
	call escribe_un_mensaje		;748b   ; el primer byte es la fila
	push ix		;748e
	pop hl			;7490
	call escribe_hasta_el_cero_2		;7491   ; lo escribe
	ld hl,074c8h		;7494   ; "¿Guarda … el arma?"
	call escribe_hasta_el_cero_2		;7497   ; lo escribe
	call si_o_no		;749a   ; Z, si
	jr nz,quien_la_coge		;749d
la_coge:
	ld a,(ix+031h)		;749f   ; 1 y 2, la lampara; 4, rubi; 8, zafiro; 10h, es un clon
	or 003h		;74a2   ; tres usos
	ld (ix+031h),a		;74a4   ; 1 y 2, la lampara; 4, rubi; 8, zafiro; 10h, es un clon
	call dibuja_los_nombres		;74a7
nadie_la_coge:
	call borra_lo_de_abajo		;74aa   ; limpia el texto y los mensajes
	ret			;74ad

; ----------------------------------------------------------------------
; DATOS mensaje_74ae: "まほうの"
;   0x74ae..0x74b7  (9 bytes)
DATA_mensaje_74ae:
	defb 014h,020h,020h,0cfh,0ceh,0b3h,0c9h,020h,000h	; 74ae  .  .... .

; ----------------------------------------------------------------------
; DATOS mensaje_74b7: "lamp"
;   0x74b7..0x74bc  (5 bytes)
DATA_mensaje_74b7:
	defb 06ch,061h,06dh,070h,000h	; 74b7

; ----------------------------------------------------------------------
; DATOS mensaje_74bc: "を みつけた!"
;   0x74bc..0x74c4  (8 bytes)
DATA_mensaje_74bc:
	defb 0a6h,020h,0d0h,0c2h,0b9h,0c0h,021h,000h	; 74bc  . ....!.

; ----------------------------------------------------------------------
; DATOS mensaje_74c4: un texto vacio
;   0x74c4..0x74c8  (4 bytes)
DATA_mensaje_74c4:
	defb 013h,020h,020h,000h	; 74c4

; ----------------------------------------------------------------------
; DATOS mensaje_74c8: "は ぶきを しまいますか ? [y/n]"
;   0x74c8..0x74e2  (26 bytes)
DATA_mensaje_74c8:
	defb 0cah,020h,0cch,0deh,0b7h,0a6h,00dh,00dh,020h,020h,020h,0bch,0cfh,0b2h,0cfh,0bdh	; 74c8  . ......   .....
	defb 0b6h,020h,03fh,020h,05bh,079h,02fh,06eh,05dh,000h	; 74d8  . ? [y/n].

; ======================================================================
; CODIGO 0x74e2..0x7552  (112 bytes)
; ======================================================================


un_rubi:
	ld hl,07552h		;74e2
	call habeis_encontrado		;74e5   ; hl, que
quien_lo_coge_2:
	call borra_los_mensajes		;74e8   ; cinco filas
	call quien_lo_coge		;74eb
	or a			;74ee
	jr z,con_el_rubi_p1		;74ef
	call ficha_de		;74f1   ; IX, los datos del numero A
	call borra_los_mensajes		;74f4   ; cinco filas
	ld a,(ix+031h)		;74f7   ; 1 y 2, la lampara; 4, rubi; 8, zafiro; 10h, es un clon
	and 008h		;74fa   ; ya lleva el zafiro
	jr z,con_el_rubi		;74fc
	ld hl,07558h		;74fe   ; "sapphire"
	call tira_el_otro		;7501   ; z si es que si
	jr nz,quien_lo_coge_2		;7504
	ld a,(ix+031h)		;7506   ; 1 y 2, la lampara; 4, rubi; 8, zafiro; 10h, es un clon
	res 3,a		;7509   ; lo tira
	ld (ix+031h),a		;750b   ; 1 y 2, la lampara; 4, rubi; 8, zafiro; 10h, es un clon
con_el_rubi:
	ld a,(ix+031h)		;750e   ; 1 y 2, la lampara; 4, rubi; 8, zafiro; 10h, es un clon
	set 2,a		;7511   ; suyo
	ld (ix+031h),a		;7513   ; 1 y 2, la lampara; 4, rubi; 8, zafiro; 10h, es un clon
con_el_rubi_p1:
	call borra_lo_de_abajo		;7516   ; limpia el texto y los mensajes
	ret			;7519
un_zafiro:
	ld hl,07558h		;751a   ; "sapphire"
	call habeis_encontrado		;751d   ; hl, que
quien_lo_coge_3:
	call borra_los_mensajes		;7520   ; cinco filas
	call quien_lo_coge		;7523
	or a			;7526
	jr z,con_el_zafiro_p1		;7527
	call ficha_de		;7529   ; IX, los datos del numero A
	call borra_los_mensajes		;752c   ; cinco filas
	ld a,(ix+031h)		;752f   ; 1 y 2, la lampara; 4, rubi; 8, zafiro; 10h, es un clon
	and 004h		;7532   ; ya lleva el rubi
	jr z,con_el_zafiro		;7534
	ld hl,07552h		;7536
	call tira_el_otro		;7539   ; z si es que si
	jr nz,quien_lo_coge_3		;753c
	ld a,(ix+031h)		;753e   ; 1 y 2, la lampara; 4, rubi; 8, zafiro; 10h, es un clon
	res 2,a		;7541   ; lo tira
	ld (ix+031h),a		;7543   ; 1 y 2, la lampara; 4, rubi; 8, zafiro; 10h, es un clon
con_el_zafiro:
	ld a,(ix+031h)		;7546   ; 1 y 2, la lampara; 4, rubi; 8, zafiro; 10h, es un clon
	set 3,a		;7549   ; suyo
	ld (ix+031h),a		;754b   ; 1 y 2, la lampara; 4, rubi; 8, zafiro; 10h, es un clon
con_el_zafiro_p1:
	call borra_lo_de_abajo		;754e   ; limpia el texto y los mensajes
	ret			;7551

; ----------------------------------------------------------------------
; DATOS mensaje_7552: "rubby"
;   0x7552..0x7558  (6 bytes)
DATA_mensaje_7552:
	defb 072h,075h,062h,062h,079h,000h	; 7552

; ----------------------------------------------------------------------
; DATOS mensaje_7558: "sapphire"
;   0x7558..0x7561  (9 bytes)
DATA_mensaje_7558:
	defb 073h,061h,070h,070h,068h,069h,072h,065h,000h	; 7558  sapphire.

; ======================================================================
; CODIGO 0x7561..0x7582  (33 bytes)
; ======================================================================


tira_el_otro:		; z si es que si
	push hl			;7561
	ld hl,074c4h		;7562
	call escribe_un_mensaje		;7565   ; el primer byte es la fila
	push ix		;7568
	pop hl			;756a
	call escribe_hasta_el_cero_2		;756b   ; lo escribe
	ld hl,07582h		;756e
	call escribe_hasta_el_cero_2		;7571   ; lo escribe
	pop hl			;7574
	call escribe_hasta_el_cero_2		;7575   ; lo escribe
	ld hl,0758fh		;7578   ; "¿Lo tira?"
	call escribe_hasta_el_cero_2		;757b   ; lo escribe
	call si_o_no		;757e   ; Z, si
	ret			;7581

; ----------------------------------------------------------------------
; DATOS mensaje_7582: "は まほうの"
;   0x7582..0x758f  (13 bytes)
DATA_mensaje_7582:
	defb 0cah,020h,00dh,00dh,020h,020h,020h,0cfh,0ceh,0b3h,0c9h,020h,000h	; 7582  . ..   .... .

; ----------------------------------------------------------------------
; DATOS mensaje_758f: "を すてますか? [y/n]"
;   0x758f..0x759e  (15 bytes)
DATA_mensaje_758f:
	defb 0a6h,020h,0bdh,0c3h,0cfh,0bdh,0b6h,03fh,020h,05bh,079h,02fh,06eh,05dh,000h	; 758f  . .....? [y/n].

; ======================================================================
; CODIGO 0x759e..0x75b9  (27 bytes)
; ======================================================================


habeis_encontrado:		; hl, que
	push hl			;759e
	call borra_los_mensajes		;759f   ; cinco filas
	ld hl,074aeh		;75a2   ; "¡Mágica:"
	call escribe_un_mensaje		;75a5   ; el primer byte es la fila
	pop hl			;75a8
	call escribe_hasta_el_cero_2		;75a9   ; lo escribe
	ld hl,074bch		;75ac   ; "…habéis encontrado!"
	call escribe_hasta_el_cero_2		;75af   ; lo escribe
	call espera_de_lectura		;75b2   ; mas larga cuanto mas alto el numero
quien_la_quiere:
	call teclea_un_numero		;75b5   ; hasta cinco cifras; Z, si ninguna
	ret			;75b8

; ----------------------------------------------------------------------
; DATOS dibujo_de_la_fuente: Tres caracteres por tres
;   0x75b9..0x7649  (144 bytes)
DATA_dibujo_de_la_fuente:
	defb 000h,00fh,03fh,07fh,0f0h,0e0h,0e0h,0f0h,0f1h,0f1h,0f1h,0f1h,0f4h,0f4h,0f7h,0f7h	; 75b9  ..?.............
	defb 0ffh,0ffh,0ffh,000h,0ffh,000h,000h,000h,0f1h,0f1h,0f1h,0f4h,047h,047h,0f7h,0f7h	; 75c9  ............GG..
	defb 000h,0f0h,0fch,0feh,00fh,007h,007h,00fh,0f1h,0f1h,0f1h,0f1h,0f4h,0f4h,0f7h,0f7h	; 75d9  ................
	defb 0ffh,0bfh,08fh,080h,080h,080h,080h,080h,0f6h,0f6h,0f8h,0f6h,0f8h,0f6h,0f8h,0f6h	; 75e9  ................
	defb 000h,0ffh,0ffh,0ffh,000h,000h,000h,000h,0f7h,0f1h,0f1h,0f1h,0f6h,0f8h,0f6h,0f8h	; 75f9  ................
	defb 0ffh,0fdh,0f1h,001h,001h,001h,001h,001h,0f6h,0f6h,0f8h,0f6h,0f8h,0f6h,0f8h,0f6h	; 7609  ................
	defb 080h,0c0h,0f0h,0ffh,0ffh,0ffh,0ffh,0ffh,018h,016h,018h,016h,016h,016h,016h,016h	; 7619  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0f6h,0f8h,0f6h,0f8h,0f1h,0f1h,0f1h,0f1h	; 7629  ................
	defb 001h,003h,00fh,0ffh,0ffh,0ffh,0ffh,0ffh,018h,016h,018h,016h,016h,016h,016h,016h	; 7639  ................

; ======================================================================
; CODIGO 0x7649..0x77a4  (347 bytes)
; ======================================================================


pon_la_lampara:		; a, al lado de quien
	dec a			;7649
	add a,a			;764a   ; por 2
	ld e,a			;764b
	ld d,000h		;764c
	ld hl,0eca5h		;764e   ; donde esta cada uno en la pantalla
	add hl,de			;7651   ; el de ese
	ld e,(hl)			;7652   ; donde esta cada uno en la pantalla
	inc hl			;7653
	ld d,(hl)			;7654
	ld hl,(0f3cbh)		;7655   ; la tabla de los dibujos de los caracteres
	add hl,de			;7658
	ld de,00008h		;7659
	or a			;765c   ; sin acarreo, para restar
	sbc hl,de		;765d
	ex de,hl			;765f
	ld hl,0a5c6h		;7660
	call escribe_hasta_el_cero_2_p2		;7663
	ret			;7666

; ----------------------------------------------------------------------
; ===== LA LAMPARA Y LOS HECHIZOS DE ANDAR =====
; ----------------------------------------------------------------------
usa_la_lampara:		; con la L
	call borra_lo_de_abajo		;7667   ; limpia el texto y los mensajes
	ld a,(0e8b4h)		;766a   ; cuantos son en el grupo
	ld b,a			;766d
quien_la_tiene:
	push bc			;766e
	ld a,b			;766f
	call ficha_de		;7670   ; IX, los datos del numero A
	pop bc			;7673
	ld a,(ix+031h)		;7674   ; 1 y 2, la lampara; 4, rubi; 8, zafiro; 10h, es un clon
	and 003h		;7677   ; ninguno
	jr nz,la_frota		;7679
	djnz quien_la_tiene		;767b
	jp vuelta		;767d
la_frota:
	ld a,b			;7680
	ld (0e847h),a		;7681   ; quien lleva la lampara encendida; en el pueblo, lo que llevan los bichos
	call pon_la_lampara		;7684   ; a, al lado de quien
	ld a,(ix+031h)		;7687   ; 1 y 2, la lampara; 4, rubi; 8, zafiro; 10h, es un clon
	ld b,a			;768a
	and 0fch		;768b
	ld c,a			;768d
	ld a,b			;768e
	and 003h		;768f
	dec a			;7691   ; un uso menos
	or c			;7692
	ld (ix+031h),a		;7693   ; 1 y 2, la lampara; 4, rubi; 8, zafiro; 10h, es un clon
	xor a			;7696
	call ficha_de		;7697   ; IX, los datos del numero A
	ld a,(ix+031h)		;769a   ; 1 y 2, la lampara; 4, rubi; 8, zafiro; 10h, es un clon
	and 003h		;769d
	ld (ix+031h),a		;769f   ; 1 y 2, la lampara; 4, rubi; 8, zafiro; 10h, es un clon
	ld a,006h		;76a2   ; echa un hechizo como un mago de nivel seis
	ld (ix+02bh),a		;76a4   ; su nivel de mago: 0, es guerrero
	ld a,0ffh		;76a7   ; y con toda la magia
	ld (ix+02ch),a		;76a9   ; su magia
	ld a,006h		;76ac
	jp cuantos_sabe_2		;76ae
un_hechizo:		; con la S
	ld a,(0e8b4h)		;76b1   ; cuantos son en el grupo
	ld b,a			;76b4
hay_algun_mago_2:
	push bc			;76b5
	ld a,b			;76b6
	call ficha_de		;76b7   ; IX, los datos del numero A
	pop bc			;76ba
	ld a,(ix+02bh)		;76bb   ; su nivel de mago: 0, es guerrero
	or a			;76be
	jr nz,quien_lo_echa_2		;76bf
	djnz hay_algun_mago_2		;76c1
	jp vuelta		;76c3
quien_lo_echa_2:
	call borra_lo_de_abajo		;76c6   ; limpia el texto y los mensajes
	ld hl,07899h		;76c9   ; "¿Quién echa el hechizo?"
	call escribe_un_mensaje		;76cc   ; el primer byte es la fila
escoge_el_mago_2:
	call lista_de_enemigos		;76cf   ; uno por linea
	or a			;76d2   ; es guerrero
	jr z,ninguno		;76d3
	ld (0e805h),a		;76d5   ; cual del grupo
	call ficha_de		;76d8   ; IX, los datos del numero A
	ld a,(ix+02bh)		;76db   ; su nivel de mago: 0, es guerrero
	or a			;76de
	jr z,escoge_el_mago_2		;76df
	cp 008h		;76e1   ; del siete no se pasa
	jr c,cuantos_sabe_2		;76e3
	ld a,007h		;76e5
cuantos_sabe_2:
	add a,a			;76e7   ; dos por nivel
	ld (0ec94h),a		;76e8   ; cuantos hechizos sabe
	xor a			;76eb   ; a cero
	ld (0e8b2h),a		;76ec   ; cual se dibuja, o en que fila esta la flecha
	cp 005h		;76ef
otra_pagina_2:
	call lista_de_hechizos_2		;76f1
que_hechizo_2:
	call 00156h		;76f4   ; BIOS KILBUF - Clears keyboard buffer
	call 0009fh		;76f7   ; BIOS CHGET - One character input (waiting)
	cp 00dh		;76fa   ; ninguno
	jr z,ninguno		;76fc
	cp 020h		;76fe   ; la otra pagina
	jr nz,es_una_letra_2		;7700
	ld a,(ix+02bh)		;7702   ; su nivel de mago: 0, es guerrero
	cp 005h		;7705
	jr c,que_hechizo_2		;7707
	jr otra_pagina_2		;7709
es_una_letra_2:
	cp 05bh		;770b   ; ¿"["?
	jr c,de_la_A_a_la_N_2		;770d
	sub 020h		;770f
de_la_A_a_la_N_2:
	cp 04fh		;7711   ; ¿"O"?
	jr nc,que_hechizo_2		;7713
	cp 041h		;7715
	jr c,que_hechizo_2		;7717
	sub 041h		;7719
	ld b,a			;771b
	ld a,(0ec94h)		;771c   ; cuantos hechizos sabe
	dec a			;771f
	cp b			;7720   ; ese aun no lo sabe
	jr c,que_hechizo_2		;7721
	ld a,b			;7723
	ld (ix+02eh),a		;7724   ; que hechizo echa
	jp echalo		;7727
ninguno:
	call dibuja_los_nombres		;772a
	call borra_lo_de_abajo		;772d   ; limpia el texto y los mensajes
	jp vuelta		;7730
lista_de_hechizos_2:
	call borra_los_mensajes		;7733   ; cinco filas
	ld hl,077a4h		;7736
	call escribe_un_mensaje		;7739   ; el primer byte es la fila
	ld hl,077a7h		;773c   ; "[A] Light [B] Pointer"
	ld a,(0e8b2h)		;773f   ; cual se dibuja, o en que fila esta la flecha
	or a			;7742
	jr z,primera_pagina_2		;7743
	ld hl,07823h		;7745   ; "[I] Enhance [J] Jump"
	ld a,(ix+02bh)		;7748   ; su nivel de mago: 0, es guerrero
	sub 004h		;774b
	cp 004h		;774d
	jr c,escribelos		;774f
	ld a,003h		;7751
	jr escribelos		;7753
primera_pagina_2:
	ld a,(ix+02bh)		;7755   ; su nivel de mago: 0, es guerrero
	cp 005h		;7758
	jr c,escribelos		;775a
	ld a,004h		;775c
escribelos:
	ld b,a			;775e
dos_hechizos_2:
	push bc			;775f
	push hl			;7760
	call escribe_hasta_el_cero_2		;7761   ; lo escribe
	pop hl			;7764
busca_el_siguiente_2:
	ld a,(hl)			;7765
	inc hl			;7766
	or a			;7767
	jr nz,busca_el_siguiente_2		;7768
	pop bc			;776a
	djnz dos_hechizos_2		;776b
	ld a,(0e8b2h)		;776d   ; cual se dibuja, o en que fila esta la flecha
	or a			;7770
	jr z,pie_de_la_lista		;7771
	ld a,(ix+031h)		;7773   ; 1 y 2, la lampara; 4, rubi; 8, zafiro; 10h, es un clon
	and 00ch		;7776   ; con el rubi o el zafiro
	jr z,pie_de_la_lista		;7778
	and 004h		;777a   ; el rubi
	jr z,con_el_zafiro_2		;777c
	ld a,091h		;777e   ; Jump se ve rojo
	jr color_de_Jump		;7780
con_el_zafiro_2:
	ld a,051h		;7782
color_de_Jump:
	ld hl,(0f3cbh)		;7784   ; la tabla de los dibujos de los caracteres
	ld de,(0e823h)		;7787   ; de la forma a su color, en la VRAM
	add hl,de			;778b
	ld de,012a8h		;778c
	add hl,de			;778f
	ld bc,00020h		;7790   ; 32 bytes
	call 00056h		;7793   ; BIOS FILVRM - Fills VRAM with value
pie_de_la_lista:
	ld hl,0787dh		;7796   ; "[RET] No spell [SPC] Next"
	call escribe_un_mensaje		;7799   ; el primer byte es la fila
	ld a,(0e8b2h)		;779c   ; cual se dibuja, o en que fila esta la flecha
	cpl			;779f
	ld (0e8b2h),a		;77a0   ; cual se dibuja, o en que fila esta la flecha
	ret			;77a3

; ----------------------------------------------------------------------
; DATOS mensaje_77a4: Un texto corto: fila, huecos o signos
;   0x77a4..0x77a7  (3 bytes)
DATA_mensaje_77a4:
	defb 012h,020h,000h	; 77a4

; ----------------------------------------------------------------------
; DATOS mensaje_77a7: "[A] Light [B] Pointer"
;   0x77a7..0x77c6  (31 bytes)
DATA_mensaje_77a7:
	defb 05bh,041h,05dh,020h,04ch,069h,067h,068h,074h,020h,020h,020h,020h,020h,020h,05bh	; 77a7  [A] Light      [
	defb 042h,05dh,020h,050h,06fh,069h,06eh,074h,065h,072h,020h,00dh,020h,020h,000h	; 77b7  B] Pointer .  .

; ----------------------------------------------------------------------
; DATOS mensaje_77c6: "[C] Level [D] Detect"
;   0x77c6..0x77e5  (31 bytes)
DATA_mensaje_77c6:
	defb 05bh,043h,05dh,020h,04ch,065h,076h,065h,06ch,020h,020h,020h,020h,020h,020h,05bh	; 77c6  [C] Level      [
	defb 044h,05dh,020h,044h,065h,074h,065h,063h,074h,020h,020h,00dh,020h,020h,000h	; 77d6  D] Detect  .  .

; ----------------------------------------------------------------------
; DATOS mensaje_77e5: "[E] Divine [F] Shield"
;   0x77e5..0x7804  (31 bytes)
DATA_mensaje_77e5:
	defb 05bh,045h,05dh,020h,044h,069h,076h,069h,06eh,065h,020h,020h,020h,020h,020h,05bh	; 77e5  [E] Divine     [
	defb 046h,05dh,020h,053h,068h,069h,065h,06ch,064h,020h,020h,00dh,020h,020h,000h	; 77f5  F] Shield  .  .

; ----------------------------------------------------------------------
; DATOS mensaje_7804: "[G] Knock [H] Lantern"
;   0x7804..0x7823  (31 bytes)
DATA_mensaje_7804:
	defb 05bh,047h,05dh,020h,04bh,06eh,06fh,063h,06bh,020h,020h,020h,020h,020h,020h,05bh	; 7804  [G] Knock      [
	defb 048h,05dh,020h,04ch,061h,06eh,074h,065h,072h,06eh,020h,00dh,020h,020h,000h	; 7814  H] Lantern .  .

; ----------------------------------------------------------------------
; DATOS mensaje_7823: "[I] Enhance [J] Jump"
;   0x7823..0x7842  (31 bytes)
DATA_mensaje_7823:
	defb 05bh,049h,05dh,020h,045h,06eh,068h,061h,06eh,063h,065h,020h,020h,020h,020h,05bh	; 7823  [I] Enhance    [
	defb 04ah,05dh,020h,04ah,075h,06dh,070h,020h,020h,020h,020h,00dh,020h,020h,000h	; 7833  J] Jump    .  .

; ----------------------------------------------------------------------
; DATOS mensaje_7842: "[K] Speed [L] Teleport"
;   0x7842..0x7861  (31 bytes)
DATA_mensaje_7842:
	defb 05bh,04bh,05dh,020h,053h,070h,065h,065h,064h,020h,020h,020h,020h,020h,020h,05bh	; 7842  [K] Speed      [
	defb 04ch,05dh,020h,054h,065h,06ch,065h,070h,06fh,072h,074h,00dh,020h,020h,000h	; 7852  L] Teleport.  .

; ----------------------------------------------------------------------
; DATOS mensaje_7861: "[M] Clone [N] Astral"
;   0x7861..0x787d  (28 bytes)
DATA_mensaje_7861:
	defb 05bh,04dh,05dh,020h,043h,06ch,06fh,06eh,065h,020h,020h,020h,020h,020h,020h,05bh	; 7861  [M] Clone      [
	defb 04eh,05dh,020h,041h,073h,074h,072h,061h,06ch,020h,020h,000h	; 7871  N] Astral  .

; ----------------------------------------------------------------------
; DATOS mensaje_787d: "[RET] No spell [SPC] Next"
;   0x787d..0x7899  (28 bytes)
DATA_mensaje_787d:
	defb 016h,020h,05bh,052h,045h,054h,05dh,020h,04eh,06fh,020h,073h,070h,065h,06ch,06ch	; 787d  . [RET] No spell
	defb 020h,05bh,053h,050h,043h,05dh,020h,04eh,065h,078h,074h,000h	; 788d   [SPC] Next.

; ----------------------------------------------------------------------
; DATOS mensaje_7899: "だれが まほうを かけますか ? [N] Nobody"
;   0x7899..0x78bf  (38 bytes)
DATA_mensaje_7899:
	defb 012h,020h,0c0h,0deh,0dah,0b6h,0deh,020h,0cfh,0ceh,0b3h,0a6h,00dh,00dh,020h,020h	; 7899  . ..... ......  
	defb 0b6h,0b9h,0cfh,0bdh,0b6h,020h,03fh,00dh,00dh,020h,020h,05bh,04eh,05dh,020h,04eh	; 78a9  ..... ?..  [N] N
	defb 06fh,062h,06fh,064h,079h,000h	; 78b9

; ======================================================================
; CODIGO 0x78bf..0x78da  (27 bytes)
; ======================================================================


echalo:
	call paga_el_hechizo		;78bf   ; z si no le llega
	jp z,vuelta		;78c2
	ld a,(ix+02eh)		;78c5   ; que hechizo echa
	push af			;78c8
	call borra_lo_de_abajo		;78c9   ; limpia el texto y los mensajes
	pop af			;78cc
	add a,a			;78cd   ; dos bytes cada uno
	ld c,a			;78ce
	ld b,000h		;78cf
	ld hl,078dah		;78d1
	add hl,bc			;78d4   ; el que toca
	ld e,(hl)			;78d5
	inc hl			;78d6
	ld d,(hl)			;78d7
	ex de,hl			;78d8
	jp (hl)			;78d9

; ----------------------------------------------------------------------
; DATOS que_hace_cada_hechizo_de_andar: Catorce rutinas
;   0x78da..0x78f6  (28 bytes)
DATA_que_hace_cada_hechizo_de_andar:
	defb 03ch,079h,058h,079h,0aeh,079h,0feh,079h,04fh,07ah,044h,07ch,0a1h,07ch,0b8h,07ch	; 78da  <yXy.y.yOzD|.|.|
	defb 0c1h,07ch,0feh,07ch,06dh,07dh,0a5h,07dh,0fdh,07dh,096h,07fh	; 78ea  .|.|m}.}.}..

; ======================================================================
; CODIGO 0x78f6..0x791f  (41 bytes)
; ======================================================================


paga_el_hechizo:		; z si no le llega
	ld a,(ix+02eh)		;78f6   ; que hechizo echa
	inc a			;78f9   ; el doble de su numero, mas uno
	add a,a			;78fa   ; por 2
	inc a			;78fb
	ld b,a			;78fc
	ld a,(ix+02ch)		;78fd   ; su magia
	sub b			;7900   ; la magia que le queda
	jr nc,pagado		;7901
	call borra_los_mensajes		;7903   ; cinco filas
	ld hl,0791fh		;7906   ; "¡No te queda magia bastante!"
	call escribe_un_mensaje		;7909   ; el primer byte es la fila
	call teclea_un_numero		;790c   ; hasta cinco cifras; Z, si ninguna
	xor a			;790f
	ret			;7910
pagado:
	ld (ix+02ch),a		;7911   ; su magia
	push ix		;7914
	call dibuja_al_grupo_2		;7916
	pop ix		;7919
	ld a,001h		;791b
	or a			;791d
	ret			;791e

; ----------------------------------------------------------------------
; DATOS mensaje_791f: "まほうの ちからが たりません !"
;   0x791f..0x7936  (23 bytes)
DATA_mensaje_791f:
	defb 014h,020h,020h,020h,0cfh,0ceh,0b3h,0c9h,020h,0c1h,0b6h,0d7h,0b6h,0deh,020h,0c0h	; 791f  .   .... ..... .
	defb 0d8h,0cfh,0beh,0ddh,020h,021h,000h	; 792f

; ======================================================================
; CODIGO 0x7936..0x797c  (70 bytes)
; ======================================================================


hecho_3:
	call borra_lo_de_abajo		;7936   ; limpia el texto y los mensajes
	jp vuelta		;7939
Light:		; luz para unos pasos
	ld c,014h		;793c   ; hasta veinte
	call azar_mas_C		;793e   ; A, un azar menor que C, mas C
	ld e,(ix+02bh)		;7941   ; su nivel de mago: 0, es guerrero
	inc e			;7944   ; por su nivel mas uno
	call multiplica		;7945   ; a por e, en hl
	ex de,hl			;7948
	ld hl,(0ec86h)		;7949   ; los pasos dados
	add hl,de			;794c
	ld (0ec8ah),hl		;794d   ; hasta que paso dura la luz
enciende:
	ld a,0a0h		;7950
	ld (0e839h),a		;7952   ; el color de las puertas
	jp llega_a_un_piso		;7955
Pointer:		; hacia donde se mira
	ld hl,0797ch		;7958   ; "Miras"
	call escribe_un_mensaje		;795b   ; el primer byte es la fila
	ld a,(0e831h)		;795e   ; hacia donde mira: norte, este, sur, oeste
	add a,a			;7961   ; por 2
	ld c,a			;7962
	ld b,000h		;7963
	ld hl,07990h		;7965
	add hl,bc			;7968   ; el que toca
	ld e,(hl)			;7969
	inc hl			;796a
	ld d,(hl)			;796b
	ex de,hl			;796c
	call escribe_hasta_el_cero_2		;796d   ; lo escribe
	ld hl,07985h		;7970   ; "…hacia"
	call escribe_hasta_el_cero_2		;7973   ; lo escribe
	call teclea_un_numero		;7976   ; hasta cinco cifras; Z, si ninguna
	jp hecho_3		;7979

; ----------------------------------------------------------------------
; DATOS mensaje_797c: "あなたは"
;   0x797c..0x7985  (9 bytes)
DATA_mensaje_797c:
	defb 014h,020h,020h,0b1h,0c5h,0c0h,0cah,020h,000h	; 797c  .  .... .

; ----------------------------------------------------------------------
; DATOS mensaje_7985: "に むかっています。"
;   0x7985..0x7990  (11 bytes)
DATA_mensaje_7985:
	defb 0c6h,020h,0d1h,0b6h,0afh,0c3h,0b2h,0cfh,0bdh,0a1h,000h	; 7985  . .........

; ----------------------------------------------------------------------
; DATOS puntos_cardinales: Donde estan los cuatro nombres
;   0x7990..0x7992  (2 bytes)
DATA_puntos_cardinales:
	defb 098h,079h	; 7990

; ----------------------------------------------------------------------
; DATOS nombres_de_los_puntos: North, East, South y West
;   0x7992..0x79ae  (28 bytes)
DATA_nombres_de_los_puntos:
	defb 09eh,079h,0a3h,079h,0a9h,079h,04eh,06fh,072h,074h,068h,000h,045h,061h,073h,074h	; 7992  .y.y.yNorth.East
	defb 000h,053h,06fh,075h,074h,068h,000h,057h,065h,073h,074h,000h	; 79a2  .South.West.

; ======================================================================
; CODIGO 0x79ae..0x79d3  (37 bytes)
; ======================================================================


Level:		; en que piso se esta
	ld hl,079e9h		;79ae   ; "Estás en el sótano"
	call escribe_un_mensaje		;79b1   ; el primer byte es la fila
	ld a,(0e830h)		;79b4   ; el piso: 0 la ciudad, 1 a 5 bajo tierra, 6 los colores, 7 la torre
	add a,a			;79b7   ; por 2
	ld c,a			;79b8
	ld b,000h		;79b9
	ld hl,079d3h		;79bb
	add hl,bc			;79be   ; el que toca
	ld e,(hl)			;79bf
	inc hl			;79c0
	ld d,(hl)			;79c1
	ex de,hl			;79c2
	ld a,(hl)			;79c3
	call escribe_una_letra		;79c4   ; una letra, donde toque
	ld hl,079f5h		;79c7   ; "…"
	call escribe_hasta_el_cero_2		;79ca   ; lo escribe
	call teclea_un_numero		;79cd   ; hasta cinco cifras; Z, si ninguna
	jp hecho_3		;79d0

; ----------------------------------------------------------------------
; DATOS numero_del_piso: En que letra esta la cifra de cada piso
;   0x79d3..0x79e9  (22 bytes)
DATA_numero_del_piso:
	defb 0e3h,079h,0e4h,079h,0e5h,079h,0e5h,079h,0e6h,079h,0e6h,079h,0e7h,079h,0e8h,079h	; 79d3  .y.y.y.y.y.y.y.y
	defb 031h,032h,033h,034h,035h,036h	; 79e3

; ----------------------------------------------------------------------
; DATOS mensaje_79e9: "あなたは ちか"
;   0x79e9..0x79f5  (12 bytes)
DATA_mensaje_79e9:
	defb 014h,020h,020h,0b1h,0c5h,0c0h,0cah,020h,0c1h,0b6h,020h,000h	; 79e9  .  .... .. .

; ----------------------------------------------------------------------
; DATOS mensaje_79f5: "かいに います。"
;   0x79f5..0x79fe  (9 bytes)
DATA_mensaje_79f5:
	defb 0b6h,0b2h,0c6h,020h,0b2h,0cfh,0bdh,0a1h,000h	; 79f5  ... .....

; ======================================================================
; CODIGO 0x79fe..0x7a29  (43 bytes)
; ======================================================================


Detect:		; los muros secretos, a la vista
	ld hl,07a29h		;79fe   ; "Los muros secretos"
	call escribe_un_mensaje		;7a01   ; el primer byte es la fila
	ld c,(ix+02bh)		;7a04   ; su nivel de mago: 0, es guerrero
	call azar_mas_C		;7a07   ; A, un azar menor que C, mas C
	ld e,00ah		;7a0a   ; hasta diez pasos por nivel
	call multiplica		;7a0c   ; a por e, en hl
	push hl			;7a0f
	ld c,l			;7a10
	ld b,h			;7a11
	call escribe_un_numero		;7a12   ; BC, sin ceros delante
	pop de			;7a15
	ld hl,(0ec86h)		;7a16   ; los pasos dados
	add hl,de			;7a19
	ld (0ec88h),hl		;7a1a   ; hasta que paso se ven los muros secretos
	ld hl,07a40h		;7a1d   ; "…se verán durante esos pasos"
	call escribe_hasta_el_cero_2		;7a20   ; lo escribe
	call teclea_un_numero		;7a23   ; hasta cinco cifras; Z, si ninguna
	jp hecho_3		;7a26

; ----------------------------------------------------------------------
; DATOS mensaje_7a29: "あなたは ひみつのかべを"
;   0x7a29..0x7a40  (23 bytes)
DATA_mensaje_7a29:
	defb 012h,020h,020h,0b1h,0c5h,0c0h,0cah,020h,0cbh,0d0h,0c2h,0c9h,0b6h,0cdh,0deh,0a6h	; 7a29  .  .... ........
	defb 020h,00dh,00dh,020h,020h,020h,000h	; 7a39

; ----------------------------------------------------------------------
; DATOS mensaje_7a40: "ほのあいだ さがせます。"
;   0x7a40..0x7a4f  (15 bytes)
DATA_mensaje_7a40:
	defb 0ceh,0c9h,0b1h,0b2h,0c0h,0deh,020h,0bbh,0b6h,0deh,0beh,0cfh,0bdh,0a1h,000h	; 7a40  ...... ........

; ======================================================================
; CODIGO 0x7a4f..0x7b2c  (221 bytes)
; ======================================================================


Divine:		; lo que lleva cada uno
	ld hl,07b2ch		;7a4f   ; "¿Las fuerzas de quién miras?"
	call escribe_un_mensaje		;7a52   ; el primer byte es la fila
	call lista_de_enemigos		;7a55   ; uno por linea
	or a			;7a58
	jp z,hecho_3		;7a59
	call ficha_de		;7a5c   ; IX, los datos del numero A
	call borra_los_mensajes		;7a5f   ; cinco filas
	ld hl,07b51h		;7a62
	call escribe_un_mensaje		;7a65   ; el primer byte es la fila
	push ix		;7a68
	pop hl			;7a6a
	call escribe_hasta_el_cero_2		;7a6b   ; lo escribe
	ld hl,07b56h		;7a6e   ; "…tiene estas fuerzas"
	call escribe_hasta_el_cero_2		;7a71   ; lo escribe
	call teclea_un_numero		;7a74   ; hasta cinco cifras; Z, si ninguna
	call borra_los_mensajes		;7a77   ; cinco filas
	ld hl,07b71h		;7a7a   ; "A la armadura, +"
	call escribe_un_mensaje		;7a7d   ; el primer byte es la fila
	ld c,(ix+023h)		;7a80   ; lo que mejora su armadura la magia
	ld b,000h		;7a83
	call un_byte		;7a85
	ld hl,07b83h		;7a88   ; "Al arma, +"
	call escribe_un_mensaje		;7a8b   ; el primer byte es la fila
	ld c,(ix+022h)		;7a8e   ; lo que mejora su arma la magia
	ld b,000h		;7a91
	call un_byte		;7a93
	ld hl,07b95h		;7a96   ; "A la rapidez, +"
	call escribe_un_mensaje		;7a99   ; el primer byte es la fila
	ld c,(ix+037h)		;7a9c   ; lo que mejora su rapidez la magia
	ld b,000h		;7a9f
	call un_byte		;7aa1
	call teclea_un_numero		;7aa4   ; hasta cinco cifras; Z, si ninguna
	ld l,(ix+033h)		;7aa7   ; sus amuletos, primera mitad
	ld h,(ix+034h)		;7aaa   ; sus amuletos, segunda mitad
	ld a,h			;7aad
	or l			;7aae   ; no lleva amuletos
	jp z,hecho_3		;7aaf
	call borra_los_mensajes		;7ab2   ; cinco filas
	ld hl,07b51h		;7ab5
	call escribe_un_mensaje		;7ab8   ; el primer byte es la fila
	push ix		;7abb
	pop hl			;7abd
	call escribe_hasta_el_cero_2		;7abe   ; lo escribe
	ld hl,07ba7h		;7ac1   ; "…tiene estos amuletos"
	call escribe_hasta_el_cero_2		;7ac4   ; lo escribe
	call teclea_un_numero		;7ac7   ; hasta cinco cifras; Z, si ninguna
	call borra_los_mensajes		;7aca   ; cinco filas
	ld hl,07bc7h		;7acd
	call escribe_un_mensaje		;7ad0   ; el primer byte es la fila
	ld a,004h		;7ad3   ; cuatro por pantalla
	ld (0e8b2h),a		;7ad5   ; cual se dibuja, o en que fila esta la flecha
	ld hl,07bdeh		;7ad8   ; "man"
	ld e,(ix+033h)		;7adb   ; sus amuletos, primera mitad
	ld d,(ix+034h)		;7ade   ; sus amuletos, segunda mitad
	ld b,00fh		;7ae1   ; quince
un_amuleto_2:
	push bc			;7ae3
	push de			;7ae4
	push hl			;7ae5
	ld a,e			;7ae6
	and 001h		;7ae7   ; lo lleva
	jr z,no_lo_lleva		;7ae9
	push bc			;7aeb
	call escribe_hasta_el_cero_2		;7aec   ; lo escribe
	pop bc			;7aef
	ld a,b			;7af0
	cp 006h		;7af1   ; los cinco ultimos no son de matar
	jr c,escribe_amuleto		;7af3
	ld hl,07bd6h		;7af5   ; "slayer"
	call escribe_hasta_el_cero_2		;7af8   ; lo escribe
escribe_amuleto:
	ld hl,07bceh		;7afb
	call escribe_hasta_el_cero_2		;7afe   ; lo escribe
	ld a,(0e8b2h)		;7b01   ; cual se dibuja, o en que fila esta la flecha
	dec a			;7b04
	jr nz,aun_caben		;7b05
	call teclea_un_numero		;7b07   ; hasta cinco cifras; Z, si ninguna
	call borra_los_mensajes		;7b0a   ; cinco filas
	ld hl,07bc7h		;7b0d
	call escribe_un_mensaje		;7b10   ; el primer byte es la fila
	ld a,004h		;7b13
aun_caben:
	ld (0e8b2h),a		;7b15   ; cual se dibuja, o en que fila esta la flecha
no_lo_lleva:
	pop hl			;7b18
salta_su_nombre:
	ld a,(hl)			;7b19
	inc hl			;7b1a
	or a			;7b1b
	jr nz,salta_su_nombre		;7b1c
	pop de			;7b1e
	srl d		;7b1f   ; entre 2
	rr e		;7b21
	pop bc			;7b23
	djnz un_amuleto_2		;7b24
	call teclea_un_numero		;7b26   ; hasta cinco cifras; Z, si ninguna
	jp hecho_3		;7b29

; ----------------------------------------------------------------------
; DATOS mensaje_7b2c: "だれのちからを しらべますか ? [N] Nobody"
;   0x7b2c..0x7b51  (37 bytes)
DATA_mensaje_7b2c:
	defb 012h,020h,0c0h,0deh,0dah,0c9h,0c1h,0b6h,0d7h,0a6h,00dh,020h,020h,0bch,0d7h,0cdh	; 7b2c  . .........  ...
	defb 0deh,0cfh,0bdh,0b6h,020h,03fh,00dh,00dh,020h,020h,05bh,04eh,05dh,020h,04eh,06fh	; 7b3c  .... ?..  [N] No
	defb 062h,06fh,064h,079h,000h	; 7b4c

; ----------------------------------------------------------------------
; DATOS mensaje_7b51: un texto vacio
;   0x7b51..0x7b56  (5 bytes)
DATA_mensaje_7b51:
	defb 012h,020h,020h,020h,000h	; 7b51

; ----------------------------------------------------------------------
; DATOS mensaje_7b56: "には つぎのような ちからがあります。"
;   0x7b56..0x7b71  (27 bytes)
DATA_mensaje_7b56:
	defb 0c6h,0cah,00dh,00dh,020h,020h,020h,020h,0c2h,0b7h,0deh,0c9h,0d6h,0b3h,0c5h,020h	; 7b56  ....    ....... 
	defb 0c1h,0b6h,0d7h,0b6h,0deh,0b1h,0d8h,0cfh,0bdh,0a1h,000h	; 7b66  ...........

; ----------------------------------------------------------------------
; DATOS mensaje_7b71: "よろいには +"
;   0x7b71..0x7b83  (18 bytes)
DATA_mensaje_7b71:
	defb 013h,020h,020h,020h,020h,0d6h,0dbh,0b2h,0c6h,0cah,020h,020h,020h,020h,020h,020h	; 7b71  .    .....      
	defb 02bh,000h	; 7b81

; ----------------------------------------------------------------------
; DATOS mensaje_7b83: "ぶきには +"
;   0x7b83..0x7b95  (18 bytes)
DATA_mensaje_7b83:
	defb 014h,020h,020h,020h,020h,0cch,0deh,0b7h,0c6h,0cah,020h,020h,020h,020h,020h,020h	; 7b83  .    .....      
	defb 02bh,000h	; 7b93

; ----------------------------------------------------------------------
; DATOS mensaje_7b95: "うごきの はやさは +"
;   0x7b95..0x7ba7  (18 bytes)
DATA_mensaje_7b95:
	defb 015h,020h,020h,020h,020h,0b3h,0bah,0deh,0b7h,0c9h,020h,0cah,0d4h,0bbh,0cah,020h	; 7b95  .    ..... .... 
	defb 02bh,000h	; 7ba5

; ----------------------------------------------------------------------
; DATOS mensaje_7ba7: "は つぎのような amuletを もっています。"
;   0x7ba7..0x7bc7  (32 bytes)
DATA_mensaje_7ba7:
	defb 0cah,020h,00dh,00dh,020h,020h,020h,020h,0c2h,0b7h,0deh,0c9h,0d6h,0b3h,0c5h,020h	; 7ba7  . ..    ....... 
	defb 061h,06dh,075h,06ch,065h,074h,0a6h,020h,0d3h,0afh,0c3h,0b2h,0cfh,0bdh,0a1h,000h	; 7bb7  amulet. ........

; ----------------------------------------------------------------------
; DATOS mensaje_7bc7: un texto vacio
;   0x7bc7..0x7bce  (7 bytes)
DATA_mensaje_7bc7:
	defb 012h,020h,020h,020h,020h,020h,000h	; 7bc7

; ----------------------------------------------------------------------
; DATOS mensaje_7bce: un texto vacio
;   0x7bce..0x7bd6  (8 bytes)
DATA_mensaje_7bce:
	defb 00dh,020h,020h,020h,020h,020h,020h,000h	; 7bce  .      .

; ----------------------------------------------------------------------
; DATOS mensaje_7bd6: "slayer"
;   0x7bd6..0x7bde  (8 bytes)
DATA_mensaje_7bd6:
	defb 020h,073h,06ch,061h,079h,065h,072h,000h	; 7bd6   slayer.

; ----------------------------------------------------------------------
; DATOS mensaje_7bde: "man"
;   0x7bde..0x7be2  (4 bytes)
DATA_mensaje_7bde:
	defb 06dh,061h,06eh,000h	; 7bde

; ----------------------------------------------------------------------
; DATOS mensaje_7be2: "beast"
;   0x7be2..0x7be8  (6 bytes)
DATA_mensaje_7be2:
	defb 062h,065h,061h,073h,074h,000h	; 7be2

; ----------------------------------------------------------------------
; DATOS mensaje_7be8: "orc"
;   0x7be8..0x7bec  (4 bytes)
DATA_mensaje_7be8:
	defb 06fh,072h,063h,000h	; 7be8

; ----------------------------------------------------------------------
; DATOS mensaje_7bec: "demon"
;   0x7bec..0x7bf2  (6 bytes)
DATA_mensaje_7bec:
	defb 064h,065h,06dh,06fh,06eh,000h	; 7bec

; ----------------------------------------------------------------------
; DATOS mensaje_7bf2: "lurker"
;   0x7bf2..0x7bf9  (7 bytes)
DATA_mensaje_7bf2:
	defb 06ch,075h,072h,06bh,065h,072h,000h	; 7bf2

; ----------------------------------------------------------------------
; DATOS mensaje_7bf9: "mage"
;   0x7bf9..0x7bfe  (5 bytes)
DATA_mensaje_7bf9:
	defb 06dh,061h,067h,065h,000h	; 7bf9

; ----------------------------------------------------------------------
; DATOS mensaje_7bfe: "serpent"
;   0x7bfe..0x7c06  (8 bytes)
DATA_mensaje_7bfe:
	defb 073h,065h,072h,070h,065h,06eh,074h,000h	; 7bfe  serpent.

; ----------------------------------------------------------------------
; DATOS mensaje_7c06: "firefolk"
;   0x7c06..0x7c0f  (9 bytes)
DATA_mensaje_7c06:
	defb 066h,069h,072h,065h,066h,06fh,06ch,06bh,000h	; 7c06  firefolk.

; ----------------------------------------------------------------------
; DATOS mensaje_7c0f: "flyer"
;   0x7c0f..0x7c15  (6 bytes)
DATA_mensaje_7c0f:
	defb 066h,06ch,079h,065h,072h,000h	; 7c0f

; ----------------------------------------------------------------------
; DATOS mensaje_7c15: "undead"
;   0x7c15..0x7c1c  (7 bytes)
DATA_mensaje_7c15:
	defb 075h,06eh,064h,065h,061h,064h,000h	; 7c15

; ----------------------------------------------------------------------
; DATOS mensaje_7c1c: "healing"
;   0x7c1c..0x7c24  (8 bytes)
DATA_mensaje_7c1c:
	defb 068h,065h,061h,06ch,069h,06eh,067h,000h	; 7c1c  healing.

; ----------------------------------------------------------------------
; DATOS mensaje_7c24: "striking"
;   0x7c24..0x7c2d  (9 bytes)
DATA_mensaje_7c24:
	defb 073h,074h,072h,069h,06bh,069h,06eh,067h,000h	; 7c24  striking.

; ----------------------------------------------------------------------
; DATOS mensaje_7c2d: "protection"
;   0x7c2d..0x7c38  (11 bytes)
DATA_mensaje_7c2d:
	defb 070h,072h,06fh,074h,065h,063h,074h,069h,06fh,06eh,000h	; 7c2d  protection.

; ----------------------------------------------------------------------
; DATOS mensaje_7c38: "speed"
;   0x7c38..0x7c3e  (6 bytes)
DATA_mensaje_7c38:
	defb 073h,070h,065h,065h,064h,000h	; 7c38

; ----------------------------------------------------------------------
; DATOS mensaje_7c3e: "power"
;   0x7c3e..0x7c44  (6 bytes)
DATA_mensaje_7c3e:
	defb 070h,06fh,077h,065h,072h,000h	; 7c3e

; ======================================================================
; CODIGO 0x7c44..0x7c63  (31 bytes)
; ======================================================================


Shield:		; magia en la armadura
	ld hl,07c63h		;7c44   ; "¿La armadura de quién?"
	call escribe_un_mensaje		;7c47   ; el primer byte es la fila
	call lista_de_enemigos		;7c4a   ; uno por linea
	or a			;7c4d
	jp z,hecho_3		;7c4e
	call ficha_de		;7c51   ; IX, los datos del numero A
	ld c,001h		;7c54
	call cuanto_mejora		;7c56
	ld c,(ix+023h)		;7c59   ; lo que mejora su armadura la magia
	add a,c			;7c5c
	ld (ix+023h),a		;7c5d   ; lo que mejora su armadura la magia
	jp hecho_3		;7c60

; ----------------------------------------------------------------------
; DATOS mensaje_7c63: "だれのよろいに ちからを かけますか ?"
;   0x7c63..0x7c80  (29 bytes)
DATA_mensaje_7c63:
	defb 012h,020h,020h,0c0h,0deh,0dah,0c9h,0d6h,0dbh,0b2h,0c6h,00dh,00dh,020h,020h,020h	; 7c63  .  ..........   
	defb 0c1h,0b6h,0d7h,0a6h,020h,0b6h,0b9h,0cfh,0bdh,0b6h,020h,03fh,000h	; 7c73  .... ..... ?.

; ======================================================================
; CODIGO 0x7c80..0x7ce0  (96 bytes)
; ======================================================================


cuanto_mejora:
	push bc			;7c80
	push ix		;7c81
	ld a,(0e805h)		;7c83   ; cual del grupo
	call ficha_de		;7c86   ; IX, los datos del numero A
	ld c,(ix+02bh)		;7c89   ; su nivel de mago: 0, es guerrero
	call azar_mas_C		;7c8c   ; A, un azar menor que C, mas C
	pop ix		;7c8f
	pop bc			;7c91
	ld e,c			;7c92
	call multiplica		;7c93   ; a por e, en hl
	ld a,(ix+02bh)		;7c96   ; su nivel de mago: 0, es guerrero
	or a			;7c99
	jr z,cuanto_mejora_p1		;7c9a
	ld a,l			;7c9c   ; los guerreros, el doble
	add a,a			;7c9d   ; por 2
	ld l,a			;7c9e
cuanto_mejora_p1:
	ld a,l			;7c9f
	ret			;7ca0
Knock:		; pasa al otro lado del muro
	ld a,(0e830h)		;7ca1   ; el piso: 0 la ciudad, 1 a 5 bajo tierra, 6 los colores, 7 la torre
	cp 007h		;7ca4   ; en el ultimo piso, no
	jr nz,pasa		;7ca6
	xor a			;7ca8   ; a la esquina
	ld (0e82eh),a		;7ca9   ; la X
	ld (0e82fh),a		;7cac   ; la Y
	jp hecho_3		;7caf
pasa:
	call un_paso		;7cb2   ; X e Y, una casilla adelante
	jp hecho_3		;7cb5
Lantern:		; luz para siempre
	ld hl,00000h		;7cb8   ; sin final
	ld (0ec8ah),hl		;7cbb   ; hasta que paso dura la luz
	jp enciende		;7cbe
Enhance:		; magia en el arma
	ld hl,07ce0h		;7cc1   ; "¿El arma de quién?"
	call escribe_un_mensaje		;7cc4   ; el primer byte es la fila
	call lista_de_enemigos		;7cc7   ; uno por linea
	or a			;7cca
	jp z,hecho_3		;7ccb
	call ficha_de		;7cce   ; IX, los datos del numero A
	ld c,001h		;7cd1
	call cuanto_mejora		;7cd3
	ld c,(ix+022h)		;7cd6   ; lo que mejora su arma la magia
	add a,c			;7cd9
	ld (ix+022h),a		;7cda   ; lo que mejora su arma la magia
	jp hecho_3		;7cdd

; ----------------------------------------------------------------------
; DATOS mensaje_7ce0: "だれの ぶきに まほうを かけますか ?"
;   0x7ce0..0x7cfe  (30 bytes)
DATA_mensaje_7ce0:
	defb 012h,020h,020h,0c0h,0deh,0dah,0c9h,020h,0cch,0deh,0b7h,0c6h,00dh,00dh,020h,020h	; 7ce0  .  .... ......  
	defb 020h,0cfh,0ceh,0b3h,0a6h,020h,0b6h,0b9h,0cfh,0bdh,0b6h,020h,03fh,000h	; 7cf0   .... ..... ?.

; ======================================================================
; CODIGO 0x7cfe..0x7d8c  (142 bytes)
; ======================================================================


Jump:		; como el caballo del ajedrez
	ld a,(0e830h)		;7cfe   ; el piso: 0 la ciudad, 1 a 5 bajo tierra, 6 los colores, 7 la torre
	cp 007h		;7d01   ; en el ultimo piso, no
	jr nz,con_que_piedra		;7d03
	ld a,(0e833h)		;7d05   ; que casilla es
	cp 00eh		;7d08   ; salvo en una casilla
	jr z,con_que_piedra		;7d0a
	xor a			;7d0c   ; a cero
	ld (0e82eh),a		;7d0d   ; la X
	ld (0e82fh),a		;7d10   ; la Y
	jp hecho_3		;7d13
con_que_piedra:
	ld a,(ix+031h)		;7d16   ; 1 y 2, la lampara; 4, rubi; 8, zafiro; 10h, es un clon
	bit 2,a		;7d19   ; con el rubi
	jr nz,rubi		;7d1b   ; dos adelante y uno a la derecha
	bit 3,a		;7d1d   ; con el zafiro
	jr nz,zafiro		;7d1f   ; dos adelante y uno a la izquierda
	ld c,020h		;7d21   ; sin ninguna, a cualquier lado
	call azar_hasta_C		;7d23   ; A, un azar menor que C
	and 003h		;7d26
	ld (0e831h),a		;7d28   ; hacia donde mira: norte, este, sur, oeste
	call un_paso		;7d2b   ; X e Y, una casilla adelante
	jp hecho_3		;7d2e
rubi:		; dos adelante y uno a la derecha
	call un_paso		;7d31   ; X e Y, una casilla adelante
	call un_paso		;7d34   ; X e Y, una casilla adelante
	ld a,(0e831h)		;7d37   ; hacia donde mira: norte, este, sur, oeste
	inc a			;7d3a   ; gira
	and 003h		;7d3b
	ld (0e831h),a		;7d3d   ; hacia donde mira: norte, este, sur, oeste
	call un_paso		;7d40   ; X e Y, una casilla adelante
	ld a,(0e831h)		;7d43   ; hacia donde mira: norte, este, sur, oeste
	dec a			;7d46   ; y vuelve a mirar igual
	and 003h		;7d47
	ld (0e831h),a		;7d49   ; hacia donde mira: norte, este, sur, oeste
	jp hecho_3		;7d4c
zafiro:		; dos adelante y uno a la izquierda
	call un_paso		;7d4f   ; X e Y, una casilla adelante
	call un_paso		;7d52   ; X e Y, una casilla adelante
	ld a,(0e831h)		;7d55   ; hacia donde mira: norte, este, sur, oeste
	dec a			;7d58   ; gira
	and 003h		;7d59
	ld (0e831h),a		;7d5b   ; hacia donde mira: norte, este, sur, oeste
	call un_paso		;7d5e   ; X e Y, una casilla adelante
	ld a,(0e831h)		;7d61   ; hacia donde mira: norte, este, sur, oeste
	inc a			;7d64   ; y vuelve a mirar igual
	and 003h		;7d65
	ld (0e831h),a		;7d67   ; hacia donde mira: norte, este, sur, oeste
	jp hecho_3		;7d6a
Speed:		; magia en la rapidez
	ld hl,07d8ch		;7d6d   ; "¿A quién?"
	call escribe_un_mensaje		;7d70   ; el primer byte es la fila
	call lista_de_enemigos		;7d73   ; uno por linea
	or a			;7d76
	jp z,hecho_3		;7d77
	call ficha_de		;7d7a   ; IX, los datos del numero A
	ld c,001h		;7d7d
	call cuanto_mejora		;7d7f
	ld c,(ix+037h)		;7d82   ; lo que mejora su rapidez la magia
	add a,c			;7d85
	ld (ix+037h),a		;7d86   ; lo que mejora su rapidez la magia
	jp hecho_3		;7d89

; ----------------------------------------------------------------------
; DATOS mensaje_7d8c: "だれに まほうを かけますか ?"
;   0x7d8c..0x7da5  (25 bytes)
DATA_mensaje_7d8c:
	defb 012h,020h,020h,0c0h,0deh,0dah,0c6h,020h,0cfh,0ceh,0b3h,0a6h,00dh,00dh,020h,020h	; 7d8c  .  .... ......  
	defb 020h,0b6h,0b9h,0cfh,0bdh,0b6h,020h,03fh,000h	; 7d9c   ..... ?.

; ======================================================================
; CODIGO 0x7da5..0x7dd7  (50 bytes)
; ======================================================================


Teleport:		; a cualquier sitio, sin bajar mas
	call borra_los_mensajes		;7da5   ; cinco filas
	ld c,020h		;7da8   ; 32 unidades por punto
	call azar_hasta_C		;7daa   ; A, un azar menor que C
	and 00fh		;7dad   ; cualquier columna
	ld (0e82eh),a		;7daf   ; la X
	ld c,020h		;7db2   ; 32 unidades por punto
	call azar_hasta_C		;7db4   ; A, un azar menor que C
	and 00fh		;7db7   ; y cualquier fila
	ld (0e82fh),a		;7db9   ; la Y
	ld a,(0e830h)		;7dbc   ; el piso: 0 la ciudad, 1 a 5 bajo tierra, 6 los colores, 7 la torre
	ld c,a			;7dbf
	call azar_hasta_C		;7dc0   ; de un piso de encima
	and 007h		;7dc3
	ld (0e830h),a		;7dc5   ; el piso: 0 la ciudad, 1 a 5 bajo tierra, 6 los colores, 7 la torre
	jp llega_a_un_piso		;7dc8
aqui_no:
	ld hl,07dd7h		;7dcb   ; "¡Aquí no cabe otro!"
	call escribe_un_mensaje		;7dce   ; el primer byte es la fila
	call teclea_un_numero		;7dd1   ; hasta cinco cifras; Z, si ninguna
	jp hecho_3		;7dd4

; ----------------------------------------------------------------------
; DATOS mensaje_7dd7: "ここでは これいじょう この まほうは つかえません !"
;   0x7dd7..0x7dfd  (38 bytes)
DATA_mensaje_7dd7:
	defb 013h,020h,020h,0bah,0bah,0c3h,0deh,0cah,020h,0bah,0dah,0b2h,0bch,0deh,0aeh,0b3h	; 7dd7  .  ..... .......
	defb 00dh,00dh,020h,020h,020h,0bah,0c9h,020h,0cfh,0ceh,0b3h,0cah,020h,0c2h,0b6h,0b4h	; 7de7  ..   .. .... ...
	defb 0cfh,0beh,0ddh,020h,021h,000h	; 7df7

; ======================================================================
; CODIGO 0x7dfd..0x7f52  (341 bytes)
; ======================================================================


Clone:		; otro como el
	ld a,(0e8b4h)		;7dfd   ; cuantos son en el grupo
	cp 005h		;7e00   ; no caben mas
	jr nc,$-55		;7e02
como_se_llama:
	call borra_los_mensajes		;7e04   ; cinco filas
	ld hl,07f52h		;7e07   ; "¿Cómo se llama tu clon?"
	call escribe_un_mensaje		;7e0a   ; el primer byte es la fila
	call como_se_llama_p1		;7e0d
	ld a,(0e8afh)		;7e10   ; cuantas letras o cifras lleva
	or a			;7e13   ; sin nombre
	jp z,hecho_3		;7e14
	call ya_esta		;7e17   ; Z, si hay uno con el mismo nombre
	jr nz,nace		;7e1a
	call borra_los_mensajes		;7e1c   ; cinco filas
	ld hl,07f6fh		;7e1f   ; "Ese nombre ya lo tiene alguien."
	call escribe_un_mensaje		;7e22   ; el primer byte es la fila
	call teclea_un_numero		;7e25   ; hasta cinco cifras; Z, si ninguna
	jr como_se_llama		;7e28
como_se_llama_p1:
	xor a			;7e2a   ; a cero
	ld (0e8afh),a		;7e2b   ; cuantas letras o cifras lleva
	ld hl,0e8b9h		;7e2e   ; una ficha suelta: la que se hace, se carga o se guarda
como_se_llama_p2:
	call 0009fh		;7e31   ; BIOS CHGET - One character input (waiting)
	cp 00dh		;7e34
	jr z,como_se_llama_p3		;7e36
	cp 05ch		;7e38   ; ¿"\"?
	jr z,como_se_llama_p2		;7e3a
	cp 008h		;7e3c   ; borrar
	jr z,borra_la_ultima		;7e3e   ; letra
	cp 07fh		;7e40
	jr z,borra_la_ultima		;7e42   ; letra
	cp 01dh		;7e44
	jr z,borra_la_ultima		;7e46   ; letra
	cp 030h		;7e48   ; ¿"0"?
	jr c,como_se_llama_p2		;7e4a
	ld c,a			;7e4c
	ld a,(0e8afh)		;7e4d   ; cuantas letras o cifras lleva
	cp 00ah		;7e50
	jr z,como_se_llama_p2		;7e52
	ld (hl),c			;7e54
	ld a,c			;7e55
	call escribe_una_letra		;7e56   ; una letra, donde toque
	ld a,(0e8afh)		;7e59   ; cuantas letras o cifras lleva
	inc a			;7e5c
	ld (0e8afh),a		;7e5d   ; cuantas letras o cifras lleva
	inc hl			;7e60
	jr como_se_llama_p2		;7e61
como_se_llama_p3:
	ld (hl),000h		;7e63
	ret			;7e65
borra_la_ultima:
	ld a,(0e8afh)		;7e66   ; cuantas letras o cifras lleva
	or a			;7e69
	jr z,como_se_llama_p2		;7e6a
	dec a			;7e6c
	ld (0e8afh),a		;7e6d   ; cuantas letras o cifras lleva
	push hl			;7e70
	ld hl,(0fcb7h)		;7e71
	ld de,00008h		;7e74
	or a			;7e77   ; sin acarreo, para restar
	sbc hl,de		;7e78
	ld (0fcb7h),hl		;7e7a
	ld a,0a0h		;7e7d
	call escribe_una_letra		;7e7f   ; una letra, donde toque
	ld (0fcb7h),hl		;7e82
	pop hl			;7e85
	dec hl			;7e86
	jr como_se_llama_p2		;7e87
nace:
	ld a,(0e8b4h)		;7e89   ; cuantos son en el grupo
	inc a			;7e8c   ; uno mas
	ld (0e8b4h),a		;7e8d   ; cuantos son en el grupo
	call ficha_de		;7e90   ; IX, los datos del numero A
	push ix		;7e93
	pop hl			;7e95
	ld b,039h		;7e96   ; su ficha, en blanco
	xor a			;7e98
borrala:
	ld (hl),a			;7e99
	inc hl			;7e9a
	djnz borrala		;7e9b
	push ix		;7e9d
	pop de			;7e9f
	ld hl,0e8b9h		;7ea0   ; una ficha suelta: la que se hace, se carga o se guarda
	ld a,(0e8afh)		;7ea3   ; cuantas letras o cifras lleva
	inc a			;7ea6
	ld c,a			;7ea7
	ld b,000h		;7ea8
	ldir		;7eaa
	push ix		;7eac
	ld a,(0e805h)		;7eae   ; cual del grupo
	call ficha_de		;7eb1   ; IX, los datos del numero A
	ld a,(ix+02bh)		;7eb4   ; su nivel de mago: 0, es guerrero
	pop ix		;7eb7
	push af			;7eb9
	ld c,003h		;7eba   ; su nivel: el del mago, y algo mas
	call azar_mas_C		;7ebc   ; A, un azar menor que C, mas C
	ld b,a			;7ebf
	pop af			;7ec0
	add a,b			;7ec1
	inc a			;7ec2
	ld (0e8b2h),a		;7ec3   ; cual se dibuja, o en que fila esta la flecha
	ld b,a			;7ec6
	ld c,004h		;7ec7   ; la vida
	call b_dados		;7ec9   ; de c caras
	ld (ix+00ch),a		;7ecc   ; su vida
	ld (ix+00dh),a		;7ecf   ; su vida, entera
	ld a,(0e8b2h)		;7ed2   ; cual se dibuja, o en que fila esta la flecha
	ld b,a			;7ed5
	ld c,008h		;7ed6   ; la destreza
	call b_dados		;7ed8   ; de c caras
	push af			;7edb
	ld c,008h		;7edc   ; del 0 al 7
	call azar_hasta_C		;7ede   ; A, un azar menor que C
	ld c,a			;7ee1
	pop af			;7ee2
	add a,c			;7ee3
	ld (ix+00eh),a		;7ee4   ; su destreza
	ld a,(0e8b2h)		;7ee7   ; cual se dibuja, o en que fila esta la flecha
	ld b,a			;7eea
	ld c,004h		;7eeb   ; la fuerza
	call b_dados		;7eed   ; de c caras
	push af			;7ef0
	ld c,008h		;7ef1   ; del 0 al 7
	call azar_hasta_C		;7ef3   ; A, un azar menor que C
	ld c,a			;7ef6
	pop af			;7ef7
	add a,c			;7ef8
	ld (ix+00fh),a		;7ef9   ; su fuerza
	ld a,002h		;7efc
	ld (ix+01bh),a		;7efe   ; guerrero de nivel dos
	ld c,020h		;7f01   ; 32 unidades por punto
	call azar_hasta_C		;7f03   ; A, un azar menor que C
	and 003h		;7f06
	inc a			;7f08
	inc a			;7f09
	ld (ix+016h),a		;7f0a   ; su armadura
	ld a,(0e8b2h)		;7f0d   ; cual se dibuja, o en que fila esta la flecha
	sub 004h		;7f10   ; el arma, segun el nivel
	ld b,001h		;7f12
	ld c,009h		;7f14
	call entre_dos		;7f16   ; a, entre b y c
	ld (ix+010h),a		;7f19   ; su arma; FFh, es el genio
	push ix		;7f1c
	ld a,(0e805h)		;7f1e   ; cual del grupo
	call ficha_de		;7f21   ; IX, los datos del numero A
	ld b,(ix+012h)		;7f24   ; su cabeza
	ld c,(ix+015h)		;7f27   ; su casco
	ld d,(ix+030h)		;7f2a   ; cuantos clones ha hecho
	pop ix		;7f2d
	ld (ix+012h),b		;7f2f   ; su cabeza
	ld (ix+015h),c		;7f32   ; su casco
	inc d			;7f35
	ld (ix+030h),d		;7f36   ; cuantos clones ha hecho
	xor a			;7f39
	ld (ix+032h),a		;7f3a   ; nada
	ld a,010h		;7f3d   ; es un clon: no se puede guardar en la cinta
	ld (ix+031h),a		;7f3f   ; 1 y 2, la lampara; 4, rubi; 8, zafiro; 10h, es un clon
	ld c,020h		;7f42   ; 32 unidades por punto
	call azar_hasta_C		;7f44   ; A, un azar menor que C
	and 003h		;7f47
	ld (ix+014h),a		;7f49   ; su escudo
	call dibuja_los_nombres		;7f4c
	jp hecho_3		;7f4f

; ----------------------------------------------------------------------
; DATOS mensaje_7f52: "あなたの cloneの なまえは ? :"
;   0x7f52..0x7f6f  (29 bytes)
DATA_mensaje_7f52:
	defb 013h,020h,020h,0b1h,0c5h,0c0h,0c9h,020h,063h,06ch,06fh,06eh,065h,0c9h,020h,0c5h	; 7f52  .  .... clone. .
	defb 0cfh,0b4h,0cah,020h,03fh,00dh,00dh,020h,020h,020h,020h,03ah,000h	; 7f62  ... ?..    :.

; ----------------------------------------------------------------------
; DATOS mensaje_7f6f: "そのなまえは すでに つかわれています。"
;   0x7f6f..0x7f88  (25 bytes)
DATA_mensaje_7f6f:
	defb 013h,020h,020h,0bfh,0c9h,0c5h,0cfh,0b4h,0cah,020h,0bdh,0c3h,0deh,0c6h,020h,0c2h	; 7f6f  .  ...... .... .
	defb 0b6h,0dch,0dah,0c3h,0b2h,0cfh,0bdh,0a1h,000h	; 7f7f  .........

; ======================================================================
; CODIGO 0x7f88..0x800b  (131 bytes)
; ======================================================================


b_dados:		; de c caras
	ld l,000h		;7f88
un_dado_2:
	push bc			;7f8a
	push hl			;7f8b
	call azar_hasta_C		;7f8c   ; A, un azar menor que C
	pop hl			;7f8f
	add a,l			;7f90
	ld l,a			;7f91
	pop bc			;7f92
	djnz un_dado_2		;7f93
	ret			;7f95
Astral:		; el alma sale del cuerpo
	ld a,(ix+02ch)		;7f96   ; tantos pasos como magia le quede
	ld (0ec8ch),a		;7f99   ; los pasos que le quedan al alma fuera del cuerpo
	ld a,(0e82eh)		;7f9c   ; la X
	ld (0ec8fh),a		;7f9f   ; donde se quedo el cuerpo: X
	ld a,(0e82fh)		;7fa2   ; la Y
	ld (0ec90h),a		;7fa5   ; donde se quedo el cuerpo: Y
	ld a,(0e830h)		;7fa8   ; el piso: 0 la ciudad, 1 a 5 bajo tierra, 6 los colores, 7 la torre
	ld (0ec91h),a		;7fab   ; donde se quedo el cuerpo: el piso
	ld a,(0e831h)		;7fae   ; hacia donde mira: norte, este, sur, oeste
	ld (0ec92h),a		;7fb1   ; donde se quedo el cuerpo: hacia donde mira
	ld a,(0e8b4h)		;7fb4   ; cuantos son en el grupo
	ld (0ec95h),a		;7fb7   ; cuantos eran antes de salir el alma
	xor a			;7fba
	ld (0ec96h),a		;7fbb   ; 1, se acaba de mover
	ld a,001h		;7fbe   ; puede subir y bajar por donde quiera
	ld (0e801h),a		;7fc0   ; 1, aqui se puede subir
	ld (0e802h),a		;7fc3   ; 1, aqui se puede bajar
	ld a,0e0h		;7fc6   ; todo gris
	ld (0e836h),a		;7fc8   ; el color de los muros de frente
	ld (0e838h),a		;7fcb   ; el color de los muros de lado
	ld (0e839h),a		;7fce   ; el color de las puertas
	ld a,090h		;7fd1   ; menos lo secreto
	ld (0e837h),a		;7fd3   ; el color de las puertas secretas
	ld a,(0e8b4h)		;7fd6   ; cuantos son en el grupo
	cp 001h		;7fd9   ; va solo
	jr z,sale_el_solo_p1		;7fdb
	ld a,(0e805h)		;7fdd   ; cual del grupo
	ld (0ec97h),a		;7fe0   ; en que puesto iba el que ha salido del cuerpo
	cp 001h		;7fe3
	jr z,sale_el_solo		;7fe5
	ld a,001h		;7fe7
	ld (0e8b2h),a		;7fe9   ; cual se dibuja, o en que fila esta la flecha
	call atrasa_a_uno		;7fec   ; de E805 a E8B2
sale_el_solo:
	ld a,001h		;7fef
	ld (0e8b4h),a		;7ff1   ; cuantos son en el grupo
	call borra_los_nombres		;7ff4   ; las diez filas de los nombres
	call dibuja_los_nombres		;7ff7
sale_el_solo_p1:
	jp vuelta		;7ffa

; ----------------------------------------------------------------------
; ===== LAS TRAMPAS =====
; ----------------------------------------------------------------------
que_trampa:
	ld hl,0800bh		;7ffd   ; que hace cada trampa
	ld d,000h		;8000
	sla a		;8002   ; dos bytes cada una
	ld e,a			;8004
	add hl,de			;8005
	ld e,(hl)			;8006
	inc hl			;8007
	ld d,(hl)			;8008
	ex de,hl			;8009
	jp (hl)			;800a

; ----------------------------------------------------------------------
; DATOS que_hace_cada_trampa: Dieciseis rutinas
;   0x800b..0x802b  (32 bytes)
DATA_que_hace_cada_trampa:
	defb 024h,085h,000h,085h,012h,085h,06eh,084h,000h,085h,012h,085h,02bh,080h,036h,080h	; 800b  $.....n.....+.6.
	defb 051h,080h,0b9h,080h,00eh,081h,053h,081h,0beh,082h,004h,084h,024h,085h,0c2h,082h	; 801b  Q.....S.....$...

; ======================================================================
; CODIGO 0x802b..0x81fc  (465 bytes)
; ======================================================================


media_vuelta:
	ld a,(0e831h)		;802b   ; hacia donde mira: norte, este, sur, oeste
	inc a			;802e
	inc a			;802f
	and 003h		;8030   ; mira hacia atras
	ld (0e831h),a		;8032   ; hacia donde mira: norte, este, sur, oeste
	ret			;8035
da_vueltas:
	ld c,014h		;8036   ; hasta veinte cuartos de vuelta
	call azar_hasta_C		;8038   ; A, un azar menor que C
	inc a			;803b
	ld b,a			;803c
un_cuarto:
	push bc			;803d
	ld a,(0e831h)		;803e   ; hacia donde mira: norte, este, sur, oeste
	inc a			;8041
	and 003h		;8042
	ld (0e831h),a		;8044   ; hacia donde mira: norte, este, sur, oeste
	call dibuja_lo_que_ve		;8047   ; techo, suelo y muros
	pop bc			;804a
	djnz un_cuarto		;804b
	call espera_de_lectura		;804d   ; mas larga cuanto mas alto el numero
	ret			;8050
pasadizo:		; de un piso a otro, segun hacia donde se mire
	ld a,(0e830h)		;8051   ; el piso: 0 la ciudad, 1 a 5 bajo tierra, 6 los colores, 7 la torre
	cp 002h		;8054
	jr z,del_2_al_3		;8056
	cp 003h		;8058
	jr z,del_3_al_2		;805a
	cp 004h		;805c
	jr z,del_4_al_5		;805e
	cp 005h		;8060
	jr z,del_5_al_4		;8062
	ret			;8064
del_2_al_3:
	ld a,(0e831h)		;8065   ; hacia donde mira: norte, este, sur, oeste
	cp 003h		;8068
	ret nz			;806a
	ld a,002h		;806b
	ld (0e82eh),a		;806d   ; la X
	ld a,008h		;8070
	ld (0e82fh),a		;8072   ; la Y
	ld a,003h		;8075
	ld (0e830h),a		;8077   ; el piso: 0 la ciudad, 1 a 5 bajo tierra, 6 los colores, 7 la torre
	jr ha_pasado		;807a
del_3_al_2:
	ld a,(0e831h)		;807c   ; hacia donde mira: norte, este, sur, oeste
	cp 001h		;807f
	ret nz			;8081
	ld a,001h		;8082
	ld (0e82eh),a		;8084   ; la X
	ld a,004h		;8087
	ld (0e82fh),a		;8089   ; la Y
	ld a,002h		;808c
	ld (0e830h),a		;808e   ; el piso: 0 la ciudad, 1 a 5 bajo tierra, 6 los colores, 7 la torre
	jr ha_pasado		;8091
del_4_al_5:
	ld a,(0e831h)		;8093   ; hacia donde mira: norte, este, sur, oeste
	cp 002h		;8096
	ret nz			;8098
	ld a,000h		;8099   ; a cero
	ld (0e82fh),a		;809b   ; la Y
	ld a,005h		;809e
	ld (0e830h),a		;80a0   ; el piso: 0 la ciudad, 1 a 5 bajo tierra, 6 los colores, 7 la torre
	jr ha_pasado		;80a3
del_5_al_4:
	ld a,(0e831h)		;80a5   ; hacia donde mira: norte, este, sur, oeste
	cp 000h		;80a8
	ret nz			;80aa
	ld a,00fh		;80ab
	ld (0e82fh),a		;80ad   ; la Y
	ld a,004h		;80b0
	ld (0e830h),a		;80b2   ; el piso: 0 la ciudad, 1 a 5 bajo tierra, 6 los colores, 7 la torre
ha_pasado:
	pop hl			;80b5
	jp vuelta		;80b6
corriente:
	ld a,(0e830h)		;80b9   ; el piso: 0 la ciudad, 1 a 5 bajo tierra, 6 los colores, 7 la torre
	cp 003h		;80bc   ; en el piso 3
	jr nz,te_lleva_a_cualquier_lado		;80be
	ld a,(0e82eh)		;80c0   ; la X
	or a			;80c3
	jr nz,te_lleva_a_cualquier_lado		;80c4
	ld a,(0e82fh)		;80c6   ; la Y
	cp 00ah		;80c9   ; y en esa casilla
	jr nz,te_lleva_a_cualquier_lado		;80cb
	ld b,006h		;80cd   ; seis mas al sur
te_arrastra:
	push bc			;80cf
	ld a,010h		;80d0
	sub b			;80d2
	ld (0e82fh),a		;80d3   ; la Y
	call dibuja_lo_que_ve		;80d6   ; techo, suelo y muros
	call espera_11		;80d9
	pop bc			;80dc
	djnz te_arrastra		;80dd
	pop hl			;80df
	jp vuelta		;80e0
te_lleva_a_cualquier_lado:
	ld c,008h		;80e3   ; del 0 al 7
	call azar_hasta_C		;80e5   ; A, un azar menor que C
	inc a			;80e8
	ld b,a			;80e9
otro_empujon:
	push bc			;80ea
	ld c,020h		;80eb   ; 32 unidades por punto
	call azar_hasta_C		;80ed   ; A, un azar menor que C
	and 003h		;80f0
	ld (0e831h),a		;80f2   ; hacia donde mira: norte, este, sur, oeste
	call dibuja_lo_que_ve		;80f5   ; techo, suelo y muros
	call espera_11		;80f8
	pop bc			;80fb
	djnz otro_empujon		;80fc
y_un_paso_mas:
	call un_paso		;80fe   ; X e Y, una casilla adelante
	pop hl			;8101
	jp vuelta		;8102
espera_11:
	ld hl,00800h		;8105
espera_12:
	dec hl			;8108
	ld a,h			;8109
	or l			;810a
	jr nz,espera_12		;810b
	ret			;810d
te_manda_a_otro_sitio:
	ld a,(0e830h)		;810e   ; el piso: 0 la ciudad, 1 a 5 bajo tierra, 6 los colores, 7 la torre
	cp 002h		;8111   ; en el piso 2
	jr nz,a_cualquiera		;8113
	ld a,(0e82eh)		;8115   ; la X
	cp 007h		;8118   ; y en esa casilla
	jr nz,a_cualquiera		;811a
	ld a,(0e82fh)		;811c   ; la Y
	cp 003h		;811f
	jr nz,a_cualquiera		;8121
	ld a,00eh		;8123   ; siempre al mismo
	ld (0e82eh),a		;8125   ; la X
	ld a,007h		;8128
	ld (0e82fh),a		;812a   ; la Y
	pop hl			;812d
	jp vuelta		;812e
a_cualquiera:
	ld c,020h		;8131   ; 32 unidades por punto
	call azar_hasta_C		;8133   ; A, un azar menor que C
	and 00fh		;8136
	ld (0e82eh),a		;8138   ; la X
	ld c,020h		;813b   ; 32 unidades por punto
	call azar_hasta_C		;813d   ; A, un azar menor que C
	and 00fh		;8140
	ld (0e82fh),a		;8142   ; la Y
	ld c,020h		;8145   ; 32 unidades por punto
	call azar_hasta_C		;8147   ; A, un azar menor que C
	and 003h		;814a
	ld (0e831h),a		;814c   ; hacia donde mira: norte, este, sur, oeste
	pop hl			;814f
	jp vuelta		;8150
una_fuente:
	call borra_lo_de_abajo		;8153   ; limpia el texto y los mensajes
	ld hl,(0f3cbh)		;8156   ; la tabla de los dibujos de los caracteres
	ld de,00eb8h		;8159
	add hl,de			;815c
	ex de,hl			;815d
	ld hl,075b9h		;815e
	ld bc,00303h		;8161
	call pinta_un_dibujo		;8164   ; B columnas de C caracteres
	ld a,011h		;8167
	call color_del_marco		;8169   ; a, cual
	ld hl,081fch		;816c   ; "いずみが みえます !"
	call escribe_un_mensaje		;816f   ; el primer byte es la fila
	call espera_de_lectura		;8172   ; mas larga cuanto mas alto el numero
	call espera_de_lectura		;8175   ; mas larga cuanto mas alto el numero
quien_bebe:
	call quien_lo_hace		;8178
	or a			;817b
	jr z,se_van		;817c
	ld (0e805h),a		;817e   ; cual del grupo
	call borra_los_mensajes		;8181   ; cinco filas
	ld hl,08213h		;8184   ; "どうしますか ? [D] Drink [F] Fill flask [L] Leave"
	call escribe_un_mensaje		;8187   ; el primer byte es la fila
bebe_o_llena:
	call 0009fh		;818a   ; BIOS CHGET - One character input (waiting)
	cp 064h		;818d   ; D: beber
	jr z,bebe		;818f   ; toda la vida
	cp 044h		;8191   ; ¿"D"?
	jr z,bebe		;8193   ; toda la vida
	cp 066h		;8195   ; F: llenar el frasco
	jr z,llena_el_frasco		;8197
	cp 046h		;8199   ; ¿"F"?
	jr z,llena_el_frasco		;819b
	cp 06ch		;819d   ; L: irse
	jr z,quien_bebe		;819f
	cp 04ch		;81a1   ; ¿"L"?
	jr z,quien_bebe		;81a3
	jr bebe_o_llena		;81a5
bebe:		; toda la vida
	ld a,(0e805h)		;81a7   ; cual del grupo
	call ficha_de		;81aa   ; IX, los datos del numero A
	ld a,(ix+00dh)		;81ad   ; su vida, entera
	ld (ix+00ch),a		;81b0   ; su vida
	ld a,(0e805h)		;81b3   ; cual del grupo
	call dibuja_los_nombres		;81b6
	jr quien_bebe		;81b9
llena_el_frasco:
	call borra_los_mensajes		;81bb   ; cinco filas
	ld hl,0825ah		;81be   ; un texto vacio
	call escribe_un_mensaje		;81c1   ; el primer byte es la fila
	ld a,(0e805h)		;81c4   ; cual del grupo
	call ficha_de		;81c7   ; IX, los datos del numero A
	push ix		;81ca
	pop hl			;81cc
	call escribe_hasta_el_cero_2		;81cd   ; lo escribe
	ld a,(ix+024h)		;81d0   ; sus pocimas: 0, ni frasco
	or a			;81d3   ; no tiene
	jr nz,lleno		;81d4
	ld hl,0825fh		;81d6   ; "は ようきを もっていません。"
dicho:
	call escribe_hasta_el_cero_2		;81d9   ; lo escribe
	call teclea_un_numero		;81dc   ; hasta cinco cifras; Z, si ninguna
	jr quien_bebe		;81df
lleno:
	ld (ix+024h),006h		;81e1   ; cinco pocimas
	ld hl,0826fh		;81e5   ; "の ようきは くすりで いっぱいに なりました。"
	jr dicho		;81e8
se_van:
	ld a,041h		;81ea
	call color_del_marco		;81ec   ; a, cual
	ld a,(0e831h)		;81ef   ; hacia donde mira: norte, este, sur, oeste
	inc a			;81f2
	inc a			;81f3
	and 003h		;81f4   ; media vuelta
	ld (0e831h),a		;81f6   ; hacia donde mira: norte, este, sur, oeste
	jp y_un_paso_mas		;81f9

; ----------------------------------------------------------------------
; DATOS mensaje_81fc: "いずみが みえます !"
;   0x81fc..0x8213  (23 bytes)
DATA_mensaje_81fc:
	defb 014h,020h,020h,020h,020h,020h,020h,020h,020h,0b2h,0bdh,0deh,0d0h,0b6h,0deh,020h	; 81fc  .        ...... 
	defb 0d0h,0b4h,0cfh,0bdh,020h,021h,000h	; 820c

; ----------------------------------------------------------------------
; DATOS mensaje_8213: "どうしますか ? [D] Drink [F] Fill flask [L] Leave"
;   0x8213..0x825a  (71 bytes)
DATA_mensaje_8213:
	defb 013h,020h,0c4h,0deh,0b3h,0bch,0cfh,0bdh,0b6h,020h,03fh,020h,05bh,044h,05dh,020h	; 8213  . ....... ? [D] 
	defb 044h,072h,069h,06eh,06bh,00dh,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 8223  Drink.          
	defb 020h,020h,05bh,046h,05dh,020h,046h,069h,06ch,06ch,020h,066h,06ch,061h,073h,06bh	; 8233    [F] Fill flask
	defb 00dh,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,05bh,04ch,05dh	; 8243  .            [L]
	defb 020h,04ch,065h,061h,076h,065h,000h	; 8253

; ----------------------------------------------------------------------
; DATOS mensaje_825a: un texto vacio
;   0x825a..0x825f  (5 bytes)
DATA_mensaje_825a:
	defb 013h,020h,020h,020h,000h	; 825a

; ----------------------------------------------------------------------
; DATOS mensaje_825f: "は ようきを もっていません。"
;   0x825f..0x826f  (16 bytes)
DATA_mensaje_825f:
	defb 0cah,020h,0d6h,0b3h,0b7h,0a6h,020h,0d3h,0afh,0c3h,0b2h,0cfh,0beh,0ddh,0a1h,000h	; 825f  . .... .........

; ----------------------------------------------------------------------
; DATOS mensaje_826f: "の ようきは くすりで いっぱいに なりました。"
;   0x826f..0x8290  (33 bytes)
DATA_mensaje_826f:
	defb 0c9h,020h,0d6h,0b3h,0b7h,0cah,00dh,00dh,020h,020h,020h,020h,020h,0b8h,0bdh,0d8h	; 826f  . ......     ...
	defb 0c3h,0deh,020h,0b2h,0afh,0cah,0dfh,0b2h,0c6h,020h,0c5h,0d8h,0cfh,0bch,0c0h,0a1h	; 827f  .. ...... ......
	defb 000h	; 828f

; ======================================================================
; CODIGO 0x8290..0x829d  (13 bytes)
; ======================================================================


quien_lo_hace:
	call borra_los_mensajes		;8290   ; cinco filas
	ld hl,0829dh		;8293   ; "だれが つかいますか ? [N] Nobody"
	call escribe_un_mensaje		;8296   ; el primer byte es la fila
	call lista_de_enemigos		;8299   ; uno por linea
	ret			;829c

; ----------------------------------------------------------------------
; DATOS mensaje_829d: "だれが つかいますか ? [N] Nobody"
;   0x829d..0x82be  (33 bytes)
DATA_mensaje_829d:
	defb 012h,020h,0c0h,0deh,0dah,0b6h,0deh,00dh,020h,020h,0c2h,0b6h,0b2h,0cfh,0bdh,0b6h	; 829d  . ......  ......
	defb 020h,03fh,00dh,00dh,020h,020h,05bh,04eh,05dh,020h,04eh,06fh,062h,06fh,064h,079h	; 82ad   ?..  [N] Nobody
	defb 000h	; 82bd

; ======================================================================
; CODIGO 0x82be..0x83dd  (287 bytes)
; ======================================================================


no_pasa_nada:
	pop hl			;82be
	jp llega_a_un_piso		;82bf

; ----------------------------------------------------------------------
; ===== EL LABERINTO DE COLORES Y LA PALABRA =====
; ----------------------------------------------------------------------
salida_de_la_sala:
	ld a,(0e830h)		;82c2   ; el piso: 0 la ciudad, 1 a 5 bajo tierra, 6 los colores, 7 la torre
	cp 007h		;82c5   ; en el ultimo piso es otra cosa
	jp z,la_palabra_magica		;82c7
	ld a,(0ec85h)		;82ca   ; 1, acaba de salir de la sala
	or a			;82cd
	jr z,no_sale		;82ce
	ld a,(0e831h)		;82d0   ; hacia donde mira: norte, este, sur, oeste
	or a			;82d3
	jr z,por_el_sur		;82d4
	cp 001h		;82d6
	jr z,por_el_este		;82d8
	cp 002h		;82da
	jr z,por_el_norte		;82dc
	ld a,(0e82eh)		;82de   ; la X
	cp 00fh		;82e1   ; por el oeste
	jr nz,no_sale		;82e3
	ld a,(0ec83h)		;82e5   ; en que sala de los colores: de oeste a este
	dec a			;82e8   ; la sala de al lado
	and 007h		;82e9
	ld (0ec83h),a		;82eb   ; en que sala de los colores: de oeste a este
	jp otra_sala		;82ee
por_el_norte:
	ld a,(0e82fh)		;82f1   ; la Y
	or a			;82f4
	jr nz,no_sale		;82f5
	ld a,(0ec84h)		;82f7   ; en que sala de los colores: de norte a sur
	dec a			;82fa   ; la de mas arriba
	and 007h		;82fb
	ld (0ec84h),a		;82fd   ; en que sala de los colores: de norte a sur
	jp otra_sala		;8300
por_el_este:
	ld a,(0e82eh)		;8303   ; la X
	or a			;8306
	jr nz,no_sale		;8307
	ld a,(0ec83h)		;8309   ; en que sala de los colores: de oeste a este
	inc a			;830c   ; la del otro lado
	and 007h		;830d
	ld (0ec83h),a		;830f   ; en que sala de los colores: de oeste a este
	jp otra_sala		;8312
por_el_sur:
	ld a,(0e82fh)		;8315   ; la Y
	cp 00fh		;8318
	jr nz,no_sale		;831a
	ld a,(0ec84h)		;831c   ; en que sala de los colores: de norte a sur
	inc a			;831f   ; la de mas abajo
	and 007h		;8320
	ld (0ec84h),a		;8322   ; en que sala de los colores: de norte a sur
	jp otra_sala		;8325
no_sale:
	xor a			;8328
	ld (0ec85h),a		;8329   ; 1, acaba de salir de la sala
	ret			;832c
otra_sala:
	xor a			;832d
	ld (0e602h),a		;832e   ; una casilla del piso de los colores: la escalera
	ld a,(0ec83h)		;8331   ; en que sala de los colores: de oeste a este
	cp 002h		;8334   ; columna 2
	jr nz,es_la_entrada		;8336
	ld a,(0ec84h)		;8338   ; en que sala de los colores: de norte a sur
	cp 002h		;833b   ; y fila 2: las dos rojas
	jr nz,es_la_entrada		;833d
	ld a,012h		;833f   ; ahi esta la escalera que baja
	ld (0e602h),a		;8341   ; una casilla del piso de los colores: la escalera
	jr sus_dos_colores		;8344
es_la_entrada:
	ld a,(0ec83h)		;8346   ; en que sala de los colores: de oeste a este
	cp 001h		;8349   ; columna 1
	jr nz,sus_dos_colores		;834b
	ld a,(0ec84h)		;834d   ; en que sala de los colores: de norte a sur
	cp 005h		;8350   ; y fila 5
	jr nz,sus_dos_colores		;8352
	ld a,011h		;8354   ; la que sube
	ld (0e602h),a		;8356   ; una casilla del piso de los colores: la escalera
sus_dos_colores:
	ld hl,083fch		;8359   ; negro, azul, rojo, rosa, verde, cian, amarillo y blanco
	ld a,(0ec83h)		;835c   ; en que sala de los colores: de oeste a este
	ld c,a			;835f
	ld b,000h		;8360
	add hl,bc			;8362
	ld a,(hl)			;8363
	ld (0e83ah),a		;8364   ; el color que llevan encima
	ld hl,083fch		;8367   ; colores de las salas
	ld a,(0ec84h)		;836a   ; en que sala de los colores: de norte a sur
	ld c,a			;836d
	ld b,000h		;836e
	add hl,bc			;8370
	ld a,(hl)			;8371
	ld (0e83bh),a		;8372   ; el color de los muros de lado, en el laberinto
	xor a			;8375
	ld (0ec85h),a		;8376   ; 1, acaba de salir de la sala
	pop hl			;8379
	jp los_de_la_sala		;837a
la_palabra_magica:
	ld a,(0e831h)		;837d   ; hacia donde mira: norte, este, sur, oeste
	cp 002h		;8380   ; mirando al sur
	ret nz			;8382
	ld a,(0e82eh)		;8383   ; la X
	cp 002h		;8386   ; en esa casilla
	ret nz			;8388
	ld a,(0e82fh)		;8389   ; la Y
	cp 001h		;838c   ; y en ninguna otra
	ret nz			;838e
	call borra_lo_de_abajo		;838f   ; limpia el texto y los mensajes
	ld hl,083ddh		;8392   ; "まほうの あいことばは なんですか ? :"
	call escribe_un_mensaje		;8395   ; el primer byte es la fila
	call como_se_llama_p1		;8398   ; se teclea
	call borra_los_mensajes		;839b   ; cinco filas
	ld a,(0e8b4h)		;839e   ; cuantos son en el grupo
	ld b,a			;83a1
hay_un_gran_mago:
	push bc			;83a2
	ld a,(0e8b4h)		;83a3   ; cuantos son en el grupo
	inc a			;83a6
	sub b			;83a7   ; del primero al ultimo
	call ficha_de		;83a8   ; IX, los datos del numero A
	pop bc			;83ab
	ld a,(ix+02bh)		;83ac   ; su nivel de mago: 0, es guerrero
	cp 007h		;83af   ; de nivel siete
	jr nc,su_nombre_es_la_palabra		;83b1
	djnz hay_un_gran_mago		;83b3
	ret			;83b5
su_nombre_es_la_palabra:
	push ix		;83b6
	pop de			;83b8
	ld hl,0e8b9h		;83b9   ; una ficha suelta: la que se hace, se carga o se guarda
letra_a_letra_2:
	ld a,(de)			;83bc
	or a			;83bd
	jr z,acaban_a_la_vez		;83be
	cp (hl)			;83c0   ; una ficha suelta: la que se hace, se carga o se guarda
	jr nz,mal		;83c1
	inc hl			;83c3
	inc de			;83c4
	jr letra_a_letra_2		;83c5
acaban_a_la_vez:
	ld a,(hl)			;83c7
	jr z,abierto		;83c8
mal:
	xor a			;83ca   ; cerrado
	ld (0e722h),a		;83cb   ; una casilla del ultimo piso
	ret			;83ce
abierto:
	call parpadea		;83cf
	ld a,023h		;83d2   ; el muro secreto de (2,2) ya no manda a la esquina: lleva a (2,3)
	ld (0e722h),a		;83d4   ; una casilla del ultimo piso
	ld a,02eh		;83d7   ; y el de (2,13), a (2,14)
	ld (0e7d2h),a		;83d9   ; otra casilla del ultimo piso
	ret			;83dc

; ----------------------------------------------------------------------
; DATOS mensaje_83dd: "まほうの あいことばは なんですか ? :"
;   0x83dd..0x83fc  (31 bytes)
DATA_mensaje_83dd:
	defb 013h,020h,020h,0cfh,0ceh,0b3h,0c9h,020h,0b1h,0b2h,0bah,0c4h,0cah,0deh,0cah,020h	; 83dd  .  .... ....... 
	defb 0c5h,0ddh,0c3h,0deh,0bdh,0b6h,020h,03fh,00dh,00dh,020h,020h,020h,03ah,000h	; 83ed  ...... ?..   :.

; ----------------------------------------------------------------------
; DATOS colores_de_las_salas: Negro, azul, rojo, rosa, verde, cian, amarillo y
;   blanco
;   0x83fc..0x8404  (8 bytes)
DATA_colores_de_las_salas:
	defb 010h,050h,090h,0d0h,020h,070h,0a0h,0f0h	; 83fc  .P.. p..

; ======================================================================
; CODIGO 0x8404..0x8433  (47 bytes)
; ======================================================================


puerta_del_templo:
	ld a,(0e830h)		;8404   ; el piso: 0 la ciudad, 1 a 5 bajo tierra, 6 los colores, 7 la torre
	or a			;8407   ; solo en el piso del templo
	jr nz,$+85		;8408
	ld a,(0e831h)		;840a   ; hacia donde mira: norte, este, sur, oeste
	cp 002h		;840d   ; mirando al sur
	jr nz,$+78		;840f
	ld a,002h		;8411   ; no se cruza
	ld (0e835h),a		;8413   ; lo que tiene delante: 0 nada, 1 puerta secreta, 2 muro, 3 puerta
	call borra_lo_de_abajo		;8416   ; limpia el texto y los mensajes
	ld hl,08433h		;8419   ; "TEMPLE GATE"
	call letrero_en_el_dibujo		;841c   ; centrado, dentro de la vista
	ld hl,08440h		;841f   ; "templeから でますか ? [y/n]"
	call escribe_un_mensaje		;8422   ; el primer byte es la fila
	call si_o_no		;8425   ; Z, si
	jr z,salen_a_la_calle		;8428
	call borra_lo_de_abajo		;842a   ; limpia el texto y los mensajes
	ret			;842d
salen_a_la_calle:
	pop hl			;842e
	jp al_pueblo		;842f   ; al pueblo
salen_a_la_calle_p1:
	ret			;8432

; ----------------------------------------------------------------------
; DATOS mensaje_8433: "TEMPLE GATE"
;   0x8433..0x8440  (13 bytes)
DATA_mensaje_8433:
	defb 00eh,054h,045h,04dh,050h,04ch,045h,020h,047h,041h,054h,045h,000h	; 8433  .TEMPLE GATE.

; ----------------------------------------------------------------------
; DATOS mensaje_8440: "templeから でますか ? [y/n]"
;   0x8440..0x845d  (29 bytes)
DATA_mensaje_8440:
	defb 014h,020h,020h,020h,020h,020h,074h,065h,06dh,070h,06ch,065h,0b6h,0d7h,020h,0c3h	; 8440  .     temple.. .
	defb 0deh,0cfh,0bdh,0b6h,020h,03fh,020h,05bh,079h,02fh,06eh,05dh,000h	; 8450  .... ? [y/n].

; ======================================================================
; CODIGO 0x845d..0x84cc  (111 bytes)
; ======================================================================


puerta_del_norte:
	ld a,(0e830h)		;845d   ; el piso: 0 la ciudad, 1 a 5 bajo tierra, 6 los colores, 7 la torre
	or a			;8460
	ret z			;8461
	ld a,(0e831h)		;8462   ; hacia donde mira: norte, este, sur, oeste
	cp 001h		;8465
	ret nz			;8467
	ld a,002h		;8468
	ld (0e835h),a		;846a   ; lo que tiene delante: 0 nada, 1 puerta secreta, 2 muro, 3 puerta
	ret			;846d
fuerza_magica:
	ld hl,(0ec86h)		;846e   ; los pasos dados
	ex de,hl			;8471
	ld hl,(0ec88h)		;8472   ; hasta que paso se ven los muros secretos
	or a			;8475   ; sin acarreo, para restar
	sbc hl,de		;8476   ; con Detect en marcha
	jr c,segun_el_piso		;8478
	call borra_los_mensajes		;847a   ; cinco filas
	ld hl,084cch		;847d   ; se nota
	call escribe_un_mensaje		;8480   ; el primer byte es la fila
segun_el_piso:
	ld a,(0e830h)		;8483   ; el piso: 0 la ciudad, 1 a 5 bajo tierra, 6 los colores, 7 la torre
	or a			;8486
	jr z,no_hay_muro		;8487
	cp 001h		;8489   ; en el 0 y el 1 no hay muro
	jr z,no_hay_muro		;848b
	cp 002h		;848d   ; en el 2
	jr z,del_piso_4		;848f
	cp 003h		;8491   ; y en el 3
	jr z,del_piso_3		;8493
no_hay_muro:
	xor a			;8495   ; a cero
	ld (0e835h),a		;8496   ; lo que tiene delante: 0 nada, 1 puerta secreta, 2 muro, 3 puerta
	ret			;8499
del_piso_2:
	ld hl,084dfh		;849a   ; muros falsos
	jr uno_de_los_sitios		;849d
del_piso_4:
	ld hl,084efh		;849f
	jr uno_de_los_sitios		;84a2
del_piso_3:
	ld hl,084f6h		;84a4
uno_de_los_sitios:
	push hl			;84a7
	ld a,(hl)			;84a8
	cp 0ffh		;84a9   ; no es ninguno
	jr z,no_lo_es_2		;84ab
	ld a,(0e82eh)		;84ad   ; la X
	cp (hl)			;84b0   ; la X
	jr nz,el_siguiente_4		;84b1
	inc hl			;84b3
	ld a,(0e82fh)		;84b4   ; la Y
	cp (hl)			;84b7   ; la Y
	jr nz,el_siguiente_4		;84b8
	inc hl			;84ba
	ld a,(0e831h)		;84bb   ; hacia donde mira: norte, este, sur, oeste
	cp (hl)			;84be   ; y hacia donde mira
	jr nz,el_siguiente_4		;84bf
	pop hl			;84c1
	jr no_hay_muro		;84c2
el_siguiente_4:
	pop hl			;84c4
	inc hl			;84c5
	inc hl			;84c6
	inc hl			;84c7
	jr uno_de_los_sitios		;84c8
no_lo_es_2:
	pop hl			;84ca
	ret			;84cb

; ----------------------------------------------------------------------
; DATOS mensaje_84cc: "まりょくを かんじる!!"
;   0x84cc..0x84df  (19 bytes)
DATA_mensaje_84cc:
	defb 014h,020h,020h,020h,020h,0cfh,0d8h,0aeh,0b8h,0a6h,020h,0b6h,0ddh,0bch,0deh,0d9h	; 84cc  .    ..... .....
	defb 021h,021h,000h	; 84dc

; ----------------------------------------------------------------------
; DATOS muros_falsos: En los pisos 2, 4 y 3: X, Y y hacia donde se mira. FFh,
;   se acabo
;   0x84df..0x8500  (33 bytes)
DATA_muros_falsos:
	defb 008h,009h,002h,00ah,00ch,001h,00bh,00ch,003h,00dh,009h,000h,00dh,008h,003h,0ffh	; 84df  ................
	defb 00ch,008h,001h,00dh,008h,003h,0ffh,003h,008h,002h,003h,009h,000h,002h,00ah,003h	; 84ef  ................
	defb 0ffh	; 84ff

; ======================================================================
; CODIGO 0x8500..0x8552  (82 bytes)
; ======================================================================


agujero_en_el_techo:
	ld hl,08773h		;8500   ; "てんじょうに"
	call letrero_en_el_dibujo		;8503   ; centrado, dentro de la vista
	ld hl,0877dh		;8506   ; "ぬけあなが ある!"
	call letrero_en_el_dibujo		;8509   ; centrado, dentro de la vista
	ld a,001h		;850c
	ld (0e801h),a		;850e   ; 1, aqui se puede subir
	ret			;8511
agujero_en_el_suelo_2:
	ld hl,08789h		;8512   ; "じめんに"
	call letrero_en_el_dibujo		;8515   ; centrado, dentro de la vista
	ld hl,08791h		;8518   ; "ぬけあなが ある!"
	call letrero_en_el_dibujo		;851b   ; centrado, dentro de la vista
	ld a,001h		;851e
	ld (0e802h),a		;8520   ; 1, aqui se puede bajar
	ret			;8523
agujero_en_el_suelo_2_p1:
	ret			;8524
sin_usar_13:		; otra tabla de sitios, vacia
	ld hl,08552h		;8525   ; sin usar 14
sin_usar_13_p1:
	ld a,(0e82eh)		;8528   ; la X
	cp (hl)			;852b
	jr nz,sin_usar_13_p3		;852c
	ld a,(0e82fh)		;852e   ; la Y
	inc hl			;8531
	cp (hl)			;8532
	jr nz,sin_usar_13_p4		;8533
	ld a,(0e831h)		;8535   ; hacia donde mira: norte, este, sur, oeste
	inc hl			;8538
	ld e,(hl)			;8539
	inc e			;853a
	jr z,sin_usar_13_p2		;853b
	cp (hl)			;853d
	jr nz,sin_usar_13_p5		;853e
sin_usar_13_p2:
	inc hl			;8540
	ld e,(hl)			;8541
	inc hl			;8542
	ld d,(hl)			;8543
	ex de,hl			;8544
	jp (hl)			;8545   ; y alla va
sin_usar_13_p3:
	inc hl			;8546
sin_usar_13_p4:
	inc hl			;8547
sin_usar_13_p5:
	inc hl			;8548
	inc hl			;8549
	inc hl			;854a
	ld a,(hl)			;854b
	cp 0ffh		;854c   ; no hay mas
	ret z			;854e
	jr sin_usar_13_p1		;854f
sin_usar_13_p6:
	ret			;8551

; ----------------------------------------------------------------------
; DATOS sin_usar_14: Una tabla de sitios, vacia
;   0x8552..0x8553  (1 bytes)
DATA_sin_usar_14:
	defb 0ffh	; 8552

; ======================================================================
; CODIGO 0x8553..0x85d2  (127 bytes)
; ======================================================================


sin_usar_13_p7:
	ld a,001h		;8553
	ld (0e842h),a		;8555   ; 1, puede venir alguien; 0, en casa del medico
	ret			;8558
sin_usar_13_p8:
	xor a			;8559   ; a cero
	ld (0e842h),a		;855a   ; 1, puede venir alguien; 0, en casa del medico
	ret			;855d
un_cero:
	ld a,030h		;855e
	call escribe_una_letra		;8560   ; una letra, donde toque
	ret			;8563
un_byte:
	ld a,b			;8564
	or c			;8565
	jr z,un_cero		;8566
escribe_un_numero:		; BC, sin ceros delante
	xor a			;8568
	call cifras_de_BC		;8569
	call una_cifra		;856c   ; una cifra; los ceros de delante, no
	ret			;856f
cifras_de_BC:
	call a_cifras		;8570   ; BC, a cuatro cifras; con acarreo, si pasa de diez mil
	ld c,a			;8573
	ld a,d			;8574
	call una_cifra		;8575   ; una cifra; los ceros de delante, no
	ld a,e			;8578
	call una_cifra		;8579   ; una cifra; los ceros de delante, no
	ld a,h			;857c
	call una_cifra		;857d   ; una cifra; los ceros de delante, no
	ld a,l			;8580
	ret			;8581
una_cifra:		; una cifra; los ceros de delante, no
	ld b,a			;8582
	cp 030h		;8583   ; "0"
	jr nz,una_cifra_p1		;8585
	ld a,c			;8587
	or a			;8588
	jr nz,una_cifra_p2		;8589
	ld b,020h		;858b   ; en blanco
	jr una_cifra_p2		;858d
una_cifra_p1:
	ld c,001h		;858f
una_cifra_p2:
	ld a,b			;8591
	cp 020h		;8592
	ret z			;8594
	call escribe_una_letra		;8595   ; una letra, donde toque
	ret			;8598
numero_de_un_byte:
	push bc			;8599
	ld c,a			;859a
	ld b,000h		;859b
	call escribe_un_numero		;859d   ; BC, sin ceros delante
	pop bc			;85a0
	ret			;85a1
escribe_en_hexadecimal:		; solo para el que ensena el sitio, que no lo llama nadie
	push af			;85a2
	push af			;85a3
	rrca			;85a4   ; la cifra alta
	rrca			;85a5
	rrca			;85a6
	rrca			;85a7
	call un_digito_hexadecimal		;85a8   ; y la baja
	pop af			;85ab
	call un_digito_hexadecimal		;85ac
	pop af			;85af
	ret			;85b0
un_digito_hexadecimal:
	and 00fh		;85b1
	add a,090h		;85b3
	daa			;85b5   ; en decimal
	adc a,040h		;85b6
	daa			;85b8   ; en decimal
	call escribe_una_letra		;85b9   ; una letra, donde toque
	ret			;85bc
busca_un_texto_sin_usar:
	dec a			;85bd
	ret z			;85be
	ld b,a			;85bf
busca_un_texto_sin_usar_p1:
	ld a,(de)			;85c0
	or a			;85c1
	jr z,busca_un_texto_sin_usar_p3		;85c2
	inc de			;85c4
	jr busca_un_texto_sin_usar_p1		;85c5
busca_un_texto_sin_usar_p2:
	inc de			;85c7
	ld a,b			;85c8
	jr busca_un_texto_sin_usar		;85c9
busca_un_texto_sin_usar_p3:
	inc de			;85cb
	ld a,(de)			;85cc
	dec a			;85cd
	jr z,busca_un_texto_sin_usar_p2		;85ce
	jr busca_un_texto_sin_usar_p1		;85d0

; ----------------------------------------------------------------------
; DATOS precio_85d2: Lo que cuesta, y antes, un separador
;   0x85d2..0x85d4  (2 bytes)
DATA_precio_85d2:
	defb 028h,000h	; 85d2

; ----------------------------------------------------------------------
; DATOS mensaje_85d4: "Leather (40 G.P.)"
;   0x85d4..0x85e6  (18 bytes)
DATA_mensaje_85d4:
	defb 04ch,065h,061h,074h,068h,065h,072h,020h,028h,034h,030h,020h,047h,02eh,050h,02eh	; 85d4  Leather (40 G.P.
	defb 029h,000h	; 85e4

; ----------------------------------------------------------------------
; DATOS precio_85e6: Lo que cuesta, y antes, un separador
;   0x85e6..0x85e9  (3 bytes)
DATA_precio_85e6:
	defb 001h,0a0h,000h	; 85e6

; ----------------------------------------------------------------------
; DATOS mensaje_85e9: "Hauberk (160 G.P.)"
;   0x85e9..0x85fc  (19 bytes)
DATA_mensaje_85e9:
	defb 048h,061h,075h,062h,065h,072h,06bh,020h,028h,031h,036h,030h,020h,047h,02eh,050h	; 85e9  Hauberk (160 G.P
	defb 02eh,029h,000h	; 85f9

; ----------------------------------------------------------------------
; DATOS precio_85fc: Lo que cuesta, y antes, un separador
;   0x85fc..0x85fe  (2 bytes)
DATA_precio_85fc:
	defb 001h,080h	; 85fc

; ----------------------------------------------------------------------
; DATOS mensaje_85fe: "Half plate (640 G.P.)"
;   0x85fe..0x8615  (23 bytes)
DATA_mensaje_85fe:
	defb 002h,048h,061h,06ch,066h,020h,070h,06ch,061h,074h,065h,020h,028h,036h,034h,030h	; 85fe  .Half plate (640
	defb 020h,047h,02eh,050h,02eh,029h,000h	; 860e

; ----------------------------------------------------------------------
; DATOS precio_8615: Lo que cuesta, y antes, un separador
;   0x8615..0x8617  (2 bytes)
DATA_precio_8615:
	defb 001h,000h	; 8615

; ----------------------------------------------------------------------
; DATOS mensaje_8617: "Full plate (2560 G.P.)"
;   0x8617..0x862f  (24 bytes)
DATA_mensaje_8617:
	defb 00ah,046h,075h,06ch,06ch,020h,070h,06ch,061h,074h,065h,020h,028h,032h,035h,036h	; 8617  .Full plate (256
	defb 030h,020h,047h,02eh,050h,02eh,029h,000h	; 8627  0 G.P.).

; ----------------------------------------------------------------------
; DATOS precio_862f: Lo que cuesta, y antes, un separador
;   0x862f..0x8631  (2 bytes)
DATA_precio_862f:
	defb 001h,000h	; 862f

; ----------------------------------------------------------------------
; DATOS mensaje_8631: "(Tabard (10240 G.P.)"
;   0x8631..0x8646  (21 bytes)
DATA_mensaje_8631:
	defb 028h,054h,061h,062h,061h,072h,064h,020h,028h,031h,030h,032h,034h,030h,020h,047h	; 8631  (Tabard (10240 G
	defb 02eh,050h,02eh,029h,000h	; 8641

; ----------------------------------------------------------------------
; DATOS mensaje_8646: Un texto corto: fila, huecos o signos
;   0x8646..0x8647  (1 bytes)
DATA_mensaje_8646:
	defb 001h	; 8646

; ======================================================================
; CODIGO 0x8647..0x865f  (24 bytes)
; ======================================================================


teclea_un_numero:		; hasta cinco cifras; Z, si ninguna
	ld hl,0865fh		;8647   ; Un texto corto: fila, huecos o signos
	call escribe_un_mensaje		;864a   ; el primer byte es la fila
	ld a,0a8h		;864d   ; columna 168
	ld (0fcb7h),a		;864f
	ld hl,08662h		;8652   ; "[ANY KEY]"
	call escribe_hasta_el_cero_2		;8655   ; lo escribe
	call 00156h		;8658   ; BIOS KILBUF - Clears keyboard buffer
	call 0009fh		;865b   ; BIOS CHGET - One character input (waiting)
	ret			;865e

; ----------------------------------------------------------------------
; DATOS mensaje_865f: Un texto corto: fila, huecos o signos
;   0x865f..0x8662  (3 bytes)
DATA_mensaje_865f:
	defb 016h,020h,000h	; 865f

; ----------------------------------------------------------------------
; DATOS mensaje_8662: "[ANY KEY]"
;   0x8662..0x866c  (10 bytes)
DATA_mensaje_8662:
	defb 05bh,041h,04eh,059h,020h,04bh,045h,059h,05dh,000h	; 8662  [ANY KEY].

; ======================================================================
; CODIGO 0x866c..0x8693  (39 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LO DEMAS =====
; ----------------------------------------------------------------------
se_cambia_el_casco:		; con la W
	push af			;866c
	call borra_lo_de_abajo		;866d   ; limpia el texto y los mensajes
	ld hl,08693h		;8670   ; "だれの helm ? [N] Nobody"
	call escribe_un_mensaje		;8673   ; el primer byte es la fila
	call lista_de_enemigos		;8676   ; uno por linea
	or a			;8679
	jr z,se_cambia_el_casco_p1		;867a
	call ficha_de		;867c   ; IX, los datos del numero A
	ld a,(ix+012h)		;867f   ; su cabeza
	ld c,a			;8682   ; el que lleva en la cabeza
	ld a,(ix+015h)		;8683   ; su casco
	ld (ix+015h),c		;8686   ; por el que lleva guardado
	ld (ix+012h),a		;8689   ; su cabeza
	call dibuja_al_grupo_2		;868c
se_cambia_el_casco_p1:
	pop af			;868f
	jp vuelta		;8690

; ----------------------------------------------------------------------
; DATOS mensaje_8693: "だれの helm ? [N] Nobody"
;   0x8693..0x86b1  (30 bytes)
DATA_mensaje_8693:
	defb 013h,020h,020h,0c0h,0deh,0dah,0c9h,020h,068h,065h,06ch,06dh,020h,03fh,00dh,00dh	; 8693  .  .... helm ?..
	defb 020h,020h,020h,05bh,04eh,05dh,020h,04eh,06fh,062h,06fh,064h,079h,000h	; 86a3     [N] Nobody.

; ======================================================================
; CODIGO 0x86b1..0x8773  (194 bytes)
; ======================================================================


suma_la_defensa:		; casco, escudo y dos veces la armadura
	ld a,(0e8b4h)		;86b1   ; cuantos son en el grupo
	ld b,a			;86b4
suma_la_defensa_p1:
	push bc			;86b5
	ld a,(0e8b4h)		;86b6   ; cuantos son en el grupo
	inc a			;86b9
	sub b			;86ba   ; del primero al ultimo
	call ficha_de		;86bb   ; IX, los datos del numero A
	ld a,(ix+015h)		;86be   ; su casco
	sub 014h		;86c1
	jr nc,suma_la_defensa_p2		;86c3
	xor a			;86c5
suma_la_defensa_p2:
	add a,(ix+014h)		;86c6   ; su escudo
	add a,(ix+016h)		;86c9   ; su armadura
	add a,(ix+016h)		;86cc   ; su armadura
	ld (ix+011h),a		;86cf   ; su defensa
	pop bc			;86d2
	djnz suma_la_defensa_p1		;86d3
	ret			;86d5

; ----------------------------------------------------------------------
; ===== ESCRIBIR =====
; ----------------------------------------------------------------------
escribe_una_letra:		; una letra, donde toque
	push af			;86d6
	push bc			;86d7
	push de			;86d8
	push hl			;86d9
	cp 05ch		;86da   ; cambia entre hiragana y katakana
	jp z,cambia_de_kana		;86dc
	call hiragana		;86df   ; los codigos del katakana, a los del hiragana
	cp 00dh		;86e2   ; linea nueva
	jr z,linea_nueva_b		;86e4
	cp 020h		;86e6
	jr z,letra_siguiente		;86e8
	ld l,a			;86ea
	ld h,000h		;86eb
	add hl,hl			;86ed   ; por 8
	add hl,hl			;86ee
	add hl,hl			;86ef
	ld de,(0f920h)		;86f0
	add hl,de			;86f4
	push hl			;86f5
	ld a,(0fcb9h)		;86f6
	ld l,a			;86f9
	ld h,000h		;86fa
	add hl,hl			;86fc   ; por 32
	add hl,hl			;86fd
	add hl,hl			;86fe
	add hl,hl			;86ff
	add hl,hl			;8700
	ld d,000h		;8701
	ld a,(0fcb7h)		;8703
	ld e,a			;8706
	add hl,de			;8707
	ex de,hl			;8708
	pop hl			;8709
	push de			;870a
	ld bc,00008h		;870b
	call 0005ch		;870e   ; BIOS LDIRVM - Block transfers to VRAM from memory
	pop de			;8711
	ld hl,(0e823h)		;8712   ; de la forma a su color, en la VRAM
	add hl,de			;8715
	ld a,(0e8a8h)		;8716   ; el color de las letras
	ld bc,00008h		;8719
	call 00056h		;871c   ; BIOS FILVRM - Fills VRAM with value
letra_siguiente:
	ld a,(0fcb7h)		;871f
	add a,008h		;8722
	ld (0fcb7h),a		;8724
letra_siguiente_p1:
	pop hl			;8727
	pop de			;8728
	pop bc			;8729
	pop af			;872a
	ret			;872b
linea_nueva_b:
	xor a			;872c
	ld (0fcb7h),a		;872d
	ld a,(0fcb9h)		;8730
	add a,008h		;8733   ; ocho lineas mas abajo
	ld (0fcb9h),a		;8735
	jr letra_siguiente_p1		;8738
cambia_de_kana:
	ld a,(0e859h)		;873a   ; FFh, katakana; 0, hiragana
	cpl			;873d
	ld (0e859h),a		;873e   ; FFh, katakana; 0, hiragana
	jr letra_siguiente_p1		;8741
hiragana:		; los codigos del katakana, a los del hiragana
	cp 080h		;8743   ; ¿negativo?
	ret c			;8745
	ld c,a			;8746
	ld a,(0e859h)		;8747   ; FFh, katakana; 0, hiragana
	or a			;874a
	ld a,c			;874b
	ret nz			;874c
	cp 0a6h		;874d
	ret c			;874f
	cp 0deh		;8750
	ret nc			;8752
	cp 0c0h		;8753
	jr c,hiragana_p1		;8755
	add a,020h		;8757
	ret			;8759
hiragana_p1:
	sub 020h		;875a
	ret			;875c
escribe_un_mensaje:		; el primer byte es la fila
	ld a,(hl)			;875d
	inc hl			;875e
	rlca			;875f   ; los bits altos, abajo
	rlca			;8760
	rlca			;8761
	ld (0fcb9h),a		;8762
	ld a,008h		;8765   ; columna 8
	ld (0fcb7h),a		;8767
escribe_un_mensaje_p1:
	ld a,(hl)			;876a
	or a			;876b
	ret z			;876c
	call escribe_una_letra		;876d   ; una letra, donde toque
	inc hl			;8770
	jr escribe_un_mensaje_p1		;8771

; ----------------------------------------------------------------------
; DATOS mensaje_8773: "てんじょうに"
;   0x8773..0x877d  (10 bytes)
DATA_mensaje_8773:
	defb 00dh,0c3h,0ddh,0bch,0deh,0aeh,0b3h,0c6h,020h,000h	; 8773  ........ .

; ----------------------------------------------------------------------
; DATOS mensaje_877d: "ぬけあなが ある!"
;   0x877d..0x8789  (12 bytes)
DATA_mensaje_877d:
	defb 00fh,0c7h,0b9h,0b1h,0c5h,0b6h,0deh,020h,0b1h,0d9h,021h,000h	; 877d  ....... ..!.

; ----------------------------------------------------------------------
; DATOS mensaje_8789: "じめんに"
;   0x8789..0x8791  (8 bytes)
DATA_mensaje_8789:
	defb 00dh,0bch,0deh,0d2h,0ddh,0c6h,020h,000h	; 8789  ...... .

; ----------------------------------------------------------------------
; DATOS mensaje_8791: "ぬけあなが ある!"
;   0x8791..0x879d  (12 bytes)
DATA_mensaje_8791:
	defb 00fh,0c7h,0b9h,0b1h,0c5h,0b6h,0deh,020h,0b1h,0d9h,021h,000h	; 8791  ....... ..!.

; ======================================================================
; CODIGO 0x879d..0x882b  (142 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LA VISTA EN TRES DIMENSIONES =====
; ----------------------------------------------------------------------
dibuja_el_marco:
	call pantalla_en_blanco		;879d   ; SCREEN 2, todo negro
	ld de,08c00h		;87a0
	ld c,08bh		;87a3
	call raya_vertical		;87a5   ; una raya, en la columna D
	ld de,00c00h		;87a8
	ld c,0bfh		;87ab
	call raya_vertical		;87ad   ; una raya, en la columna D
	ld de,0f300h		;87b0
	ld c,0bfh		;87b3
	call raya_vertical		;87b5   ; una raya, en la columna D
	ld de,00c00h		;87b8
	ld c,0f3h		;87bb
	call raya_horizontal		;87bd   ; una raya, en la linea E
	ld de,00c58h		;87c0
	ld c,087h		;87c3
	call raya_horizontal		;87c5   ; una raya, en la linea E
	ld de,0875fh		;87c8
	ld c,0f3h		;87cb
	call raya_horizontal		;87cd   ; una raya, en la linea E
	ld de,00c67h		;87d0
	ld c,088h		;87d3
	call raya_horizontal		;87d5   ; una raya, en la linea E
	ld de,00c8ch		;87d8
	ld c,0f3h		;87db
	call raya_horizontal		;87dd   ; una raya, en la linea E
	ld de,00cbfh		;87e0
	ld c,0f3h		;87e3
	call raya_horizontal		;87e5   ; una raya, en la linea E
	ld hl,(0f3cbh)		;87e8   ; la tabla de los dibujos de los caracteres
	ld de,00b08h		;87eb   ; fila 11, punto 8
	add hl,de			;87ee
	ex de,hl			;87ef
	push de			;87f0
	ld hl,0882bh		;87f1   ; esquinas del marco
	ld bc,00010h		;87f4
	call 0005ch		;87f7   ; BIOS LDIRVM - Block transfers to VRAM from memory
	pop de			;87fa
	ld hl,00100h		;87fb
	add hl,de			;87fe
	ex de,hl			;87ff
	ld hl,0883bh		;8800
	ld bc,00010h		;8803
	call 0005ch		;8806   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,(0f3cbh)		;8809   ; la tabla de los dibujos de los caracteres
	ld de,00b80h		;880c   ; fila 11, punto 128
	add hl,de			;880f
	ex de,hl			;8810
	push de			;8811
	ld hl,0884bh		;8812
	ld bc,00010h		;8815
	call 0005ch		;8818   ; BIOS LDIRVM - Block transfers to VRAM from memory
	pop de			;881b
	ld hl,00100h		;881c
	add hl,de			;881f
	ex de,hl			;8820
	ld hl,0885bh		;8821
	ld bc,00010h		;8824
	call 0005ch		;8827   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ret			;882a

; ----------------------------------------------------------------------
; DATOS esquinas_del_marco: Cuatro, de dos caracteres
;   0x882b..0x886b  (64 bytes)
DATA_esquinas_del_marco:
	defb 009h,009h,009h,009h,009h,009h,009h,00fh,0ffh,000h,000h,000h,000h,000h,000h,000h	; 882b  ................
	defb 009h,009h,009h,009h,009h,009h,009h,009h,000h,000h,000h,000h,000h,000h,000h,0ffh	; 883b  ................
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h,088h,088h,088h,088h,088h,088h,088h,0ffh	; 884b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,0ffh,088h,088h,088h,088h,088h,088h,088h,088h	; 885b  ................

; ======================================================================
; CODIGO 0x886b..0x889a  (47 bytes)
; ======================================================================


pantalla_en_blanco:		; SCREEN 2, todo negro
	ld a,002h		;886b
	ld (0fcafh),a		;886d
	call 0005fh		;8870   ; BIOS CHGMOD - Switches to given screen mode
	ld a,00fh		;8873
	ld (0f3e9h),a		;8875
	ld hl,00101h		;8878
	ld (0f3eah),hl		;887b
	call 00062h		;887e   ; BIOS CHGCLR - Changes the screen colors
	ld a,041h		;8881
	ld hl,(0f3c9h)		;8883   ; la tabla de los colores
	ld bc,01800h		;8886
	call 00056h		;8889   ; BIOS FILVRM - Fills VRAM with value
	ld hl,(0f3c9h)		;888c   ; la tabla de los colores
	ld de,(0f3cbh)		;888f   ; la tabla de los dibujos de los caracteres
	or a			;8893   ; sin acarreo, para restar
	sbc hl,de		;8894
	ld (0e823h),hl		;8896   ; de la forma a su color, en la VRAM
	ret			;8899

; ----------------------------------------------------------------------
; DATOS mascaras_de_la_vista: Para las diagonales
;   0x889a..0x88ca  (48 bytes)
DATA_mascaras_de_la_vista:
	defb 001h,002h,004h,008h,010h,020h,040h,080h,080h,040h,020h,010h,008h,004h,002h,001h	; 889a  ..... @..@ .....
	defb 000h,000h,000h,000h,010h,020h,040h,080h,000h,000h,000h,000h,008h,004h,002h,001h	; 88aa  ..... @.........
	defb 080h,040h,020h,010h,000h,000h,000h,000h,001h,002h,004h,008h,000h,000h,000h,000h	; 88ba  .@ .............

; ======================================================================
; CODIGO 0x88ca..0x8cb6  (1004 bytes)
; ======================================================================


raya_horizontal:		; una raya, en la linea E
	push de			;88ca
	ld a,c			;88cb
	sub d			;88cc
	srl a		;88cd   ; entre 8
	srl a		;88cf
	srl a		;88d1
	ld (0e820h),a		;88d3   ; cuantos puntos, o lo que se mezcla
	call direccion_del_punto		;88d6   ; en la pantalla
	ld (0e821h),hl		;88d9   ; por donde va la raya
	pop de			;88dc
	push de			;88dd
	ld a,d			;88de
	ld b,0ffh		;88df
	call mascara_del_punto		;88e1   ; los bits desde ese punto
	call escribe_un_byte		;88e4   ; A, en la pantalla
	pop de			;88e7
	ld d,c			;88e8
	call direccion_del_punto		;88e9   ; en la pantalla
	ld a,c			;88ec
	ld b,07fh		;88ed
	call mascara_del_punto		;88ef   ; los bits desde ese punto
	cpl			;88f2
	call escribe_un_byte		;88f3   ; A, en la pantalla
	ld a,(0e820h)		;88f6   ; cuantos puntos, o lo que se mezcla
	or a			;88f9
	ret z			;88fa
	ld b,a			;88fb
	ld hl,(0e821h)		;88fc   ; por donde va la raya
raya_de_caracteres:
	ld a,0ffh		;88ff
	ld de,00008h		;8901   ; un caracter a la derecha
	add hl,de			;8904
	push hl			;8905
	call escribe_un_byte		;8906   ; A, en la pantalla
	pop hl			;8909
	djnz raya_de_caracteres		;890a
	ret			;890c
mascara_del_punto:		; los bits desde ese punto
	and 007h		;890d
mascara_del_punto_p1:
	or a			;890f
	jr z,mascara_del_punto_p2		;8910
	srl b		;8912   ; entre 2
	dec a			;8914
	jr mascara_del_punto_p1		;8915
mascara_del_punto_p2:
	ld a,b			;8917
	ret			;8918
escribe_un_byte:		; A, en la pantalla
	ex de,hl			;8919
	ld hl,(0f3cbh)		;891a   ; la tabla de los dibujos de los caracteres
	add hl,de			;891d
	call 0004dh		;891e   ; BIOS WRTVRM - Writes data in VRAM
	ret			;8921
direccion_del_punto:
	push de			;8922
	ld a,e			;8923
	and 0f8h		;8924
	ld l,a			;8926
	ld h,000h		;8927
	ld b,005h		;8929   ; 5 veces
direccion_del_punto_p1:
	sla l		;892b   ; por treinta y dos... y por ocho
	rl h		;892d
	djnz direccion_del_punto_p1		;892f
	ld a,e			;8931
	and 007h		;8932
	ld e,a			;8934   ; la linea dentro del caracter
	ld d,000h		;8935
	add hl,de			;8937
	pop de			;8938
	ld a,d			;8939
	and 0f8h		;893a
	ld e,a			;893c   ; y la columna
	ld d,000h		;893d
	add hl,de			;893f
	ret			;8940
raya_vertical:		; una raya, en la columna D
	ld a,c			;8941
	sub e			;8942
	ld (0e820h),a		;8943   ; cuantos puntos, o lo que se mezcla
	push de			;8946
	call direccion_del_punto		;8947   ; en la pantalla
	ld (0e821h),hl		;894a   ; por donde va la raya
	pop de			;894d
	push de			;894e
	ld a,d			;894f
	and 007h		;8950
	ld b,080h		;8952
raya_vertical_p1:
	or a			;8954
	jr z,raya_vertical_p2		;8955
	srl b		;8957   ; entre 2
	dec a			;8959
	jr raya_vertical_p1		;895a
raya_vertical_p2:
	pop de			;895c
	push de			;895d
	ld a,b			;895e
	ld (0e825h),a		;895f   ; la mascara de un punto
	ld a,e			;8962
	and 007h		;8963
	ld b,a			;8965
	ld a,008h		;8966
	sub b			;8968
	ld b,a			;8969
	ld hl,(0e821h)		;896a   ; por donde va la raya
raya_vertical_p3:
	ld a,(0e825h)		;896d   ; la mascara de un punto
	push hl			;8970
	call escribe_un_byte		;8971   ; A, en la pantalla
	pop hl			;8974
	inc hl			;8975
	djnz raya_vertical_p3		;8976
	pop de			;8978
	ld a,c			;8979
	sub e			;897a
	push bc			;897b
	srl a		;897c   ; entre 8
	srl a		;897e
	srl a		;8980
	dec a			;8982
	ld b,a			;8983
	ld hl,(0e821h)		;8984   ; por donde va la raya
	ld a,0f8h		;8987
	and l			;8989
	ld l,a			;898a
raya_vertical_p4:
	ld de,00100h		;898b   ; una fila mas abajo
	add hl,de			;898e
	ld a,(0e825h)		;898f   ; la mascara de un punto
	push bc			;8992
	ld bc,00008h		;8993
	push hl			;8996
	call 00056h		;8997   ; BIOS FILVRM - Fills VRAM with value
	pop hl			;899a
	pop bc			;899b
	djnz raya_vertical_p4		;899c
	pop bc			;899e
	ld a,c			;899f
	and 007h		;89a0
	ld c,a			;89a2
	inc c			;89a3
	ld b,000h		;89a4
	ld de,00100h		;89a6   ; una fila mas abajo
	add hl,de			;89a9
	ld a,(0e825h)		;89aa   ; la mascara de un punto
	call 00056h		;89ad   ; BIOS FILVRM - Fills VRAM with value
	ret			;89b0
borra_la_vista:		; limpia el dibujo y el texto
	call borra_lo_de_abajo		;89b1   ; limpia el texto y los mensajes
borra_el_dibujo:		; diez filas de doce caracteres
	ld hl,(0f3cdh)		;89b4   ; la tabla de los sprites
	ld de,00014h		;89b7
	add hl,de			;89ba
	ld a,0d0h		;89bb
	call 0004dh		;89bd   ; BIOS WRTVRM - Writes data in VRAM
	ld hl,(0f3cbh)		;89c0   ; la tabla de los dibujos de los caracteres
	ld de,00190h		;89c3   ; fila 1, punto 144
	add hl,de			;89c6
	ld de,00100h		;89c7
	push hl			;89ca
	ld b,00ah		;89cb   ; 10 veces
borra_el_dibujo_p1:
	push bc			;89cd
	ld bc,00060h		;89ce
	xor a			;89d1   ; nada
	call 00056h		;89d2   ; BIOS FILVRM - Fills VRAM with value
	pop bc			;89d5
	add hl,de			;89d6
	djnz borra_el_dibujo_p1		;89d7
	pop hl			;89d9
	ld de,(0e823h)		;89da   ; de la forma a su color, en la VRAM
	add hl,de			;89de
	ld b,00ah		;89df   ; 10 veces
	ld de,00100h		;89e1
borra_el_dibujo_p2:
	push bc			;89e4
	ld bc,00060h		;89e5
	ld a,040h		;89e8
	call 00056h		;89ea   ; BIOS FILVRM - Fills VRAM with value
	pop bc			;89ed
	add hl,de			;89ee
	djnz borra_el_dibujo_p2		;89ef
	ld hl,(0f3c7h)		;89f1   ; la tabla de los nombres
	ld de,00033h		;89f4
	add hl,de			;89f7
	ld b,007h		;89f8
	ld a,013h		;89fa
	add a,020h		;89fc
	call reparte_los_numeros_de_caracter		;89fe
	ld b,003h		;8a01
	ld a,013h		;8a03
	call reparte_los_numeros_de_caracter		;8a05
	ret			;8a08
reparte_los_numeros_de_caracter:
	ld de,00016h		;8a09
reparte_los_numeros_de_caracter_p1:
	ld c,00ah		;8a0c
reparte_los_numeros_de_caracter_p2:
	push af			;8a0e
	call 0004dh		;8a0f   ; BIOS WRTVRM - Writes data in VRAM | numeros seguidos, de diez en diez
	pop af			;8a12
	inc a			;8a13
	inc hl			;8a14   ; la casilla siguiente
	dec c			;8a15
	jr nz,reparte_los_numeros_de_caracter_p2		;8a16
	add hl,de			;8a18
	add a,016h		;8a19
	djnz reparte_los_numeros_de_caracter_p1		;8a1b
	ret			;8a1d
borra_lo_de_abajo:		; limpia el texto y los mensajes
	call borra_el_texto		;8a1e   ; espacios encima
	call borra_los_mensajes		;8a21   ; cinco filas
	ret			;8a24
borra_el_texto:
	ld b,005h		;8a25
	ld hl,(0f3cbh)		;8a27   ; la tabla de los dibujos de los caracteres
	ld de,00c90h		;8a2a   ; fila 12, punto 144
	add hl,de			;8a2d
borra_el_texto_p1:
	push bc			;8a2e
	xor a			;8a2f   ; nada
	ld bc,00060h		;8a30
	call 00056h		;8a33   ; BIOS FILVRM - Fills VRAM with value
	push hl			;8a36
	ld de,(0e823h)		;8a37   ; de la forma a su color, en la VRAM
	add hl,de			;8a3b
	ld bc,00060h		;8a3c
	xor a			;8a3f   ; nada
	call 00056h		;8a40   ; BIOS FILVRM - Fills VRAM with value
	pop hl			;8a43
	pop bc			;8a44
	ld de,00100h		;8a45   ; una fila mas abajo
	add hl,de			;8a48
	djnz borra_el_texto_p1		;8a49
	ret			;8a4b
borra_los_mensajes:		; cinco filas
	ld hl,(0f3cbh)		;8a4c   ; la tabla de los dibujos de los caracteres
	ld de,01210h		;8a4f   ; fila 18, punto 16
	add hl,de			;8a52
	ld b,005h		;8a53   ; 5 veces
borra_los_mensajes_p1:
	push bc			;8a55
	xor a			;8a56   ; nada
	ld bc,000e0h		;8a57
	call 00056h		;8a5a   ; BIOS FILVRM - Fills VRAM with value
	pop bc			;8a5d
	ld de,00100h		;8a5e   ; una fila mas abajo
	add hl,de			;8a61
	djnz borra_los_mensajes_p1		;8a62
	ret			;8a64
techo_en_punta:		; las rayas del techo
	ld de,00198h		;8a65   ; fila 1, punto 152
	ld hl,(0f3cbh)		;8a68   ; la tabla de los dibujos de los caracteres
	add hl,de			;8a6b
	ld b,004h		;8a6c   ; 4 veces
techo_en_punta_p1:
	push bc			;8a6e
	push hl			;8a6f
	ex de,hl			;8a70
	ld hl,088a2h		;8a71
	ld bc,00008h		;8a74
	call 0005ch		;8a77   ; BIOS LDIRVM - Block transfers to VRAM from memory
	pop hl			;8a7a
	pop bc			;8a7b
	ld de,00108h		;8a7c   ; una fila mas abajo y un caracter a la derecha
	add hl,de			;8a7f
	djnz techo_en_punta_p1		;8a80
	ex de,hl			;8a82
	ld hl,088bah		;8a83
	ld bc,00004h		;8a86
	call 0005ch		;8a89   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld de,001e0h		;8a8c   ; fila 1, punto 224
	ld hl,(0f3cbh)		;8a8f   ; la tabla de los dibujos de los caracteres
	add hl,de			;8a92
	ld b,004h		;8a93   ; 4 veces
techo_en_punta_p2:
	push bc			;8a95
	push hl			;8a96
	ex de,hl			;8a97
	ld hl,0889ah		;8a98   ; mascaras de la vista
	ld bc,00008h		;8a9b
	call 0005ch		;8a9e   ; BIOS LDIRVM - Block transfers to VRAM from memory
	pop hl			;8aa1
	pop bc			;8aa2
	ld de,000f8h		;8aa3   ; una fila mas abajo y un caracter a la izquierda
	add hl,de			;8aa6
	djnz techo_en_punta_p2		;8aa7
	ex de,hl			;8aa9
	ld hl,088c2h		;8aaa
	ld bc,00004h		;8aad
	call 0005ch		;8ab0   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ret			;8ab3
rayas_del_techo:
	ld d,098h		;8ab4
	ld e,00fh		;8ab6
	ld c,0e0h		;8ab8
	call raya_horizontal		;8aba   ; una raya, en la linea E
	ld d,098h		;8abd
	ld e,01fh		;8abf
	ld c,0e0h		;8ac1
	call raya_horizontal		;8ac3   ; una raya, en la linea E
	ld d,0a8h		;8ac6
	ld e,027h		;8ac8
	ld c,0d0h		;8aca
	call raya_horizontal		;8acc   ; una raya, en la linea E
	ld d,0b0h		;8acf
	ld e,02bh		;8ad1
	ld c,0cfh		;8ad3
	call raya_horizontal		;8ad5   ; una raya, en la linea E
	ret			;8ad8
suelo_en_punta:		; las rayas del suelo
	ld de,00a98h		;8ad9   ; fila 10, punto 152
	ld hl,(0f3cbh)		;8adc   ; la tabla de los dibujos de los caracteres
	add hl,de			;8adf
	ld b,004h		;8ae0   ; 4 veces
suelo_en_punta_p1:
	push bc			;8ae2
	push hl			;8ae3
	ex de,hl			;8ae4
	ld hl,0889ah		;8ae5   ; mascaras de la vista
	ld bc,00008h		;8ae8
	call 0005ch		;8aeb   ; BIOS LDIRVM - Block transfers to VRAM from memory
	pop hl			;8aee
	pop bc			;8aef
	ld de,000f8h		;8af0
	or a			;8af3   ; sin acarreo, para restar
	sbc hl,de		;8af4
	djnz suelo_en_punta_p1		;8af6
	ex de,hl			;8af8
	ld hl,088aah		;8af9
	ld bc,00008h		;8afc
	call 0005ch		;8aff   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld de,00ae0h		;8b02   ; fila 10, punto 224
	ld hl,(0f3cbh)		;8b05   ; la tabla de los dibujos de los caracteres
	add hl,de			;8b08
	ld b,004h		;8b09   ; 4 veces
suelo_en_punta_p2:
	push bc			;8b0b
	push hl			;8b0c
	ex de,hl			;8b0d
	ld hl,088a2h		;8b0e
	ld bc,00008h		;8b11
	call 0005ch		;8b14   ; BIOS LDIRVM - Block transfers to VRAM from memory
	pop hl			;8b17
	pop bc			;8b18
	ld de,00108h		;8b19
	or a			;8b1c   ; sin acarreo, para restar
	sbc hl,de		;8b1d
	djnz suelo_en_punta_p2		;8b1f
	ex de,hl			;8b21
	ld hl,088b2h		;8b22
	ld bc,00008h		;8b25
	call 0005ch		;8b28   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ret			;8b2b
rayas_del_suelo:
	ld d,098h		;8b2c
	ld e,050h		;8b2e
	ld c,0e0h		;8b30
	call raya_horizontal		;8b32   ; una raya, en la linea E
	ld d,098h		;8b35
	ld e,040h		;8b37
	ld c,0e0h		;8b39
	call raya_horizontal		;8b3b   ; una raya, en la linea E
	ld d,0a8h		;8b3e
	ld e,038h		;8b40
	ld c,0d0h		;8b42
	call raya_horizontal		;8b44   ; una raya, en la linea E
	ld d,0b0h		;8b47
	ld e,034h		;8b49
	ld c,0cfh		;8b4b
	call raya_horizontal		;8b4d   ; una raya, en la linea E
	ret			;8b50
dibuja_lo_que_ve:		; techo, suelo y muros
	call borra_la_vista		;8b51   ; limpia el dibujo y el texto
	ld a,(0e830h)		;8b54   ; el piso: 0 la ciudad, 1 a 5 bajo tierra, 6 los colores, 7 la torre
	cp 007h		;8b57
	jr z,dibuja_lo_que_ve_p1		;8b59
	call techo_en_punta		;8b5b   ; las rayas del techo
	call suelo_en_punta		;8b5e   ; las rayas del suelo
dibuja_lo_que_ve_p1:
	call mira_alrededor		;8b61
	call dibuja_los_muros		;8b64
	ld a,(0e830h)		;8b67   ; el piso: 0 la ciudad, 1 a 5 bajo tierra, 6 los colores, 7 la torre
	cp 007h		;8b6a
	jr z,dibuja_lo_que_ve_p2		;8b6c
	call rayas_del_suelo		;8b6e
	call rayas_del_techo		;8b71
dibuja_lo_que_ve_p2:
	ld hl,(0f3c9h)		;8b74   ; la tabla de los colores
	ld de,00098h		;8b77
	add hl,de			;8b7a
	ld a,041h		;8b7b
	call 0004dh		;8b7d   ; BIOS WRTVRM - Writes data in VRAM
	ld de,00048h		;8b80
	add hl,de			;8b83
	ld a,041h		;8b84
	call 0004dh		;8b86   ; BIOS WRTVRM - Writes data in VRAM
	ret			;8b89
mira_alrededor:
	call deja_en_su_sitio		;8b8a   ; el mapa da la vuelta: de un borde se pasa al otro
	call lee_la_casilla		;8b8d   ; que hay aqui y quien espera
	call mira_cuatro_casillas		;8b90   ; adelante, y los lados de cada una
	ret			;8b93
deja_en_su_sitio:		; el mapa da la vuelta: de un borde se pasa al otro
	ld a,(0e82eh)		;8b94   ; la X
	and 00fh		;8b97
	ld (0e82eh),a		;8b99   ; la X
	ld b,a			;8b9c
	ld a,(0e82fh)		;8b9d   ; la Y
	and 00fh		;8ba0
	ld (0e82fh),a		;8ba2   ; la Y
	rrca			;8ba5
	rrca			;8ba6
	rrca			;8ba7
	rrca			;8ba8
	or b			;8ba9
	ld (0e82bh),a		;8baa   ; la casilla: Y por dieciseis, mas X
	ld a,(0e830h)		;8bad   ; el piso: 0 la ciudad, 1 a 5 bajo tierra, 6 los colores, 7 la torre
	and 007h		;8bb0
	ld (0e830h),a		;8bb2   ; el piso: 0 la ciudad, 1 a 5 bajo tierra, 6 los colores, 7 la torre
	ld a,(0e831h)		;8bb5   ; hacia donde mira: norte, este, sur, oeste
	and 003h		;8bb8
	ld (0e831h),a		;8bba   ; hacia donde mira: norte, este, sur, oeste
	ld b,a			;8bbd
	ld a,003h		;8bbe
	sub b			;8bc0
	ld (0e826h),a		;8bc1   ; que dos bits son los de enfrente
	inc a			;8bc4
	and 003h		;8bc5
	ld (0e829h),a		;8bc7   ; los de la izquierda
	dec a			;8bca
	dec a			;8bcb
	and 003h		;8bcc
	ld (0e827h),a		;8bce   ; los de la derecha
	dec a			;8bd1
	and 003h		;8bd2
	ld (0e828h),a		;8bd4   ; los de detras
	ret			;8bd7
lee_la_casilla:		; que hay aqui y quien espera
	ld hl,0b000h		;8bd8
	ld a,(0e82bh)		;8bdb   ; la casilla: Y por dieciseis, mas X
	ld e,a			;8bde
	ld a,(0e830h)		;8bdf   ; el piso: 0 la ciudad, 1 a 5 bajo tierra, 6 los colores, 7 la torre
	ld d,a			;8be2
	add hl,de			;8be3
	ld (0e82ch),hl		;8be4   ; donde esta en el mapa
	ld de,03000h		;8be7   ; de la ROM a la copia de la RAM
	add hl,de			;8bea
	ld a,(hl)			;8beb
	push af			;8bec
	and 00fh		;8bed
	ld (0e833h),a		;8bef   ; que casilla es
	pop af			;8bf2
	and 0f0h		;8bf3
	rrca			;8bf5
	rrca			;8bf6
	rrca			;8bf7
	rrca			;8bf8
	ld (0e832h),a		;8bf9   ; quien espera en esta casilla
	ret			;8bfc
mira_cuatro_casillas:		; adelante, y los lados de cada una
	ld ix,0e80ah		;8bfd   ; los cuatro muros de enfrente
	ld hl,(0e82ch)		;8c01   ; donde esta en el mapa
	ld b,004h		;8c04
una_casilla_mas_alla:
	push bc			;8c06
	ld a,(0e826h)		;8c07   ; que dos bits son los de enfrente
	ld (0e82ah),a		;8c0a   ; los que se miran ahora
	call muro_de_ese_lado		;8c0d   ; dos bits
	ld (ix+000h),a		;8c10   ; su nombre
	ld a,(0e827h)		;8c13   ; los de la derecha
	ld (0e82ah),a		;8c16   ; los que se miran ahora
	call muro_de_ese_lado		;8c19   ; dos bits
	ld (ix+004h),a		;8c1c
	ld a,(0e829h)		;8c1f   ; los de la izquierda
	ld (0e82ah),a		;8c22   ; los que se miran ahora
	call muro_de_ese_lado		;8c25   ; dos bits
	ld (ix+008h),a		;8c28
	push hl			;8c2b
	call da_un_paso_a_un_lado		;8c2c
	ld a,(0e826h)		;8c2f   ; que dos bits son los de enfrente
	ld (0e82ah),a		;8c32   ; los que se miran ahora
	call muro_de_ese_lado		;8c35   ; dos bits
	ld (ix+00ch),a		;8c38   ; su vida
	pop hl			;8c3b
	push hl			;8c3c
	call da_un_paso_al_otro_lado		;8c3d
	call muro_de_ese_lado		;8c40   ; dos bits
	ld (ix+010h),a		;8c43   ; su arma; FFh, es el genio
	pop hl			;8c46
	call da_un_paso_adelante		;8c47
	inc ix		;8c4a
	pop bc			;8c4c
	djnz una_casilla_mas_alla		;8c4d
	ld a,(0e80ah)		;8c4f   ; los cuatro muros de enfrente
	ld (0e835h),a		;8c52   ; lo que tiene delante: 0 nada, 1 puerta secreta, 2 muro, 3 puerta
	ld c,000h		;8c55
	ld hl,(0e82ch)		;8c57   ; donde esta en el mapa
	ld a,(0e828h)		;8c5a   ; los de detras
	ld (0e82ah),a		;8c5d   ; los que se miran ahora
	call muro_de_ese_lado		;8c60   ; dos bits
	cp 001h		;8c63
	jr nz,hay_puerta_secreta		;8c65
	ld c,001h		;8c67
hay_puerta_secreta:
	ld a,(0e80ah)		;8c69   ; los cuatro muros de enfrente
	cp 001h		;8c6c
	jr nz,hay_puerta_secreta_p1		;8c6e
	ld c,001h		;8c70
hay_puerta_secreta_p1:
	ld a,(0e80eh)		;8c72   ; los cuatro muros de la derecha
	cp 001h		;8c75
	jr nz,hay_puerta_secreta_p2		;8c77
	ld c,001h		;8c79
hay_puerta_secreta_p2:
	ld a,(0e812h)		;8c7b   ; los cuatro muros de la izquierda
	cp 001h		;8c7e
	jr nz,hay_puerta_secreta_p3		;8c80
	ld c,001h		;8c82
hay_puerta_secreta_p3:
	ld a,c			;8c84
	ld (0e834h),a		;8c85   ; 1, hay una puerta secreta al lado
	ret			;8c88
muro_de_ese_lado:		; dos bits
	ld a,(0e82ah)		;8c89   ; los que se miran ahora
	ld b,a			;8c8c
	inc b			;8c8d
	ld a,(hl)			;8c8e
muro_de_ese_lado_p1:
	dec b			;8c8f
	jr z,muro_de_ese_lado_p2		;8c90
	rrca			;8c92
	rrca			;8c93
	jr muro_de_ese_lado_p1		;8c94
muro_de_ese_lado_p2:
	and 003h		;8c96
	ret			;8c98
da_un_paso_a_un_lado:
	push hl			;8c99
	ld hl,08cb8h		;8c9a
	jr da_un_paso_adelante_p1		;8c9d
da_un_paso_al_otro_lado:
	push hl			;8c9f
	ld hl,08cbch		;8ca0
	jr da_un_paso_adelante_p1		;8ca3
da_un_paso_adelante:
	push hl			;8ca5
	ld hl,08cb6h		;8ca6   ; casilla de al lado
da_un_paso_adelante_p1:
	ld a,(0e831h)		;8ca9   ; hacia donde mira: norte, este, sur, oeste
	add a,a			;8cac   ; por 2
	ld e,a			;8cad
	ld d,000h		;8cae
	add hl,de			;8cb0
	ld e,(hl)			;8cb1
	inc hl			;8cb2
	ld d,(hl)			;8cb3
	ex de,hl			;8cb4
	jp (hl)			;8cb5

; ----------------------------------------------------------------------
; DATOS casilla_de_al_lado: Segun hacia donde se mira
;   0x8cb6..0x8cc4  (14 bytes)
DATA_casilla_de_al_lado:
	defb 0c4h,08ch,0cah,08ch,0d8h,08ch,0deh,08ch,0c4h,08ch,0cah,08ch,0d8h,08ch	; 8cb6  ..............

; ======================================================================
; CODIGO 0x8cc4..0x8ddf  (283 bytes)
; ======================================================================


una_al_norte:
	pop hl			;8cc4
	ld a,l			;8cc5
	sub 010h		;8cc6
	ld l,a			;8cc8
	ret			;8cc9
una_al_este:
	pop hl			;8cca
	ld a,l			;8ccb
	inc a			;8ccc   ; una columna mas
	and 00fh		;8ccd   ; sin salir de la fila: da la vuelta
	push af			;8ccf
	ld a,l			;8cd0
	and 0f0h		;8cd1
	ld l,a			;8cd3
	pop af			;8cd4
	or l			;8cd5
	ld l,a			;8cd6
	ret			;8cd7
una_al_sur:
	pop hl			;8cd8
	ld a,l			;8cd9
	add a,010h		;8cda
	ld l,a			;8cdc
	ret			;8cdd
una_al_oeste:
	pop hl			;8cde
	ld a,l			;8cdf
	dec a			;8ce0   ; una columna menos
	and 00fh		;8ce1   ; sin salir de la fila: da la vuelta
	push af			;8ce3
	ld a,l			;8ce4
	and 0f0h		;8ce5
	ld l,a			;8ce7
	pop af			;8ce8
	or l			;8ce9
	ld l,a			;8cea
	ret			;8ceb
dibuja_los_muros:
	call lado_derecho		;8cec
	call lado_izquierdo		;8cef
	call enfrente		;8cf2
	ret			;8cf5
lado_derecho:
	call muro_derecho_1		;8cf6
	ret nz			;8cf9   ; si habia muro, ya esta
	call hueco_derecho_1		;8cfa
	ret nz			;8cfd
	call hueco_derecho_1_lejos		;8cfe
	ret			;8d01
lado_izquierdo:
	call muro_izquierdo_1		;8d02
	ret nz			;8d05   ; si habia muro, ya esta
	call hueco_izquierdo_1		;8d06
	ret nz			;8d09
	call hueco_izquierdo_1_lejos		;8d0a
	ret			;8d0d
enfrente:
	ld a,(0e80ah)		;8d0e   ; los cuatro muros de enfrente
	or a			;8d11
	jr z,si_enfrente_esta_abierto		;8d12
	call muro_pegado		;8d14
	ret			;8d17
si_enfrente_esta_abierto:
	call segundo_a_la_derecha		;8d18
	call segundo_a_la_izquierda		;8d1b
	call segundo_enfrente		;8d1e
	ret			;8d21
segundo_a_la_derecha:
	call muro_derecho_2		;8d22
	ret nz			;8d25   ; si habia muro, ya esta
	call hueco_derecho_2		;8d26
	ret nz			;8d29
	call hueco_derecho_2_lejos		;8d2a
	ret			;8d2d
segundo_a_la_izquierda:
	call muro_izquierdo_2		;8d2e
	ret nz			;8d31   ; si habia muro, ya esta
	call hueco_izquierdo_2		;8d32
	ret nz			;8d35
	call hueco_izquierdo_2_lejos		;8d36
	ret			;8d39
segundo_enfrente:
	ld a,(0e80bh)		;8d3a   ; los cuatro muros de enfrente
	or a			;8d3d
	jr z,si_el_segundo_esta_abierto		;8d3e
	call muro_a_dos_pasos		;8d40   ; con lo que haya detras
	ret			;8d43
si_el_segundo_esta_abierto:
	call tercero_a_la_derecha		;8d44
	call tercero_a_la_izquierda		;8d47
	call tercero_enfrente		;8d4a
	ret			;8d4d
tercero_a_la_derecha:
	call muro_derecho_3		;8d4e
	ret nz			;8d51   ; si habia muro, ya esta
	call hueco_derecho_3		;8d52
	ret nz			;8d55
	call hueco_derecho_3_lejos		;8d56
	ret			;8d59
tercero_a_la_izquierda:
	call muro_izquierdo_3		;8d5a
	ret nz			;8d5d   ; si habia muro, ya esta
	call hueco_izquierdo_3		;8d5e
	ret nz			;8d61
	call hueco_izquierdo_3_lejos		;8d62
	ret			;8d65
tercero_enfrente:
	ld a,(0e80ch)		;8d66   ; los cuatro muros de enfrente
	or a			;8d69
	jr z,tercero_enfrente_p1		;8d6a
	call muro_a_tres_pasos		;8d6c   ; con lo que haya detras
	ret			;8d6f
tercero_enfrente_p1:
	call cuarto_a_la_derecha		;8d70
	call cuarto_a_la_izquierda		;8d73
	call muro_al_fondo		;8d76
	ret			;8d79
cuarto_a_la_derecha:
	call muro_derecho_4		;8d7a
	ret nz			;8d7d
	call hueco_derecho_4		;8d7e
	ret			;8d81
cuarto_a_la_izquierda:
	call muro_izquierdo_4		;8d82
	ret nz			;8d85
	call hueco_izquierdo_4		;8d86
	ret			;8d89
muro_pegado:
	call color_de_frente		;8d8a   ; segun sea muro, puerta secreta o puerta
	ld de,00208h		;8d8d
	ld bc,00608h		;8d90
	ld a,054h		;8d93
	call pinta_un_muro		;8d95   ; C columnas por B filas
	ld de,00808h		;8d98
	ld bc,00208h		;8d9b
	ld a,014h		;8d9e
	call pinta_la_parte_de_abajo		;8da0   ; las otras dos filas
	ld a,(0e80ah)		;8da3   ; los cuatro muros de enfrente
	cp 003h		;8da6   ; una puerta: con su adorno
	jr nz,muro_pegado_p1		;8da8
	ld a,(0ec8ch)		;8daa   ; los pasos que le quedan al alma fuera del cuerpo
	or a			;8dad
	jr nz,muro_pegado_p1		;8dae
	ld hl,(0f3c7h)		;8db0   ; la tabla de los nombres
	ld de,000b5h		;8db3
	add hl,de			;8db6
	ld a,e			;8db7
	call 0004dh		;8db8   ; BIOS WRTVRM - Writes data in VRAM
	call esquina_de_la_vista		;8dbb   ; HL, donde empieza el dibujo en tres dimensiones
	ld de,00510h		;8dbe   ; fila 5, punto 16
	add hl,de			;8dc1
	push hl			;8dc2
	ex de,hl			;8dc3
	ld hl,08ddfh		;8dc4   ; pomo
	ld bc,00008h		;8dc7
	call 0005ch		;8dca   ; BIOS LDIRVM - Block transfers to VRAM from memory
	pop hl			;8dcd
	ld de,(0e823h)		;8dce   ; de la forma a su color, en la VRAM
	add hl,de			;8dd2
	ld a,(0e839h)		;8dd3   ; el color de las puertas
	ld bc,00008h		;8dd6
	call 00056h		;8dd9   ; BIOS FILVRM - Fills VRAM with value
muro_pegado_p1:
	jp dibujado		;8ddc   ; ya esta: no hace falta mirar mas lejos

; ----------------------------------------------------------------------
; DATOS pomo: De las puertas
;   0x8ddf..0x8de7  (8 bytes)
DATA_pomo:
	defb 000h,000h,03ch,03ch,03ch,03ch,000h,000h	; 8ddf  ..<<<<..

; ======================================================================
; CODIGO 0x8de7..0x8fbe  (471 bytes)
; ======================================================================


pinta_un_muro:		; C columnas por B filas
	call raya_de_arriba_del_muro		;8de7
	ld d,000h		;8dea
	call numera_el_muro		;8dec   ; los numeros de caracter, para pintarlo
	ret			;8def
raya_de_arriba_del_muro:
	push af			;8df0
	push bc			;8df1
	ld a,c			;8df2
	ld (0e81eh),a		;8df3   ; cuantas columnas
	call esquina_de_la_vista		;8df6   ; HL, donde empieza el dibujo en tres dimensiones
	add hl,de			;8df9
	call un_caracter_lleno		;8dfa   ; ocho lineas del color del muro
	pop bc			;8dfd
	pop af			;8dfe
	ld hl,(0f3c7h)		;8dff   ; la tabla de los nombres
	ld e,a			;8e02
	ret			;8e03
numera_el_muro:		; los numeros de caracter, para pintarlo
	add hl,de			;8e04
numera_el_muro_p1:
	push hl			;8e05
	push af			;8e06
	ld a,(0e81eh)		;8e07   ; cuantas columnas
	ld c,a			;8e0a
	pop af			;8e0b
numera_el_muro_p2:
	push af			;8e0c
	call 0004dh		;8e0d   ; BIOS WRTVRM - Writes data in VRAM
	pop af			;8e10
	inc hl			;8e11
	dec c			;8e12
	jr nz,numera_el_muro_p2		;8e13
	pop hl			;8e15
	ld de,00020h		;8e16   ; un renglon de la pantalla
	add hl,de			;8e19
	djnz numera_el_muro_p1		;8e1a
	ret			;8e1c
pinta_la_parte_de_abajo:		; las otras dos filas
	call raya_de_arriba_del_muro		;8e1d
	ld d,001h		;8e20
	call numera_el_muro		;8e22   ; los numeros de caracter, para pintarlo
	ret			;8e25
muro_a_dos_pasos:
	call color_de_frente		;8e26   ; segun sea muro, puerta secreta o puerta
	ld de,00418h		;8e29
	ld bc,00404h		;8e2c
	ld a,096h		;8e2f
	call pinta_un_muro		;8e31   ; C columnas por B filas
	jp dibujado		;8e34   ; ya esta: no hace falta mirar mas lejos
muro_a_tres_pasos:
	call color_de_frente		;8e37   ; segun sea muro, puerta secreta o puerta
	ld de,00520h		;8e3a
	ld bc,00202h		;8e3d
	ld a,0b7h		;8e40
	call pinta_un_muro		;8e42   ; C columnas por B filas
	jp dibujado		;8e45   ; ya esta: no hace falta mirar mas lejos
muro_al_fondo:
	ld a,(0e80dh)		;8e48   ; los cuatro muros de enfrente
	or a			;8e4b
	ret z			;8e4c
	call color_de_frente		;8e4d   ; segun sea muro, puerta secreta o puerta
	call esquina_de_la_vista		;8e50   ; HL, donde empieza el dibujo en tres dimensiones
	ld a,(0e815h)		;8e53   ; los cuatro muros de la izquierda
	or a			;8e56
	jr nz,muro_al_fondo_p1		;8e57
	ld a,(0e81dh)		;8e59   ; lo que hay detras de los huecos de la izquierda
	or a			;8e5c
	jr z,muro_al_fondo_p2		;8e5d
muro_al_fondo_p1:
	ld de,00524h		;8e5f
	call pinta_un_pico		;8e62   ; la punta donde se juntan dos muros
	ld de,00620h		;8e65
	call pinta_un_pico		;8e68   ; la punta donde se juntan dos muros
	jr muro_al_fondo_p3		;8e6b
muro_al_fondo_p2:
	push hl			;8e6d
	ld de,00524h		;8e6e   ; fila 5, punto 36
	add hl,de			;8e71
	ld a,00fh		;8e72
	call mezcla_un_trozo		;8e74   ; medio caracter, sin borrar el otro medio
	ld de,000fch		;8e77   ; la otra mitad, una fila mas abajo
	add hl,de			;8e7a
	ld a,00fh		;8e7b
	call mezcla_un_trozo		;8e7d   ; medio caracter, sin borrar el otro medio
	pop hl			;8e80
muro_al_fondo_p3:
	ld a,(0e811h)		;8e81   ; los cuatro muros de la derecha
	or a			;8e84
	jr nz,muro_al_fondo_p4		;8e85
	ld a,(0e819h)		;8e87   ; lo que hay detras de los huecos de la derecha
	or a			;8e8a
	jr z,muro_al_fondo_p5		;8e8b
muro_al_fondo_p4:
	ld de,0052ch		;8e8d
	call pinta_un_pico		;8e90   ; la punta donde se juntan dos muros
	ld de,00628h		;8e93
	call pinta_un_pico		;8e96   ; la punta donde se juntan dos muros
	jr muro_al_fondo_p6		;8e99
muro_al_fondo_p5:
	ld de,0052ch		;8e9b   ; fila 5, punto 44
	add hl,de			;8e9e
	ld a,0f0h		;8e9f
	call mezcla_un_trozo		;8ea1   ; medio caracter, sin borrar el otro medio
	ld de,000fch		;8ea4   ; la otra mitad, una fila mas abajo
	add hl,de			;8ea7
	ld a,0f0h		;8ea8
	call mezcla_un_trozo		;8eaa   ; medio caracter, sin borrar el otro medio
muro_al_fondo_p6:
	jp dibujado		;8ead   ; ya esta: no hace falta mirar mas lejos
mezcla_un_trozo:		; medio caracter, sin borrar el otro medio
	push hl			;8eb0
	ld (0e820h),a		;8eb1   ; cuantos puntos, o lo que se mezcla
	ld b,004h		;8eb4
mezcla_un_trozo_p1:
	call 0004ah		;8eb6   ; BIOS RDVRM - Reads the content of VRAM
	ld e,a			;8eb9
	ld a,(0e820h)		;8eba   ; cuantos puntos, o lo que se mezcla
	or e			;8ebd
	call 0004dh		;8ebe   ; BIOS WRTVRM - Writes data in VRAM
	push hl			;8ec1
	ld de,(0e823h)		;8ec2   ; de la forma a su color, en la VRAM
	add hl,de			;8ec6
	call 0004ah		;8ec7   ; BIOS RDVRM - Reads the content of VRAM
	and 00fh		;8eca
	ld e,a			;8ecc
	ld a,(0e81fh)		;8ecd   ; de que color
	or e			;8ed0
	call 0004dh		;8ed1   ; BIOS WRTVRM - Writes data in VRAM
	pop hl			;8ed4
	inc hl			;8ed5
	djnz mezcla_un_trozo_p1		;8ed6
	pop hl			;8ed8
	ret			;8ed9
pinta_un_pico:		; la punta donde se juntan dos muros
	push hl			;8eda
	add hl,de			;8edb
	ld de,(0e823h)		;8edc   ; de la forma a su color, en la VRAM
	add hl,de			;8ee0
	ld b,004h		;8ee1
	ld a,(0e81fh)		;8ee3   ; de que color
	and 0f0h		;8ee6
	rrca			;8ee8
	rrca			;8ee9
	rrca			;8eea
	rrca			;8eeb
pinta_un_pico_p1:
	push af			;8eec
	call 0004ah		;8eed   ; BIOS RDVRM - Reads the content of VRAM
	and 0f0h		;8ef0
	ld c,a			;8ef2
	pop af			;8ef3
	or c			;8ef4
	call 0004dh		;8ef5   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;8ef8
	djnz pinta_un_pico_p1		;8ef9
	pop hl			;8efb
	ret			;8efc
muro_derecho_1:
	ld a,(0e80eh)		;8efd   ; los cuatro muros de la derecha
	or a			;8f00
	ret z			;8f01
	call color_de_lado		;8f02   ; segun sea muro, puerta secreta o puerta
	call esquina_de_la_vista		;8f05   ; HL, donde empieza el dibujo en tres dimensiones
	ld de,00148h		;8f08   ; fila 1, punto 72
	add hl,de			;8f0b
	call cuesta_derecha_arriba		;8f0c   ; un caracter en cuesta
	ld de,00700h		;8f0f   ; siete filas mas abajo
	add hl,de			;8f12
	call un_caracter_lleno		;8f13   ; ocho lineas del color del muro
	call una_fila_mas_abajo		;8f16   ; HL, una fila mas abajo
	call un_caracter_lleno		;8f19   ; ocho lineas del color del muro
	call una_fila_mas_abajo		;8f1c   ; HL, una fila mas abajo
	call cuesta_derecha_abajo		;8f1f   ; un caracter en cuesta
	ld de,00248h		;8f22
	ld bc,00601h		;8f25
	ld a,05ch		;8f28
	call pinta_un_muro		;8f2a   ; C columnas por B filas
	jp dibujado		;8f2d   ; ya esta: no hace falta mirar mas lejos
muro_derecho_2:
	ld a,(0e80fh)		;8f30   ; los cuatro muros de la derecha
	or a			;8f33
	ret z			;8f34
	call color_de_lado		;8f35   ; segun sea muro, puerta secreta o puerta
	call esquina_de_la_vista		;8f38   ; HL, donde empieza el dibujo en tres dimensiones
	ld de,00240h		;8f3b   ; fila 2, punto 64
	add hl,de			;8f3e
	call cuesta_derecha_arriba		;8f3f   ; un caracter en cuesta
	ld de,000f8h		;8f42   ; una fila mas abajo y un caracter a la izquierda
	add hl,de			;8f45
	call cuesta_derecha_arriba		;8f46   ; un caracter en cuesta
	ld de,00008h		;8f49   ; un caracter a la derecha
	add hl,de			;8f4c
	call un_caracter_lleno		;8f4d   ; ocho lineas del color del muro
	ld de,004f8h		;8f50   ; fila 4, punto 248
	add hl,de			;8f53
	call cuesta_derecha_abajo		;8f54   ; un caracter en cuesta
	ld de,00008h		;8f57   ; un caracter a la derecha
	add hl,de			;8f5a
	call un_caracter_lleno		;8f5b   ; ocho lineas del color del muro
	ld de,00100h		;8f5e   ; una fila mas abajo
	add hl,de			;8f61
	call cuesta_derecha_abajo		;8f62   ; un caracter en cuesta
	ld de,00438h		;8f65
	ld bc,00402h		;8f68
	ld a,09ah		;8f6b
	call pinta_un_muro		;8f6d   ; C columnas por B filas
	jp dibujado		;8f70   ; ya esta: no hace falta mirar mas lejos
muro_derecho_3:
	ld a,(0e810h)		;8f73   ; los cuatro muros de la derecha
	or a			;8f76
	ret z			;8f77
	call color_de_lado		;8f78   ; segun sea muro, puerta secreta o puerta
	call esquina_de_la_vista		;8f7b   ; HL, donde empieza el dibujo en tres dimensiones
	ld de,00430h		;8f7e   ; fila 4, punto 48
	add hl,de			;8f81
	call cuesta_derecha_arriba		;8f82   ; un caracter en cuesta
	ld de,00300h		;8f85   ; tres filas mas abajo
	add hl,de			;8f88
	call cuesta_derecha_abajo		;8f89   ; un caracter en cuesta
	ld de,00530h		;8f8c
	ld bc,00201h		;8f8f
	ld a,0b9h		;8f92
	call pinta_un_muro		;8f94   ; C columnas por B filas
	jp dibujado		;8f97   ; ya esta: no hace falta mirar mas lejos
muro_derecho_4:
	ld a,(0e811h)		;8f9a   ; los cuatro muros de la derecha
	or a			;8f9d
	ret z			;8f9e
	call color_de_lado		;8f9f   ; segun sea muro, puerta secreta o puerta
	call esquina_de_la_vista		;8fa2   ; HL, donde empieza el dibujo en tres dimensiones
	push hl			;8fa5
	ld de,00528h		;8fa6   ; fila 5, punto 40
	add hl,de			;8fa9
	ld de,08fbeh		;8faa   ; pico del fondo A
	call pinta_el_pico		;8fad   ; la punta donde se juntan dos muros
	ld de,00104h		;8fb0   ; fila 1, punto 4
	add hl,de			;8fb3
	ld de,08fc2h		;8fb4
	call pinta_el_pico		;8fb7   ; la punta donde se juntan dos muros
	pop hl			;8fba
	jp hueco_derecho_4_trozo		;8fbb

; ----------------------------------------------------------------------
; DATOS pico_del_fondo_A: Para el ultimo muro
;   0x8fbe..0x8fc6  (8 bytes)
DATA_pico_del_fondo_A:
	defb 001h,003h,007h,00fh,00fh,007h,003h,001h	; 8fbe  ........

; ======================================================================
; CODIGO 0x8fc6..0x90a8  (226 bytes)
; ======================================================================


pinta_el_pico:		; la punta donde se juntan dos muros
	push hl			;8fc6
	ld b,004h		;8fc7   ; 4 veces
pinta_el_pico_p1:
	call 0004ah		;8fc9   ; BIOS RDVRM - Reads the content of VRAM
	ex de,hl			;8fcc
	or (hl)			;8fcd
	ex de,hl			;8fce
	call 0004dh		;8fcf   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;8fd2
	inc de			;8fd3
	djnz pinta_el_pico_p1		;8fd4
	pop hl			;8fd6
	push hl			;8fd7
	ld de,(0e823h)		;8fd8   ; de la forma a su color, en la VRAM
	add hl,de			;8fdc
	ld bc,00004h		;8fdd
	ld a,(0e81fh)		;8fe0   ; de que color
	call 00056h		;8fe3   ; BIOS FILVRM - Fills VRAM with value
	pop hl			;8fe6
	ret			;8fe7
muro_izquierdo_1:
	ld a,(0e812h)		;8fe8   ; los cuatro muros de la izquierda
	or a			;8feb
	ret z			;8fec
	call color_de_lado		;8fed   ; segun sea muro, puerta secreta o puerta
	call esquina_de_la_vista		;8ff0   ; HL, donde empieza el dibujo en tres dimensiones
	call una_fila_mas_abajo		;8ff3   ; HL, una fila mas abajo
	call cuesta_izquierda_arriba		;8ff6   ; un caracter en cuesta
	ld de,00700h		;8ff9   ; siete filas mas abajo
	add hl,de			;8ffc
	call un_caracter_lleno		;8ffd   ; ocho lineas del color del muro
	call una_fila_mas_abajo		;9000   ; HL, una fila mas abajo
	call un_caracter_lleno		;9003   ; ocho lineas del color del muro
	call una_fila_mas_abajo		;9006   ; HL, una fila mas abajo
	call cuesta_izquierda_abajo		;9009   ; un caracter en cuesta
	ld de,00200h		;900c
	ld bc,00601h		;900f
	ld a,053h		;9012
	call pinta_un_muro		;9014   ; C columnas por B filas
	jp dibujado		;9017   ; ya esta: no hace falta mirar mas lejos
muro_izquierdo_2:
	ld a,(0e813h)		;901a   ; los cuatro muros de la izquierda
	or a			;901d
	ret z			;901e
	call color_de_lado		;901f   ; segun sea muro, puerta secreta o puerta
	call esquina_de_la_vista		;9022   ; HL, donde empieza el dibujo en tres dimensiones
	ld de,00208h		;9025   ; fila 2, punto 8
	add hl,de			;9028
	call cuesta_izquierda_arriba		;9029   ; un caracter en cuesta
	ld de,00100h		;902c   ; una fila mas abajo
	add hl,de			;902f
	call un_caracter_lleno		;9030   ; ocho lineas del color del muro
	ld de,00008h		;9033   ; un caracter a la derecha
	add hl,de			;9036
	call cuesta_izquierda_arriba		;9037   ; un caracter en cuesta
	ld de,004f8h		;903a   ; fila 4, punto 248
	add hl,de			;903d
	call un_caracter_lleno		;903e   ; ocho lineas del color del muro
	ld de,00008h		;9041   ; un caracter a la derecha
	add hl,de			;9044
	call cuesta_izquierda_abajo		;9045   ; un caracter en cuesta
	ld de,000f8h		;9048   ; una fila mas abajo y un caracter a la izquierda
	add hl,de			;904b
	call cuesta_izquierda_abajo		;904c   ; un caracter en cuesta
	ld de,00408h		;904f
	ld bc,00402h		;9052
	ld a,094h		;9055
	call pinta_un_muro		;9057   ; C columnas por B filas
	jp dibujado		;905a   ; ya esta: no hace falta mirar mas lejos
muro_izquierdo_3:
	ld a,(0e814h)		;905d   ; los cuatro muros de la izquierda
	or a			;9060
	ret z			;9061
	call color_de_lado		;9062   ; segun sea muro, puerta secreta o puerta
	call esquina_de_la_vista		;9065   ; HL, donde empieza el dibujo en tres dimensiones
	ld de,00418h		;9068   ; fila 4, punto 24
	add hl,de			;906b
	call cuesta_izquierda_arriba		;906c   ; un caracter en cuesta
	ld de,00300h		;906f   ; tres filas mas abajo
	add hl,de			;9072
	call cuesta_izquierda_abajo		;9073   ; un caracter en cuesta
	ld de,00518h		;9076
	ld bc,00201h		;9079
	ld a,0b6h		;907c
	call pinta_un_muro		;907e   ; C columnas por B filas
	jp dibujado		;9081   ; ya esta: no hace falta mirar mas lejos
muro_izquierdo_4:
	ld a,(0e815h)		;9084   ; los cuatro muros de la izquierda
	or a			;9087
	ret z			;9088
	call color_de_lado		;9089   ; segun sea muro, puerta secreta o puerta
	call esquina_de_la_vista		;908c   ; HL, donde empieza el dibujo en tres dimensiones
	push hl			;908f
	ld de,00520h		;9090   ; fila 5, punto 32
	add hl,de			;9093
	ld de,090a8h		;9094   ; pico del fondo B
	call pinta_el_pico		;9097   ; la punta donde se juntan dos muros
	ld de,00104h		;909a   ; fila 1, punto 4
	add hl,de			;909d
	ld de,090ach		;909e
	call pinta_el_pico		;90a1   ; la punta donde se juntan dos muros
	pop hl			;90a4
	jp hueco_izquierdo_4_trozo		;90a5

; ----------------------------------------------------------------------
; DATOS pico_del_fondo_B: Para el ultimo muro
;   0x90a8..0x90b0  (8 bytes)
DATA_pico_del_fondo_B:
	defb 080h,0c0h,0e0h,0f0h,0f0h,0e0h,0c0h,080h	; 90a8  ........

; ======================================================================
; CODIGO 0x90b0..0x9292  (482 bytes)
; ======================================================================


hueco_derecho_1:
	ld a,(0e816h)		;90b0   ; lo que hay detras de los huecos de la derecha
	or a			;90b3
	ret z			;90b4
	call color_de_frente		;90b5   ; segun sea muro, puerta secreta o puerta
	call esquina_de_la_vista		;90b8   ; HL, donde empieza el dibujo en tres dimensiones
	ld de,00848h		;90bb   ; fila 8, punto 72
	add hl,de			;90be
	call un_caracter_lleno		;90bf   ; ocho lineas del color del muro
	call una_fila_mas_abajo		;90c2   ; HL, una fila mas abajo
	call un_caracter_lleno		;90c5   ; ocho lineas del color del muro
	ld de,00248h		;90c8
	ld bc,00601h		;90cb
	ld a,05ch		;90ce
	call pinta_un_muro		;90d0   ; C columnas por B filas
	jp dibujado		;90d3   ; ya esta: no hace falta mirar mas lejos
hueco_derecho_1_lejos:
	call hay_muro_derecho_2		;90d6
	ret z			;90d9
	call color_de_frente		;90da   ; segun sea muro, puerta secreta o puerta
	ld de,00448h		;90dd
	ld bc,00401h		;90e0
	ld a,09ch		;90e3
	call pinta_un_muro		;90e5   ; C columnas por B filas
	jp dibujado		;90e8   ; ya esta: no hace falta mirar mas lejos
hueco_derecho_2:
	call hay_muro_derecho_2		;90eb
	ret z			;90ee
	call color_de_frente		;90ef   ; segun sea muro, puerta secreta o puerta
	ld de,00438h		;90f2
	ld bc,00402h		;90f5
	ld a,09ah		;90f8
	call pinta_un_muro		;90fa   ; C columnas por B filas
	jp dibujado		;90fd   ; ya esta: no hace falta mirar mas lejos
hay_muro_derecho_2:
	ld a,(0e817h)		;9100   ; lo que hay detras de los huecos de la derecha
	or a			;9103
	ret			;9104
hueco_derecho_2_lejos:
	call hay_muro_derecho_3		;9105
	ret z			;9108
	call color_de_frente		;9109   ; segun sea muro, puerta secreta o puerta
	ld de,00538h		;910c
	ld bc,00201h		;910f
	ld a,0bah		;9112
	call pinta_un_muro		;9114   ; C columnas por B filas
	jp dibujado		;9117   ; ya esta: no hace falta mirar mas lejos
hueco_derecho_3:
	call hay_muro_derecho_3		;911a
	ret z			;911d
	call color_de_frente		;911e   ; segun sea muro, puerta secreta o puerta
	ld de,00530h		;9121
	ld bc,00201h		;9124
	ld a,0b9h		;9127
	call pinta_un_muro		;9129   ; C columnas por B filas
	jp dibujado		;912c   ; ya esta: no hace falta mirar mas lejos
hueco_derecho_3_p1:
	ret			;912f
hay_muro_derecho_3:
	ld a,(0e818h)		;9130   ; lo que hay detras de los huecos de la derecha
	or a			;9133
	ret			;9134
hueco_derecho_3_lejos:
	call hay_muro_derecho_4		;9135
	ret z			;9138
	call color_de_frente		;9139   ; segun sea muro, puerta secreta o puerta
	call esquina_de_la_vista		;913c   ; HL, donde empieza el dibujo en tres dimensiones
	ld de,00534h		;913f   ; fila 5, punto 52
	add hl,de			;9142
	ld a,0f0h		;9143
	call trozo_pequeno		;9145   ; medio caracter
	ld de,000fch		;9148   ; la otra mitad, una fila mas abajo
	add hl,de			;914b
	ld a,0f0h		;914c
	call trozo_pequeno		;914e   ; medio caracter
	jp dibujado		;9151   ; ya esta: no hace falta mirar mas lejos
trozo_pequeno:		; medio caracter
	push hl			;9154
	ld bc,00004h		;9155
	call 00056h		;9158   ; BIOS FILVRM - Fills VRAM with value
	pop hl			;915b
	push hl			;915c
	ld de,(0e823h)		;915d   ; de la forma a su color, en la VRAM
	add hl,de			;9161
	ld a,(0e81fh)		;9162   ; de que color
	ld bc,00004h		;9165
	call 00056h		;9168   ; BIOS FILVRM - Fills VRAM with value
	pop hl			;916b
	ret			;916c
hueco_derecho_4:
	call hay_muro_derecho_4		;916d
	ret z			;9170
	call color_de_frente		;9171   ; segun sea muro, puerta secreta o puerta
	call esquina_de_la_vista		;9174   ; HL, donde empieza el dibujo en tres dimensiones
hueco_derecho_4_trozo:
	ld de,0052ch		;9177   ; fila 5, punto 44
	add hl,de			;917a
	ld a,00fh		;917b
	call mezcla_un_trozo		;917d   ; medio caracter, sin borrar el otro medio
	ld de,000fch		;9180   ; la otra mitad, una fila mas abajo
	add hl,de			;9183
	ld a,00fh		;9184
	call mezcla_un_trozo		;9186   ; medio caracter, sin borrar el otro medio
	jp dibujado		;9189   ; ya esta: no hace falta mirar mas lejos
hay_muro_derecho_4:
	ld a,(0e819h)		;918c   ; lo que hay detras de los huecos de la derecha
	or a			;918f
	ret			;9190
hueco_izquierdo_1:
	ld a,(0e81ah)		;9191   ; lo que hay detras de los huecos de la izquierda
	or a			;9194
	ret z			;9195
	call color_de_frente		;9196   ; segun sea muro, puerta secreta o puerta
	call esquina_de_la_vista		;9199   ; HL, donde empieza el dibujo en tres dimensiones
	ld de,00800h		;919c   ; fila 8, punto 0
	add hl,de			;919f
	call un_caracter_lleno		;91a0   ; ocho lineas del color del muro
	call una_fila_mas_abajo		;91a3   ; HL, una fila mas abajo
	call un_caracter_lleno		;91a6   ; ocho lineas del color del muro
	ld de,00200h		;91a9
	ld bc,00601h		;91ac
	ld a,053h		;91af
	call pinta_un_muro		;91b1   ; C columnas por B filas
	jp dibujado		;91b4   ; ya esta: no hace falta mirar mas lejos
hueco_izquierdo_2:
	call hay_muro_izquierdo_2		;91b7
	ret z			;91ba
	call color_de_frente		;91bb   ; segun sea muro, puerta secreta o puerta
	ld de,00408h		;91be
	ld bc,00402h		;91c1
	ld a,094h		;91c4
	call pinta_un_muro		;91c6   ; C columnas por B filas
	jp dibujado		;91c9   ; ya esta: no hace falta mirar mas lejos
hueco_izquierdo_1_lejos:
	call hay_muro_izquierdo_2		;91cc
	ret z			;91cf
	call color_de_frente		;91d0   ; segun sea muro, puerta secreta o puerta
	ld de,00400h		;91d3
	ld bc,00401h		;91d6
	ld a,093h		;91d9
	call pinta_un_muro		;91db   ; C columnas por B filas
	ret			;91de
hay_muro_izquierdo_2:
	ld a,(0e81bh)		;91df   ; lo que hay detras de los huecos de la izquierda
	or a			;91e2
	ret			;91e3
hueco_izquierdo_3:
	call hay_muro_izquierdo_3		;91e4
	ret z			;91e7
	call color_de_frente		;91e8   ; segun sea muro, puerta secreta o puerta
	ld de,00518h		;91eb
	ld bc,00201h		;91ee
	ld a,0b6h		;91f1
	call pinta_un_muro		;91f3   ; C columnas por B filas
	jp dibujado		;91f6   ; ya esta: no hace falta mirar mas lejos
hueco_izquierdo_2_lejos:
	call hay_muro_izquierdo_3		;91f9
	ret z			;91fc
	call color_de_frente		;91fd   ; segun sea muro, puerta secreta o puerta
	ld de,00510h		;9200
	ld bc,00201h		;9203
	ld a,0b5h		;9206
	call pinta_un_muro		;9208   ; C columnas por B filas
	ret			;920b
hay_muro_izquierdo_3:
	ld a,(0e81ch)		;920c   ; lo que hay detras de los huecos de la izquierda
	or a			;920f
	ret			;9210
hueco_izquierdo_4:
	call hay_muro_izquierdo_4		;9211
	ret z			;9214
	call color_de_frente		;9215   ; segun sea muro, puerta secreta o puerta
	call esquina_de_la_vista		;9218   ; HL, donde empieza el dibujo en tres dimensiones
hueco_izquierdo_4_trozo:
	ld de,00524h		;921b   ; fila 5, punto 36
	add hl,de			;921e
	ld a,0f0h		;921f
	call mezcla_un_trozo		;9221   ; medio caracter, sin borrar el otro medio
	ld de,000fch		;9224   ; la otra mitad, una fila mas abajo
	add hl,de			;9227
	ld a,0f0h		;9228
	call mezcla_un_trozo		;922a   ; medio caracter, sin borrar el otro medio
	jp dibujado		;922d   ; ya esta: no hace falta mirar mas lejos
hueco_izquierdo_4_trozo_p1:
	ret			;9230
hueco_izquierdo_3_lejos:
	call hay_muro_izquierdo_4		;9231
	ret z			;9234
	call color_de_frente		;9235   ; segun sea muro, puerta secreta o puerta
	call esquina_de_la_vista		;9238   ; HL, donde empieza el dibujo en tres dimensiones
	ld de,0051ch		;923b   ; fila 5, punto 28
	add hl,de			;923e
	ld a,00fh		;923f
	call trozo_pequeno		;9241   ; medio caracter
	ld de,000fch		;9244   ; la otra mitad, una fila mas abajo
	add hl,de			;9247
	ld a,00fh		;9248
	call trozo_pequeno		;924a   ; medio caracter
	jp dibujado		;924d   ; ya esta: no hace falta mirar mas lejos
hay_muro_izquierdo_4:
	ld a,(0e81dh)		;9250   ; lo que hay detras de los huecos de la izquierda
	or a			;9253
	ret			;9254
una_fila_mas_abajo:		; HL, una fila mas abajo
	ld de,00100h		;9255   ; una fila mas abajo
	add hl,de			;9258
	ret			;9259
un_caracter_lleno:		; ocho lineas del color del muro
	push hl			;925a
	ld a,0ffh		;925b
	ld bc,00008h		;925d
	call 00056h		;9260   ; BIOS FILVRM - Fills VRAM with value
	pop hl			;9263
	push hl			;9264
	ld de,(0e823h)		;9265   ; de la forma a su color, en la VRAM
	add hl,de			;9269
	ld a,(0e81fh)		;926a   ; de que color
	ld bc,00008h		;926d
	call 00056h		;9270   ; BIOS FILVRM - Fills VRAM with value
	pop hl			;9273
	ret			;9274
cuesta_izquierda_arriba:		; un caracter en cuesta
	ld de,09292h		;9275   ; cuesta A
pinta_la_cuesta:
	push hl			;9278
	ex de,hl			;9279
	ld bc,00008h		;927a
	call 0005ch		;927d   ; BIOS LDIRVM - Block transfers to VRAM from memory
	pop hl			;9280
	push hl			;9281
	ld de,(0e823h)		;9282   ; de la forma a su color, en la VRAM
	add hl,de			;9286
	ld a,(0e81fh)		;9287   ; de que color
	ld bc,00008h		;928a
	call 00056h		;928d   ; BIOS FILVRM - Fills VRAM with value
	pop hl			;9290
	ret			;9291

; ----------------------------------------------------------------------
; DATOS cuesta_A: Un caracter en diagonal
;   0x9292..0x929a  (8 bytes)
DATA_cuesta_A:
	defb 080h,0c0h,0e0h,0f0h,0f8h,0fch,0feh,0ffh	; 9292  ........

; ======================================================================
; CODIGO 0x929a..0x929f  (5 bytes)
; ======================================================================


cuesta_izquierda_abajo:		; un caracter en cuesta
	ld de,0929fh		;929a   ; cuesta B
	jr $-37		;929d

; ----------------------------------------------------------------------
; DATOS cuesta_B: Un caracter en diagonal
;   0x929f..0x92a7  (8 bytes)
DATA_cuesta_B:
	defb 0ffh,0feh,0fch,0f8h,0f0h,0e0h,0c0h,080h	; 929f  ........

; ======================================================================
; CODIGO 0x92a7..0x92ac  (5 bytes)
; ======================================================================


cuesta_derecha_arriba:		; un caracter en cuesta
	ld de,092ach		;92a7   ; cuesta C
	jr $-50		;92aa

; ----------------------------------------------------------------------
; DATOS cuesta_C: Un caracter en diagonal
;   0x92ac..0x92b4  (8 bytes)
DATA_cuesta_C:
	defb 001h,003h,007h,00fh,01fh,03fh,07fh,0ffh	; 92ac  .....?..

; ======================================================================
; CODIGO 0x92b4..0x92b9  (5 bytes)
; ======================================================================


cuesta_derecha_abajo:		; un caracter en cuesta
	ld de,092b9h		;92b4   ; cuesta D
	jr $-63		;92b7

; ----------------------------------------------------------------------
; DATOS cuesta_D: Un caracter en diagonal
;   0x92b9..0x92c1  (8 bytes)
DATA_cuesta_D:
	defb 0ffh,07fh,03fh,01fh,00fh,007h,003h,001h	; 92b9  ..?.....

; ======================================================================
; CODIGO 0x92c1..0x93d2  (273 bytes)
; ======================================================================


esquina_de_la_vista:		; HL, donde empieza el dibujo en tres dimensiones
	push de			;92c1
	ld hl,(0f3cbh)		;92c2   ; la tabla de los dibujos de los caracteres
	ld de,00098h		;92c5
	add hl,de			;92c8
	pop de			;92c9
	ret			;92ca
dibujado:		; ya esta: no hace falta mirar mas lejos
	ld a,0ffh		;92cb
	or a			;92cd
	ret			;92ce
color_de_frente:		; segun sea muro, puerta secreta o puerta
	cp 003h		;92cf
	jr z,color_de_frente_p2		;92d1
	cp 001h		;92d3
	jr z,color_de_frente_p3		;92d5
	ld a,(0e836h)		;92d7   ; el color de los muros de frente
color_de_frente_p1:
	ld (0e81fh),a		;92da   ; de que color
	ret			;92dd
color_de_frente_p2:
	ld a,(0e839h)		;92de   ; el color de las puertas
	jr color_de_frente_p1		;92e1
color_de_frente_p3:
	ld a,(0e837h)		;92e3   ; el color de las puertas secretas
	jr color_de_frente_p1		;92e6
color_de_lado:		; segun sea muro, puerta secreta o puerta
	cp 003h		;92e8
	jr z,color_de_frente_p2		;92ea
	cp 001h		;92ec
	jr z,color_de_frente_p3		;92ee
	ld a,(0e838h)		;92f0   ; el color de los muros de lado
	jr color_de_frente_p1		;92f3
color_de_lado_p1:
	ld a,r		;92f5
	or 001h		;92f7
	ld (0e803h),a		;92f9   ; el numero de antes, para el azar
	ret			;92fc
azar:		; un byte
	ld c,000h		;92fd
	ld a,(0e803h)		;92ff   ; el numero de antes, para el azar
	ld b,a			;9302
	and 080h		;9303
	call nz,cuenta_un_bit		;9305   ; C, uno mas
	ld a,002h		;9308
	and b			;930a
	call nz,cuenta_un_bit		;930b   ; C, uno mas
	ld a,004h		;930e
	and b			;9310
	call nz,cuenta_un_bit		;9311   ; C, uno mas
	ld a,008h		;9314
	and b			;9316
	call nz,cuenta_un_bit		;9317   ; C, uno mas
	ld a,001h		;931a
	and c			;931c
	sla b		;931d
	add a,b			;931f
	ld (0e803h),a		;9320   ; el numero de antes, para el azar
	ld b,a			;9323
	ld a,r		;9324
	add a,b			;9326
	ret			;9327
cuenta_un_bit:		; C, uno mas
	inc c			;9328
	ret			;9329
apunta_en_el_grupo:		; la ficha suelta, al grupo
	ld a,(0e8b4h)		;932a   ; cuantos son en el grupo
	cp 006h		;932d   ; cinco
	ret nc			;932f
	inc a			;9330
	ld (0e8b4h),a		;9331   ; cuantos son en el grupo
	dec a			;9334
	ld hl,0e8f2h		;9335   ; las fichas del grupo, de 57 bytes
	ld bc,00039h		;9338
apunta_en_el_grupo_p1:
	or a			;933b
	jr z,copia_al_grupo		;933c   ; cuarenta bytes
	add hl,bc			;933e
	dec a			;933f
	jr apunta_en_el_grupo_p1		;9340
copia_al_grupo:		; cuarenta bytes
	ex de,hl			;9342
	ld hl,0e8b9h		;9343   ; una ficha suelta: la que se hace, se carga o se guarda
	ldir		;9346
	ret			;9348
ficha_en_blanco:		; cuarenta ceros
	ld hl,0e8b9h		;9349   ; una ficha suelta: la que se hace, se carga o se guarda
	ld b,039h		;934c   ; 57 veces
ficha_en_blanco_p1:
	ld (hl),000h		;934e   ; una ficha suelta: la que se hace, se carga o se guarda
	inc hl			;9350
	djnz ficha_en_blanco_p1		;9351
	ret			;9353
ficha_en_blanco_p2:
	ld a,(0e8b4h)		;9354   ; cuantos son en el grupo
	cp 006h		;9357
	jr c,ficha_en_blanco_p3		;9359
	ld a,005h		;935b
ficha_en_blanco_p3:
	ld b,a			;935d
ficha_en_blanco_p4:
	push bc			;935e
	ld a,(0e8b4h)		;935f   ; cuantos son en el grupo
	inc a			;9362
	sub b			;9363   ; del primero al ultimo
	call ficha_de		;9364   ; IX, los datos del numero A
	ld a,(ix+031h)		;9367   ; 1 y 2, la lampara; 4, rubi; 8, zafiro; 10h, es un clon
	bit 4,a		;936a
	jr nz,ficha_en_blanco_p5		;936c
	ld a,(ix+02ch)		;936e   ; su magia
	ld (ix+02ah),a		;9371   ; su magia, al grabarlo
	ld a,(ix+02dh)		;9374   ; su magia, entera
	ld (ix+027h),a		;9377   ; su magia, entera, al grabarlo
	call borra_lo_de_abajo		;937a   ; limpia el texto y los mensajes
	ld hl,093d2h		;937d   ; un texto vacio
	call escribe_un_mensaje		;9380   ; el primer byte es la fila
	push ix		;9383
	pop hl			;9385
	call escribe_hasta_el_cero_2		;9386   ; lo escribe
	ld hl,093d6h		;9389   ; "の データを セーブしますか ? [Y/N]"
	call escribe_hasta_el_cero_2		;938c   ; lo escribe
	call si_o_no		;938f   ; Z, si
	jr nz,ficha_en_blanco_p5		;9392
	call borra_lo_de_abajo		;9394   ; limpia el texto y los mensajes
	ld hl,09d88h		;9397   ; "カセットの じゅんびを してください [RET]"
	call escribe_un_mensaje		;939a   ; el primer byte es la fila
	call espera_RETURN_2		;939d
	call borra_lo_de_abajo		;93a0   ; limpia el texto y los mensajes
	ld hl,093f7h		;93a3   ; "Saving"
	call escribe_un_mensaje		;93a6   ; el primer byte es la fila
	push ix		;93a9
	pop hl			;93ab
	call escribe_hasta_el_cero_2		;93ac   ; lo escribe
	push ix		;93af
	pop hl			;93b1
	ld de,0e8b9h		;93b2   ; una ficha suelta: la que se hace, se carga o se guarda
	ld bc,00039h		;93b5
	ldir		;93b8   ; 57 bytes
	ld hl,0e82eh		;93ba   ; la X
	ld de,0e8d0h		;93bd   ; una ficha suelta: la que se hace, se carga o se guarda
	ld bc,00004h		;93c0
	ldir		;93c3   ; 4 bytes
	ld a,(0e83ah)		;93c5   ; el color que llevan encima
	ld (0e8dfh),a		;93c8   ; una ficha suelta: la que se hace, se carga o se guarda
	call ficha_en_blanco_p7		;93cb
ficha_en_blanco_p5:
	pop bc			;93ce
	djnz ficha_en_blanco_p4		;93cf
	ret			;93d1

; ----------------------------------------------------------------------
; DATOS mensaje_93d2: un texto vacio
;   0x93d2..0x93d6  (4 bytes)
DATA_mensaje_93d2:
	defb 013h,020h,020h,000h	; 93d2

; ----------------------------------------------------------------------
; DATOS mensaje_93d6: "の データを セーブしますか ? [Y/N]"
;   0x93d6..0x93f7  (33 bytes)
DATA_mensaje_93d6:
	defb 0c9h,020h,05ch,0c3h,0deh,0b0h,0c0h,05ch,0a6h,00dh,00dh,020h,020h,020h,05ch,0beh	; 93d6  . \....\...   \.
	defb 0b0h,0cch,0deh,05ch,0bch,0cfh,0bdh,0b6h,020h,03fh,020h,05bh,059h,02fh,04eh,05dh	; 93e6  ...\.... ? [Y/N]
	defb 000h	; 93f6

; ----------------------------------------------------------------------
; DATOS mensaje_93f7: "Saving"
;   0x93f7..0x9402  (11 bytes)
DATA_mensaje_93f7:
	defb 014h,020h,020h,053h,061h,076h,069h,06eh,067h,020h,000h	; 93f7  .  Saving .

; ======================================================================
; CODIGO 0x9402..0x95c6  (452 bytes)
; ======================================================================


ficha_en_blanco_p6:
	ld a,(0e8b4h)		;9402   ; cuantos son en el grupo
	cp 005h		;9405
	call nz,apunta_en_el_grupo		;9407   ; la ficha suelta, al grupo
ficha_en_blanco_p7:
	ld hl,0e8b9h		;940a   ; una ficha suelta: la que se hace, se carga o se guarda
	ld b,038h		;940d   ; 56 veces
	ld c,000h		;940f
suma_la_ficha:
	ld a,(hl)			;9411   ; una ficha suelta: la que se hace, se carga o se guarda
	add a,c			;9412
	ld c,a			;9413
	inc hl			;9414
	djnz suma_la_ficha		;9415
	ld (hl),c			;9417
	ld hl,0e8b9h		;9418   ; una ficha suelta: la que se hace, se carga o se guarda
	ld b,039h		;941b
	call graba_en_la_cinta		;941d
	ret			;9420
suma_la_ficha_p1:
	call borra_lo_de_abajo		;9421   ; limpia el texto y los mensajes
	ld hl,09d17h		;9424   ; "Loading..."
	call escribe_un_mensaje		;9427   ; el primer byte es la fila
	call ficha_en_blanco		;942a   ; cuarenta ceros
	ld a,032h		;942d
	ld (0e8e1h),a		;942f   ; una ficha suelta: la que se hace, se carga o se guarda
	ld hl,0e8b9h		;9432   ; una ficha suelta: la que se hace, se carga o se guarda
	ld b,039h		;9435
	call lee_de_la_cinta		;9437
	jp c,error_de_la_cinta		;943a
	ld hl,0e8b9h		;943d   ; una ficha suelta: la que se hace, se carga o se guarda
	ld b,038h		;9440   ; 56 veces
	ld a,(0e8b8h)		;9442   ; un hueco
	cp 0ffh		;9445
	jr z,suma_la_ficha_p2		;9447
	ld a,038h		;9449
	ld b,011h		;944b   ; 17 veces
	sub b			;944d
	ld b,a			;944e
suma_la_ficha_p2:
	ld c,000h		;944f
suma_la_ficha_p3:
	ld a,(hl)			;9451
	add a,c			;9452
	ld c,a			;9453
	inc hl			;9454
	djnz suma_la_ficha_p3		;9455
	ld a,(0e8b8h)		;9457   ; un hueco
	cp 0ffh		;945a
	jr z,suma_la_ficha_p4		;945c
	ld a,(0e8e0h)		;945e   ; una ficha suelta: la que se hace, se carga o se guarda
	push af			;9461
	xor a			;9462   ; a cero
	ld (0e8e0h),a		;9463   ; una ficha suelta: la que se hace, se carga o se guarda
	pop af			;9466
	jr suma_la_ficha_p5		;9467
suma_la_ficha_p4:
	ld a,(0e8f1h)		;9469   ; una ficha suelta: la que se hace, se carga o se guarda
suma_la_ficha_p5:
	cp c			;946c
	jp nz,error_de_la_cinta		;946d
	call borra_lo_de_abajo		;9470   ; limpia el texto y los mensajes
	ld hl,09d25h		;9473   ; "この データは"
	call escribe_un_mensaje		;9476   ; el primer byte es la fila
	ld hl,0e8b9h		;9479   ; una ficha suelta: la que se hace, se carga o se guarda
	call escribe_hasta_el_cero_2		;947c   ; lo escribe
	ld hl,09d33h		;947f   ; "の ものです。"
	call escribe_hasta_el_cero_2		;9482   ; lo escribe
	call ya_esta		;9485   ; Z, si hay uno con el mismo nombre
	jr nz,no_esta_en_el_grupo		;9488   ; z si ya hay uno con ese nombre
	ld hl,09d53h		;948a   ; un texto vacio
	call escribe_un_mensaje		;948d   ; el primer byte es la fila
	ld hl,0e8b9h		;9490   ; una ficha suelta: la que se hace, se carga o se guarda
	call escribe_hasta_el_cero_2		;9493   ; lo escribe
	ld hl,09d58h		;9496   ; "は すでに います。"
	call escribe_hasta_el_cero_2		;9499   ; lo escribe
	jr otro_mas_b		;949c
no_esta_en_el_grupo:
	ld a,(0e8b4h)		;949e   ; cuantos son en el grupo
	or a			;94a1
	jr z,el_primero_manda		;94a2   ; donde se grabo el, empieza el grupo
	call esta_en_el_mismo_sitio		;94a4   ; Z, si se grabo donde esta el grupo
	jr z,le_hace_sitio		;94a7
	ld hl,09d53h		;94a9   ; un texto vacio
	call escribe_un_mensaje		;94ac   ; el primer byte es la fila
	ld hl,0e8b9h		;94af   ; una ficha suelta: la que se hace, se carga o se guarda
	call escribe_hasta_el_cero_2		;94b2   ; lo escribe
	ld hl,09d64h		;94b5   ; "は ここには いません。"
	call escribe_hasta_el_cero_2		;94b8   ; lo escribe
	jr otro_mas_b		;94bb
el_primero_manda:		; donde se grabo el, empieza el grupo
	ld hl,0e8d0h		;94bd   ; una ficha suelta: la que se hace, se carga o se guarda
	ld de,0e82eh		;94c0   ; la X
	ld bc,00004h		;94c3
	ldir		;94c6   ; 4 bytes
le_hace_sitio:
	ld a,(0e8b4h)		;94c8   ; cuantos son en el grupo
	or a			;94cb
	jr z,le_hace_sitio_p1		;94cc
	ld hl,09d3ch		;94ce   ; "なかまに くわえますか ? [Y/N]"
	call escribe_un_mensaje		;94d1   ; el primer byte es la fila
	call si_o_no		;94d4   ; Z, si
	jr nz,le_hace_sitio_p2		;94d7
le_hace_sitio_p1:
	call apunta_en_el_grupo		;94d9   ; la ficha suelta, al grupo
	ld a,(0e8b4h)		;94dc   ; cuantos son en el grupo
	call ficha_de		;94df   ; IX, los datos del numero A
	ld a,(ix+02ah)		;94e2   ; su magia, al grabarlo
	ld (ix+02ch),a		;94e5   ; su magia
	ld a,(ix+027h)		;94e8   ; su magia, entera, al grabarlo
	ld (ix+02dh),a		;94eb   ; su magia, entera
	call dibuja_los_nombres		;94ee
le_hace_sitio_p2:
	ld a,(0e8b4h)		;94f1   ; cuantos son en el grupo
	cp 005h		;94f4
	jr z,otro_mas_b_p1		;94f6
otro_mas_b:
	ld hl,09d71h		;94f8   ; "もうひとり くわえますか ? [Y/N]"
	call escribe_un_mensaje		;94fb   ; el primer byte es la fila
	call si_o_no		;94fe   ; Z, si
	jr nz,otro_mas_b_p1		;9501
	call borra_lo_de_abajo		;9503   ; limpia el texto y los mensajes
	ld hl,09d88h		;9506   ; "カセットの じゅんびを してください [RET]"
	call escribe_un_mensaje		;9509   ; el primer byte es la fila
	call espera_RETURN_2		;950c
	jp suma_la_ficha_p1		;950f
otro_mas_b_p1:
	ld a,(0e8dfh)		;9512   ; una ficha suelta: la que se hace, se carga o se guarda
	ld (0e83ah),a		;9515   ; el color que llevan encima
	ld (0e83bh),a		;9518   ; el color de los muros de lado, en el laberinto
	ret			;951b
error_de_la_cinta:
	call 000e7h		;951c   ; BIOS TAPIOF - Stops reading from the tape
	ld hl,09da9h		;951f   ; "ロード エラーです [ANY KEY]"
	call escribe_un_mensaje		;9522   ; el primer byte es la fila
	call 0009fh		;9525   ; BIOS CHGET - One character input (waiting)
	call borra_lo_de_abajo		;9528   ; limpia el texto y los mensajes
	jr otro_mas_b		;952b
esta_en_el_mismo_sitio:		; Z, si se grabo donde esta el grupo
	ld hl,0e8d0h		;952d   ; una ficha suelta: la que se hace, se carga o se guarda
	ld de,0e82eh		;9530   ; la X
	ld b,003h		;9533   ; 3 veces
compara_los_nombres:
	ld a,(de)			;9535
	cp (hl)			;9536   ; una ficha suelta: la que se hace, se carga o se guarda
	ret nz			;9537
	inc hl			;9538
	inc de			;9539
	djnz compara_los_nombres		;953a
	ld a,(0e8efh)		;953c   ; si el nombre ya esta
	cp 001h		;953f
	ret			;9541
dibuja_los_nombres:
	ld a,(0e8a8h)		;9542   ; el color de las letras
	push af			;9545
	ld a,0f0h		;9546
	ld (0e8a8h),a		;9548   ; el color de las letras
pinta_el_grupo:		; nombres, vidas y figuras
	ld a,(0e8b4h)		;954b   ; cuantos son en el grupo
	ld b,a			;954e
	ld hl,09cafh		;954f   ; Un texto corto: fila, huecos o signos
	call escribe_un_mensaje		;9552   ; el primer byte es la fila
	ld hl,0e8f2h		;9555   ; las fichas del grupo, de 57 bytes
un_nombre:
	push hl			;9558
	call escribe_hasta_el_cero_2		;9559   ; lo escribe
	ld hl,09cb4h		;955c   ; Un texto corto: fila, huecos o signos
	call escribe_hasta_el_cero_2		;955f   ; lo escribe
	call barras_de_uno		;9562
	pop hl			;9565
	ld de,00039h		;9566   ; 57 bytes cada ficha
	add hl,de			;9569
	djnz un_nombre		;956a
	call dibuja_al_grupo_2		;956c
	pop af			;956f
	ld (0e8a8h),a		;9570   ; el color de las letras
	ret			;9573
sprite_de_su_barra:
	push bc			;9574
	push hl			;9575
	dec a			;9576
	push af			;9577
	ld c,a			;9578
	ld b,a			;9579
	ld a,010h		;957a
	ld d,010h		;957c
	ld hl,(0f3cdh)		;957e   ; la tabla de los sprites
	inc b			;9581
sprite_de_su_barra_p1:
	dec b			;9582
	jr z,sprite_de_su_barra_p2		;9583
	inc hl			;9585
	inc hl			;9586
	inc hl			;9587
	inc hl			;9588
	add a,d			;9589   ; cuatro bytes, y dieciseis lineas mas abajo
	jr sprite_de_su_barra_p1		;958a
sprite_de_su_barra_p2:
	call 0004dh		;958c   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;958f
	ld a,(ix+00dh)		;9590   ; su vida, entera
	srl a		;9593   ; entre 2
	cp 058h		;9595
	jr c,sprite_de_su_barra_p3		;9597
	ld a,058h		;9599
sprite_de_su_barra_p3:
	add a,010h		;959b
	call 0004dh		;959d   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;95a0
	ld a,c			;95a1
	call 0004dh		;95a2   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;95a5
	ld a,001h		;95a6
	call 0004dh		;95a8   ; BIOS WRTVRM - Writes data in VRAM
	pop af			;95ab
	ld hl,(0f3cfh)		;95ac   ; los dibujos de los sprites
	ld de,00008h		;95af   ; un caracter a la derecha
sprite_de_su_barra_p4:
	or a			;95b2
	jr z,sprite_de_su_barra_p5		;95b3
	add hl,de			;95b5
	dec a			;95b6
	jr sprite_de_su_barra_p4		;95b7
sprite_de_su_barra_p5:
	ex de,hl			;95b9
	ld hl,095c6h		;95ba   ; raya de la vida 1 2
	ld bc,00008h		;95bd
	call 0005ch		;95c0   ; BIOS LDIRVM - Block transfers to VRAM from memory
	pop hl			;95c3
	pop bc			;95c4
	ret			;95c5

; ----------------------------------------------------------------------
; DATOS raya_de_la_vida_1_2: El sprite que tapa la barra
;   0x95c6..0x95ce  (8 bytes)
DATA_raya_de_la_vida_1_2:
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; 95c6  ........

; ======================================================================
; CODIGO 0x95ce..0x96c1  (243 bytes)
; ======================================================================


barras_de_uno:
	xor a			;95ce   ; a cero
	ld (0e844h),a		;95cf   ; que mitad de la barra
	push bc			;95d2
	ld hl,(0f3cbh)		;95d3   ; la tabla de los dibujos de los caracteres
	ld a,(0e8b4h)		;95d6   ; cuantos son en el grupo
	inc a			;95d9
	sub b			;95da   ; del primero al ultimo
	ld b,a			;95db
	ld de,00200h		;95dc   ; dos filas mas abajo
barras_de_uno_p1:
	add hl,de			;95df
	djnz barras_de_uno_p1		;95e0
	push af			;95e2
	call barra_de_vida		;95e3   ; la vida
	pop af			;95e6
	push af			;95e7
	call barra_de_experiencia		;95e8   ; la experiencia
	pop af			;95eb
	call sprite_de_su_barra		;95ec
	pop bc			;95ef
	ret			;95f0
barra_de_vida:		; la que tiene, sobre la que puede tener
	push hl			;95f1
	push bc			;95f2
	call ficha_de		;95f3   ; IX, los datos del numero A
	ld a,099h		;95f6
	ld (0e8b3h),a		;95f8   ; el color de la barra, o en que columna esta la flecha
	ld a,(ix+00dh)		;95fb   ; su vida, entera
	srl a		;95fe   ; entre 2
	call pinta_una_barra		;9600   ; una barra de A puntos
	pop bc			;9603
	pop hl			;9604
	push hl			;9605
	ld a,059h		;9606
	ld (0e8b3h),a		;9608   ; el color de la barra, o en que columna esta la flecha
	ld a,(ix+00ch)		;960b   ; su vida
	srl a		;960e   ; entre 2
	call pinta_una_barra		;9610   ; una barra de A puntos
	pop hl			;9613
	ret			;9614
pinta_una_barra:		; una barra de A puntos
	cp 058h		;9615   ; no pasa de 88 puntos
	jr c,pinta_una_barra_p1		;9617
	ld a,058h		;9619
pinta_una_barra_p1:
	push hl			;961b
	call entre_ocho		;961c   ; B, los enteros; C, lo que sobra en puntos
	pop hl			;961f
	ld a,(0e844h)		;9620   ; que mitad de la barra
	or a			;9623
	jr z,pinta_una_barra_p2		;9624
	ld de,00080h		;9626
	add hl,de			;9629
pinta_una_barra_p2:
	ld de,00011h		;962a
	add hl,de			;962d
pinta_una_barra_p3:
	inc b			;962e
	dec b			;962f
	jr z,pinta_una_barra_p4		;9630
	ld a,0ffh		;9632
	push bc			;9634
	ld bc,00004h		;9635
	call 00056h		;9638   ; BIOS FILVRM - Fills VRAM with value
	push hl			;963b
	ld de,(0e823h)		;963c   ; de la forma a su color, en la VRAM
	add hl,de			;9640
	ld a,(0e8b3h)		;9641   ; el color de la barra, o en que columna esta la flecha
	ld bc,00004h		;9644
	call 00056h		;9647   ; BIOS FILVRM - Fills VRAM with value
	pop hl			;964a
	pop bc			;964b
	ld de,00008h		;964c   ; un caracter a la derecha
	add hl,de			;964f
	dec b			;9650
	jr pinta_una_barra_p3		;9651
pinta_una_barra_p4:
	ld a,c			;9653
	or a			;9654
	jr z,pinta_una_barra_p5		;9655
	ld bc,00004h		;9657
	call 00056h		;965a   ; BIOS FILVRM - Fills VRAM with value
	ld de,(0e823h)		;965d   ; de la forma a su color, en la VRAM
	add hl,de			;9661
	ld a,(0e8b3h)		;9662   ; el color de la barra, o en que columna esta la flecha
	ld bc,00004h		;9665
	call 00056h		;9668   ; BIOS FILVRM - Fills VRAM with value
pinta_una_barra_p5:
	ret			;966b
barra_de_experiencia:
	push hl			;966c
	call ficha_de		;966d   ; IX, los datos del numero A
	ld a,(ix+01ch)		;9670   ; su experiencia
	srl a		;9673   ; entre 2
	inc a			;9675
	call entre_ocho		;9676   ; B, los enteros; C, lo que sobra en puntos
	pop hl			;9679
	push hl			;967a
	ld de,00016h		;967b
	add hl,de			;967e
barra_de_experiencia_p1:
	inc b			;967f
	dec b			;9680
	jr z,barra_de_experiencia_p2		;9681
	ld a,0ffh		;9683
	call 0004dh		;9685   ; BIOS WRTVRM - Writes data in VRAM
	push hl			;9688
	ld de,(0e823h)		;9689   ; de la forma a su color, en la VRAM
	add hl,de			;968d
	ld a,070h		;968e
	call 0004dh		;9690   ; BIOS WRTVRM - Writes data in VRAM
	pop hl			;9693
	ld de,00008h		;9694   ; un caracter a la derecha
	add hl,de			;9697
	dec b			;9698
	jr barra_de_experiencia_p1		;9699
barra_de_experiencia_p2:
	ld a,c			;969b
	call 0004dh		;969c   ; BIOS WRTVRM - Writes data in VRAM
	ld de,(0e823h)		;969f   ; de la forma a su color, en la VRAM
	add hl,de			;96a3
	ld a,070h		;96a4
	call 0004dh		;96a6   ; BIOS WRTVRM - Writes data in VRAM
	pop hl			;96a9
	ret			;96aa
entre_ocho:		; B, los enteros; C, lo que sobra en puntos
	push af			;96ab
	and 007h		;96ac
	ld c,000h		;96ae
entre_ocho_p1:
	or a			;96b0
	jr z,entre_ocho_p2		;96b1
	scf			;96b3
	rr c		;96b4   ; un punto mas
	dec a			;96b6
	jr entre_ocho_p1		;96b7
entre_ocho_p2:
	pop af			;96b9
	and 0f8h		;96ba
	rrca			;96bc   ; entre ocho
	rrca			;96bd
	rrca			;96be
	ld b,a			;96bf
	ret			;96c0

; ----------------------------------------------------------------------
; DATOS mensaje_96c1: "+++ ぜんめつ しました +++"
;   0x96c1..0x96dc  (27 bytes)
DATA_mensaje_96c1:
	defb 014h,020h,020h,020h,020h,020h,020h,020h,02bh,02bh,02bh,020h,0beh,0deh,0ddh,0d2h	; 96c1  .       +++ ....
	defb 0c2h,020h,0bch,0cfh,0bch,0c0h,020h,02bh,02bh,02bh,000h	; 96d1  . .... +++.

; ======================================================================
; CODIGO 0x96dc..0x9755  (121 bytes)
; ======================================================================


acabado_el_grupo:		; no queda nadie
	call borra_los_nombres		;96dc   ; las diez filas de los nombres
	call borra_el_dibujo		;96df   ; diez filas de doce caracteres
	call borra_lo_de_abajo		;96e2   ; limpia el texto y los mensajes
	call borra_los_nombres_p3		;96e5
	ld a,0f0h		;96e8
	ld (0e8a8h),a		;96ea   ; el color de las letras
	ld hl,096c1h		;96ed   ; "+++ ぜんめつ しました +++"
	call escribe_un_mensaje		;96f0   ; el primer byte es la fila
	call 00156h		;96f3   ; BIOS KILBUF - Clears keyboard buffer
	call 0009fh		;96f6   ; BIOS CHGET - One character input (waiting)
	jp al_menu		;96f9
quita_a_uno:		; los de detras, un sitio adelante
	ld b,a			;96fc
	ld a,(0e8b4h)		;96fd   ; cuantos son en el grupo
	cp 001h		;9700
	jr z,acabado_el_grupo		;9702   ; no queda nadie
	dec b			;9704
	ld de,00039h		;9705
	ld hl,0e8f2h		;9708   ; las fichas del grupo, de 57 bytes
	ld a,b			;970b
quita_a_uno_p1:
	or a			;970c
	jr z,quita_a_uno_p2		;970d
	add hl,de			;970f
	dec a			;9710
	jr quita_a_uno_p1		;9711
quita_a_uno_p2:
	push hl			;9713
	add hl,de			;9714
	push hl			;9715
	ld a,004h		;9716
	sub b			;9718   ; cuantos hay detras
	or a			;9719
	jr z,quita_a_uno_p5		;971a
	ld hl,00000h		;971c
quita_a_uno_p3:
	add hl,de			;971f
	dec a			;9720
	jr nz,quita_a_uno_p3		;9721
	ld c,l			;9723
	ld b,h			;9724
	pop hl			;9725
	pop de			;9726
	ldir		;9727   ; un sitio adelante
quita_a_uno_p4:
	ld a,(0e8b4h)		;9729   ; cuantos son en el grupo
	dec a			;972c
	ld (0e8b4h),a		;972d   ; cuantos son en el grupo
	call borra_los_nombres		;9730   ; las diez filas de los nombres
	call dibuja_los_nombres		;9733
	ret			;9736
quita_a_uno_p5:
	pop hl			;9737
	pop hl			;9738
	jr quita_a_uno_p4		;9739
dibuja_al_grupo_2:
	call borra_los_nombres_p3		;973b
	ld a,(0e8b4h)		;973e   ; cuantos son en el grupo
	dec a			;9741
	add a,a			;9742   ; segun cuantos sean
	ld hl,09755h		;9743   ; segun cuantos sean
	ld e,a			;9746
	ld d,000h		;9747
	add hl,de			;9749
	ld e,(hl)			;974a
	inc hl			;974b
	ld d,(hl)			;974c
	ex de,hl			;974d
	ld a,(0e8b4h)		;974e   ; cuantos son en el grupo
	ld (0e8b2h),a		;9751   ; cual se dibuja, o en que fila esta la flecha
	jp (hl)			;9754

; ----------------------------------------------------------------------
; DATOS segun_cuantos_sean: Cinco rutinas
;   0x9755..0x975f  (10 bytes)
DATA_segun_cuantos_sean:
	defb 05fh,097h,066h,097h,073h,097h,086h,097h,09fh,097h	; 9755  _.f.s.....

; ======================================================================
; CODIGO 0x975f..0x9906  (423 bytes)
; ======================================================================


uno_solo:
	call en_el_centro		;975f
	ld (0eca5h),hl		;9762   ; donde esta cada uno en la pantalla
	ret			;9765
dos:
	call uno_a_la_derecha		;9766
	ld (0eca7h),hl		;9769   ; donde esta cada uno en la pantalla
	call uno_a_la_izquierda		;976c
	ld (0eca5h),hl		;976f   ; donde esta cada uno en la pantalla
	ret			;9772
tres:
	call uno_a_la_derecha		;9773
	ld (0eca9h),hl		;9776   ; donde esta cada uno en la pantalla
	call en_el_centro		;9779
	ld (0eca7h),hl		;977c   ; donde esta cada uno en la pantalla
	call uno_a_la_izquierda		;977f
	ld (0eca5h),hl		;9782   ; donde esta cada uno en la pantalla
	ret			;9785
cuatro:
	call y_medio_derecha		;9786
	ld (0ecabh),hl		;9789   ; donde esta cada uno en la pantalla
	call medio_derecha		;978c
	ld (0eca9h),hl		;978f   ; donde esta cada uno en la pantalla
	call medio_izquierda		;9792
	ld (0eca7h),hl		;9795   ; donde esta cada uno en la pantalla
	call y_medio_izquierda		;9798
	ld (0eca5h),hl		;979b   ; donde esta cada uno en la pantalla
	ret			;979e
cinco:
	call dos_a_la_derecha		;979f   ; dos puntos
	ld (0ecadh),hl		;97a2   ; donde esta cada uno en la pantalla
	call uno_a_la_derecha		;97a5
	ld (0ecabh),hl		;97a8   ; donde esta cada uno en la pantalla
	call en_el_centro		;97ab
	ld (0eca9h),hl		;97ae   ; donde esta cada uno en la pantalla
	call uno_a_la_izquierda		;97b1
	ld (0eca7h),hl		;97b4   ; donde esta cada uno en la pantalla
	call dos_a_la_izquierda		;97b7   ; dos puntos
	ld (0eca5h),hl		;97ba   ; donde esta cada uno en la pantalla
	ret			;97bd
en_el_centro:
	ld de,00e48h		;97be
	jr dibuja_a_uno_ahi		;97c1
uno_a_la_derecha:
	ld de,00e60h		;97c3
	jr dibuja_a_uno_ahi		;97c6
uno_a_la_izquierda:
	ld de,00e30h		;97c8
	jr dibuja_a_uno_ahi		;97cb
dos_a_la_derecha:
	ld de,00e78h		;97cd
	jr dibuja_a_uno_ahi		;97d0
dos_a_la_izquierda:
	ld de,00e18h		;97d2
	jr dibuja_a_uno_ahi		;97d5
y_medio_izquierda:
	ld de,00e28h		;97d7
	jr dibuja_a_uno_ahi		;97da
medio_izquierda:
	ld de,00e40h		;97dc
	jr dibuja_a_uno_ahi		;97df
medio_derecha:
	ld de,00e58h		;97e1
	jr dibuja_a_uno_ahi		;97e4
y_medio_derecha:
	ld de,00e70h		;97e6
	jr dibuja_a_uno_ahi		;97e9
dibuja_a_uno_ahi:
	push de			;97eb
dibuja_uno_ahi:		; una figura, en ese sitio
	ld hl,(0f3cbh)		;97ec   ; la tabla de los dibujos de los caracteres
	add hl,de			;97ef
	call dibuja_la_cara		;97f0
	call dibuja_el_cuerpo		;97f3   ; ropa o armadura
	call dibuja_el_cuerpo_p6		;97f6
	ld a,(0e8b2h)		;97f9   ; cual se dibuja, o en que fila esta la flecha
	dec a			;97fc
	ld (0e8b2h),a		;97fd   ; cual se dibuja, o en que fila esta la flecha
	pop hl			;9800
	ret			;9801
por_dieciseis:		; HL por dieciseis
	add hl,hl			;9802   ; por 16
	add hl,hl			;9803
	add hl,hl			;9804
	add hl,hl			;9805
	ret			;9806
borra_las_barras:
	ld hl,(0f3cbh)		;9807   ; la tabla de los dibujos de los caracteres
	ld de,00b11h		;980a   ; fila 11, punto 17
	add hl,de			;980d
	call una_barra		;980e
	ld hl,(0f3cbh)		;9811   ; la tabla de los dibujos de los caracteres
	ld de,00c10h		;9814   ; fila 12, punto 16
	add hl,de			;9817
	call una_barra		;9818
	ret			;981b
una_barra:
	ld b,00fh		;981c
un_trozo_de_barra:
	push bc			;981e
	push hl			;981f
	ld bc,00007h		;9820
	xor a			;9823   ; nada
	call 00056h		;9824   ; BIOS FILVRM - Fills VRAM with value
	ld de,(0e823h)		;9827   ; de la forma a su color, en la VRAM
	add hl,de			;982b
	ld bc,00007h		;982c
	call 00056h		;982f   ; BIOS FILVRM - Fills VRAM with value
	xor a			;9832
	pop hl			;9833
	ld bc,00008h		;9834
	add hl,bc			;9837
	pop bc			;9838
	djnz un_trozo_de_barra		;9839
	ret			;983b
barra_del_mago:
	push hl			;983c
	ld a,(ix+02bh)		;983d   ; su nivel de mago: 0, es guerrero
	or a			;9840   ; los guerreros no tienen
	jr z,no_es_mago_2		;9841
	ld de,00300h		;9843
	or a			;9846   ; sin acarreo, para restar
	sbc hl,de		;9847
	ld (0e807h),hl		;9849   ; el precio, o el numero tecleado
	push hl			;984c
	ex de,hl			;984d
	ld hl,09906h		;984e   ; estrella del mago
	call escribe_hasta_el_cero_2_p2		;9851
	pop hl			;9854
	ld de,00100h		;9855   ; una fila mas abajo
	add hl,de			;9858
	ex de,hl			;9859
	ld hl,09916h		;985a
	call escribe_hasta_el_cero_2_p2		;985d
	ld b,(ix+02ch)		;9860   ; su magia
	srl b		;9863   ; su magia, entre ocho
	srl b		;9865
	srl b		;9867
	inc b			;9869
	ld c,b			;986a
	ld a,b			;986b
	cp 015h		;986c   ; veinte puntos como mucho
	jr c,un_punto_de_magia		;986e
	ld b,014h		;9870   ; 20 veces
	ld c,014h		;9872
un_punto_de_magia:
	push bc			;9874
	ld a,c			;9875
	sub b			;9876
	inc a			;9877
	call punto_de_la_baston		;9878
	call 0004dh		;987b   ; BIOS WRTVRM - Writes data in VRAM
	pop bc			;987e
	djnz un_punto_de_magia		;987f
	ld a,(ix+029h)		;9881   ; su experiencia de mago
	srl a		;9884   ; su experiencia, entre ocho
	srl a		;9886
	srl a		;9888
un_punto_de_experiencia:
	push af			;988a
	call donde_va_ese_punto		;988b
	pop af			;988e
	dec a			;988f
	cp 0ffh		;9890   ; hasta el ultimo
	jr nz,un_punto_de_experiencia		;9892
no_es_mago_2:
	pop hl			;9894
	ret			;9895
donde_va_ese_punto:
	cp 01ch		;9896
	jr c,por_que_lado		;9898
	ld a,01bh		;989a
por_que_lado:
	cp 007h		;989c   ; por abajo
	jr c,por_abajo		;989e
	cp 00eh		;98a0   ; por un lado
	jr c,por_un_lado		;98a2
	cp 015h		;98a4   ; por arriba
	jr c,por_arriba_2		;98a6
	sub 015h		;98a8
	ld e,a			;98aa
	ld hl,0000fh		;98ab
	ld d,000h		;98ae
	or a			;98b0   ; sin acarreo, para restar
	sbc hl,de		;98b1
	ld a,040h		;98b3
	jr ponlo		;98b5
por_arriba_2:
	sub 00eh		;98b7
	ld e,a			;98b9
	ld hl,0010eh		;98ba
	ld d,000h		;98bd
	or a			;98bf   ; sin acarreo, para restar
	sbc hl,de		;98c0
	ld a,040h		;98c2
	jr ponlo		;98c4
por_un_lado:
	sub 007h		;98c6   ; de ese lado
	ld e,a			;98c8
	ld hl,000f8h		;98c9
	ld d,000h		;98cc
	add hl,de			;98ce
	ld a,002h		;98cf
	jr ponlo		;98d1
por_abajo:
	ld e,a			;98d3
	ld hl,0fff9h		;98d4
	ld d,000h		;98d7
	add hl,de			;98d9
	ld a,002h		;98da
ponlo:
	ex de,hl			;98dc
	ld hl,(0e807h)		;98dd   ; el precio, o el numero tecleado
	add hl,de			;98e0
	push hl			;98e1
	call 0004dh		;98e2   ; BIOS WRTVRM - Writes data in VRAM
	pop hl			;98e5
	ld de,(0e823h)		;98e6   ; de la forma a su color, en la VRAM
	add hl,de			;98ea
	ld a,051h		;98eb
	call 0004dh		;98ed   ; BIOS WRTVRM - Writes data in VRAM
	ret			;98f0
punto_de_la_baston:
	ld hl,09926h		;98f1   ; donde va cada punto de magia
	dec a			;98f4
	ld b,a			;98f5
	add a,a			;98f6   ; por 2
	add a,b			;98f7   ; tres bytes cada uno
	ld c,a			;98f8
	ld b,000h		;98f9
	add hl,bc			;98fb
	ld a,(hl)			;98fc
	inc hl			;98fd
	ld e,(hl)			;98fe
	inc hl			;98ff
	ld d,(hl)			;9900
	ld hl,(0e807h)		;9901   ; el precio, o el numero tecleado
	add hl,de			;9904
	ret			;9905

; ----------------------------------------------------------------------
; DATOS estrella_del_mago: Donde se apunta su magia: forma y color
;   0x9906..0x9926  (32 bytes)
DATA_estrella_del_mago:
	defb 0ffh,000h,03ch,07eh,000h,000h,000h,000h,041h,011h,041h,041h,0b4h,094h,0b4h,094h	; 9906  ..<~....A.AA....
	defb 000h,000h,000h,000h,07eh,03ch,000h,0ffh,0b4h,094h,0b4h,094h,041h,041h,011h,041h	; 9916  ....~<......AA.A

; ----------------------------------------------------------------------
; DATOS donde_va_cada_punto_de_magia: Veinte: la mascara y cuanto hay que
;   moverse
;   0x9926..0x9962  (60 bytes)
DATA_donde_va_cada_punto_de_magia:
	defb 010h,004h,000h,020h,005h,000h,028h,005h,000h,040h,006h,000h,050h,006h,000h,054h	; 9926  ... ..(..@..P..T
	defb 006h,000h,080h,007h,000h,0a0h,007h,000h,0a8h,007h,000h,0aah,007h,000h,040h,000h	; 9936  ..............@.
	defb 001h,050h,000h,001h,054h,000h,001h,055h,000h,001h,020h,001h,001h,028h,001h,001h	; 9946  .P..T..U.. ..(..
	defb 02ah,001h,001h,010h,002h,001h,014h,002h,001h,008h,003h,001h	; 9956  *...........

; ======================================================================
; CODIGO 0x9962..0x9a01  (159 bytes)
; ======================================================================


dibuja_la_cara:
	push hl			;9962
	ld a,(0e8b2h)		;9963   ; cual se dibuja, o en que fila esta la flecha
	push af			;9966
	call ficha_de		;9967   ; IX, los datos del numero A
	pop af			;996a
	cp 006h		;996b
	call c,barra_del_mago		;996d
	ld a,(ix+02bh)		;9970   ; su nivel de mago: 0, es guerrero
	cp 008h		;9973
	jr nc,dibuja_la_cara_p4		;9975
	ld a,(ix+015h)		;9977   ; su casco
	cp 015h		;997a   ; de ahi en adelante, cascos
	jr c,dibuja_la_cara_p1		;997c
	cp 018h		;997e
	jr z,dibuja_la_cara_p3		;9980
	sub 015h		;9982
	ld de,0a366h		;9984
	jr dibuja_la_cara_p2		;9987
dibuja_la_cara_p1:
	ld a,(ix+015h)		;9989   ; su casco
	ld de,09e86h		;998c   ; caras y cuerpos 9e86
dibuja_la_cara_p2:
	ld l,a			;998f
	ld h,000h		;9990
	call por_dieciseis		;9992   ; HL por dieciseis
	add hl,de			;9995
	ex de,hl			;9996
	pop hl			;9997
	push hl			;9998
	ex de,hl			;9999
	call escribe_hasta_el_cero_2_p2		;999a
dibuja_la_cara_p3:
	pop hl			;999d
	ret			;999e
dibuja_la_cara_p4:
	ld de,09b01h		;999f
	xor a			;99a2
	jr dibuja_la_cara_p2		;99a3
dibuja_el_cuerpo:		; ropa o armadura
	push hl			;99a5
	ld a,(0e8b2h)		;99a6   ; cual se dibuja, o en que fila esta la flecha
	call ficha_de		;99a9   ; IX, los datos del numero A
	ld a,(ix+016h)		;99ac   ; su armadura
	or a			;99af
	jr nz,dibuja_el_cuerpo_p2		;99b0
	ld a,(ix+02bh)		;99b2   ; su nivel de mago: 0, es guerrero
	or a			;99b5
	jr nz,dibuja_el_cuerpo_p4		;99b6
	ld a,(ix+013h)		;99b8   ; su ropa
	ld de,0a106h		;99bb
	ld l,a			;99be
	ld h,000h		;99bf
	call por_dieciseis		;99c1   ; HL por dieciseis
	add hl,de			;99c4
	ex de,hl			;99c5
	pop hl			;99c6
	push hl			;99c7
	ld bc,00100h		;99c8
	add hl,bc			;99cb
	ex de,hl			;99cc
	call escribe_hasta_el_cero_2_p2		;99cd
	pop hl			;99d0
	call dibuja_las_piernas		;99d1
	push hl			;99d4
dibuja_el_cuerpo_p1:
	pop hl			;99d5
	ret			;99d6
dibuja_el_cuerpo_p2:
	cp 006h		;99d7
	jr z,dibuja_el_cuerpo_p1		;99d9
	ld de,0a286h		;99db
dibuja_el_cuerpo_p3:
	dec a			;99de
	ld l,a			;99df
	ld h,000h		;99e0
	call por_dieciseis		;99e2   ; HL por dieciseis
	add hl,hl			;99e5   ; por 2
	add hl,de			;99e6
	ex de,hl			;99e7
	pop hl			;99e8
	push hl			;99e9
	ld bc,00100h		;99ea
	add hl,bc			;99ed
	ex de,hl			;99ee
	ld b,002h		;99ef
	call pinta_varios_caracteres		;99f1   ; uno debajo de otro
	jr dibuja_el_cuerpo_p1		;99f4
dibuja_el_cuerpo_p4:
	cp 008h		;99f6
	jr c,dibuja_el_cuerpo_p5		;99f8
	ld a,008h		;99fa
dibuja_el_cuerpo_p5:
	ld de,09a01h		;99fc   ; caras y cuerpos 9a01
	jr dibuja_el_cuerpo_p3		;99ff

; ----------------------------------------------------------------------
; DATOS caras_y_cuerpos_9a01: Ocho bytes de forma y ocho de color por caracter
;   0x9a01..0x9a08  (7 bytes)
DATA_caras_y_cuerpos_9a01:
	defb 063h,0fbh,0fbh,0f7h,0b6h,036h,03eh	; 9a01

; ----------------------------------------------------------------------
; DATOS mensaje_9a08: ">むむむむむむ!む333wffw"
;   0x9a08..0x9a19  (17 bytes)
DATA_mensaje_9a08:
	defb 03eh,0d1h,0d1h,0d1h,0d1h,0d1h,0d1h,021h,0d1h,033h,033h,033h,077h,066h,066h,077h	; 9a08  >......!.333wffw
	defb 000h	; 9a18

; ----------------------------------------------------------------------
; DATOS caras_y_cuerpos_9a19: Ocho bytes de forma y ocho de color por caracter
;   0x9a19..0x9a28  (15 bytes)
DATA_caras_y_cuerpos_9a19:
	defb 0d1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,063h,0fbh,0fbh,0f7h,0b6h,036h,03eh	; 9a19  ........c....6>

; ----------------------------------------------------------------------
; DATOS mensaje_9a28: ">ちちちちちちaち333wffw"
;   0x9a28..0x9a39  (17 bytes)
DATA_mensaje_9a28:
	defb 03eh,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,061h,0c1h,033h,033h,033h,077h,066h,066h,077h	; 9a28  >......a.333wffw
	defb 000h	; 9a38

; ----------------------------------------------------------------------
; DATOS caras_y_cuerpos_9a39: Ocho bytes de forma y ocho de color por caracter
;   0x9a39..0x9a53  (26 bytes)
DATA_caras_y_cuerpos_9a39:
	defb 0c1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,063h,0fbh,0fbh,0f7h,0b6h,036h,03eh,03eh	; 9a39  ........c....6>>
	defb 041h,041h,041h,041h,041h,041h,0a1h,041h,033h,033h	; 9a49  AAAAAA.A33

; ----------------------------------------------------------------------
; DATOS mensaje_9a53: "3wffw"
;   0x9a53..0x9a59  (6 bytes)
DATA_mensaje_9a53:
	defb 033h,077h,066h,066h,077h,000h	; 9a53

; ----------------------------------------------------------------------
; DATOS caras_y_cuerpos_9a59: Ocho bytes de forma y ocho de color por caracter
;   0x9a59..0x9a73  (26 bytes)
DATA_caras_y_cuerpos_9a59:
	defb 041h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,063h,0f7h,0f7h,0feh,0b6h,03eh,036h,03eh	; 9a59  A.......c....>6>
	defb 051h,051h,051h,051h,051h,051h,081h,051h,03eh,07fh	; 9a69  QQQQQQ.Q>.

; ----------------------------------------------------------------------
; DATOS mensaje_9a73: "wffw"
;   0x9a73..0x9a79  (6 bytes)
DATA_mensaje_9a73:
	defb 07fh,077h,066h,066h,077h,000h	; 9a73

; ----------------------------------------------------------------------
; DATOS caras_y_cuerpos_9a79: Ocho bytes de forma y ocho de color por caracter
;   0x9a79..0x9a93  (26 bytes)
DATA_caras_y_cuerpos_9a79:
	defb 051h,051h,051h,071h,0b1h,0b1h,0b1h,0b1h,063h,0f7h,0f7h,0feh,0b6h,03eh,036h,03eh	; 9a79  QQQq....c....>6>
	defb 0d1h,0d1h,0d1h,0d1h,0d1h,0d1h,0c1h,0d1h,03eh,07fh	; 9a89  ........>.

; ----------------------------------------------------------------------
; DATOS mensaje_9a93: "wffw"
;   0x9a93..0x9a99  (6 bytes)
DATA_mensaje_9a93:
	defb 07fh,077h,066h,066h,077h,000h	; 9a93

; ----------------------------------------------------------------------
; DATOS caras_y_cuerpos_9a99: Ocho bytes de forma y ocho de color por caracter
;   0x9a99..0x9af3  (90 bytes)
DATA_caras_y_cuerpos_9a99:
	defb 0d1h,0d1h,0d1h,091h,0b1h,0b1h,0b1h,0b1h,063h,0f7h,0e3h,0f7h,0f7h,03eh,036h,03eh	; 9a99  ........c....>6>
	defb 0e1h,0e4h,0e4h,0e4h,0e4h,0e1h,081h,0e1h,03eh,07eh,07fh,07fh,0fbh,0f7h,077h,000h	; 9aa9  ........>~....w.
	defb 0e1h,0e1h,0e1h,0e1h,0e1h,051h,0b1h,0b1h,063h,0f7h,0e3h,0f7h,0f7h,03eh,036h,03eh	; 9ab9  .....Q..c....>6>
	defb 081h,08fh,08fh,08fh,08fh,081h,0a1h,081h,03eh,07eh,07fh,07fh,0fbh,0f7h,077h,000h	; 9ac9  ........>~....w.
	defb 081h,081h,081h,081h,081h,061h,0b1h,0b1h,062h,0f7h,0c1h,0f7h,0f7h,07eh,03eh,03eh	; 9ad9  .....a..b....~>>
	defb 0f1h,0f8h,0f8h,0f8h,0f8h,0f1h,021h,0f1h,055h,02ah	; 9ae9  ......!.U*

; ----------------------------------------------------------------------
; DATOS mensaje_9af3: "3wffw"
;   0x9af3..0x9af9  (6 bytes)
DATA_mensaje_9af3:
	defb 033h,077h,066h,066h,077h,000h	; 9af3

; ----------------------------------------------------------------------
; DATOS caras_y_cuerpos_9af9: Ocho bytes de forma y ocho de color por caracter
;   0x9af9..0x9b41  (72 bytes)
DATA_caras_y_cuerpos_9af9:
	defb 0f1h,01fh,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,008h,03ch,07eh,076h,0c9h,076h,0c1h,09dh	; 9af9  .........<~v.v..
	defb 0f1h,0f1h,0f1h,0f1h,0f8h,0f1h,0fbh,0b1h,000h,000h,038h,044h,044h,024h,004h,008h	; 9b09  ..........8DD$..
	defb 061h,061h,061h,061h,061h,061h,061h,061h,008h,008h,008h,01dh,01fh,00eh,008h,008h	; 9b19  aaaaaaaa........
	defb 061h,061h,061h,0b1h,0b1h,0b1h,061h,061h,004h,004h,004h,004h,004h,000h,000h,000h	; 9b29  aaa...aa........
	defb 061h,061h,061h,061h,061h,061h,061h,061h	; 9b39  aaaaaaaa

; ======================================================================
; CODIGO 0x9b41..0x9caf  (366 bytes)
; ======================================================================


dibuja_el_cuerpo_p6:
	ld a,(ix+031h)		;9b41   ; 1 y 2, la lampara; 4, rubi; 8, zafiro; 10h, es un clon
	and 003h		;9b44
	jr nz,dibuja_el_cuerpo_p7		;9b46
	ld a,(ix+010h)		;9b48   ; su arma; FFh, es el genio
	or a			;9b4b
	jp nz,con_arma_p1		;9b4c
	ld a,(ix+02bh)		;9b4f   ; su nivel de mago: 0, es guerrero
	or a			;9b52
	jr nz,con_arma		;9b53
dibuja_el_cuerpo_p7:
	push hl			;9b55
	ld de,000f8h		;9b56   ; una fila mas abajo y un caracter a la izquierda
	add hl,de			;9b59
	ex de,hl			;9b5a
	ld hl,0a246h		;9b5b
	call escribe_hasta_el_cero_2_p2		;9b5e
	ld a,(ix+031h)		;9b61   ; 1 y 2, la lampara; 4, rubi; 8, zafiro; 10h, es un clon
	and 003h		;9b64
	jr z,dibuja_el_cuerpo_p10		;9b66
	pop hl			;9b68
	push hl			;9b69
	ld de,0fff8h		;9b6a   ; fila 255, punto 248
	add hl,de			;9b6d
	ex de,hl			;9b6e
	push de			;9b6f
	call busca_al_genio		;9b70   ; en EC98, su puesto
	pop de			;9b73
	or a			;9b74
	jr z,dibuja_el_cuerpo_p8		;9b75
	ld b,a			;9b77
	ld a,(0e8b2h)		;9b78   ; cual se dibuja, o en que fila esta la flecha
	cp b			;9b7b
	jr nz,dibuja_el_cuerpo_p8		;9b7c
	ld hl,0a5c6h		;9b7e
	jr dibuja_el_cuerpo_p9		;9b81
dibuja_el_cuerpo_p8:
	ld hl,0a5a6h		;9b83
dibuja_el_cuerpo_p9:
	call escribe_hasta_el_cero_2_p2		;9b86
dibuja_el_cuerpo_p10:
	pop hl			;9b89
dibuja_el_escudo:
	ld a,(ix+014h)		;9b8a   ; su escudo
	or a			;9b8d
	jr nz,con_escudo		;9b8e
	ld a,(ix+016h)		;9b90   ; su armadura
	cp 006h		;9b93
	ret z			;9b95
	push hl			;9b96
	ld de,00108h		;9b97   ; una fila mas abajo y un caracter a la derecha
	add hl,de			;9b9a
	ex de,hl			;9b9b
	ld hl,0a256h		;9b9c
	call escribe_hasta_el_cero_2_p2		;9b9f
	pop hl			;9ba2
	ret			;9ba3
con_escudo:
	push hl			;9ba4
	ld de,0a546h		;9ba5
	dec a			;9ba8
	ld l,a			;9ba9
	ld h,000h		;9baa
	call por_dieciseis		;9bac   ; HL por dieciseis
	add hl,hl			;9baf   ; por 2
	add hl,de			;9bb0
	ex de,hl			;9bb1
	pop hl			;9bb2
	push hl			;9bb3
	ld bc,00108h		;9bb4
	add hl,bc			;9bb7
	ex de,hl			;9bb8
	ld b,002h		;9bb9
	call pinta_varios_caracteres		;9bbb   ; uno debajo de otro
	pop hl			;9bbe
	ret			;9bbf
con_arma:
	push hl			;9bc0
	ld de,00008h		;9bc1
	or a			;9bc4   ; sin acarreo, para restar
	sbc hl,de		;9bc5
	ex de,hl			;9bc7
	push de			;9bc8
	ld de,09b11h		;9bc9
	xor a			;9bcc
	jr con_arma_p2		;9bcd
con_arma_p1:
	push hl			;9bcf
	ld de,00008h		;9bd0
	or a			;9bd3   ; sin acarreo, para restar
	sbc hl,de		;9bd4
	ex de,hl			;9bd6
	push de			;9bd7
	dec a			;9bd8
	ld de,0a396h		;9bd9
con_arma_p2:
	ld l,a			;9bdc
	ld h,000h		;9bdd
	push hl			;9bdf
	call por_dieciseis		;9be0   ; HL por dieciseis
	add hl,hl			;9be3   ; por 2
	push hl			;9be4
	pop bc			;9be5
	pop hl			;9be6
	call por_dieciseis		;9be7   ; HL por dieciseis
	add hl,bc			;9bea
	add hl,de			;9beb
	pop de			;9bec
	ld b,003h		;9bed
	call pinta_varios_caracteres		;9bef   ; uno debajo de otro
	pop hl			;9bf2
	jr dibuja_el_escudo		;9bf3
dibuja_las_piernas:
	push hl			;9bf5
	ld de,00200h		;9bf6   ; dos filas mas abajo
	add hl,de			;9bf9
	ex de,hl			;9bfa
	ld hl,0a276h		;9bfb
	call escribe_hasta_el_cero_2_p2		;9bfe
	pop hl			;9c01
	ret			;9c02
pinta_varios_caracteres:		; uno debajo de otro
	push bc			;9c03
	call escribe_hasta_el_cero_2_p2		;9c04
	ld bc,00010h		;9c07   ; el dibujo siguiente
	add hl,bc			;9c0a
	ex de,hl			;9c0b
	ld bc,00100h		;9c0c   ; una fila mas abajo
	add hl,bc			;9c0f
	ex de,hl			;9c10
	pop bc			;9c11
	djnz pinta_varios_caracteres		;9c12
	ret			;9c14
ficha_de:		; IX, los datos del numero A
	push hl			;9c15
	push bc			;9c16
	cp 00bh		;9c17
	jr nc,ficha_de_los_demas		;9c19   ; los otros bichos, de dieciocho
	ld hl,0e8b9h		;9c1b   ; los once primeros, de 40 bytes
	ld de,00039h		;9c1e
ficha_de_p1:
	or a			;9c21
	jr z,ficha_de_p2		;9c22
	add hl,de			;9c24
	dec a			;9c25
	jr ficha_de_p1		;9c26
ficha_de_p2:
	push hl			;9c28
	pop ix		;9c29
	pop bc			;9c2b
	pop hl			;9c2c
	ret			;9c2d
ficha_de_los_demas:		; los otros bichos, de dieciocho
	ld hl,0eb2ch		;9c2e   ; las de los demas, de dieciocho
	ld b,00bh		;9c31
	sub b			;9c33
	ld de,00031h		;9c34
	jr ficha_de_p1		;9c37
borra_los_nombres:		; las diez filas de los nombres
	ld hl,(0f3cbh)		;9c39   ; la tabla de los dibujos de los caracteres
	ld de,00110h		;9c3c   ; fila 1, punto 16
	add hl,de			;9c3f
	push hl			;9c40
	ld b,00ah		;9c41
	ld de,00100h		;9c43
borra_los_nombres_p1:
	push bc			;9c46
	ld bc,00078h		;9c47
	xor a			;9c4a   ; nada
	call 00056h		;9c4b   ; BIOS FILVRM - Fills VRAM with value
	push hl			;9c4e
	push de			;9c4f
	ld de,(0e823h)		;9c50   ; de la forma a su color, en la VRAM
	add hl,de			;9c54
	ld bc,00078h		;9c55
	ld a,0f0h		;9c58
	call 00056h		;9c5a   ; BIOS FILVRM - Fills VRAM with value
	pop de			;9c5d
	pop hl			;9c5e
	pop bc			;9c5f
	add hl,de			;9c60
	djnz borra_los_nombres_p1		;9c61
	pop hl			;9c63
	ld de,(0e823h)		;9c64   ; de la forma a su color, en la VRAM
	add hl,de			;9c68
	ld b,00ah		;9c69   ; 10 veces
	ld de,00100h		;9c6b
borra_los_nombres_p2:
	push bc			;9c6e
	ld bc,00078h		;9c6f
	xor a			;9c72   ; nada
	call 00056h		;9c73   ; BIOS FILVRM - Fills VRAM with value
	pop bc			;9c76
	add hl,de			;9c77
	djnz borra_los_nombres_p2		;9c78
	ret			;9c7a
borra_los_nombres_p3:
	call borra_las_barras		;9c7b
	ld hl,(0f3cbh)		;9c7e   ; la tabla de los dibujos de los caracteres
	ld de,00e10h		;9c81   ; fila 14, punto 16
	add hl,de			;9c84
	push hl			;9c85
	ld b,003h		;9c86   ; 3 veces
	ld de,00100h		;9c88
borra_los_nombres_p4:
	push bc			;9c8b
	ld bc,00078h		;9c8c
	xor a			;9c8f   ; nada
	call 00056h		;9c90   ; BIOS FILVRM - Fills VRAM with value
	pop bc			;9c93
	add hl,de			;9c94
	djnz borra_los_nombres_p4		;9c95
	pop hl			;9c97
	ld de,(0e823h)		;9c98   ; de la forma a su color, en la VRAM
	add hl,de			;9c9c
	ld b,003h		;9c9d   ; 3 veces
	ld de,00100h		;9c9f
borra_los_nombres_p5:
	push bc			;9ca2
	ld bc,00078h		;9ca3
	xor a			;9ca6   ; nada
	call 00056h		;9ca7   ; BIOS FILVRM - Fills VRAM with value
	pop bc			;9caa
	add hl,de			;9cab
	djnz borra_los_nombres_p5		;9cac
	ret			;9cae

; ----------------------------------------------------------------------
; DATOS mensaje_9caf: Un texto corto: fila, huecos o signos
;   0x9caf..0x9cb1  (2 bytes)
DATA_mensaje_9caf:
	defb 000h,00dh	; 9caf

; ----------------------------------------------------------------------
; DATOS mensaje_9cb1: un texto vacio
;   0x9cb1..0x9cb4  (3 bytes)
DATA_mensaje_9cb1:
	defb 020h,020h,000h	; 9cb1

; ----------------------------------------------------------------------
; DATOS mensaje_9cb4: Un texto corto: fila, huecos o signos
;   0x9cb4..0x9cb6  (2 bytes)
DATA_mensaje_9cb4:
	defb 00dh,00dh	; 9cb4

; ----------------------------------------------------------------------
; DATOS mensaje_9cb6: un texto vacio
;   0x9cb6..0x9cb9  (3 bytes)
DATA_mensaje_9cb6:
	defb 020h,020h,000h	; 9cb6

; ======================================================================
; CODIGO 0x9cb9..0x9d17  (94 bytes)
; ======================================================================


ya_esta:		; Z, si hay uno con el mismo nombre
	ld a,(0e8b4h)		;9cb9   ; cuantos son en el grupo
	or a			;9cbc
	jr z,ya_esta_p6		;9cbd
	ld b,a			;9cbf
	ld de,0e8f2h		;9cc0   ; las fichas del grupo, de 57 bytes
ya_esta_p1:
	push de			;9cc3
	ld hl,0e8b9h		;9cc4   ; una ficha suelta: la que se hace, se carga o se guarda
ya_esta_p2:
	ld a,(de)			;9cc7
	or a			;9cc8
	jr z,ya_esta_p3		;9cc9
	cp (hl)			;9ccb   ; una ficha suelta: la que se hace, se carga o se guarda
	jr nz,ya_esta_p4		;9ccc
	inc hl			;9cce
	inc de			;9ccf
	jr ya_esta_p2		;9cd0
ya_esta_p3:
	pop de			;9cd2
	ld a,(hl)			;9cd3
	or a			;9cd4
	ret z			;9cd5
	jr ya_esta_p5		;9cd6
ya_esta_p4:
	pop de			;9cd8
ya_esta_p5:
	ex de,hl			;9cd9
	ld de,00039h		;9cda
	add hl,de			;9cdd
	ex de,hl			;9cde
	djnz ya_esta_p1		;9cdf
ya_esta_p6:
	call no_es_cero		;9ce1
	ret			;9ce4
no_es_cero:
	ld a,0ffh		;9ce5
	or a			;9ce7
	ret			;9ce8
espera_RETURN_2:
	call 00156h		;9ce9   ; BIOS KILBUF - Clears keyboard buffer
espera_RETURN_2_p1:
	call 0009fh		;9cec   ; BIOS CHGET - One character input (waiting)
	cp 00dh		;9cef
	jr nz,espera_RETURN_2_p1		;9cf1
	ret			;9cf3
si_o_no:		; Z, si
	call 00156h		;9cf4   ; BIOS KILBUF - Clears keyboard buffer
	call 0009fh		;9cf7   ; BIOS CHGET - One character input (waiting)
	cp 079h		;9cfa   ; ¿"y"?
	ret z			;9cfc
	cp 059h		;9cfd   ; ¿"Y"?
	ret z			;9cff
	cp 06eh		;9d00   ; ¿"n"?
	jr z,si_o_no_p1		;9d02
	cp 04eh		;9d04   ; ¿"N"?
	jr z,si_o_no_p1		;9d06
	jr si_o_no		;9d08   ; Z, si
si_o_no_p1:
	call no_es_cero		;9d0a
	ret			;9d0d
escribe_hasta_el_cero_2:		; lo escribe
	ld a,(hl)			;9d0e
	or a			;9d0f
	ret z			;9d10
	call escribe_una_letra		;9d11   ; una letra, donde toque
	inc hl			;9d14
	jr escribe_hasta_el_cero_2		;9d15   ; lo escribe

; ----------------------------------------------------------------------
; DATOS mensaje_9d17: "Loading..."
;   0x9d17..0x9d25  (14 bytes)
DATA_mensaje_9d17:
	defb 014h,020h,020h,04ch,06fh,061h,064h,069h,06eh,067h,02eh,02eh,02eh,000h	; 9d17  .  Loading....

; ----------------------------------------------------------------------
; DATOS mensaje_9d25: "この データは"
;   0x9d25..0x9d33  (14 bytes)
DATA_mensaje_9d25:
	defb 012h,020h,0bah,0c9h,020h,05ch,0c3h,0deh,0b0h,0c0h,05ch,0cah,020h,000h	; 9d25  . .. \....\. .

; ----------------------------------------------------------------------
; DATOS mensaje_9d33: "の ものです。"
;   0x9d33..0x9d3c  (9 bytes)
DATA_mensaje_9d33:
	defb 0c9h,020h,0d3h,0c9h,0c3h,0deh,0bdh,0a1h,000h	; 9d33  . .......

; ----------------------------------------------------------------------
; DATOS mensaje_9d3c: "なかまに くわえますか ? [Y/N]"
;   0x9d3c..0x9d53  (23 bytes)
DATA_mensaje_9d3c:
	defb 014h,020h,0c5h,0b6h,0cfh,0c6h,020h,0b8h,0dch,0b4h,0cfh,0bdh,0b6h,020h,020h,03fh	; 9d3c  . .... ......  ?
	defb 020h,05bh,059h,02fh,04eh,05dh,000h	; 9d4c

; ----------------------------------------------------------------------
; DATOS mensaje_9d53: un texto vacio
;   0x9d53..0x9d58  (5 bytes)
DATA_mensaje_9d53:
	defb 014h,020h,020h,020h,000h	; 9d53

; ----------------------------------------------------------------------
; DATOS mensaje_9d58: "は すでに います。"
;   0x9d58..0x9d64  (12 bytes)
DATA_mensaje_9d58:
	defb 0cah,020h,0bdh,0c3h,0deh,0c6h,020h,0b2h,0cfh,0bdh,0a1h,000h	; 9d58  . .... .....

; ----------------------------------------------------------------------
; DATOS mensaje_9d64: "は ここには いません。"
;   0x9d64..0x9d71  (13 bytes)
DATA_mensaje_9d64:
	defb 0cah,020h,0bah,0bah,0c6h,0cah,020h,0b2h,0cfh,0beh,0ddh,0a1h,000h	; 9d64  . .... ......

; ----------------------------------------------------------------------
; DATOS mensaje_9d71: "もうひとり くわえますか ? [Y/N]"
;   0x9d71..0x9d88  (23 bytes)
DATA_mensaje_9d71:
	defb 016h,020h,0d3h,0b3h,0cbh,0c4h,0d8h,020h,0b8h,0dch,0b4h,0cfh,0bdh,0b6h,020h,03fh	; 9d71  . ..... ...... ?
	defb 020h,05bh,059h,02fh,04eh,05dh,000h	; 9d81

; ----------------------------------------------------------------------
; DATOS mensaje_9d88: "カセットの じゅんびを してください [RET]"
;   0x9d88..0x9da9  (33 bytes)
DATA_mensaje_9d88:
	defb 014h,020h,020h,05ch,0b6h,0beh,0afh,0c4h,05ch,0c9h,020h,0bch,0deh,0adh,0ddh,0cbh	; 9d88  .  \....\. .....
	defb 0deh,0a6h,020h,0bch,0c3h,0b8h,0c0h,0deh,0bbh,0b2h,020h,05bh,052h,045h,054h,05dh	; 9d98  .. ....... [RET]
	defb 000h	; 9da8

; ----------------------------------------------------------------------
; DATOS mensaje_9da9: "ロード エラーです [ANY KEY]"
;   0x9da9..0x9dc4  (27 bytes)
DATA_mensaje_9da9:
	defb 016h,020h,020h,05ch,0dbh,0b0h,0c4h,0deh,020h,0b4h,0d7h,0b0h,05ch,0c3h,0deh,0bdh	; 9da9  .  \.... ...\...
	defb 020h,05bh,041h,04eh,059h,020h,04bh,045h,059h,05dh,000h	; 9db9   [ANY KEY].

; ======================================================================
; CODIGO 0x9dc4..0x9e7e  (186 bytes)
; ======================================================================


escribe_hasta_el_cero_2_p1:
	ld hl,(0f3cbh)		;9dc4   ; la tabla de los dibujos de los caracteres
	push hl			;9dc7
	ld de,00348h		;9dc8   ; fila 3, punto 72
	add hl,de			;9dcb
	xor a			;9dcc   ; nada
	ld bc,000a0h		;9dcd
	call 00056h		;9dd0   ; BIOS FILVRM - Fills VRAM with value
	pop hl			;9dd3
	ld de,00828h		;9dd4   ; fila 8, punto 40
	add hl,de			;9dd7
	ld bc,00008h		;9dd8
	xor a			;9ddb   ; nada
	call 00056h		;9ddc   ; BIOS FILVRM - Fills VRAM with value
	push hl			;9ddf
	ld de,(0e823h)		;9de0   ; de la forma a su color, en la VRAM
	add hl,de			;9de4
	ld bc,00008h		;9de5
	xor a			;9de8   ; nada
	call 00056h		;9de9   ; BIOS FILVRM - Fills VRAM with value
	pop hl			;9dec
	ld de,000f8h		;9ded   ; una fila mas abajo y un caracter a la izquierda
	add hl,de			;9df0
	ld bc,00018h		;9df1
	xor a			;9df4   ; nada
	call 00056h		;9df5   ; BIOS FILVRM - Fills VRAM with value
	ld de,00108h		;9df8   ; una fila mas abajo y un caracter a la derecha
	add hl,de			;9dfb
	ld bc,00008h		;9dfc
	xor a			;9dff   ; nada
	call 00056h		;9e00   ; BIOS FILVRM - Fills VRAM with value
	ret			;9e03
escribe_hasta_el_cero_2_p2:
	push hl			;9e04
	push de			;9e05
	push hl			;9e06
	push de			;9e07
	ld bc,00008h		;9e08
	call 0005ch		;9e0b   ; BIOS LDIRVM - Block transfers to VRAM from memory
	pop de			;9e0e
	ld hl,(0e823h)		;9e0f   ; de la forma a su color, en la VRAM
	add hl,de			;9e12
	ex de,hl			;9e13
	pop hl			;9e14
	push de			;9e15
	ld de,00008h		;9e16   ; un caracter a la derecha
	add hl,de			;9e19
	pop de			;9e1a
	ld bc,00008h		;9e1b
	call 0005ch		;9e1e   ; BIOS LDIRVM - Block transfers to VRAM from memory
	pop de			;9e21
	pop hl			;9e22
	ret			;9e23
graba_en_la_cinta:
	xor a			;9e24
	push hl			;9e25
	push bc			;9e26
	call 000eah		;9e27   ; BIOS TAPOON - Turns on the cassette motor and writes the header
	jr c,lee_de_la_cinta_p3		;9e2a
	ld a,0ffh		;9e2c
	call 000edh		;9e2e   ; BIOS TAPOUT - Writes data on the tape
	jr c,lee_de_la_cinta_p3		;9e31
	pop bc			;9e33
	pop hl			;9e34
graba_en_la_cinta_p1:
	push bc			;9e35
	push hl			;9e36
	ld a,(hl)			;9e37
	call 000edh		;9e38   ; BIOS TAPOUT - Writes data on the tape
	jr c,lee_de_la_cinta_p3		;9e3b
	pop hl			;9e3d
	inc hl			;9e3e
	pop bc			;9e3f
	djnz graba_en_la_cinta_p1		;9e40
	call 000f0h		;9e42   ; BIOS TAPOOF - Stops writing on the tape
	ret			;9e45
lee_de_la_cinta:
	push hl			;9e46
	push bc			;9e47
	call 000e1h		;9e48   ; BIOS TAPION - Reads the header block after turning the cassette motor on
	pop bc			;9e4b
	pop hl			;9e4c
	jr c,fallo_la_cinta		;9e4d   ; con acarreo: ha fallado
	push bc			;9e4f
	push hl			;9e50
	call 000e4h		;9e51   ; BIOS TAPIN - Reads data from the tape
	jr c,lee_de_la_cinta_p3		;9e54
	ld (0e8b8h),a		;9e56   ; un hueco
	cp 0ffh		;9e59
	jr z,lee_de_la_cinta_p2		;9e5b
	pop hl			;9e5d
	pop bc			;9e5e
	ld (hl),a			;9e5f
	inc hl			;9e60
	ld a,038h		;9e61
	ld b,011h		;9e63   ; 17 veces
	sub b			;9e65
	ld b,a			;9e66
lee_de_la_cinta_p1:
	push bc			;9e67
	push hl			;9e68
lee_de_la_cinta_p2:
	call 000e4h		;9e69   ; BIOS TAPIN - Reads data from the tape
	jr c,lee_de_la_cinta_p3		;9e6c
	pop hl			;9e6e
	ld (hl),a			;9e6f
	inc hl			;9e70
	pop bc			;9e71
	djnz lee_de_la_cinta_p1		;9e72
	call 000e7h		;9e74   ; BIOS TAPIOF - Stops reading from the tape
	ret			;9e77
lee_de_la_cinta_p3:
	pop hl			;9e78
	pop bc			;9e79
fallo_la_cinta:		; con acarreo: ha fallado
	call 000f0h		;9e7a   ; BIOS TAPOOF - Stops writing on the tape
	ret			;9e7d

; ----------------------------------------------------------------------
; DATOS flecha: El sprite con el que se escoge la cabeza
;   0x9e7e..0x9e86  (8 bytes)
DATA_flecha:
	defb 000h,010h,038h,054h,092h,010h,010h,010h	; 9e7e  ..8T....

; ----------------------------------------------------------------------
; DATOS caras_y_cuerpos_9e86: Ocho bytes de forma y ocho de color por caracter
;   0x9e86..0x9e8d  (7 bytes)
DATA_caras_y_cuerpos_9e86:
	defb 07eh,0ffh,0e3h,0d5h,0c9h,07eh,036h	; 9e86

; ----------------------------------------------------------------------
; DATOS mensaje_9e8d: "AAKKKあああ~"
;   0x9e8d..0x9e98  (11 bytes)
DATA_mensaje_9e8d:
	defb 01ch,041h,041h,04bh,04bh,04bh,0b1h,0b1h,0b1h,07eh,000h	; 9e8d  .AAKKK...~.

; ----------------------------------------------------------------------
; DATOS caras_y_cuerpos_9e98: Ocho bytes de forma y ocho de color por caracter
;   0x9e98..0xa106  (622 bytes)
DATA_caras_y_cuerpos_9e98:
	defb 0e3h,0d5h,0c9h,07eh,036h,01ch,061h,016h,06bh,06bh,06bh,0b1h,0b1h,0b1h,081h,0c3h	; 9e98  ...~6.a.kkk.....
	defb 0e3h,0d5h,0c9h,07eh,036h,01ch,041h,041h,04bh,04bh,04bh,0b1h,0b1h,0b1h,081h,03ch	; 9ea8  ...~6.AAKKK....<
	defb 0e3h,0d5h,0c9h,07eh,036h,01ch,061h,016h,06bh,06bh,06bh,0b1h,0b1h,0b1h,076h,09dh	; 9eb8  ...~6.a.kkk...v.
	defb 0c1h,0d5h,088h,03eh,036h,01ch,041h,041h,01bh,01bh,01bh,0b1h,0b1h,0b1h,076h,062h	; 9ec8  ...>6.AA......vb
	defb 0c1h,0d5h,088h,03eh,036h,01ch,061h,016h,01bh,01bh,01bh,0b1h,0b1h,0b1h,01ch,01ch	; 9ed8  ...>6.a.........
	defb 0c1h,0d5h,088h,03eh,022h,01ch,041h,041h,01bh,01bh,01bh,0b1h,0b1h,0b1h,01ch,0e3h	; 9ee8  ...>".AA........
	defb 0c1h,0d5h,088h,03eh,022h,01ch,061h,016h,01bh,01bh,01bh,0b1h,0b1h,0b1h,03eh,07fh	; 9ef8  ...>".a.......>.
	defb 0e3h,0d5h,0c9h,07fh,036h,01ch,041h,041h,04bh,04bh,04bh,041h,041h,041h,03eh,080h	; 9f08  ....6.AAKKKAAA>.
	defb 0e3h,0d5h,0c9h,07eh,036h,01ch,061h,016h,06bh,06bh,06bh,061h,061h,061h,008h,09dh	; 9f18  ...~6.a.kkkaaa..
	defb 0c1h,0d5h,0c9h,07fh,036h,01ch,041h,041h,04bh,04bh,04bh,041h,041h,041h,008h,062h	; 9f28  ....6.AAKKKAAA.b
	defb 0c1h,0d5h,0c9h,07eh,036h,01ch,061h,016h,06bh,06bh,06bh,061h,061h,061h,095h,07fh	; 9f38  ...~6.a.kkkaaa..
	defb 0c1h,0d5h,088h,03eh,022h,01ch,041h,041h,04bh,04bh,01bh,0b1h,0b1h,0b1h,095h,080h	; 9f48  ...>".AAKK......
	defb 0c1h,0d5h,088h,03eh,022h,01ch,061h,016h,06bh,06bh,01bh,0b1h,0b1h,0b1h,03eh,07fh	; 9f58  ...>".a.kk....>.
	defb 0e3h,0d5h,088h,0c1h,0c9h,0e3h,041h,041h,04bh,04bh,04bh,04bh,04bh,04bh,03eh,080h	; 9f68  ......AAKKKKKK>.
	defb 0e3h,0d5h,088h,0c1h,0c9h,0e3h,061h,016h,06bh,06bh,06bh,06bh,06bh,06bh,049h,03eh	; 9f78  ......a.kkkkkkI>
	defb 0e3h,0d5h,088h,03eh,022h,01ch,041h,041h,04bh,01bh,01bh,041h,041h,041h,049h,0c1h	; 9f88  ...>".AAK..AAAI.
	defb 0e3h,0d5h,088h,03eh,022h,01ch,061h,016h,06bh,01bh,01bh,061h,061h,061h,008h,01ch	; 9f98  ...>".a.k..aaa..
	defb 0c1h,0d5h,088h,03eh,036h,01ch,041h,041h,01bh,01bh,01bh,041h,041h,041h,008h,0e3h	; 9fa8  ...>6.AA...AAA..
	defb 0c1h,0d5h,088h,03eh,036h,01ch,061h,016h,01bh,01bh,01bh,061h,061h,061h,07eh,0bfh	; 9fb8  ...>6.a....aaa~.
	defb 0e3h,0d5h,0c9h,07eh,036h,01ch,0d1h,0d0h,0dbh,0dbh,0dbh,0b1h,0b1h,0b1h,07eh,0ffh	; 9fc8  ...~6.........~.
	defb 0e3h,0d5h,0c9h,07eh,036h,01ch,0c1h,0c1h,0cbh,0cbh,0cbh,0b1h,0b1h,0b1h,081h,0c3h	; 9fd8  ...~6...........
	defb 0e3h,0d5h,0c9h,07eh,036h,01ch,0d1h,0d1h,0dbh,0dbh,0dbh,0b1h,0b1h,0b1h,081h,0c3h	; 9fe8  ...~6...........
	defb 0e3h,0d5h,0c9h,07eh,036h,01ch,001h,0c1h,0cbh,0cbh,0cbh,0b1h,0b1h,0b1h,076h,09dh	; 9ff8  ...~6.........v.
	defb 0c1h,0d5h,088h,03eh,036h,01ch,0d1h,0d1h,01bh,01bh,01bh,0b1h,0b1h,0b1h,076h,09dh	; a008  ...>6.........v.
	defb 0c1h,0d5h,088h,03eh,036h,01ch,0c1h,0c1h,01bh,01bh,01bh,0b1h,0b1h,0b1h,01ch,01ch	; a018  ...>6...........
	defb 0c1h,0d5h,088h,03eh,022h,01ch,0d1h,0d1h,01bh,01bh,01bh,0b1h,0b1h,0b1h,01ch,01ch	; a028  ...>"...........
	defb 0c1h,0d5h,088h,03eh,022h,01ch,0c1h,0c1h,01bh,01bh,01bh,0b1h,0b1h,0b1h,03eh,07fh	; a038  ...>".........>.
	defb 0e3h,0d5h,0c9h,07fh,036h,01ch,0d1h,0d1h,0dbh,0dbh,0dbh,0d1h,0d1h,0d1h,03eh,07fh	; a048  ....6.........>.
	defb 0e3h,0d5h,0c9h,07fh,036h,01ch,0c1h,0c1h,0cbh,0cbh,0cbh,0c1h,0c1h,0c1h,008h,09dh	; a058  ....6...........
	defb 0c1h,0d5h,0c9h,07fh,036h,01ch,0d1h,0d1h,0dbh,0dbh,0dbh,0d1h,0d1h,0d1h,008h,09dh	; a068  ....6...........
	defb 0c1h,0d5h,0c9h,07fh,036h,01ch,0c1h,0c1h,0cbh,0cbh,0cbh,0c1h,0c1h,0c1h,095h,07fh	; a078  ....6...........
	defb 0c1h,0d5h,088h,03eh,022h,01ch,0d1h,0d1h,0dbh,0dbh,01bh,0b1h,0b1h,0b1h,095h,07fh	; a088  ...>"...........
	defb 0c1h,0d5h,088h,03eh,022h,01ch,0c1h,0c1h,0cbh,0cbh,01bh,0b1h,0b1h,0b1h,03eh,07fh	; a098  ...>".........>.
	defb 0e3h,0d5h,088h,0c1h,0c9h,0e3h,0d1h,0d1h,0dbh,0dbh,0dbh,0dbh,0dbh,0dbh,03eh,07fh	; a0a8  ..............>.
	defb 0e3h,0d5h,088h,0c1h,0c9h,0e3h,0c1h,0c1h,0cbh,0cbh,0cbh,0cbh,0cbh,0cbh,049h,03eh	; a0b8  ..............I>
	defb 0c1h,0d5h,088h,03eh,022h,01ch,0d1h,0d1h,0dbh,01bh,01bh,0d1h,0d1h,0d1h,049h,03eh	; a0c8  ...>".........I>
	defb 0e1h,0d5h,088h,03eh,022h,01ch,0c1h,0c1h,0cbh,01bh,01bh,0c1h,0c1h,0c1h,008h,01ch	; a0d8  ...>"...........
	defb 0c1h,0d5h,088h,03eh,036h,01ch,0d1h,0d1h,01bh,01bh,01bh,0d1h,0d1h,0d1h,008h,01ch	; a0e8  ...>6...........
	defb 0c1h,0d5h,088h,03eh,036h,01ch,0c1h,0c1h,01bh,01bh,01bh,0c1h,0c1h,0c1h	; a0f8  ...>6.........

; ----------------------------------------------------------------------
; DATOS ropas: Veinte
;   0xa106..0xa246  (320 bytes)
DATA_ropas:
	defb 063h,0fbh,0f7h,0afh,01eh,03eh,03eh,07fh,091h,091h,091h,091h,091h,0c1h,091h,091h	; a106  c....>>.........
	defb 063h,0fbh,0f7h,0afh,01eh,03eh,03eh,07fh,051h,051h,051h,051h,051h,061h,051h,051h	; a116  c....>>.QQQQQaQQ
	defb 063h,0fbh,0f7h,0afh,01eh,03eh,03eh,07fh,031h,031h,031h,031h,031h,0f1h,031h,031h	; a126  c....>>.11111.11
	defb 063h,0fbh,0f7h,0afh,01eh,03eh,03eh,07fh,0e1h,0e1h,0e1h,0e1h,0e1h,091h,0e1h,0e1h	; a136  c....>>.........
	defb 063h,0fbh,0f7h,0afh,01eh,03eh,03eh,07fh,0d1h,0d1h,0d1h,0d1h,0d1h,0a1h,0d1h,0d1h	; a146  c....>>.........
	defb 063h,0ddh,0ebh,0b7h,036h,03eh,036h,07fh,091h,091h,091h,091h,091h,0c1h,091h,091h	; a156  c...6>6.........
	defb 063h,0ddh,0ebh,0b7h,036h,03eh,036h,07fh,051h,051h,051h,051h,051h,061h,051h,051h	; a166  c...6>6.QQQQQaQQ
	defb 063h,0ddh,0ebh,0b7h,036h,03eh,036h,07fh,031h,031h,031h,031h,031h,0f1h,031h,031h	; a176  c...6>6.11111.11
	defb 063h,0ddh,0ebh,0b7h,036h,03eh,036h,07fh,0e1h,0e1h,0e1h,0e1h,0e1h,091h,0e1h,0e1h	; a186  c...6>6.........
	defb 063h,0ddh,0ebh,0b7h,036h,03eh,036h,07fh,0d1h,0d1h,0d1h,0d1h,0d1h,0a1h,0d1h,0d1h	; a196  c...6>6.........
	defb 063h,0f7h,0ebh,0b7h,02ah,03eh,03eh,07fh,091h,091h,091h,091h,091h,0c1h,091h,091h	; a1a6  c...*>>.........
	defb 063h,0f7h,0ebh,0b7h,02ah,03eh,03eh,07fh,051h,051h,051h,051h,051h,061h,051h,051h	; a1b6  c...*>>.QQQQQaQQ
	defb 063h,0f7h,0ebh,0b7h,02ah,03eh,03eh,07fh,031h,031h,031h,031h,031h,0f1h,031h,031h	; a1c6  c...*>>.11111.11
	defb 063h,0f7h,0ebh,0b7h,02ah,03eh,03eh,07fh,0e1h,0e1h,0e1h,0e1h,0e1h,091h,0e1h,0e1h	; a1d6  c...*>>.........
	defb 063h,0f7h,0ebh,0b7h,02ah,03eh,03eh,07fh,0d1h,0d1h,0d1h,0d1h,0d1h,0a1h,0d1h,0d1h	; a1e6  c...*>>.........
	defb 063h,0ffh,0ffh,0bfh,03eh,03eh,03eh,07fh,091h,091h,091h,091h,091h,0c1h,091h,091h	; a1f6  c...>>>.........
	defb 063h,000h,000h,0bfh,03eh,03eh,03eh,07fh,051h,075h,075h,051h,051h,061h,051h,051h	; a206  c...>>>.QuuQQaQQ
	defb 063h,0ffh,0ffh,0bfh,03eh,03eh,03eh,07fh,031h,031h,031h,031h,031h,0f1h,031h,031h	; a216  c...>>>.11111.11
	defb 063h,0ffh,0ffh,0bfh,03eh,03eh,03eh,07fh,0e1h,0e1h,0e1h,0e1h,0e1h,091h,0e1h,0e1h	; a226  c...>>>.........
	defb 063h,0ffh,0ffh,040h,03eh,03eh,03eh,07fh,0d1h,0d1h,0d1h,01dh,0d1h,0a1h,0d1h,0d1h	; a236  c..@>>>.........

; ----------------------------------------------------------------------
; DATOS caras_y_cuerpos_a246: Ocho bytes de forma y ocho de color por caracter
;   0xa246..0xa26d  (39 bytes)
DATA_caras_y_cuerpos_a246:
	defb 008h,01ch,00dh,007h,003h,000h,000h,000h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,001h	; a246  ................
	defb 000h,080h,0c0h,060h,060h,0c0h,080h,000h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,071h	; a256  ...``..........q
	defb 07fh,0ffh,0ffh,0bfh,03eh,03eh,03eh	; a266

; ----------------------------------------------------------------------
; DATOS mensaje_a26d: ">ああああああああ633cffw"
;   0xa26d..0xa27e  (17 bytes)
DATA_mensaje_a26d:
	defb 03eh,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,036h,033h,033h,063h,066h,066h,077h	; a26d  >........633cffw
	defb 000h	; a27d

; ----------------------------------------------------------------------
; DATOS caras_y_cuerpos_a27e: Ocho bytes de forma y ocho de color por caracter
;   0xa27e..0xa286  (8 bytes)
DATA_caras_y_cuerpos_a27e:
	defb 0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h	; a27e  ........

; ----------------------------------------------------------------------
; DATOS caras_y_cuerpos_a286: Ocho bytes de forma y ocho de color por caracter
;   0xa286..0xa297  (17 bytes)
DATA_caras_y_cuerpos_a286:
	defb 063h,008h,014h,0f7h,0b6h,02ah,036h,077h,081h,018h,018h,081h,081h,0b1h,081h,081h	; a286  c....*6w........
	defb 06bh	; a296

; ----------------------------------------------------------------------
; DATOS mensaje_a297: "6bffw"
;   0xa297..0xa29e  (7 bytes)
DATA_mensaje_a297:
	defb 07fh,036h,062h,066h,066h,077h,000h	; a297

; ----------------------------------------------------------------------
; DATOS caras_y_cuerpos_a29e: Ocho bytes de forma y ocho de color por caracter
;   0xa29e..0xa29f  (1 bytes)
DATA_caras_y_cuerpos_a29e:
	defb 081h	; a29e

; ----------------------------------------------------------------------
; DATOS mensaje_a29f: "あああああq"UぇUぇ>*Uqqqqqqqq*U6bffw"
;   0xa29f..0xa2be  (31 bytes)
DATA_mensaje_a29f:
	defb 081h,0b1h,0b1h,0b1h,0b1h,0b1h,071h,022h,055h,0aah,055h,0aah,03eh,02ah,055h,071h	; a29f  ......q"U.U.>*Uq
	defb 071h,071h,071h,071h,071h,071h,071h,02ah,055h,036h,062h,066h,066h,077h,000h	; a2af  qqqqqqq*U6bffw.

; ----------------------------------------------------------------------
; DATOS mensaje_a2be: "qqああああああcん"
;   0xa2be..0xa2c9  (11 bytes)
DATA_mensaje_a2be:
	defb 071h,071h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,063h,0ddh,000h	; a2be  qq......c..

; ----------------------------------------------------------------------
; DATOS caras_y_cuerpos_a2c9: Ocho bytes de forma y ocho de color por caracter
;   0xa2c9..0xa2d0  (7 bytes)
DATA_caras_y_cuerpos_a2c9:
	defb 0d5h,0beh,03eh,03eh,055h,071h,075h	; a2c9

; ----------------------------------------------------------------------
; DATOS mensaje_a2d0: "qQqQq~~6bffw"
;   0xa2d0..0xa2de  (14 bytes)
DATA_mensaje_a2d0:
	defb 015h,071h,051h,071h,051h,071h,07eh,07eh,036h,062h,066h,066h,077h,000h	; a2d0  .qQqQq~~6bffw.

; ----------------------------------------------------------------------
; DATOS mensaje_a2de: "Wqあああああqcん"
;   0xa2de..0xa2e9  (11 bytes)
DATA_mensaje_a2de:
	defb 057h,071h,0b1h,0b1h,0b1h,0b1h,0b1h,071h,063h,0ddh,000h	; a2de  Wq.....qc..

; ----------------------------------------------------------------------
; DATOS caras_y_cuerpos_a2e9: Ocho bytes de forma y ocho de color por caracter
;   0xa2e9..0xa2f7  (14 bytes)
DATA_caras_y_cuerpos_a2e9:
	defb 0d5h,0beh,03eh,07eh,055h,071h,075h,015h,071h,051h,071h,051h,071h,03eh	; a2e9  ..>~Uqu.qQqQq>

; ----------------------------------------------------------------------
; DATOS mensaje_a2f7: "vvffw"
;   0xa2f7..0xa2fe  (7 bytes)
DATA_mensaje_a2f7:
	defb 081h,076h,076h,066h,066h,077h,000h	; a2f7

; ----------------------------------------------------------------------
; DATOS caras_y_cuerpos_a2fe: Ocho bytes de forma y ocho de color por caracter
;   0xa2fe..0xa318  (26 bytes)
DATA_caras_y_cuerpos_a2fe:
	defb 057h,047h,041h,071h,051h,071h,071h,071h,063h,0f7h,0c1h,0f7h,0b6h,03eh,036h,06bh	; a2fe  WGAqQqqqc....>6k
	defb 081h,087h,087h,087h,081h,071h,081h,081h,0d5h,07eh	; a30e  .....q...~

; ----------------------------------------------------------------------
; DATOS mensaje_a318: "~vffw"
;   0xa318..0xa31e  (6 bytes)
DATA_mensaje_a318:
	defb 07eh,076h,066h,066h,077h,000h	; a318

; ----------------------------------------------------------------------
; DATOS caras_y_cuerpos_a31e: Ocho bytes de forma y ocho de color por caracter
;   0xa31e..0xa323  (5 bytes)
DATA_caras_y_cuerpos_a31e:
	defb 081h,087h,071h,061h,081h	; a31e

; ----------------------------------------------------------------------
; DATOS mensaje_a323: "qq"
;   0xa323..0xa327  (4 bytes)
DATA_mensaje_a323:
	defb 081h,071h,071h,000h	; a323

; ----------------------------------------------------------------------
; DATOS caras_y_cuerpos_a327: Ocho bytes de forma y ocho de color por caracter
;   0xa327..0xa366  (63 bytes)
DATA_caras_y_cuerpos_a327:
	defb 000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h,000h	; a327  ................
	defb 000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h,063h	; a337  ...............c
	defb 0ffh,0f7h,0ffh,0b6h,03eh,036h,03eh,0f1h,0f5h,0f1h,0f1h,0f1h,0a1h,0f1h,0f1h,077h	; a347  ....>6>........w
	defb 07fh,0f7h,07eh,036h,036h,077h,000h,0f1h,0f1h,0f1h,0f1h,0b1h,0b1h,0b1h,071h	; a357  ..~66w........q

; ----------------------------------------------------------------------
; DATOS caras_y_cuerpos_a366: Ocho bytes de forma y ocho de color por caracter
;   0xa366..0xa392  (44 bytes)
DATA_caras_y_cuerpos_a366:
	defb 02ah,0aah,041h,094h,049h,07fh,049h,0e3h,0b4h,04bh,04bh,04bh,04bh,0b4h,04bh,01bh	; a366  *.A.I.I..KKKK.K.
	defb 081h,09dh,07eh,0c9h,088h,077h,03eh,01ch,0f1h,0f1h,03fh,0f1h,013h,031h,031h,0b1h	; a376  ..~..w>...?..11.
	defb 042h,09dh,07eh,0c9h,063h,077h,077h,03eh,0f1h,0f1h,07fh,0f1h	; a386  B.~.cww>....

; ----------------------------------------------------------------------
; DATOS mensaje_a392: "qqq"
;   0xa392..0xa397  (5 bytes)
DATA_mensaje_a392:
	defb 0f1h,071h,071h,071h,000h	; a392

; ----------------------------------------------------------------------
; DATOS caras_y_cuerpos_a397: Ocho bytes de forma y ocho de color por caracter
;   0xa397..0xa503  (364 bytes)
DATA_caras_y_cuerpos_a397:
	defb 000h,000h,000h,000h,000h,008h,008h,0a1h,0a1h,0a1h,0a1h,071h,061h,071h,071h,008h	; a397  ...........qaqq.
	defb 008h,01ch,01dh,01fh,00eh,000h,000h,071h,071h,081h,0b1h,0b1h,0b1h,0b1h,081h,000h	; a3a7  .......qq.......
	defb 000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h,000h	; a3b7  ................
	defb 000h,000h,008h,01ch,014h,01ch,014h,0a1h,091h,0a1h,0a1h,091h,0a1h,091h,0a1h,01ch	; a3c7  ................
	defb 008h,008h,01dh,01fh,00eh,000h,000h,091h,0a1h,091h,0b1h,0b1h,0b1h,0b1h,081h,000h	; a3d7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h,000h	; a3e7  ................
	defb 000h,000h,02ah,01ch,036h,01ch,02ah,071h,051h,071h,071h,051h,071h,051h,071h,008h	; a3f7  ..*.6.*qQqqQqQq.
	defb 008h,008h,01dh,01fh,00eh,000h,000h,081h,081h,081h,0b1h,0b1h,0b1h,0b1h,081h,000h	; a407  ................
	defb 000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h,000h	; a417  ................
	defb 000h,000h,008h,008h,008h,008h,008h,071h,071h,071h,071h,071h,071h,071h,071h,008h	; a427  .......qqqqqqqq.
	defb 008h,01ch,01dh,01fh,00eh,000h,000h,071h,071h,081h,0b1h,0b1h,0b1h,0b1h,081h,000h	; a437  .......qq.......
	defb 000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h,000h	; a447  ................
	defb 000h,008h,048h,068h,074h,068h,048h,071h,081h,061h,051h,051h,071h,051h,051h,008h	; a457  ..HhthHq.aQQqQQ.
	defb 008h,008h,01dh,01fh,00eh,000h,000h,061h,091h,061h,0b1h,0b1h,0b1h,0b1h,081h,000h	; a467  .......a.a......
	defb 000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h,008h	; a477  ................
	defb 008h,008h,008h,008h,008h,008h,008h,071h,071h,071h,071h,061h,091h,061h,091h,008h	; a487  .......qqqqa.a..
	defb 008h,008h,01dh,01fh,00eh,008h,008h,061h,091h,061h,0b1h,0b1h,0b1h,061h,091h,008h	; a497  .......a.a...a..
	defb 008h,008h,008h,008h,008h,008h,000h,061h,091h,061h,091h,061h,091h,061h,081h,008h	; a4a7  .......a.a.a.a..
	defb 008h,008h,008h,008h,008h,008h,008h,071h,071h,071h,071h,071h,071h,071h,071h,008h	; a4b7  .......qqqqqqqq.
	defb 008h,01ch,01dh,01fh,00eh,000h,000h,071h,071h,081h,0b1h,0b1h,0b1h,0b1h,081h,000h	; a4c7  .......qq.......
	defb 000h,000h,000h,040h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h,080h	; a4d7  ...@............
	defb 080h,040h,040h,020h,020h,010h,010h,071h,071h,071h,071h,071h,071h,071h,071h,008h	; a4e7  .@@  ..qqqqqqqq.
	defb 008h,004h,004h,003h,006h,003h,001h,071h,071h,071h,071h,081h	; a4f7  .......qqqq.

; ----------------------------------------------------------------------
; DATOS mensaje_a503: "ああ"
;   0xa503..0xa507  (4 bytes)
DATA_mensaje_a503:
	defb 081h,0b1h,0b1h,000h	; a503

; ----------------------------------------------------------------------
; DATOS caras_y_cuerpos_a507: Ocho bytes de forma y ocho de color por caracter
;   0xa507..0xa546  (63 bytes)
DATA_caras_y_cuerpos_a507:
	defb 000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h,008h	; a507  ................
	defb 048h,048h,0e8h,0f4h,0f4h,0e8h,048h,091h,051h,091h,051h,071h,071h,051h,091h,048h	; a517  HH....H.Q.QqqQ.H
	defb 008h,008h,01dh,01fh,00eh,008h,008h,051h,091h,061h,0b1h,0b1h,0b1h,061h,091h,008h	; a527  .......Q.a...a..
	defb 008h,008h,008h,008h,008h,008h,000h,061h,091h,061h,091h,061h,091h,061h,001h	; a537  .......a.a.a.a.

; ----------------------------------------------------------------------
; DATOS mensaje_a546: Un texto corto: fila, huecos o signos
;   0xa546..0xa548  (2 bytes)
DATA_mensaje_a546:
	defb 000h,07ch	; a546

; ----------------------------------------------------------------------
; DATOS mensaje_a548: "DTTD|"
;   0xa548..0xa54e  (6 bytes)
DATA_mensaje_a548:
	defb 044h,054h,054h,044h,07ch,000h	; a548

; ----------------------------------------------------------------------
; DATOS mensaje_a54e: "qqqqqqqq"
;   0xa54e..0xa557  (9 bytes)
DATA_mensaje_a54e:
	defb 071h,071h,071h,071h,071h,071h,071h,071h,000h	; a54e  qqqqqqqq.

; ----------------------------------------------------------------------
; DATOS caras_y_cuerpos_a557: Ocho bytes de forma y ocho de color por caracter
;   0xa557..0xa5d6  (127 bytes)
DATA_caras_y_cuerpos_a557:
	defb 000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h,01ch	; a557  ................
	defb 077h,049h,049h,077h,049h,049h,02ah,071h,071h,071h,071h,071h,071h,071h,071h,014h	; a567  wIIwII*qqqqqqqq.
	defb 008h,000h,000h,000h,000h,000h,000h,071h,071h,071h,001h,091h,0b1h,001h,001h,01ch	; a577  .......qqq......
	defb 06bh,055h,055h,055h,063h,055h,055h,071h,071h,071h,071h,071h,071h,071h,071h,055h	; a587  kUUUcUUqqqqqqqqU
	defb 055h,02ah,014h,008h,000h,000h,000h,071h,071h,071h,071h,071h,0b1h,001h,001h,000h	; a597  U*.....qqqqq....
	defb 000h,000h,000h,000h,000h,09ah,07dh,011h,011h,011h,011h,011h,0a1h,0a1h,0a1h,03fh	; a5a7  ......}........?
	defb 03ch,000h,01dh,01fh,00eh,008h,008h,0a1h,0a1h,0a1h,0b1h,0b1h,0b1h,011h,011h,038h	; a5b7  <..............8
	defb 038h,07ch,001h,07ch,039h,03ah,01ch,0d0h,0d0h,0d0h,00dh,0d0h,0d0h,0d0h,0d0h	; a5c7  8|.|9:.........

; ======================================================================
; CODIGO 0xa5d6..0xa604  (46 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== VOLVER AL PUEBLO =====
; ----------------------------------------------------------------------
al_pueblo:
	ld a,(0e8b4h)		;a5d6   ; cuantos son en el grupo
	ld b,a			;a5d9
el_casco_en_la_mano:
	push bc			;a5da
	ld a,b			;a5db
	call ficha_de		;a5dc   ; IX, los datos del numero A
	ld a,(ix+012h)		;a5df   ; su cabeza
	ld b,(ix+015h)		;a5e2   ; su casco
	cp b			;a5e5   ; el mejor de los dos
	jr nc,cambiado		;a5e6
	ld c,a			;a5e8
	ld a,b			;a5e9
	ld b,c			;a5ea
cambiado:
	ld (ix+012h),a		;a5eb   ; su cabeza
	ld (ix+015h),b		;a5ee   ; su casco
	pop bc			;a5f1
	djnz el_casco_en_la_mano		;a5f2
	xor a			;a5f4
	ld (067f8h),a		;a5f5   ; el banco 0, en 4000h
	nop			;a5f8   ; le da tiempo al chip de video
	nop			;a5f9
	ret			;a5fa   ; y sigue en el pueblo, que es quien llamo
al_menu:
	xor a			;a5fb
	ld (067f8h),a		;a5fc   ; el banco 0, en 4000h
	nop			;a5ff   ; le da tiempo al chip de video
	nop			;a600
	jp L_4010		;a601   ; como recien encendido

; ----------------------------------------------------------------------
; DATOS relleno: FFh
;   0xa604..0xb000  (2556 bytes)
DATA_relleno:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a604  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a614  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a624  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a634  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a644  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a654  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a664  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a674  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a684  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a694  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6a4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6b4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6c4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6d4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6e4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6f4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a704  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a714  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a724  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a734  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a744  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a754  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a764  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a774  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a784  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a794  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a7a4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a7b4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a7c4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a7d4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a7e4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a7f4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a804  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a814  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a824  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a834  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a844  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a854  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a864  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a874  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a884  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a894  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a8a4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a8b4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a8c4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a8d4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a8e4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a8f4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a904  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a914  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a924  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a934  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a944  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a954  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a964  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a974  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a984  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a994  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a9a4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a9b4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a9c4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a9d4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a9e4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a9f4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa04  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa14  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa24  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa34  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa44  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa54  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa64  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa74  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa84  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa94  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aaa4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aab4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aac4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aad4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aae4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aaf4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab04  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab14  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab24  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab34  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab44  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab54  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab64  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab74  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab84  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab94  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aba4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; abb4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; abc4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; abd4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; abe4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; abf4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac04  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac14  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac24  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac34  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac44  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac54  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac64  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac74  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac84  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac94  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aca4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; acb4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; acc4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; acd4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ace4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; acf4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad04  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad14  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad24  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad34  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad44  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad54  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad64  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad74  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad84  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad94  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ada4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; adb4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; adc4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; add4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ade4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; adf4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae04  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae14  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae24  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae34  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae44  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae54  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae64  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae74  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae84  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae94  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aea4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aeb4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aec4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aed4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aee4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aef4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af04  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af14  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af24  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af34  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af44  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af54  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af64  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af74  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af84  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af94  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; afa4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; afb4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; afc4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; afd4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; afe4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aff4  ............

; ----------------------------------------------------------------------
; DATOS muros: Ocho pisos de 16 por 16: dos bits por lado, norte, este, sur y
;   oeste
;   0xb000..0xb800  (2048 bytes)
DATA_muros:
	defb 0aeh,0bah,0bfh,08bh,08ch,088h,088h,098h,00ah,028h,022h,00ah,008h,028h,0fah,0efh	; b000  .........("..(..
	defb 0feh,0a3h,0eeh,0aeh,0cah,0a0h,082h,0b8h,083h,0a0h,00ah,0a0h,0a2h,082h,080h,0e0h	; b010  ................
	defb 0fah,03fh,0efh,0eeh,0aeh,00ah,020h,0a2h,02eh,03ah,0a3h,022h,022h,002h,000h,020h	; b020  .?.... ..:."".. 
	defb 0bbh,0ebh,0eah,0fah,0fbh,0bbh,00bh,028h,0c2h,0a0h,00ah,028h,02eh,00ah,008h,038h	; b030  .......(...(...8
	defb 082h,080h,088h,088h,08ch,088h,088h,0b8h,003h,030h,08bh,088h,0cch,088h,088h,0a8h	; b040  .........0......
	defb 002h,020h,0bah,083h,0e8h,0a2h,0bah,0a3h,00ah,028h,082h,0a0h,0e2h,0b2h,083h,0a0h	; b050  . .......(......
	defb 002h,020h,082h,038h,0abh,00ah,08ch,028h,082h,0b0h,003h,020h,022h,02eh,022h,022h	; b060  . .8...(... ".""
	defb 002h,020h,022h,0bah,0a3h,082h,0c0h,0a0h,00ah,02ch,006h,028h,02ah,0eah,022h,022h	; b070  . "......,.(*.""
	defb 002h,020h,00ah,08ch,028h,002h,008h,020h,082h,0d0h,000h,081h,040h,0a0h,022h,022h	; b080  . ..(.. ....@.""
	defb 002h,030h,08bh,0cch,088h,000h,0a8h,022h,002h,000h,070h,003h,000h,020h,022h,022h	; b090  .0....."..p.. ""
	defb 002h,020h,0a2h,0c2h,0a0h,002h,0a8h,022h,00ah,008h,028h,00ah,00ch,028h,022h,022h	; b0a0  . ....."..(..(""
	defb 002h,020h,00ah,02ch,02ah,002h,080h,020h,082h,088h,0a0h,082h,0c0h,0a0h,022h,022h	; b0b0  . .,*.. ......""
	defb 002h,020h,082h,0c8h,0a0h,00ah,00ch,028h,022h,06ah,022h,002h,000h,020h,022h,022h	; b0c0  . .....("j".. ""
	defb 002h,020h,032h,0abh,022h,082h,0c8h,0a0h,00ah,0e8h,022h,00ah,008h,028h,022h,022h	; b0d0  . 2."....."..(""
	defb 002h,020h,00ah,088h,02ch,03ah,0abh,02ah,082h,0a0h,022h,082h,088h,0a0h,022h,022h	; b0e0  . ..,:.*.."...""
	defb 00eh,00ch,088h,088h,0c8h,088h,088h,0b8h,003h,010h,022h,022h,062h,022h,02eh,02eh	; b0f0  ..........""b"..
	defb 002h,004h,020h,002h,004h,020h,002h,020h,000h,002h,028h,082h,0b0h,00bh,088h,028h	; b100  .. .. . ..(....(
	defb 022h,02ah,022h,022h,02ah,022h,082h,0e0h,000h,02ah,020h,002h,020h,082h,080h,0a0h	; b110  "*""*"...* . ...
	defb 00ah,088h,028h,00ah,088h,028h,00ah,028h,008h,008h,028h,00ah,028h,00ah,00ch,028h	; b120  ..(..(.(..(.(..(
	defb 082h,088h,08ch,088h,000h,088h,088h,088h,08ch,088h,088h,088h,080h,088h,0cch,0a8h	; b130  ................
	defb 022h,082h,0c0h,0a0h,022h,082h,0b0h,0abh,0e2h,082h,080h,0a0h,022h,082h,0c0h,0a0h	; b140  "..."......."...
	defb 022h,00ah,00ch,028h,022h,002h,030h,0bbh,033h,003h,000h,020h,022h,00eh,008h,028h	; b150  "..(".0.3.. "..(
	defb 022h,082h,0c0h,0a0h,022h,00ah,038h,0abh,02eh,00ah,008h,028h,022h,0e2h,082h,0a0h	; b160  "...".8....("...
	defb 02ah,00ah,008h,028h,00ah,088h,080h,0a0h,0c0h,082h,084h,088h,028h,022h,002h,020h	; b170  *..(........(". 
	defb 08bh,088h,080h,088h,088h,0a0h,002h,020h,000h,012h,000h,089h,088h,028h,00ah,038h	; b180  ....... .....(.8
	defb 088h,0a0h,032h,0b2h,0a9h,022h,002h,010h,03bh,001h,060h,082h,088h,080h,088h,080h	; b190  ..2.."..;.`.....
	defb 0a2h,022h,022h,00ah,0a8h,022h,002h,020h,000h,002h,020h,022h,0a2h,02ah,0a2h,02ah	; b1a0  .""..". .. ".*.*
	defb 008h,028h,00ah,088h,088h,028h,002h,010h,000h,001h,020h,00ah,008h,088h,008h,088h	; b1b0  .(...(.... .....
	defb 082h,088h,0a0h,082h,088h,0a0h,0c2h,0a0h,000h,002h,020h,082h,0a0h,0beh,07fh,0afh	; b1c0  .......... .....
	defb 022h,0aeh,022h,022h,0aeh,022h,002h,020h,000h,002h,020h,002h,020h,0feh,0ffh,0efh	; b1d0  "."".". .. . ...
	defb 002h,040h,020h,002h,040h,020h,002h,020h,000h,002h,020h,00eh,028h,0feh,0ffh,0ebh	; b1e0  .@ .@ . .. .(...
	defb 002h,000h,020h,002h,000h,020h,082h,0e0h,000h,002h,020h,0cah,0a8h,0e2h,0eah,0a2h	; b1f0  .. .. .... .....
	defb 002h,000h,000h,020h,0a2h,0a2h,082h,080h,080h,0a0h,0beh,083h,080h,080h,080h,020h	; b200  ... ........... 
	defb 00eh,008h,008h,028h,038h,023h,002h,000h,000h,020h,0eah,00eh,008h,008h,008h,020h	; b210  ...(8#... ..... 
	defb 0cbh,080h,080h,0b0h,09bh,022h,00eh,00ch,008h,038h,0a3h,0e2h,082h,088h,0a0h,03ah	; b220  ....."...8.....:
	defb 0a0h,00ah,008h,038h,0abh,022h,0e6h,0eah,082h,0a0h,022h,032h,083h,0a0h,022h,082h	; b230  ...8."...."2..".
	defb 020h,088h,088h,088h,088h,000h,088h,0b8h,003h,020h,022h,022h,002h,028h,022h,003h	; b240   ........ "".(".
	defb 028h,082h,088h,088h,0a0h,022h,082h,0a0h,00ah,028h,022h,02ah,08ah,088h,028h,00ah	; b250  (...."...("*..(.
	defb 080h,020h,082h,0a8h,022h,022h,002h,020h,082h,0b8h,033h,08bh,0a0h,082h,088h,080h	; b260  . .."". ..3.....
	defb 008h,028h,022h,082h,020h,022h,00ah,02ch,02ah,082h,004h,0a0h,02ah,022h,0a2h,00ah	; b270  .(". ".,*...*"..
	defb 088h,088h,020h,00ah,020h,00ah,088h,0c8h,088h,010h,000h,001h,0a8h,022h,002h,088h	; b280  .. . ........"..
	defb 080h,0a0h,00ah,0a8h,022h,0a2h,082h,0a8h,0a2h,00ah,040h,028h,0a2h,022h,02ah,082h	; b290  ....".....@(."*.
	defb 008h,008h,088h,088h,028h,002h,008h,0a0h,00ah,0b8h,033h,08bh,028h,00ah,088h,008h	; b2a0  ....(.....3.(...
	defb 082h,088h,088h,088h,0a0h,002h,0a8h,022h,082h,0a0h,022h,082h,0a0h,0bah,08bh,0a0h	; b2b0  ......."..".....
	defb 00ah,088h,088h,0b0h,023h,002h,0a0h,022h,022h,0b0h,033h,003h,020h,082h,0a0h,022h	; b2c0  ....#.."".3. .."
	defb 082h,088h,088h,028h,022h,002h,020h,022h,00ah,028h,022h,00ah,028h,002h,02ch,022h	; b2d0  ...(". ".(".(.,"
	defb 00ah,088h,088h,0b0h,023h,002h,028h,00ah,088h,0b8h,03fh,08bh,088h,028h,0e2h,022h	; b2e0  ....#.(...?..(."
	defb 082h,080h,080h,020h,02ah,00ah,088h,088h,088h,088h,0c8h,088h,088h,0b8h,02bh,022h	; b2f0  ... *.........+"
	defb 080h,080h,080h,08ch,080h,080h,0a8h,002h,008h,0c8h,008h,000h,008h,008h,008h,000h	; b300  ................
	defb 000h,000h,028h,0a9h,00ah,000h,0a6h,022h,082h,088h,0a0h,022h,082h,088h,0a0h,002h	; b310  ..(...."..."....
	defb 000h,028h,0a6h,0e3h,06ah,002h,0a0h,022h,022h,0b9h,02bh,022h,022h,0bah,02bh,002h	; b320  .(..j.."".+"".+.
	defb 000h,0bah,0e2h,008h,080h,00ah,020h,022h,00ah,088h,088h,020h,00ah,0b8h,08bh,000h	; b330  ...... "... ....
	defb 008h,080h,028h,0aeh,032h,0abh,022h,00ah,080h,088h,080h,008h,080h,088h,080h,008h	; b340  ..(.2.".........
	defb 02eh,02ah,0bah,0c3h,008h,088h,028h,0bah,03bh,0abh,02ah,0bah,03bh,0b8h,03ah,0abh	; b350  .*....(.;.*.;.:.
	defb 0cah,088h,0a0h,00ah,098h,082h,0a0h,082h,0a0h,0aeh,0aeh,0aeh,082h,0a0h,082h,0a0h	; b360  ................
	defb 082h,0a0h,00ah,088h,088h,008h,028h,00ah,02ch,002h,004h,020h,00ah,02ch,00eh,028h	; b370  ......(.,.. .,.(
	defb 003h,000h,088h,08ah,088h,088h,088h,088h,0cch,010h,000h,021h,08eh,0c8h,0cch,0b8h	; b380  ...........!....
	defb 00ah,028h,082h,0b0h,0bfh,083h,0a0h,08ah,0ech,00ah,04ch,008h,0c8h,08ch,0cch,0a8h	; b390  .(........L.....
	defb 082h,0a0h,00eh,028h,0e2h,00ah,02ch,08ah,0cch,088h,0cch,088h,08ch,0c8h,0cch,0a8h	; b3a0  ...(..,.........
	defb 022h,022h,082h,0a0h,002h,0a8h,0eeh,082h,0e0h,082h,0e0h,082h,0e0h,082h,0c0h,0a0h	; b3b0  ""..............
	defb 022h,022h,00eh,028h,022h,082h,0e0h,00eh,028h,00ah,028h,00ah,028h,00ah,008h,028h	; b3c0  "".("...(.(.(..(
	defb 022h,022h,0e2h,0aeh,022h,00ah,028h,0a6h,082h,0b0h,0abh,082h,08ch,080h,088h,0a0h	; b3d0  ""..".(.........
	defb 022h,02ah,002h,0e0h,002h,0b0h,0abh,082h,000h,008h,080h,020h,0eah,022h,0bah,023h	; b3e0  "*......... .".#
	defb 03ah,08bh,008h,008h,008h,038h,0abh,002h,020h,0aeh,002h,000h,080h,000h,080h,020h	; b3f0  :....8.. ...... 
	defb 0a2h,002h,088h,0a8h,00ah,080h,020h,022h,002h,004h,020h,082h,0b0h,0b3h,083h,0a0h	; b400  ...... ".. .....
	defb 022h,00ah,088h,080h,080h,028h,00ah,028h,002h,000h,020h,00ah,028h,022h,00ah,028h	; b410  "....(.(.. .(".(
	defb 022h,08ah,0a0h,022h,002h,088h,088h,0a0h,00ah,008h,028h,082h,0a0h,022h,082h,0a0h	; b420  ".."......(.."..
	defb 022h,0a2h,00ah,028h,022h,082h,0a0h,022h,002h,000h,020h,00ah,038h,033h,00bh,028h	; b430  "..("..".. .83.(
	defb 022h,00ah,088h,088h,028h,022h,00ah,028h,002h,000h,030h,083h,0a0h,022h,082h,0a0h	; b440  "...(".(..0.."..
	defb 032h,08bh,088h,088h,088h,028h,083h,0a0h,00ah,008h,028h,00ah,038h,033h,00bh,028h	; b450  2....(....(.83.(
	defb 022h,0aeh,0aeh,0aeh,0aeh,0aeh,00eh,02ch,0aeh,0aeh,0aeh,0aeh,0aeh,022h,082h,0a0h	; b460  "......,....."..
	defb 022h,0cbh,0c8h,0c8h,0c0h,0c8h,0c0h,0c8h,0c0h,0c0h,0c4h,0c8h,0f8h,033h,00bh,028h	; b470  "............3.(
	defb 022h,06eh,08ah,0a0h,022h,0aeh,03ah,0abh,002h,018h,000h,081h,0a0h,032h,083h,0a0h	; b480  "n..".:......2..
	defb 022h,0c2h,0a0h,022h,00ah,0e0h,0aeh,082h,028h,0aeh,042h,000h,030h,023h,00ah,028h	; b490  ".."....(.B.0#.(
	defb 022h,00ah,038h,023h,0aeh,002h,0c8h,020h,0aeh,0e2h,002h,000h,030h,023h,082h,0a0h	; b4a0  ".8#... ....0#..
	defb 022h,082h,0b0h,02bh,0cah,038h,0abh,00ah,0c8h,028h,00ah,008h,028h,032h,00bh,028h	; b4b0  "..+.8...(..(2.(
	defb 022h,01ah,028h,0afh,08ah,080h,088h,0a0h,082h,080h,0a0h,082h,0a0h,022h,082h,0a0h	; b4c0  ".(.........."..
	defb 022h,082h,0a0h,0c2h,0a0h,022h,0a2h,022h,000h,000h,020h,00ah,038h,033h,00bh,028h	; b4d0  "....".".. .83.(
	defb 022h,022h,022h,00ah,028h,022h,022h,022h,002h,000h,020h,082h,0a0h,022h,082h,0a0h	; b4e0  """.(""".. .."..
	defb 022h,022h,00ah,088h,080h,028h,022h,022h,00ah,008h,028h,002h,030h,033h,003h,020h	; b4f0  ""...(""..(.03. 
	defb 022h,00ah,0b8h,08bh,0b8h,08bh,0b8h,083h,080h,0a0h,022h,082h,0b0h,033h,083h,0a0h	; b500  "........."..3..
	defb 022h,082h,088h,088h,088h,088h,0a0h,00ah,008h,02ch,022h,00ah,028h,022h,00ah,028h	; b510  "........,".(".(
	defb 022h,022h,082h,088h,088h,098h,022h,08ah,08ah,0e2h,022h,082h,0b8h,033h,08bh,0a0h	; b520  ""...."..."..3..
	defb 022h,022h,002h,088h,088h,098h,022h,022h,028h,0a8h,022h,02ah,0b8h,033h,08bh,028h	; b530  ""....""(."*.3.(
	defb 022h,022h,002h,088h,088h,098h,022h,08ah,00ah,022h,022h,082h,0a0h,022h,082h,0a0h	; b540  ""....".."".."..
	defb 022h,022h,00ah,088h,088h,088h,028h,02ah,02ch,0a8h,022h,00ah,038h,033h,00bh,028h	; b550  ""....(*,.".83.(
	defb 022h,002h,088h,088h,088h,088h,088h,0a0h,0feh,0afh,022h,082h,0b0h,033h,083h,0a0h	; b560  "........."..3..
	defb 022h,022h,082h,088h,088h,088h,0a0h,022h,0fah,0ebh,026h,00ah,028h,022h,00ah,028h	; b570  ""....."..&.(".(
	defb 022h,022h,022h,082h,088h,0a0h,022h,00ah,088h,098h,000h,081h,0a0h,022h,082h,0a0h	; b580  """..."......"..
	defb 022h,022h,022h,00ah,0a8h,022h,022h,082h,088h,088h,078h,00bh,038h,033h,00bh,028h	; b590  """..""...x.83.(
	defb 022h,022h,00ah,088h,088h,028h,022h,022h,082h,088h,0a0h,082h,0a0h,022h,082h,0a0h	; b5a0  ""...(""....."..
	defb 022h,00ah,088h,088h,088h,088h,028h,00ah,028h,06ah,022h,00ah,038h,033h,00bh,028h	; b5b0  ".....(.(j".83.(
	defb 032h,08bh,088h,088h,088h,088h,088h,088h,088h,0c8h,028h,082h,0a0h,022h,082h,0a0h	; b5c0  2.........(.."..
	defb 022h,082h,088h,088h,098h,082h,080h,0a0h,08ah,088h,0a0h,00ah,038h,033h,00bh,028h	; b5d0  "...........83.(
	defb 022h,002h,0b8h,08bh,0b8h,00bh,008h,028h,082h,0a0h,022h,082h,0a0h,022h,082h,0a0h	; b5e0  "......(..".."..
	defb 02ah,002h,0b8h,08bh,088h,088h,088h,0b8h,00bh,028h,022h,00ah,038h,03bh,00bh,028h	; b5f0  *........(".8;.(
	defb 002h,088h,080h,088h,088h,080h,0a0h,022h,002h,088h,088h,080h,088h,080h,0a0h,022h	; b600  ......."......."
	defb 022h,0aah,022h,08ah,0a0h,022h,022h,022h,022h,082h,0a8h,022h,0aah,022h,022h,022h	; b610  ".".."""".."."""
	defb 002h,088h,000h,0a0h,02ah,022h,022h,022h,022h,02ah,082h,000h,088h,020h,022h,022h	; b620  ....*""""*... ""
	defb 022h,0a2h,002h,008h,088h,020h,022h,022h,002h,088h,000h,028h,0a2h,022h,022h,022h	; b630  ".... ""...(."""
	defb 022h,02ah,022h,08ah,0a8h,022h,022h,022h,022h,0aah,022h,08ah,028h,022h,022h,022h	; b640  "*".."""".".("""
	defb 008h,088h,008h,088h,088h,020h,022h,00ah,008h,088h,008h,088h,088h,020h,022h,00ah	; b650  ..... "...... ".
	defb 088h,088h,088h,088h,088h,028h,002h,080h,088h,088h,088h,088h,088h,028h,002h,080h	; b660  .....(.......(..
	defb 082h,088h,088h,088h,088h,088h,008h,020h,082h,088h,084h,088h,088h,088h,008h,020h	; b670  ....... ....... 
	defb 002h,088h,088h,088h,088h,080h,0a0h,022h,002h,098h,000h,089h,088h,080h,0a0h,022h	; b680  ......."......."
	defb 022h,08ah,088h,088h,0a8h,022h,022h,022h,022h,08ah,048h,088h,0a8h,022h,022h,022h	; b690  "...."""".H.."""
	defb 002h,088h,080h,080h,088h,020h,022h,022h,002h,088h,080h,080h,088h,020h,022h,022h	; b6a0  ..... ""..... ""
	defb 022h,0a2h,00ah,020h,0a2h,022h,022h,022h,022h,0a2h,002h,028h,0a2h,022h,022h,022h	; b6b0  ".. .""""..(."""
	defb 022h,00ah,0a8h,022h,02ah,022h,022h,022h,022h,02ah,022h,08ah,028h,022h,022h,022h	; b6c0  ".."*""""*".("""
	defb 008h,088h,088h,008h,088h,020h,022h,00ah,008h,088h,008h,088h,088h,020h,022h,00ah	; b6d0  ..... "...... ".
	defb 088h,088h,088h,088h,088h,028h,002h,080h,088h,088h,088h,088h,088h,028h,002h,080h	; b6e0  .....(.......(..
	defb 082h,088h,088h,088h,088h,088h,008h,020h,082h,088h,088h,088h,088h,088h,008h,020h	; b6f0  ....... ....... 
	defb 055h,082h,080h,0a0h,03ah,083h,0a0h,082h,0b0h,083h,0a0h,082h,0b0h,083h,080h,082h	; b700  U...:...........
	defb 082h,000h,000h,000h,0a0h,00eh,038h,00bh,028h,00ah,038h,00bh,028h,00ah,008h,02eh	; b710  ......8.(.8.(...
	defb 022h,006h,004h,024h,022h,0eah,082h,080h,080h,080h,080h,080h,080h,080h,0a0h,0eah	; b720  "..$"...........
	defb 022h,000h,000h,000h,022h,082h,008h,000h,000h,000h,008h,000h,000h,000h,008h,0a0h	; b730  "..."...........
	defb 022h,000h,000h,000h,002h,022h,0aah,002h,008h,020h,0a2h,002h,008h,020h,0aah,022h	; b740  "...."... ... ."
	defb 022h,000h,000h,000h,002h,002h,080h,028h,0aah,002h,080h,020h,0aah,00ah,080h,020h	; b750  "......(... ... 
	defb 022h,000h,000h,000h,002h,002h,020h,0aah,082h,000h,000h,000h,0a0h,0aah,002h,020h	; b760  "..... ........ 
	defb 022h,000h,000h,000h,002h,002h,008h,080h,000h,000h,004h,000h,000h,080h,008h,020h	; b770  ".............. 
	defb 022h,000h,000h,000h,002h,022h,08ah,002h,000h,010h,000h,001h,000h,020h,0a8h,022h	; b780  "...."....... ."
	defb 022h,000h,000h,000h,002h,002h,080h,008h,000h,008h,040h,000h,000h,008h,080h,020h	; b790  ".........@.... 
	defb 022h,000h,000h,000h,002h,002h,020h,0aah,022h,0aah,002h,000h,028h,0aah,002h,020h	; b7a0  "..... ."...(.. 
	defb 022h,000h,000h,000h,002h,002h,008h,080h,000h,080h,008h,020h,0aah,082h,008h,020h	; b7b0  ".......... ... 
	defb 022h,000h,000h,000h,002h,022h,0aah,002h,000h,020h,0aah,002h,080h,020h,0aah,022h	; b7c0  "...."... ... ."
	defb 026h,000h,000h,000h,026h,00ah,080h,000h,000h,000h,080h,000h,000h,000h,080h,028h	; b7d0  &...&..........(
	defb 048h,048h,048h,048h,048h,068h,00ah,008h,008h,008h,008h,008h,008h,008h,028h,04ah	; b7e0  HHHHHh........(J
	defb 088h,088h,088h,088h,0a0h,08ah,088h,088h,088h,088h,088h,088h,088h,088h,088h,088h	; b7f0  ................

; ----------------------------------------------------------------------
; DATOS sucesos: Ocho pisos de 16 por 16: arriba, quien espera o que se
;   encuentra; abajo, la trampa o la escalera
;   0xb800..0xc000  (2048 bytes)
DATA_sucesos:
	defb 010h,010h,010h,000h,000h,000h,000h,050h,000h,010h,000h,010h,000h,000h,010h,010h	; b800  .......P........
	defb 010h,010h,010h,010h,000h,000h,000h,000h,000h,010h,000h,010h,040h,010h,000h,000h	; b810  ............@...
	defb 010h,010h,010h,010h,010h,000h,000h,010h,000h,000h,000h,000h,000h,000h,010h,000h	; b820  ................
	defb 010h,010h,010h,010h,010h,010h,000h,000h,000h,010h,010h,010h,010h,010h,000h,000h	; b830  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,010h	; b840  ................
	defb 000h,000h,010h,000h,000h,010h,010h,010h,010h,010h,010h,010h,010h,000h,000h,000h	; b850  ................
	defb 000h,000h,000h,000h,010h,010h,000h,010h,010h,000h,000h,010h,000h,010h,000h,000h	; b860  ................
	defb 000h,000h,000h,010h,000h,000h,000h,000h,000h,000h,0a9h,010h,010h,080h,000h,000h	; b870  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,010h,0b8h,0f9h,0a7h,0f4h,010h,000h,000h	; b880  ................
	defb 000h,000h,000h,000h,000h,000h,00bh,000h,000h,010h,098h,010h,010h,000h,000h,000h	; b890  ................
	defb 000h,000h,010h,000h,000h,000h,007h,000h,010h,000h,010h,000h,000h,010h,000h,000h	; b8a0  ................
	defb 000h,000h,000h,000h,010h,000h,000h,000h,010h,000h,000h,010h,010h,010h,000h,000h	; b8b0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,099h,000h,010h,010h,010h,000h,000h	; b8c0  ................
	defb 000h,000h,000h,010h,000h,010h,000h,010h,000h,000h,000h,010h,015h,010h,000h,000h	; b8d0  ................
	defb 000h,000h,010h,000h,000h,010h,010h,010h,000h,010h,010h,010h,010h,000h,000h,000h	; b8e0  ................
	defb 00dh,00dh,000h,000h,000h,000h,000h,000h,010h,0ceh,000h,000h,0c8h,010h,000h,000h	; b8f0  ................
	defb 010h,041h,010h,000h,011h,000h,010h,000h,010h,000h,000h,010h,000h,000h,000h,000h	; b900  .A..............
	defb 000h,000h,000h,010h,000h,010h,010h,000h,010h,004h,005h,000h,040h,000h,010h,000h	; b910  ............@...
	defb 000h,010h,000h,000h,000h,000h,010h,000h,000h,010h,000h,010h,000h,010h,000h,010h	; b920  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,010h	; b930  ................
	defb 000h,010h,000h,010h,000h,000h,000h,010h,000h,000h,010h,000h,000h,010h,000h,010h	; b940  ................
	defb 010h,010h,000h,010h,000h,010h,000h,000h,000h,010h,010h,000h,000h,000h,000h,010h	; b950  ................
	defb 010h,010h,000h,010h,000h,010h,000h,010h,000h,000h,010h,000h,000h,000h,010h,010h	; b960  ................
	defb 010h,010h,010h,010h,000h,000h,000h,000h,010h,000h,0a9h,000h,000h,000h,000h,000h	; b970  ................
	defb 000h,000h,010h,000h,000h,000h,000h,000h,000h,0b8h,009h,0a7h,000h,003h,010h,000h	; b980  ................
	defb 000h,000h,000h,000h,04dh,010h,000h,099h,013h,079h,098h,000h,000h,003h,000h,000h	; b990  ....M....y......
	defb 010h,000h,000h,000h,010h,000h,000h,000h,000h,000h,000h,000h,010h,010h,010h,010h	; b9a0  ................
	defb 000h,000h,000h,000h,010h,000h,000h,09bh,010h,05bh,000h,057h,000h,000h,000h,000h	; b9b0  .........[.W....
	defb 000h,010h,000h,000h,000h,000h,017h,017h,000h,000h,003h,003h,010h,010h,0cfh,010h	; b9c0  ................
	defb 000h,000h,000h,010h,000h,010h,017h,017h,010h,000h,000h,010h,000h,010h,010h,010h	; b9d0  ................
	defb 010h,0efh,010h,000h,049h,000h,017h,017h,010h,000h,000h,000h,010h,010h,017h,010h	; b9e0  ....I...........
	defb 000h,010h,000h,010h,000h,010h,010h,000h,000h,000h,000h,000h,000h,000h,010h,010h	; b9f0  ................
	defb 000h,010h,010h,000h,010h,010h,007h,000h,010h,000h,000h,000h,000h,000h,000h,000h	; ba00  ................
	defb 000h,000h,000h,000h,000h,000h,000h,009h,009h,010h,010h,000h,000h,000h,000h,000h	; ba10  ................
	defb 000h,000h,000h,000h,052h,000h,006h,000h,00dh,000h,000h,000h,010h,020h,020h,000h	; ba20  ....R........  .
	defb 010h,010h,000h,000h,010h,000h,0e7h,01ah,010h,010h,000h,000h,000h,010h,020h,010h	; ba30  .............. .
	defb 000h,008h,00fh,000h,000h,000h,000h,000h,000h,010h,000h,000h,000h,010h,020h,000h	; ba40  .............. .
	defb 010h,000h,000h,000h,000h,000h,007h,000h,010h,010h,000h,010h,000h,020h,020h,010h	; ba50  .............  .
	defb 000h,000h,000h,004h,010h,000h,000h,010h,010h,000h,000h,000h,000h,000h,000h,000h	; ba60  ................
	defb 010h,010h,000h,010h,000h,000h,010h,000h,05ah,010h,0a9h,000h,010h,000h,010h,010h	; ba70  ........Z.......
	defb 000h,000h,000h,010h,000h,000h,000h,000h,000h,0b8h,009h,0a7h,013h,003h,000h,000h	; ba80  ................
	defb 010h,010h,000h,009h,010h,010h,000h,010h,019h,000h,098h,000h,010h,000h,006h,010h	; ba90  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; baa0  ................
	defb 000h,000h,000h,000h,000h,000h,010h,000h,000h,010h,000h,000h,010h,01ah,000h,000h	; bab0  ................
	defb 000h,010h,000h,000h,000h,000h,010h,000h,010h,000h,000h,000h,010h,010h,010h,000h	; bac0  ................
	defb 000h,000h,010h,000h,000h,000h,010h,000h,000h,000h,000h,000h,010h,000h,010h,000h	; bad0  ................
	defb 000h,010h,000h,000h,000h,000h,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bae0  ................
	defb 000h,000h,000h,000h,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,010h,000h	; baf0  ................
	defb 000h,000h,000h,000h,000h,000h,009h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb00  ................
	defb 010h,000h,010h,042h,000h,000h,031h,000h,000h,000h,000h,010h,000h,010h,000h,000h	; bb10  ...B..1.........
	defb 000h,010h,013h,010h,022h,000h,000h,000h,000h,066h,010h,000h,000h,010h,000h,000h	; bb20  ...."....f......
	defb 000h,010h,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,010h,000h,000h	; bb30  ................
	defb 000h,000h,000h,010h,000h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb40  .....@..........
	defb 000h,000h,010h,000h,000h,000h,000h,010h,000h,010h,000h,010h,000h,009h,000h,010h	; bb50  ................
	defb 000h,000h,000h,000h,0f9h,010h,010h,0a0h,000h,017h,017h,017h,010h,010h,010h,000h	; bb60  ................
	defb 010h,010h,000h,000h,000h,000h,010h,010h,000h,010h,0a9h,010h,010h,010h,000h,010h	; bb70  ................
	defb 000h,000h,008h,003h,000h,000h,000h,000h,000h,0b8h,009h,0a7h,000h,010h,000h,000h	; bb80  ................
	defb 010h,010h,000h,003h,000h,000h,010h,010h,000h,000h,098h,010h,000h,01fh,000h,010h	; bb90  ................
	defb 009h,000h,003h,000h,000h,010h,000h,010h,000h,010h,000h,000h,000h,010h,000h,010h	; bba0  ................
	defb 000h,010h,000h,010h,000h,017h,000h,010h,000h,010h,000h,010h,000h,010h,000h,010h	; bbb0  ................
	defb 000h,010h,000h,010h,000h,010h,000h,000h,000h,000h,010h,010h,010h,010h,010h,010h	; bbc0  ................
	defb 000h,000h,000h,010h,000h,010h,010h,0d2h,010h,000h,010h,010h,000h,000h,000h,000h	; bbd0  ................
	defb 000h,005h,000h,000h,000h,000h,010h,000h,00eh,000h,000h,000h,010h,010h,010h,000h	; bbe0  ................
	defb 000h,000h,000h,010h,000h,000h,016h,010h,000h,010h,000h,010h,000h,000h,000h,000h	; bbf0  ................
	defb 010h,000h,000h,010h,000h,010h,000h,000h,000h,028h,010h,010h,000h,000h,000h,010h	; bc00  .........(......
	defb 000h,000h,000h,010h,000h,000h,000h,000h,000h,000h,000h,010h,010h,000h,010h,010h	; bc10  ................
	defb 000h,010h,000h,000h,010h,000h,000h,000h,010h,000h,010h,010h,010h,000h,010h,050h	; bc20  ...............P
	defb 000h,010h,000h,000h,000h,000h,000h,000h,000h,050h,000h,010h,000h,000h,010h,000h	; bc30  .........P......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,010h,000h,010h,000h,000h,010h,010h	; bc40  ................
	defb 000h,010h,000h,000h,000h,000h,00fh,000h,00fh,000h,010h,000h,010h,000h,010h,000h	; bc50  ................
	defb 000h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,014h,010h,000h,010h,000h	; bc60  ................
	defb 000h,00fh,000h,000h,000h,000h,000h,000h,000h,000h,0a9h,000h,000h,000h,000h,010h	; bc70  ................
	defb 000h,04ch,020h,000h,010h,010h,010h,010h,010h,0b8h,009h,0a7h,000h,000h,010h,010h	; bc80  .L .............
	defb 000h,010h,000h,000h,000h,010h,010h,010h,000h,010h,098h,02dh,010h,000h,010h,010h	; bc90  ...........-....
	defb 000h,000h,010h,010h,010h,00dh,010h,010h,010h,000h,010h,01dh,000h,000h,00fh,010h	; bca0  ................
	defb 006h,010h,000h,000h,010h,010h,040h,010h,000h,010h,010h,00dh,010h,000h,000h,010h	; bcb0  ......@.........
	defb 000h,04eh,000h,010h,010h,000h,000h,000h,000h,010h,000h,010h,000h,000h,010h,000h	; bcc0  .N..............
	defb 000h,000h,000h,000h,010h,000h,010h,000h,007h,000h,000h,000h,000h,000h,010h,000h	; bcd0  ................
	defb 000h,000h,000h,010h,000h,000h,000h,000h,000h,010h,010h,010h,000h,000h,010h,010h	; bce0  ................
	defb 008h,000h,000h,000h,000h,000h,000h,000h,010h,000h,010h,020h,010h,008h,010h,000h	; bcf0  ........... ....
	defb 008h,000h,000h,010h,000h,000h,010h,010h,000h,000h,000h,000h,010h,008h,010h,010h	; bd00  ................
	defb 000h,000h,000h,010h,000h,000h,000h,000h,000h,010h,010h,050h,010h,000h,010h,010h	; bd10  ...........P....
	defb 000h,000h,010h,000h,000h,01dh,000h,010h,010h,000h,000h,010h,007h,000h,000h,010h	; bd20  ................
	defb 000h,000h,010h,000h,000h,023h,010h,010h,010h,010h,010h,010h,000h,000h,007h,010h	; bd30  .....#..........
	defb 000h,000h,010h,000h,000h,024h,000h,010h,010h,010h,000h,010h,010h,000h,000h,010h	; bd40  .....$..........
	defb 000h,000h,000h,000h,010h,000h,000h,010h,010h,010h,000h,010h,010h,000h,010h,000h	; bd50  ................
	defb 006h,010h,000h,000h,010h,000h,000h,000h,010h,010h,000h,020h,000h,000h,01dh,010h	; bd60  ........... ....
	defb 000h,000h,010h,000h,010h,000h,010h,010h,010h,010h,0a9h,010h,010h,000h,000h,010h	; bd70  ................
	defb 000h,000h,000h,000h,010h,000h,000h,000h,000h,0b8h,009h,0a7h,010h,009h,010h,010h	; bd80  ................
	defb 000h,010h,010h,010h,00fh,010h,010h,000h,000h,000h,098h,000h,000h,000h,000h,010h	; bd90  ................
	defb 000h,000h,000h,000h,010h,000h,000h,000h,000h,000h,000h,010h,020h,000h,000h,020h	; bda0  ............ .. 
	defb 000h,000h,010h,000h,010h,000h,010h,000h,000h,049h,000h,012h,000h,000h,010h,000h	; bdb0  .........I......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,010h,010h,000h,010h,010h	; bdc0  ................
	defb 000h,000h,000h,000h,022h,000h,010h,000h,040h,050h,000h,0a0h,000h,000h,010h,010h	; bdd0  ...."...@P......
	defb 000h,000h,000h,000h,010h,010h,000h,020h,010h,010h,000h,050h,010h,000h,010h,010h	; bde0  ....... ...P....
	defb 020h,000h,000h,000h,000h,010h,000h,000h,000h,010h,000h,010h,000h,000h,01dh,010h	; bdf0   ...............
	defb 00fh,000h,000h,000h,000h,000h,000h,00fh,00fh,000h,000h,000h,000h,000h,000h,00fh	; be00  ................
	defb 000h,010h,010h,010h,010h,000h,000h,000h,000h,010h,010h,000h,010h,000h,000h,000h	; be10  ................
	defb 000h,010h,000h,010h,010h,000h,000h,000h,000h,010h,010h,000h,010h,000h,000h,000h	; be20  ................
	defb 000h,010h,000h,000h,010h,000h,060h,000h,000h,010h,000h,010h,010h,000h,000h,000h	; be30  ......`.........
	defb 000h,010h,000h,010h,010h,000h,000h,000h,000h,014h,030h,010h,010h,000h,000h,000h	; be40  ..........0.....
	defb 00fh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00fh	; be50  ................
	defb 00fh,000h,000h,000h,000h,000h,010h,010h,000h,000h,060h,000h,000h,000h,010h,01fh	; be60  ..........`.....
	defb 000h,000h,000h,060h,000h,000h,010h,010h,000h,000h,0a9h,000h,000h,000h,010h,010h	; be70  ...`............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,0a7h,009h,098h,000h,000h,000h,000h	; be80  ................
	defb 000h,010h,010h,010h,010h,000h,000h,000h,000h,010h,0b8h,010h,010h,000h,000h,000h	; be90  ................
	defb 000h,000h,000h,000h,010h,000h,000h,060h,000h,010h,000h,000h,090h,000h,000h,000h	; bea0  .......`........
	defb 000h,010h,0a0h,000h,010h,000h,000h,000h,000h,010h,000h,010h,010h,000h,000h,000h	; beb0  ................
	defb 000h,010h,010h,010h,010h,000h,000h,000h,000h,010h,010h,010h,010h,000h,000h,000h	; bec0  ................
	defb 00fh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00fh	; bed0  ................
	defb 00fh,000h,000h,000h,000h,000h,010h,010h,000h,000h,000h,000h,000h,000h,010h,01fh	; bee0  ................
	defb 00fh,000h,000h,000h,000h,000h,010h,01fh,00fh,000h,000h,000h,000h,000h,010h,010h	; bef0  ................
	defb 021h,000h,001h,000h,000h,000h,010h,000h,000h,000h,000h,00dh,000h,000h,00dh,010h	; bf00  !...............
	defb 000h,050h,00fh,050h,000h,01dh,010h,00dh,010h,01dh,000h,000h,010h,003h,010h,000h	; bf10  .P.P............
	defb 010h,000h,000h,000h,010h,010h,00dh,000h,000h,000h,010h,000h,000h,000h,000h,010h	; bf20  ................
	defb 000h,000h,000h,000h,000h,000h,000h,00dh,010h,000h,000h,000h,010h,000h,000h,000h	; bf30  ................
	defb 000h,000h,000h,000h,00dh,000h,00eh,000h,00dh,000h,00eh,000h,000h,000h,00eh,000h	; bf40  ................
	defb 000h,000h,000h,000h,00dh,000h,000h,050h,00eh,000h,000h,000h,00eh,050h,000h,000h	; bf50  .......P.....P..
	defb 010h,000h,000h,000h,01dh,010h,000h,00eh,000h,000h,010h,00dh,000h,00eh,000h,010h	; bf60  ................
	defb 000h,000h,000h,000h,00dh,000h,000h,000h,000h,00dh,000h,00dh,000h,000h,000h,000h	; bf70  ................
	defb 000h,000h,000h,000h,00dh,000h,00eh,00dh,01dh,000h,070h,000h,010h,000h,00eh,000h	; bf80  ..........p.....
	defb 010h,000h,000h,000h,01dh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf90  ................
	defb 000h,000h,000h,000h,00dh,010h,000h,00eh,000h,00eh,000h,00dh,000h,00eh,000h,010h	; bfa0  ................
	defb 000h,000h,000h,000h,00dh,000h,003h,050h,000h,000h,000h,000h,00eh,05dh,000h,000h	; bfb0  .......P.....]..
	defb 010h,000h,000h,000h,01dh,003h,00eh,003h,00dh,000h,00eh,000h,000h,000h,00eh,000h	; bfc0  ................
	defb 000h,000h,000h,000h,000h,000h,003h,000h,010h,000h,00dh,000h,010h,000h,000h,000h	; bfd0  ................
	defb 05fh,000h,000h,000h,000h,000h,000h,000h,000h,000h,010h,000h,000h,00dh,000h,000h	; bfe0  _...............
	defb 000h,000h,000h,000h,000h,010h,000h,000h,000h,000h,000h,056h,000h,000h,000h,000h	; bff0  ...........V....
