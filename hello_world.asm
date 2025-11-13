#área para dados na memória principal
.data
	#Mensagem a ser exibida para o usuário
	msg: .asciiz "Olá, mundo!" 

#área para instruções do programa
.text
	li $v0, 4 #instrução para impressão de String
	la $a0, msg #indicar o endereço em que está a mensagem
	syscall	#Faça! Imprima!

