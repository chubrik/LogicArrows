; ##################################################################################################
; ##       Source code for the "Mandelbrot Set" program for a computer made of logic arrows       ##
; ##    Исходный код программы "Множество Мандельброта" для компьютера из логических стрелочек    ##
; ##                 https://github.com/chubrik/LogicArrows/tree/main/computer-v2                 ##
; ##                     (c) 2026 farmer_2010 (https://github.com/farmer2010)                     ##
; ##################################################################################################




;WWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWW
;W                        ОБЩАЯ ОБЛАСТЬ                        W
;WWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWW

jmp start

;###############################################################
change_bank:;переход между банками. c - индекс банка, d - индекс перехода
st c, bank
jmp d
;###############################################################

buffer db 0,0,0,0,0,0,0,0

out db 0,0,0,0
buf db  0b00000000,0b00000000
reg2 db 0x00, 0x00
reg1 db 0x00, 0x00

x db 0,0
y db 0,0

index equ buffer
index2 equ buffer + 1
sign equ buffer + 7

multiply:
;a - адрес перехода
st a, fn_out_index

ld a, bank
st a, fn_out_bank
ldi c, BANK_MUL
ldi d, multiply_sign
jmp change_bank
multiply_sign_return:

ldi a, 16
mul_cycle:
	mov b, a
	ld c, reg1
	ld d, reg1 + 1
	find_bit_cycle:
		shl d
		rcl c
	dec b
jmp mul_cycle_continue

void db 0,0,0,0,0,0,0

fn_out_bank db 0
fn_out_index db 0

terminal_input db 0;0x3C
terminal_graphics db 0;0x3D
connect db 0b00000001;0x3E
bank db 1;0x3F

mul_cycle_continue:
	jnz find_bit_cycle
	;
	jnc not_add
		st a, index
		ldi a, 4
		st a, index2
		ldi a, reg2 + 1
		ldi b, out + 3
		cmp a, b;clear C
		add_cycle:
			ld c, a
			ld d, b
			adc d, c
			st d, b
			dec a
			dec b
		ld d, index2
		dec d
		st d, index2
		jnz add_cycle
		;
		ld a, index
	not_add:
	ldi b, 4
	ldi c, reg2 + 1
	cmp c, b;clear C
	shift_cycle:
		ld d, c
		rcl d
		st d, c
		dec c
	dec b
	jnz shift_cycle
dec a
jnz mul_cycle

clr a
st a, reg1
st a, reg1 + 1
st a, reg2
st a, reg2 + 1

ld a, out + 1
ld b, out + 2

ldi c, BANK_MUL
ldi d, multiply_result_sign
jmp change_bank



;WWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWW
;W                        ОСНОВНОЙ ЦИКЛ                        W
;WWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWW
.bank BANK_MAIN

iter_x db 0
iter_y db 0
byte_ind db 0
byte db 0

cx equ buffer + 2
cy equ buffer + 4

mandelbrot_counter equ buffer + 6

start:

ldi a, 4
st a, iter_y
y_cycle:
	ldi a, 72
	st a, iter_x
	x_cycle:
		ldi a, 8
		st a, byte_ind
		byte_cycle:
			ldi a, 72
			ld b, iter_x
			sub a, b
			ldi b, 4
			ld c, iter_y
			sub b, c
			shl b
			shl b
			shl b
			ld d, byte_ind
			add b, d
			ldi c, BANK_MANDELBROT
			ldi d, mandelbrot
			jmp change_bank
			mandelbrot_return:
			;
			ld a, byte
			shl a
			test b
			jz not_set_pixel
				inc a
			not_set_pixel:
			st a, byte
		ld a, byte_ind
		dec a
		st a, byte_ind
		jnz byte_cycle
		;
		ld a, iter_x
		dec a
		jnz set_byte
		ld a, iter_y
		dec a
		jz not_set_byte
		set_byte:
		ld d, byte
		st d, terminal_graphics
		clr d
		st d, byte
		not_set_byte:
	ld a, iter_x
	dec a
	st a, iter_x
	jnz x_cycle
ld a, iter_y
dec a
st a, iter_y
jnz y_cycle

hlt


;WWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWW
;W                      РАСЧЕТ МНОЖЕСТВА 1                     W
;WWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWW
.bank BANK_MANDELBROT

mandelbrot:

st a, cx
st b, cy

;cx = x / 72 * 3 - 2
st a, reg1
ldi a, 0x04;1/72
st a, reg2 + 1

