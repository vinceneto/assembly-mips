.data
	msg: .asciiz "Resultado da multiplicacao: "
.text
	li $t0, 6  #Carrega o valor 5 no reg $t0
	li $t1, 7 #Carrega o valor 3 no reg $t1
	li $t3, 8
	#add $t2, $t0, $t1 # $t2 = $t0 + $t1
	#sub $t2, $t0, $t1
	mul $t2, $t0, $t1	
	
	li $v0, 4	#Imprime string
	la $a0, msg
	syscall
	
	li $v0, 1	#Imprime o valor $t2
	move $a0, $t2
	syscall
	
	li $v0, 10	#Encerra o programa
	syscall
	
	