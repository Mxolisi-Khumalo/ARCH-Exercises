.data
	input_prompt:	.asciiz "Enter three lines of text:\n"
	output_prompt:	.asciiz "The lines reversed are:\n"
	string1:		.space 100
    string2:        .space 100
    string3:        .space 100
	newline:		.asciiz	"\n"
.text
.globl main

main:
	li	$v0, 4				#print input prompt
	la	$a0, input_prompt
	syscall

	li	$v0, 8				#read in string 1
	la	$a0, string1
	li	$a1, 100
	syscall

	li      $v0, 8          #read in string 2
    la      $a0, string2
    li      $a1, 100
    syscall

	li      $v0, 8          #read in string 3
    la      $a0, string3
    li      $a1, 100
    syscall

	li	$v0, 4				#print output message
	la	$a0, output_prompt
	syscall

	li	$v0, 4				#print string 3
	la	$a0, string3
	syscall

	li      $v0, 4          #print string 2
    la      $a0, string2
    syscall

	li      $v0, 4          #print string 1
    la      $a0, string1
    syscall

exit:
	li	$v0, 10
	syscall

	
