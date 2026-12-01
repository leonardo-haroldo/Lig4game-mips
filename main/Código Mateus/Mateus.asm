.eqv AZUL 0x000000FF
.eqv VERMELHO 0x00FF0000
.eqv ADRESS 0x10010000
.data
abertura :.asciiz "Bem-vindo ao LIG 4 (8x8)\n"
jogadores : .asciiz "Jogador A: azul | Jogador B: vermelho\n"
jogador_1_imprimir: .asciiz "Vez do joagdor A, digite uma coluna:\n"
jogador_2_imprimir :.asciiz "Vez do jogador B, digite uma coluna:\n"
erro: .asciiz "coluna invalida\n"
erro_2 : .asciiz "coluna cheia, tente outra\n"
empate : .asciiz  "Tabuleiro cheio\n"
vitoria_1_imprimir : .asciiz "Jogador A ganhou!\n"
vitoria_2_imprimir: .asciiz "Jogador B ganhou!\n"
.text
j main
jogarPeca: #o registrador a0 irá receber a coluna e o registrador e a1 receberá a cor
	addi $t0,$zero,7 #esse cara funciona como meu 'i'
	addi $t1,$zero, ADRESS
	addi $t2,$zero,8
	addi $t3,$zero,4
	for:
	beq $t0,-1,fora_for
	mul $t4,$t0,$t2 #t4=linha*8
	add $t4, $t4,$a0 #t4 =t4 +coluna
	mul $t4,$t4,$t3 #t4 = t4*4
	add $t4,$t1,$t4 #calculo o elemento da matriz
	addi $t5,$t4,0 #salvo esse endereço
	lw $t4,0($t4) #salvo em dolar t4 o que tem naquela posição
	beq $t4,0x000000FF,repeticao
	beq $t4,0x00FF0000,repeticao
	addi $t4, $a1,0
	sw $t4,0($t5)
	addi $t0,$zero,0
	addi $t1,$zero,0
	addi $t2,$zero,0
	addi $t3,$zero,0
	addi $t4,$zero,0
	addi $t5,$zero,0
	addi $v0,$zero,1
	jr $ra
	repeticao:
	addi $t0,$t0,-1
	j for
	fora_for:
	addi $t0,$zero,0
	addi $t1,$zero,0
	addi $t2,$zero,0
	addi $t3,$zero,0
	addi $t4,$zero,0
	addi $t5,$zero,0
	addi $v0,$zero,0
	jr $ra
verificarEmpate:
	addi $t0,$zero,0 #coluna
	addi $t1,$zero,8
	addi $t2,$zero,4
	addi $t3,$zero,ADRESS
	for_1:
	beq $t1,$t0,fora_for_1
	mul $t4, $t0,$t2
	add $t4,$t3,$t4
	addi $t5,$t4,0
	lw $t4,0($t4)
	beq $t4,0x000000FF,repeticao_1
	beq $t4,0x00FF0000,repeticao_1
	addi $t0,$zero,0
	addi $t1,$zero,0
	addi $t2,$zero,0
	addi $t3,$zero,0
	addi $t4,$zero,0
	addi $t5,$zero,0
	addi $v0,$zero,0
	jr $ra
	repeticao_1:
	addi $t0,$t0,1
	j for_1
	fora_for_1:
	addi $t0,$zero,0
	addi $t1,$zero,0
	addi $t2,$zero,0
	addi $t3,$zero,0
	addi $t4,$zero,0
	addi $t5,$zero,0
	addi $v0,$zero,1
	jr $ra
	
