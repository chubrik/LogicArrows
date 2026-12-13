; ##################################################################################################
; ##         Source code for the "Calculator" program for a computer made of logic arrows         ##
; ##         Исходный код программы "Калькулятор" для компьютера из логических стрелочек          ##
; ##                 https://github.com/chubrik/LogicArrows/tree/main/computer-v2                 ##
; ##                     (c) 2026 farmer_2010 (https://github.com/farmer2010)                     ##
; ##################################################################################################




ZERO equ "0"

KEY_PLUS equ "+"
KEY_MINUS equ "-"
KEY_MULTIPLY equ "*"
KEY_DIVISION equ "/"
KEY_POINT equ "."
KEY_ENTER equ "\n"

;WWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWW
;W                        ОБЩАЯ ОБЛАСТЬ                        W
;WWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWW

jmp start

buffer db 0,0,0,0,0,0,0,0

num1_sign db 0
number1 db 0x00,0x00,0x00,0x00,0x00,
		   0x00,0x00,0x00,0x00,0x00,
		   0x00,0x00,0x00,0x00,0x00

symbols db 0,0,0,0,0,0,0,0,
		   0,0,0,0,0,0,0,0,
		   0,0,0,0,0,0,0,0,
		   0,0,0,0,0,0,0,0
symbols_end equ symbols + 31

fn_out_index db 0;0x3A
fn_out_bank db 0;0x3B
terminal_input db 0;0x3C
terminal_graphics db 0;0x3D
connect db 0b00000001;0x3E
bank db 1;0x3F

buffer2 db 0,0

num2_sign db 0
number2 db 0x00,0x00,0x00,0x00,0x00,
		   0x00,0x00,0x00,0x00,0x00,
		   0x00,0x00,0x00,0x00,0x00

;###############################################################
load_number:;a - адрес числа, b - индекс цифры, d - адрес перехода

mov c, b
shr b
add a, b

ld b, a

shr c
jc load_odd_weight
	shr b
	shr b
	shr b
	shr b
load_odd_weight:
ldi c, 0x0F
and b, c

jmp d
;###############################################################

;###############################################################
save_number:;a - адрес числа, b - индекс цифры, c - цифра, d - адрес перехода
st d, buffer + 7

ldi d, 0xF0
shr b
jc save_odd_weight
	shl c
	shl c
	shl c
	shl c
	not d
save_odd_weight:
add a, b

;wait

ld b, a
and b, d
or b, c
st b, a

ld d, buffer + 7
jmp d
;###############################################################

;###############################################################
change_bank:;переход между банками. c - индекс банка, d - индекс перехода
st c, buffer + 7

ld c, bank
st c, fn_out_bank

ld c, buffer + 7
st c, bank
jmp d
;###############################################################


;WWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWW
;W                        ОСНОВНОЙ ЦИКЛ                        W
;WWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWW
.bank BANK_MAIN
oper_bank db 0
oper_type equ buffer + 6

start:

ldi a, number1
st a, enter_num_addr
ldi a, $ + 10
st a, fn_out_index
ldi c, BANK_ENTER
ldi d, enter_number
jmp change_bank


enter_oper_cycle:
	ld c, connect
	;
	ldi d, KEY_PLUS
	sub d, c
	jnz oper_entered_not_plus
		ldi a, BANK_ADD_SUB_COMMANDS
		st a, oper_bank
		ldi a, add_unsig
		st a, oper_type
		jmp enter_oper_cycle_end
	oper_entered_not_plus:
	;
	ldi d, KEY_MINUS
	sub d, c
	jnz oper_entered_not_minus
		ldi a, BANK_ADD_SUB_COMMANDS
		st a, oper_bank
		ldi a, sub_unsig
		st a, oper_type
		jmp enter_oper_cycle_end
	oper_entered_not_minus:
	;
	ldi d, KEY_MULTIPLY
	sub d, c
	jnz oper_entered_not_multiply
		ldi a, BANK_MUL
		st a, oper_bank
		jmp enter_oper_cycle_end
	oper_entered_not_multiply:
	;
	ldi d, KEY_DIVISION
	sub d, c
	jnz oper_entered_not_divide
		ldi a, BANK_DIV
		st a, oper_bank
		jmp enter_oper_cycle_end
	oper_entered_not_divide:
