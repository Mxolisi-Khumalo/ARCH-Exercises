.data
	input_prompt:	.asciiz	"Enter n and matrix values:\n"
	result_prompt:	.asciiz "The result is:\n"
	string1:	.space 5
	string2:	.space 5
	string3:	.space 5
	newline:		.asciiz	"\n"
.text
.globl main

main:
	#print input message
	li	$v0, 4
	la	$a0, input_prompt
	syscall
	
	#load the n term
	li	$v0, 5
	syscall
	move $s1, $v0		#load n to argument register

	#load the first row of matrix
	li	$v0, 8
	la	$a0, string1
	li      $a1, 5
	syscall

	#load second row of matrix
	li	$v0, 8
	la	$a0, string2
	li      $a1, 5
	syscall

	#load third row of matrix
	li	$v0, 8
	la	$a0, string3
	li	$a1, 5
	syscall

	#load the strings as arguments
	move $a0, $s1
	la	$a1, string1
	la	$a2, string2
	la	$a3, string3
	jal rotate_matrix
	
	#print the output prompt
	li	$v0, 4
	la	$a0, result_prompt
	syscall

	#print the rotated matrix
	#the first row
	li	$v0, 4
	la	$a0, string1
	syscall
	
	#the second row
	li	$v0, 4
	la	$a0, string2
	syscall

	#the second row
	li	$v0, 4
	la	$a0, string3
	syscall

	j exit
	

rotate_matrix:
	move $s0, $zero		#initialize loop counter to zero

rotate_loop:
	beq	$a0, $zero, done	#check if number n is zero
	
	#save current matrix in temporary registers
	lb	$t0, 0($a1)		#top-left
	lb	$t1, 1($a1)		#top-middle
	lb  $t2, 2($a1)     #top-right
	lb  $t3, 0($a2)     #middle-left
	lb  $t4, 2($a2)     #middle-right
	lb  $t5, 0($a3)     #bottom-left
	lb  $t6, 1($a3)     #bottom-middle
	lb  $t7, 2($a3)     #bottom-right

	#rotate the matrix
	sb	$t5, 0($a1)		#bottom-left > top-left
	sb  $t3, 1($a1)     #middle-left > top-middle
	sb  $t0, 2($a1)     #top-left > top-right
	sb  $t6, 0($a2)     #bottom-middle > middle-left
	sb  $t1, 2($a2)     #top-middle > middle-right
	sb  $t7, 0($a3)     #bottom-right > bottom-left
	sb  $t4, 1($a3)     #middle-right > bottom-middle
	sb  $t2, 2($a3)     #top-right > bottom-right   

	addi 	$s0, $s0, 1	#increment loop counter
	
	beq	$s0, $a0, done	#check if we did n rotations
	j rotate_loop		#if not repeat the loop

done:
	jr $ra

exit:
	li	$v0, 10
	syscall
