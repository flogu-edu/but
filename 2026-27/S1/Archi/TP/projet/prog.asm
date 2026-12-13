#subruledef reg
{
    in => 0x00`8
    out => 0x01`8
    r0 => 0x02`8
    r1 => 0x03`8
    r2 => 0x04`8
    r3 => 0x05`8
    r4 => 0x06`8
    r5 => 0x07`8
}

#ruledef
{
    imm {rd: reg}, {value: u8} =>
        0x00`6 @ 0x01`2 @ rd @ 0x00`8 @ value

    mov {rd: reg}, {ri: reg} => 
        0x0D`6 @ 0x00`2 @ rd @ ri @ 0x00`8
}

#ruledef
{
    add {rd: reg}, {ra: reg}, {rb: reg} =>
        0x00`6 @ 0x00`2 @ rd @ ra @ rb

    sub {rd: reg}, {ra: reg}, {rb: reg} =>
        0x01`6 @ 0x00`2 @ rd @ ra @ rb

    mul {rd: reg}, {ra: reg}, {rb: reg} =>
        0x02`6 @ 0x00`2 @ rd @ ra @ rb
    
    div {rd: reg}, {ra: reg}, {rb: reg} =>
        0x03`6 @ 0x00`2 @ rd @ ra @ rb

    or {rd: reg}, {ra: reg}, {rb: reg} =>
        0x04`6 @ 0x00`2 @ rd @ ra @ rb

    and {rd: reg}, {ra: reg}, {rb: reg} =>
        0x05`6 @ 0x00`2 @ rd @ ra @ rb

    true {rd: reg} =>
        0x0c`6 @ 0x00`2 @ rd @ 0x00`8 @ 0x00`8

    false {rd: reg} =>
        0x0f`6 @ 0x00`2 @ rd @ 0x00`8 @ 0x00`8

    eq {rd: reg}, {ra: reg}, {rb: reg} =>
        0x06`6 @ 0x00`2 @ rd @ ra @ rb

    neq {rd: reg}, {ra: reg}, {rb: reg} =>
        0x07`6 @ 0x00`2 @ rd @ ra @ rb

    se {rd: reg}, {ra: reg}, {rb: reg} =>
        0x08`6 @ 0x00`2 @ rd @ ra @ rb

    inf {rd: reg}, {ra: reg}, {rb: reg} =>
        0x09`6 @ 0x00`2 @ rd @ ra @ rb

    ieq {rd: reg}, {ra: reg}, {rb: reg} =>
        0x0a`6 @ 0x00`2 @ rd @ ra @ rb

    sup {rd: reg}, {ra: reg}, {rb: reg} =>
        0x0b`6 @ 0x00`2 @ rd @ ra @ rb
}

#ruledef
{
	jmp {value: u8} =>
		0x0C`6 @ 0x02`2 @ value @ 0x00`8 @ 0x00`8

    jeq {value: u8}, {ra: reg}, {rb: reg} => 
        0x06`6 @ 0x02`2 @ value @ ra @ rb
    
    jneq {value: u8}, {ra: reg}, {rb: reg} => 
        0x07`6 @ 0x02`2 @ value @ ra @ rb

    jse {value: u8}, {ra: reg}, {rb: reg} => 
        0x08`6 @ 0x02`2 @ value @ ra @ rb

    jin {value: u8}, {ra: reg}, {rb: reg} => 
        0x09`6 @ 0x02`2 @ value @ ra @ rb
    
    jie {value: u8}, {ra: reg}, {rb: reg} => 
        0x0a`6 @ 0x02`2 @ value @ ra @ rb

    jsu {value: u8}, {ra: reg}, {rb: reg} => 
        0x0b`6 @ 0x02`2 @ value @ ra @ rb
}


; ; =====================================
; ; FIBONACCI - CPU CUSTOM
; ; 14 termes : 0 a 233
; ; =====================================

; ; Initialisation
; imm r0, 0
; imm r1, 1
; imm r2, 0
; imm r3, 12
; imm r4, 1
; imm r5, 0

; ; Affichage des deux premiers termes
; mov out, r0
; mov out, r1

; ; =====================================
; ; BOUCLE
; ; =====================================

; ; Calcul du prochain terme
; add r2, r0, r1

; ; Affichage
; mov out, r2

; ; Decalage des termes
; mov r0, r1
; mov r1, r2

; ; Decrementation du compteur
; sub r2, r3, r4
; mov r3, r2

; ; Comparaison compteur == 0
; eq r2, r3, r5

; ; Si compteur == 0, fin
; jeq 18, r2, r4

; ; Retour boucle
; jmp 8

; ; =====================================
; ; FIN
; ; =====================================

; jmp 18

imm r0, 10
imm r1, 15
add r0, r0, r1
mov out, r0

jmp 0