verificarVitorias:
	#verificar na horizontal
	addi $t0,$zero,0 #linhas (I)
	addi $t1,$zero,8
	addi $t2,$zero,4
	addi $t3,$zero, ADRESS
	for_2:
	beq $t0,8,fora_for_2
	addi $t4,$zero,0 #colunas
	for_2_1:
	beq $t4,5,fora_for_2_1
	mul $t5,$t0,$t1
	add $t5,$t5,$t4
	mul $t5,$t5,$t2
	add $t5,$t5,$t3
	addi $t6,$t5,0
	lw $t5,0($t5)
	bne $t5,$a0,contador_1
	addi $t5,$t6,0
	addi $t5,$t5,4
	addi $t6,$t5,0
	lw $t5,0($t5)
	bne $t5,$a0,contador_1
	addi $t5,$t6,0
	addi $t5,$t5,4
	addi $t6,$t5,0
	lw $t5,0($t5)
	bne $t5,$a0,contador_1
	addi $t5,$t6,0
	addi $t5,$t5,4
	addi $t6,$t5,0
	lw $t5,0($t5)
	bne $t5,$a0,contador_1
	addi $t0,$zero,0
	addi $t1,$zero,0
	addi $t2,$zero,0
	addi $t3,$zero,0
	addi $t4,$zero,0
	addi $t5,$zero,0
	addi $v0,$zero,1
	addi $t6,$zero,0
	jr $ra
	contador_1:
	addi $t4,$t4,1
	j for_2_1
	fora_for_2_1:
	addi $t0,$t0,1
	j for_2
	fora_for_2:
	#verificar na vertical
	addi $t0,$zero,0
	for_3:
	beq $t0,5,fora_for_3
	addi $t4,$zero,0 #colunas
	for_3_1:
	beq $t4,8,fora_for_3_1
	mul $t5,$t0,$t1
	add $t5,$t5,$t4
	mul $t5,$t5,$t2
	add $t5,$t5,$t3
	addi $t6,$t5,0
	lw $t5,0($t5)
	bne $t5,$a0,contador_2
	addi $t5,$t6,0
	addi $t5,$t5,32
	addi $t6,$t5,0
	lw $t5,0($t5)
	bne $t5,$a0,contador_2
	addi $t5,$t6,0
	addi $t5,$t5,32
	addi $t6,$t5,0
	lw $t5,0($t5)
	bne $t5,$a0,contador_2
	addi $t5,$t6,0
	addi $t5,$t5,32
	addi $t6,$t5,0
	lw $t5,0($t5)
	bne $t5,$a0,contador_2
	addi $t0,$zero,0
	addi $t1,$zero,0
	addi $t2,$zero,0
	addi $t3,$zero,0
	addi $t4,$zero,0
	addi $t5,$zero,0
	addi $v0,$zero,1
	addi $t6,$zero,0
	jr $ra
	contador_2:
	addi $t4,$t4,1
	j for_3_1
	fora_for_3_1:
	addi $t0,$t0,1
	j for_3
	fora_for_3:
	# verificar na diagonal principal
	addi $t0,$zero,0
	for_4:
	beq $t0,5,fora_for_4
	addi $t4,$zero,0 #colunas
	for_4_1:
	beq $t4,5,fora_for_4_1
	mul $t5,$t0,$t1
	add $t5,$t5,$t4
	mul $t5,$t5,$t2
	add $t5,$t5,$t3
	addi $t6,$t5,0
	lw $t5,0($t5)
	bne $t5,$a0,contador_3
	addi $t5,$t6,0
	addi $t5,$t5,36
	addi $t6,$t5,0
	lw $t5,0($t5)
	bne $t5,$a0,contador_3
	addi $t5,$t6,0
	addi $t5,$t5,36
	addi $t6,$t5,0
	lw $t5,0($t5)
	bne $t5,$a0,contador_3
	addi $t5,$t6,0
	addi $t5,$t5,36
	addi $t6,$t5,0
	lw $t5,0($t5)
	bne $t5,$a0,contador_3
	addi $t0,$zero,0
	addi $t1,$zero,0
	addi $t2,$zero,0
	addi $t3,$zero,0
	addi $t4,$zero,0
	addi $t5,$zero,0
	addi $v0,$zero,1
	addi $t6,$zero,0
	jr $ra
	contador_3:
	addi $t4,$t4,1
	j for_4_1
	fora_for_4_1:
	addi $t0,$t0,1
	j for_4
	fora_for_4:
	#verificar diagonal secundaria
	addi $t0,$zero,3
	for_5:
	beq $t0,8,fora_for_5
	addi $t4,$zero,0 #colunas
	for_5_1:
	beq $t4,5,fora_for_5_1
	mul $t5,$t0,$t1
	add $t5,$t5,$t4
	mul $t5,$t5,$t2
	add $t5,$t5,$t3
	addi $t6,$t5,0
	lw $t5,0($t5)
	bne $t5,$a0,contador_4
	addi $t5,$t6,0
	addi $t5,$t5,-28
	addi $t6,$t5,0
	lw $t5,0($t5)
	bne $t5,$a0,contador_4
	addi $t5,$t6,0
	addi $t5,$t5,-28
	addi $t6,$t5,0
	lw $t5,0($t5)
	bne $t5,$a0,contador_4
	addi $t5,$t6,0
	addi $t5,$t5,-28
	addi $t6,$t5,0
	lw $t5,0($t5)
	bne $t5,$a0,contador_4
	addi $t0,$zero,0
	addi $t1,$zero,0
	addi $t2,$zero,0
	addi $t3,$zero,0
	addi $t4,$zero,0
	addi $t5,$zero,0
	addi $v0,$zero,1
	addi $t6,$zero,0
	jr $ra
	contador_4:
	addi $t4,$t4,1
	j for_5_1
	fora_for_5_1:
	addi $t0,$t0,1
	j for_5
	fora_for_5:
	addi $t0,$zero,0
	addi $t1,$zero,0
	addi $t2,$zero,0
	addi $t3,$zero,0
	addi $t4,$zero,0
	addi $t5,$zero,0
	addi $v0,$zero,0
	addi $t6,$zero,0
	jr $ra	
