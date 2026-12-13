; ##################################################################################################
; ##     Source code for the "Digit Recognition" program for a computer made of logic arrows      ##
; ##      Исходный код программы "Распознавание цифр" для компьютера из логических стрелочек      ##
; ##                 https://github.com/chubrik/LogicArrows/tree/main/computer-v2                 ##
; ##                     (c) 2026 farmer_2010 (https://github.com/farmer2010)                     ##
; ##################################################################################################



COLORED equ 0b00110100

KEY_UP equ 0x12
KEY_RIGHT equ 0x13
KEY_DOWN equ 0x14
KEY_LEFT equ 0x11
KEY_SPACE equ 0x20
KEY_ENTER equ 0x0A
KEY_BACKSPACE equ 0x08

;WWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWW
;W                        ОБЩАЯ ОБЛАСТЬ                        W
;WWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWW

jmp start


load_weight:;a - addr, b - bank

st b, bank
ld b, a

ldi d, BANK_LOAD
st d, bank
jmp load_weight_end

;###############################################################
change_bank:;переход между банками. c - индекс банка, d - индекс перехода
st c, bank
jmp d
;###############################################################

buffer db 0,0,0,0,0,0


rotate_position db 255,;left
				   255,;up
				   1,  ;right
				   1   ;down

x db 0
y db 0

counter db 0,0, 0,0, 0,0, 0,0, 0,0, 0,0, 0,0, 0,0, 0,0, 0,0;шестнадцатибитные счетчики для каждой цифры(0-9)(сначала младший байт, потом старший)

test_display:
ld a, b
and a, c
jz skip_add_weights

ld a, mx
ld b, my

jmp add_weights

void db 0,0

indicator1 db 0;0x3A
indicator2 db 0;0x3B
terminal_input db 0;0x3C
terminal_graphics db 0;0x3D
connect db COLORED;0x3E
bank db 1;0x3F

display db      0b00000000, 0b00000000,
				0b00000000, 0b00000000,
				0b00000000, 0b00000000,
				0b00000000, 0b00000000,
				0b00000000, 0b00000000,
				0b00000000, 0b00000000,
				0b00000000, 0b00000000,
				0b00000000, 0b00000000,
				0b00000000, 0b00000000,
				0b00000000, 0b00000000,
				0b00000000, 0b00000000,
				0b00000000, 0b00000000,
				0b00000000, 0b00000000,
				0b00000000, 0b00000000,
				0b00000000, 0b00000000,
				0b00000000, 0b00000000
				
display_blue db 0b00000000, 0b00000000,
				0b00000000, 0b00000000,
				0b00000000, 0b00000000,
				0b00000000, 0b00000000,
				0b00000000, 0b00000000,
				0b00000000, 0b00000000,
				0b00000000, 0b00000000,
				0b00000000, 0b00000000,
				0b00000000, 0b00000000,
				0b00000000, 0b00000000,
				0b00000000, 0b00000000,
				0b00000000, 0b00000000,
				0b00000000, 0b00000000,
				0b00000000, 0b00000000,
				0b00000000, 0b00000000,
				0b00000000, 0b00000000


;WWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWW
;W                          РИСОВАНИЕ                          W
;WWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWW	
.bank BANK_DRAW

cycle:
ld c, connect

ldi d, KEY_BACKSPACE
sub d, c
jnz skip_clear_display

clr a
ldi b, 32
ldi d, display_blue
clear_display_cycle:
st a, d
inc d
dec b
jnz clear_display_cycle

skip_clear_display:

ldi d, KEY_ENTER
sub d, c
jnz skip_find

ldi c, BANK_LOAD
ldi d, test_weights
jmp change_bank
skip_find:

ldi d, KEY_SPACE
sub d, c
jnz skip_set

ldi c, display_blue
ldi d, cycle
jmp draw_point_from_mem

skip_set:

ldi d, 0x11
sub c, d

ldi d, 3
sub d, c
jc cycle

ldi a, x
ldi d, 0b00000001
and d, c
add a, d
ld b, a

ldi d, rotate_position
add c, d

ld d, c
add b, d
js cycle
ldi d, 8
sub d, b
jz cycle