ldi a, $ + 4
jmp multiply
st a, reg1
st b, reg1 + 1

ldi a, 0x03;3
clr b
st a, reg2
st b, reg2 + 1

ldi a, $ + 4
jmp multiply

ldi c, 0xFE;-2
clr d

add b, d
adc a, c

st a, cx
st b, cx + 1

;cy = y / 32 * 2 - 1
ld a, cy
st a, reg1
ldi a, 0x08;1/32
st a, reg2 + 1

ldi a, $ + 4
jmp multiply
st a, reg1
st b, reg1 + 1

ldi a, 0x02;2
clr b
st a, reg2
st b, reg2 + 1

ldi a, $ + 4
jmp multiply

ldi c, 0xFF;-1
clr d

add b, d
adc a, c

st a, cy
st b, cy + 1


clr d
st d, x
st d, x + 1
st d, y
st d, y + 1

ldi d, 20
st d, mandelbrot_counter
mandelbrot_cycle:

ldi c, BANK_MANDELBROT2
ldi d, mandelbrot_continue2
jmp change_bank



test_mand_cycle:
ld a, mandelbrot_counter
dec a
st a, mandelbrot_counter
jz mandelbrot_end
ldi c, BANK_MANDELBROT
ldi d, mandelbrot_cycle
jmp change_bank


mandelbrot_end:
ldi b, 1
ldi c, BANK_MAIN
ldi d, mandelbrot_return
jmp change_bank


;WWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWW
;W                      РАСЧЕТ МНОЖЕСТВА 2                     W
;WWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWW
.bank BANK_MANDELBROT2

x2 db 0,0
y2 db 0,0

mandelbrot_continue2:
	ld a, x;x^2
	ld b, x + 1
	;wait
	st a, reg1
	st b, reg1 + 1
	st a, reg2
	st b, reg2 + 1
	ldi a, $ + 4
	jmp multiply
	;wait
	st a, x2
	st b, x2 + 1
	;
	ld a, y;y^2
	ld b, y + 1
	st a, reg1
	st b, reg1 + 1
	st a, reg2
	st b, reg2 + 1
	ldi a, $ + 4
	jmp multiply
	st a, y2
	st b, y2 + 1
	;
	ld c, x2;x^2 + y^2
	ld d, x2 + 1
	add b, d
	adc a, c
	;
	ldi c, 0x04;x^2 + y^2 > 4?
	clr d
	;wait
	sub d, b
	sbb c, a
	jns less_4
		clr b
		;wait
		ldi c, BANK_MAIN
		ldi d, mandelbrot_return
		jmp change_bank
	less_4:
	;
	ld a, y;y * x
	ld b, y + 1
	ld c, x
	ld d, x + 1
	st a, reg1
	st b, reg1 + 1
	st c, reg2
	st d, reg2 + 1
	ldi a, $ + 4
	jmp multiply
	;
	shl b;y * 2
	rcl a
	;
	ld c, cy;y + cy
	ld d, cy + 1
	add b, d
	adc a, c
	st a, y
	st b, y + 1
	;
	ld a, x2;x^2 - y^2
	ld b, x2 + 1
	ld c, y2
	ld d, y2 + 1
	sub b, d
	sbb a, c
	;
	ld c, cx;x^2 - y^2 + cx
	ld d, cx + 1
	add b, d
	adc a, c
	st a, x
	st b, x + 1
ldi c, BANK_MANDELBROT
ldi d, test_mand_cycle
jmp change_bank


;WWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWW
;W                      ЗНАКОВОЕ УМНОЖЕНИЕ                     W
;WWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWW
.bank BANK_MUL

multiply_sign:

clr a
ldi b, sign
ldi c, 7
clear_cycle:
	st a, b
	inc b
dec c
jnz clear_cycle

ldi c, reg1
ldi d, 2
sign_cycle:
	ld a, c
	test a
	jns num_positive
		inc c
		ld b, c
		not a
		not b
		inc b
		jnz not_carry
			inc a
		not_carry:
		st b, c
		dec c
		st a, c
		;
		ld a, sign
		ldi b, 1
		xor a, b
		st a, sign
	num_positive:
ldi c, reg2
dec d
jnz sign_cycle

ld c, fn_out_bank
ldi d, multiply_sign_return
jmp change_bank


multiply_result_sign:

ld c, sign
test c
jz result_positive
	not a
	not b
	ldi d, 1
	clr c
	add b, d
	adc a, c
result_positive:


ld c, fn_out_bank
ld d, fn_out_index
jmp change_bank
