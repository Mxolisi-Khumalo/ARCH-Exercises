.data
	input_prompt:		.asciiz	"Enter a divided and a divisor::\n"
	quotient_prompt:	.asciiz	"Quotient:\n"
	remainder_prompt:	.asciiz "Remainder:\n"
	newline:			.asciiz	"\n"
.text
.globl main

main:
	li	$v0, 4		#print input prompt
	la	$a0, input_prompt
	syscall

	li	$v0, 5		#store the first int (divided)
	syscall

	move 	$t1, $v0	#move first int to $t1

	li 	$v0, 5		#store the second int (divisor)
	syscall

	move	$t2, $v0	#move second int to $t2

	div	$t1, $t2

	mflo	$t3		#get quotient
	mfhi	$t4		#get remainder

	li	$v0, 4		#print quotient prompt
	la	$a0, quotient_prompt
	syscall

	li	$v0, 1		#print the quotient
	move	$a0, $t3
	syscall
	
	li 	$v0, 4		#move to new line
	la	$a0, newline
	syscall

	li	$v0, 4		#print remainder prompt
	la	$a0, remainder_prompt
	syscall

	li	$v0, 1		#print the remainder
	move	$a0, $t4
	syscall

exit:
	li	$v0, 10
	syscall