st a, buffer + 1
st b, buffer + 2
ldi c, display
ldi d, $ + 4
jmp draw_point_from_mem

ld a, buffer + 1
ld b, buffer + 2
st b, a

start:
ldi c, display
ldi d, cycle
jmp draw_point_from_mem



draw_point_from_mem:
ld a, x
ld b, y
draw_point:;a - x, b - y, c - адрес дисплея, d - возврат

st c, buffer

;позиция байта
shl b
shl b

ldi c, 0b00000100
and c, a
jz plus_1_end
inc b
plus_1_end:
ld c, buffer
add b, c


;битовая маска
ldi c, 0b00000011
and a, c

ldi c, 0b11000000
rot_cycle:
test a
jz stop_rot

shr c
shr c
dec a
jmp rot_cycle
stop_rot:
mov a, c

ld c, b
xor c, a
st c, b
inc b
inc b
ld c, b
xor c, a
st c, b

jmp d


;WWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWW
;W                           СУММАТОР                          W
;WWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWW
.bank BANK_LOAD

mx equ buffer + 2
my equ buffer + 3
counter_ind equ buffer + 4

test_weights:

ldi a, 7
st a, mx

x_cycle:
	ldi b, 7
	st b, my
	y_cycle:
		ld a, mx
		
		;позиция байта
		shl b
		shl b
		
		ldi c, 0b00000100
		and c, a
		jz plus_1_end2
		inc b
		plus_1_end2:
		ldi c, display_blue
		add b, c
		
		;битовая маска
		ldi c, 0b00000011
		and a, c
		
		ldi c, 0b11000000
		rot_cycle2:
		test a
		jz stop_rot2
		shr c
		shr c
		dec a
		jmp rot_cycle2
		stop_rot2:
		;###
		jmp test_display
		add_weights:
		
		shl b
		shl b
		shr a
		add a, b
		st a, buffer + 1

		ldi a, counter
		st a, counter_ind
		ldi d, 10
		st d, buffer
		number_cycle:
			ldi c, 10
			sub c, d
			
			ldi b, 0b00000011
			and b, c
			shl b
			shl b
			shl b
			shl b
			shl b
			ldi a, 128
			add b, a
			ld a, buffer + 1
			add a, b
			
			shr c
			shr c
			ldi b, BANK_WEIGHTS
			add b, c
			
			jmp load_weight
			load_weight_end:
			
			ld a, mx
			ldi c, 0b00000001
			and c, a
			jnz load_odd_weight
				shr b
				shr b
				shr b
				shr b
			load_odd_weight:
			ldi c, 0x0F
			and b, c
			;вес загружен в регистр b
			ld c, counter_ind
			ld a, c
			add a, b
			st a, c
			inc c
			clr b
			ld a, c
			adc a, b
			st a, c
			inc c
			st c, counter_ind
		ld d, buffer
		dec d
		st d, buffer
		jnz number_cycle
	skip_add_weights:
	ld b, my
	dec b
	st b, my
	jns y_cycle
ld a, mx
dec a
st a, mx
jns x_cycle


ldi c, BANK_COMPARATOR
ldi d, find_number
jmp change_bank


;WWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWW
;W                          ВЕСА СЕТИ                          W
;WWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWW
.bank BANK_WEIGHTS

w0 db 0x77,0x59,0x83,0x76,
      0x77,0x73,0x99,0x39,
      0x96,0x76,0x88,0xB9,
      0xAA,0xB1,0x2A,0x9B,
      0x8C,0x96,0x18,0xA7,
      0x76,0xAF,0x48,0x9A,
      0x7A,0x87,0xD7,0xA9,
      0x85,0x99,0xA8,0x77

w1 db 0x42,0x47,0x59,0x9E,
      0xA8,0x46,0x88,0xFE,
      0x8B,0xEC,0xCF,0x8B,
      0xBA,0xCC,0xA7,0xA6,
      0x68,0x98,0x72,0x40,
      0x69,0x58,0x54,0x10,
      0x88,0x96,0x76,0x68,
      0x8D,0x55,0x68,0xAF