jmp enter_oper_cycle
enter_oper_cycle_end:


ldi d, "\n"
st c, terminal_input
st d, terminal_input


ldi a, number2
st a, enter_num_addr
ldi a, $ + 10
st a, fn_out_index
ldi c, BANK_ENTER
ldi d, enter_number
jmp change_bank

ldi d, "="
st d, terminal_input

ld c, oper_bank
ldi d, 128
ldi a, $ + 4
jmp change_bank
oper_return:


ldi a, number1
ldi b, $ + 8
ldi c, BANK_PRINT
ldi d, print_num
jmp change_bank

ldi d, "\n"
st d, terminal_input
st d, terminal_input

jmp start


;WWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWW
;W              СЛОЖЕНИЕ/ВЫЧИТАНИЕ С УЧЕТОМ ЗНАКА              W
;WWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWW
.bank BANK_ADD_SUB_COMMANDS

add_sub:

ld a, num1_sign
test a
jz num1_positive
	ldi a, symbols
	st a, oper1
	ldi a, number1
	st a, oper2
	st a, result
	;
	ldi a, $ + 8
	ldi c, BANK_ADD_SUB
	ldi d, sub_unsig
	jmp change_bank
num1_positive:

ld a, num2_sign
test a
jz num2_positive
	ldi a, symbols
	st a, oper1
	ldi a, number2
	st a, oper2
	st a, result
	;
	ldi a, $ + 8
	ldi c, BANK_ADD_SUB
	ldi d, sub_unsig
	jmp change_bank
num2_positive:


ldi a, number1
st a, oper1
st a, result
ldi a, number2
st a, oper2
;
ldi a, $ + 8
ldi c, BANK_ADD_SUB
ld d, oper_type
jmp change_bank

clr a
st a, num1_sign

ld a, number1
shr a
shr a
shr a
shr a
ldi b, 5
sub a, b
jc result_positive
	ldi a, 1
	st a, num1_sign
	;
	ldi a, symbols
	st a, oper1
	ldi a, number1
	st a, oper2
	st a, result
	;
	ldi a, $ + 8
	ldi c, BANK_ADD_SUB
	ldi d, sub_unsig
	jmp change_bank
result_positive:

ldi c, BANK_MAIN
ldi d, oper_return
jmp change_bank


;WWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWW
;W              СЛОЖЕНИЕ/ВЫЧИТАНИЕ БЕЗ УЧЕТА ЗНАКА             W
;WWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWW
.bank BANK_ADD_SUB

num_addr equ buffer
num1 equ buffer + 1
carry equ buffer + 2

oper1 equ buffer + 3
oper2 equ buffer + 4
result equ buffer + 5

add_unsig:

st a, fn_out_index

clr a
st a, carry

ldi b, 29
st b, num_addr

add_cycle:
	ld a, oper1
	ldi d, $ + 4
	jmp load_number
	st b, num1
	;
	ld a, oper2
	ld b, num_addr
	ldi d, $ + 4
	jmp load_number
	;
	ld a, num1
	add a, b
	ld b, carry
	add a, b
	;
	ldi c, 10
	clr b
	div10_cycle:
	cmp a, c
	jc div10_cycle_end
		sub a, c
		inc b
	jmp div10_cycle
	div10_cycle_end:
	;
	st b, carry
	;
	mov c, a
	ld a, result
	ld b, num_addr
	ldi d, $ + 4
	jmp save_number
ld b, num_addr
dec b
st b, num_addr
jns add_cycle

