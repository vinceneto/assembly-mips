.data
	msg: .asciiz "Resultado da divisao: "
.text
	li $t0, 20
	li $t1, 5
	div $t0, $t1	# Divide $t0 / $t1
	mflo $t2	# Move o quociente de $lo -> $t2
	mfhi $t3	# Move o resto de $hi -> $t3
	
	li $v0, 4
	la $a0, msg	# Exibe uma String
	syscall
	
	li $v0, 1
	move $a0, $t2	# Exibe o quociente (4)
	syscall
	
	li $v0, 4
	la $a0, msg	# Exibe uma String
	syscall
	
	li $v0, 1
	move $a0, $t3	# Exibe o resto (0)
	syscall
	
	li $v0, 10	# Encerra o programa
	syscall
	