w2 db 0x88,0x98,0x96,0x68,
      0x68,0x89,0x89,0x68,
      0x85,0x63,0x88,0x98,
      0x65,0x03,0x86,0x97,
      0x76,0x76,0x85,0x55,
      0x88,0xBA,0x87,0x16,
      0x8A,0xBA,0xA8,0xA7,
      0x87,0xAA,0xAA,0xEC

w3 db 0x8D,0xBA,0xC5,0x36,
      0x7A,0xDD,0x84,0x12,
      0x75,0x04,0x64,0x73,
      0x50,0x17,0x68,0x7A,
      0x6A,0x58,0xBB,0x78,
      0x63,0x72,0xBB,0xEB,
      0x87,0x77,0x7B,0xBE,
      0x76,0x99,0x78,0x76

w4 db 0xA0,0x75,0x47,0xD3,
      0x87,0x77,0x6A,0xF9,
      0x8A,0xBB,0x6A,0x85,
      0x7D,0xBA,0xBA,0x95,
      0xC6,0xEA,0x89,0x8C,
      0xDD,0x77,0xB4,0x6A,
      0x86,0x14,0x36,0x05,
      0x87,0x24,0x56,0x53

w5 db 0x7C,0xB7,0x7B,0x7E,
      0x65,0xAA,0x65,0x04,
      0x4A,0xCD,0x80,0x21,
      0x58,0xAA,0x88,0xAA,
      0x73,0x64,0x78,0xCD,
      0x89,0x44,0x8B,0xBA,
      0xE7,0x86,0x65,0xE8,
      0x88,0xA5,0x68,0x96

w6 db 0x75,0x65,0xA8,0xA8,
      0x66,0x45,0x66,0x68,
      0x87,0x67,0x22,0x68,
      0x8B,0x88,0x56,0x57,
      0xAB,0x99,0x9A,0x97,
      0x99,0xD9,0x8A,0xA6,
      0x69,0xBA,0xAB,0x88,
      0x88,0x78,0x7A,0x87

w7 db 0x7B,0xA8,0x89,0xB9,
      0x88,0xAA,0x9C,0xB9,
      0x84,0x45,0x89,0x89,
      0x76,0x77,0x88,0x67,
      0x76,0x69,0x99,0x87,
      0x88,0x66,0x97,0x69,
      0x86,0x68,0x76,0x66,
      0x78,0x69,0x94,0x57

.bank BANK_COMPARATOR

w8 db 0x69,0x98,0x97,0x65,
      0xE9,0x76,0x69,0x72,
      0x59,0x85,0x87,0x9C,
      0x56,0x78,0x65,0x40,
      0x78,0x39,0x96,0x7B,
      0x74,0xDA,0x8A,0xAB,
      0x5A,0x7A,0x7B,0xD7,
      0x75,0xA8,0x98,0xAA

w9 db 0xCC,0x68,0x59,0x69,
      0x59,0x88,0x96,0x8B,
      0xCA,0x9A,0xBB,0xBD,
      0xA8,0x99,0xAA,0xBC,
      0x56,0x78,0x88,0x89,
      0x68,0x15,0x66,0x93,
      0x86,0x99,0x66,0x53,
      0x7B,0x89,0x86,0x34

;WWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWW
;W                          КОМПАРАТОР                         W
;WWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWW

num_index db 0
max_num db 0,0;младший, старший

find_number:

clr a
st a, num_index
st a, max_num
st a, max_num + 1

ldi a, 9
ldi b, counter
comp_cycle:
	ld c, max_num
	ld d, b
	sub c, d
	
	ld c, max_num + 1
	inc b
	ld d, b
	sbb c, d
	inc b
	jnc skip_upd_max
		st a, num_index
		st d, max_num + 1
		dec b
		dec b
		ld d, b
		st d, max_num
		inc b
		inc b
	skip_upd_max:
dec a
jns comp_cycle

ld b, num_index
ldi a, 9
sub a, b

st a, indicator1

clr a
ldi b, counter
ldi c, 20
clear_counter:
st a, b
inc b
dec c
jnz clear_counter

ldi c, BANK_DRAW
ldi d, cycle
jmp change_bank