jmp add_sub_end

;###############################################################

sub_unsig:

st a, fn_out_index

clr a
st a, carry

ldi b, 29
st b, num_addr

sub_cycle:
	ld a, oper1
	ldi d, $ + 4
	jmp load_number
	st b, num1
	;
	ld a, oper2
	ld b, num_addr
	ldi d, $ + 4
	jmp load_number
	;
	ld a, num1
	ld c, carry
	add b, c
	sub a, b
	jnc not_sub_carry
		ldi c, 1
		st c, carry
		ldi b, 10
		add a, b
		jmp sub_carry_end
	not_sub_carry:
		clr c
		st c, carry
	sub_carry_end:
	mov c, a
	ld a, result
	ld b, num_addr
	ldi d, $ + 4
	jmp save_number
ld b, num_addr
dec b
st b, num_addr
jns sub_cycle

add_sub_end:
ld c, fn_out_bank
ld d, fn_out_index
jmp change_bank


;WWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWW
;W                          УМНОЖЕНИЕ                          W
;WWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWW
.bank BANK_MUL
mul_out equ symbols
mul_buffer equ symbols + 15

mul_counter equ buffer + 6
mul_symb_addr equ buffer2

multiply:

ldi b, 29
st b, mul_symb_addr

mul_sum_cycle:
	ldi c, BANK_MUL_DIV_NUMBER
	ldi d, mul_number
	jmp change_bank
	mul_number_return:
	;
	ldi a, 0-15
	ldi b, 29
	ld c, mul_symb_addr
	sub b, c
	add a, b
	clr b
	cmp a, b
	;
	jz shift_end
	js shift_right
		shl a
		shl a
		shift_left_10_cycle:
			ldi d, 15
			ldi c, mul_buffer + 14
			cmp c, d;сбрасываем флаг С
			shift_left_cycle:
				ld b, c
				rcl b
				st b, c
				dec c
			dec d
			jnz shift_left_cycle
		dec a
		jnz shift_left_10_cycle
		jmp shift_end
	shift_right:
		neg a
		shl a
		shl a
		shift_right_10_cycle:
			ldi d, 15
			ldi c, mul_buffer
			cmp c, d;сбрасываем флаг С
			shift_right_cycle:
				ld b, c
				rcr b
				st b, c
				inc c
			dec d
			jnz shift_right_cycle
		dec a
		jnz shift_right_10_cycle
	shift_end:
	;
	;
	ldi a, mul_buffer
	st a, oper1
	ldi a, mul_out
	st a, oper2
	st a, result
	;
	ldi a, $ + 8
	ldi c, BANK_ADD_SUB
	ldi d, add_unsig
	jmp change_bank
	;
	;
	ldi a, 15
	ldi b, mul_buffer
	clr c
	clear_mul_buffer_cycle:
		st c, b
		inc b
	dec a
	jnz clear_mul_buffer_cycle
ld b, mul_symb_addr
dec b
st b, mul_symb_addr
jns mul_sum_cycle
mul_sum_cycle_end:


ldi a, 15
ldi b, mul_out
ldi c, number1
copy_mul_out_cycle:
	ld d, b
	st d, c
	inc b
	inc c
dec a
jnz copy_mul_out_cycle

ld a, num1_sign
ld b, num2_sign
xor a, b
st a, num1_sign


ldi c, BANK_MAIN
ldi d, oper_return
jmp change_bank


;WWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWW
;W                           ДЕЛЕНИЕ                           W
;WWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWW
.bank BANK_DIV

div_result equ symbols

div_symb_addr equ buffer + 6
div_counter equ buffer2

num1_zeros equ buffer
num2_zeros equ buffer + 1
zero_counter equ buffer + 2
zero_counter_num_addr equ buffer + 3

divide:

ldi b, 14
st b, div_symb_addr

