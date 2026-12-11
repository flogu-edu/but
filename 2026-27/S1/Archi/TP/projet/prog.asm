#subruledef reg
{
    r1 => 0x00`8
    r2 => 0x01`8
    r3 => 0x02`8
    r4 => 0x03`8
}

#ruledef
{
    imm {rd: reg}, {value: u8} =>
        0x00`6 @ 0x01`2 @ rd @ 0x00`8 @ value
		
	load {rd: reg} =>
		0x01`6 @ 0x01`2 @ 0x00`8 @ rd @ rd
}

#ruledef
{
    add {rd: reg}, {ra: reg}, {rb: reg} =>
        0x00`6 @ 0x00`2 @ rd @ ra @ rb

    sub {rd: reg}, {ra: reg}, {rb: reg} =>
        0x01`6 @ 0x00`2 @ rd @ ra @ rb
}

#ruledef
{
	jmp {value: u8} =>
		0x0C`6 @ 0x02`2 @ 0x00`8 @ 0x00`8 @ value
}

imm r1, 53
imm r2, 100
load r1
jmp 0