main:
	 addi $s0,$zero,0 #turno
	 addi $s1,$zero,0 #vitoria
	 addi $v0,$zero,4
	 la $t0, abertura
	 add $a0,$zero,$t0
	 syscall 
	 addi $v0,$zero,4
	 la $t0, jogadores
	 add $a0,$zero,$t0
	 syscall 
	 while:
	 beq $s1,1,fora_while
	 jal verificarEmpate
	 beq $v0,1,fora_while
	 #rem $t0,$s0,2
	 addi $t0,$s0,0
	 resto:
	 beq $t0,0,jogador_1
	 beq $t0,1,jogador_2
	 addi $t0,$t0,-2
	 j resto
	 jogador_1:
	 addi $v0,,$zero,4
	 la $t0, jogador_1_imprimir
	 add $a0,$zero,$t0
	 syscall
	 addi $v0,$zero,5
	 syscall
	 blt $v0,0,fora_1
	 bge $v0,8,fora_1
	 j tentar_jogar_1
	 fora_1:
	 addi $v0,$zero,4
	 la $t0, erro
	 add $a0,$zero,$t0
	 syscall 
	 j jogador_1
	 tentar_jogar_1:
	 addi $a0,$v0,0
	 addi $a1,$zero,0x000000FF
	 jal jogarPeca
	 beq $v0,0,else_1
	 addi $a0,$zero,0x000000FF
	 jal verificarVitorias
	 addi $s1,$v0,0
	 beq $s1,1, while
	 addi $s0,$s0,1
	 j while
	 else_1:
	 addi $v0,$zero,4
	 la $t0, erro_2
	 add $a0, $zero,$t0
	 syscall
	 j while
	 jogador_2:
	 addi $v0,$zero,4
	 la $t0, jogador_2_imprimir
	 add $a0,$zero,$t0
	 syscall
	 addi $v0,$zero,5
	 syscall
	 blt $v0,0,fora_2
	 bge $v0,8,fora_2
	 j tentar_jogar_2
	 fora_2:
	 addi $v0,$zero,4
	 la $t0, erro
	 add $a0,$zero,$t0
	 syscall
	 j jogador_2
	 tentar_jogar_2:
	 addi $a0,$v0,0
	 addi $a1,$zero,0x00FF0000
	 jal jogarPeca
	 beq $v0,0,else_2
	 addi $a0,$zero,0x00FF0000
	 jal verificarVitorias
	 addi $s1,$v0,0
	 beq $s1,1, while
	 addi $s0,$s0,1
	 j while
	 else_2:
	 addi $v0,$zero,4
	 la $t0, erro_2
	 add $a0, $zero,$t0
	 syscall
	 j while
	 fora_while:
	 beq $s1,1,vitoria
	 addi $v0,$zero,4
	 la $t0,empate
	 add $a0,$zero,$t0
	 syscall
	 j fim
	 vitoria:
	 #rem $t0,$s0,2
	 addi $t0,$s0,0
	 resto_fim:
	 beq $t0,0,vitoria_1
	 beq $t0,1,vitoria_2
	 addi $t0,$t0,-2
	 j resto_fim
	 vitoria_1:
	 addi $v0,$zero,4
	 la $t0,vitoria_1_imprimir
	 add $a0,$zero,$t0
	 syscall 
	 j fim
	 vitoria_2:
	 addi $v0,$zero,4
	 la $t0,vitoria_2_imprimir
	 add $a0,$zero,$t0
	 syscall 
	 j fim
	 fim:
	 
	