ldi a, number1
st a, zero_counter_num_addr
ldi a, $ + 8
ldi c, BANK_MUL_DIV_NUMBER
ldi d, count_zeros
jmp change_bank
st b, num1_zeros

ldi a, number2
st a, zero_counter_num_addr
ldi a, $ + 8
ldi c, BANK_MUL_DIV_NUMBER
ldi d, count_zeros
jmp change_bank
st b, num2_zeros

ldi a, 30
cmp a, b
jz div_error


ldi c, BANK_DIV_SHIFT
ldi d, div_shift
jmp change_bank
div_shift_return:


div_cycle:
	clr a
	st a, div_counter
	;
	ldi c, BANK_MUL_DIV_NUMBER
	ldi d, div_number
	jmp change_bank
	div_num_return:
	;
	ldi a, div_result
	ld b, div_symb_addr
	ld c, div_counter
	ldi d, $ + 4
	jmp save_number
	;
	ldi a, 4
	div_shift_right_10_cycle:
		ldi d, 15
		ldi c, number2
		cmp c, d;сбрасываем флаг С
		div_shift_right_cycle:
			ld b, c
			rcr b
			st b, c
			inc c
		dec d
		jnz div_shift_right_cycle
	dec a
	jnz div_shift_right_10_cycle
ld b, div_symb_addr
inc b
st b, div_symb_addr
ldi d, 30
sub d, b
jc div_cycle_end
jnz div_cycle
div_cycle_end:


div_error:
ldi a, 15
ldi b, div_result
ldi c, number1
copy_div_out_cycle:
	ld d, b
	st d, c
	inc b
	inc c
dec a
jnz copy_div_out_cycle

ld a, num1_sign
ld b, num2_sign
xor a, b
st a, num1_sign


ldi c, BANK_MAIN
ldi d, oper_return
jmp change_bank


;WWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWW
;W                      СДВИГ ДЛЯ ДЕЛЕНИЯ                      W
;WWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWW
.bank BANK_DIV_SHIFT

div_shift:

ld a, num1_zeros
ld b, num2_zeros
sub a, b
jz div_not_shift
jc shift_number2
	ld b, div_symb_addr
	add b, a
	st b, div_symb_addr
	;
	shl a
	shl a
	div_shift_num1_left_10_cycle:
		ldi d, 15
		ldi c, number1 + 14
		cmp c, d;сбрасываем флаг С
		div_shift_num1_left_cycle:
			ld b, c
			rcl b
			st b, c
			dec c
		dec d
		jnz div_shift_num1_left_cycle
	dec a
	jnz div_shift_num1_left_10_cycle
	jmp div_not_shift
shift_number2:
	ld b, div_symb_addr
	add b, a
	st b, div_symb_addr
	;
	neg a
	shl a
	shl a
	div_shift_num2_left_10_cycle:
		ldi d, 15
		ldi c, number2 + 14
		cmp c, d;сбрасываем флаг С
		div_shift_num2_left_cycle:
			ld b, c
			rcl b
			st b, c
			dec c
		dec d
		jnz div_shift_num2_left_cycle
	dec a
	jnz div_shift_num2_left_10_cycle
div_not_shift:


ldi c, BANK_DIV
ldi d, div_shift_return
jmp change_bank


;WWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWW
;W               УМНОЖЕНИЕ/ДЕЛЕНИЕ ЧИСЛА НА ЦИФРУ              W
;WWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWW
.bank BANK_MUL_DIV_NUMBER

mul_number:

ldi a, number2
ldi d, $ + 4
jmp load_number
st b, mul_counter
;
mul_cycle:
	test b
	jz mul_cycle_end
	;
	ldi a, number1
	st a, oper1
	ldi a, mul_buffer
	st a, oper2
	st a, result
	;
	ldi a, $ + 8
	ldi c, BANK_ADD_SUB
	ldi d, add_unsig
	jmp change_bank
ld b, mul_counter
dec b
st b, mul_counter
jmp mul_cycle
mul_cycle_end:

ldi c, BANK_MUL
ldi d, mul_number_return
jmp change_bank


div_number:

div_num_cycle:
	ldi a, number1
	st a, oper1
	st a, result
	ldi a, number2
	st a, oper2
	;
	ldi a, $ + 8
	ldi c, BANK_ADD_SUB
	ldi d, sub_unsig
	jmp change_bank
	;
	ld a, carry
	test a
	jz not_carry
		ldi a, div_num_cycle_end
		ldi c, BANK_ADD_SUB
		ldi d, add_unsig
		jmp change_bank
	not_carry:
		ld a, div_counter
		inc a
		st a, div_counter
		ldi d, 10
		sub d, a
		jnz div_num_cycle
		clr a
		st a, div_counter
div_num_cycle_end:

ldi c, BANK_DIV
ldi d, div_num_return
jmp change_bank


count_zeros:

st a, fn_out_index

clr b
st b, zero_counter
zero_counter_cycle:
	ld a, zero_counter_num_addr
	ldi d, $ + 4
	jmp load_number
	;
	test b
	jnz zero_counter_cycle_end
ld b, zero_counter
inc b
st b, zero_counter
ldi d, 30
sub d, b
jnz zero_counter_cycle
zero_counter_cycle_end:

ld b, zero_counter

ldi c, BANK_DIV
ld d, fn_out_index
jmp change_bank


;WWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWW
;W                         ВВОД ЧИСЛА                          W
;WWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWW
.bank BANK_ENTER

point_entered equ buffer
minus_entered equ buffer + 1
number_entered equ buffer + 2
point_addr equ buffer + 4


enter_number:

ldi a, symbols
ldi b, 32
clr c
clear_num_buffer_cycle2:
	st c, a
	inc a
dec b
jnz clear_num_buffer_cycle2

clr a
st a, minus_entered
st a, point_entered
st a, number_entered
st a, point_addr

ldi a, symbols
enter_num_cycle:
	ld c, connect
	;
	ldi d, ZERO
	mov b, c
	sub b, d
	jc entered_not_number
	ldi d, 9
	sub d, b
	jc entered_not_number
		st c, a
		inc a
		st c, terminal_input
		ldi d, 1
		st d, number_entered
	entered_not_number:
	;
	ldi d, KEY_MINUS
	sub d, c
	jnz entered_not_minus
		ld d, number_entered
		test d
		jnz entered_not_minus
		;
		ld b, minus_entered
		test b
		jnz entered_not_minus
		;
		st c, a
		inc a
		st c, terminal_input
		inc d
		st d, minus_entered
	entered_not_minus:
	;
	ld d, number_entered
	test d
	jz enter_num_cycle
	;
	ldi d, KEY_ENTER
	sub d, c
	jz enter_num_cycle_end
	entered_not_enter:
	;
	ldi d, KEY_POINT
	sub d, c
	jnz entered_not_point
		ld b, point_entered
		test b
		jnz entered_not_point
		;
		st c, a
		st a, point_addr
		inc a
		st c, terminal_input
		inc d
		st d, point_entered
	entered_not_point:
ldi c, symbols + 32
sub c, a
jnz enter_num_cycle
enter_num_cycle_end:

ld a, enter_num_addr
dec a
ldi b, 16
clr c
clear_num_cycle:
	st c, a
	inc a
dec b
jnz clear_num_cycle

ld a, minus_entered
test a
jz not_write_minus
	ld b, enter_num_addr
	dec b
	st a, b
not_write_minus:


ldi c, BANK_DECODE
ldi d, decode
jmp change_bank


;WWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWW
;W                     ПЕРЕВОД ЧИСЛА В BCD                     W
;WWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWW
.bank BANK_DECODE
symb_pos equ buffer + 1
decode_counter equ buffer + 2
enter_num_addr equ buffer + 3

decode:

