.data
	input1_prompt:	.asciiz	"Enter the first string:\n"
	input2_prompt:	.asciiz "Enter the second string:\n"
	equal_msg:	.asciiz	"The strings are equal.\n"
	not_equal_msg:	.asciiz	"The strings are not equal.\n"
	string1:	.space 100
	string2:	.space 100
.text
.globl main

main:
	#print first input message
	li	$v0, 4
	la	$a0, input1_prompt
	syscall

	#load first string
	li	$v0, 8
	la	$a0, string1
	syscall

	#print second input message
	li	$v0, 4
	la	$a0, input2_prompt
	syscall

	#load second string
	li	$v0, 8
	la	$a0, string2
	syscall

	#set strings as arguments
	la	$a0, string1
	la	$a1, string2
	jal strings_compare

	#check returned value
	beqz	$v0, equal	#if equals 0 strings are equal, if not
	
	#print not equals message
	li	$v0, 4
	la	$a0, not_equal_msg
	syscall
	j exit

equal:
	#print equals message
	li	$v0, 4
	la	$a0, equal_msg
	syscall
	j exit

strings_compare:
	move	$v0, $zero	#initialize return value to 0
loop:
	lb	$t0, 0($a0)		#load character from first string
	lb	$t1, 0($a1)		#load character from second string
	beq	$t0, 10, done	#if end of first string, we are done
	beq	$t1, 10, done	#if end of second string, we are done
	beq	$t0, $t1, next_char	#if characters are equal move to  the next
	li	$v0, 1		#set return value to 1
	j done 

next_char:
	addi	$a0, $a0, 1	#move to next character in first string
	addi	$a1, $a1, 1	#move to next character in second string
	j	loop

done:
	jr	$ra

exit:
	li	$v0, 10
	syscall