ld a, point_addr
test a
jz no_point
inc a
st a, symb_pos
ldi b, 15
st b, decode_counter
fraction_cycle:
	ldi d, symbols + 32
	sub d, a
	jz fraction_cycle_end
	;
	ldi d, 29
	sub d, b
	jz fraction_cycle_end
	;
	ld c, a
	test c
	jz frac_number_is_zero
		ldi d, ZERO
		sub c, d
		;
		ld a, enter_num_addr
		ld b, decode_counter
		ldi d, $ + 4
		jmp save_number
	frac_number_is_zero:
ld a, symb_pos
inc a
st a, symb_pos
ld b, decode_counter
inc b
st b, decode_counter
jmp fraction_cycle
fraction_cycle_end:

no_point:


ld a, point_addr
test a
jnz point_exists
	ldi a, symbols + 32
point_exists:
dec a
st a, symb_pos
ldi b, 14
st b, decode_counter
integer_cycle:
	ld c, a
	test c
	jz int_number_not_number
	ldi d, KEY_MINUS
	sub d, c
	jz int_number_not_number
		ldi d, ZERO
		sub c, d
		;
		ld a, enter_num_addr
		ld b, decode_counter
		ldi d, $ + 4
		jmp save_number
		;
		ld b, decode_counter
		dec b
		st b, decode_counter
		js integer_cycle_end
	int_number_not_number:
;
ld a, symb_pos
dec a
st a, symb_pos
ldi d, symbols - 1
sub d, a
jz integer_cycle_end
jmp integer_cycle
integer_cycle_end:


ldi a, symbols
ldi b, 32
clr c
clear_num_buffer_cycle:
	st c, a
	inc a
dec b
jnz clear_num_buffer_cycle

ldi d, "\n"
st d, terminal_input

decode_end:
ldi c, BANK_MAIN
ld d, fn_out_index
jmp change_bank


;WWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWW
;W                   ВЫВОД ЧИСЛА В ТЕРМИНАЛ                    W
;WWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWW
;a - адрес числа, b - адрес перехода
.bank BANK_PRINT

;num_addr equ buffer
num_index equ buffer + 1
num_end_index equ buffer + 2
block_zero equ buffer + 3

print_num:

st a, num_addr
st b, fn_out_index

clr b
st b, num_index
st b, num_end_index
st b, block_zero

dec a
ld a, a
test a
jz positive
ldi a, "-"
st a, terminal_input
positive:

print_cycle:
	ld a, num_addr
	ldi d, $ + 4
	jmp load_number
	;
	test b
	ld d, block_zero
	jnz print
	ld c, num_index
	ldi a, 14
	sub a, c
	jz print
	test d
	jz skip_print
	;
	print:
		dec d
		st d, block_zero
		ldi a, ZERO
		add a, b
		st a, terminal_input
	skip_print:
ld b, num_index
inc b
st b, num_index
ldi a, 15
sub a, b
jnz print_cycle


st a, block_zero
ldi a, 29
st a, num_end_index
zero_count_cycle:
	ld a, num_addr
	ld b, num_end_index
	ldi d, $ + 4
	jmp load_number
	test b
	jnz zero_count_cycle_end
ld a, num_end_index
dec a
st a, num_end_index
ldi b, 14
sub a, b
jnz zero_count_cycle
zero_count_cycle_end:

ld a, num_end_index
ldi b, 14

sub a, b
jz fraction_zero

ldi a, "."
st a, terminal_input

print_fraction_cycle:
	ld a, num_addr
	ld b, num_index
	ldi d, $ + 4
	jmp load_number
	;
	ldi a, ZERO
	add a, b
	st a, terminal_input
ld a, num_index
inc a
st a, num_index
ld b, num_end_index
inc b
sub b, a
jnz print_fraction_cycle

fraction_zero:

ld c, fn_out_bank
ld d, fn_out_index
jmp change_bank
