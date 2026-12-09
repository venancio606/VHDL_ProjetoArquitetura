# Programa de teste - MIPS uniciclo Tipo-R
        .text
        .globl main
main:
        add $s0, $t0, $t1      #  0: 01098020  5 + (-3) = 2 (add sem overflow, operandos +/-)
        sub $s1, $t0, $t1      #  1: 01098822  5 - (-3) = 8 (sub sem overflow)
        add $s2, $t0, $t2      #  2: 010A9020  5 + 0 = 5 (operando zero)
        sub $s3, $t2, $t0      #  3: 01489822  0 - 5 = -5 (resultado negativo)
        add $s4, $t1, $t1      #  4: 0129A020  -3 + -3 = -6 (dois negativos)
        add $zero, $t0, $t1    #  5: 01090020  tentativa de escrita em $zero (deve ser ignorada)
        add $s5, $zero, $s0    #  6: 0010A820  $zero + s0 = 2 (prova que $zero continua 0)
        and $s6, $t5, $t6      #  7: 01AEB024  0x0F0F0F0F and 0xFFFF0000
        or $s7, $t5, $t6       #  8: 01AEB825  0x0F0F0F0F or 0xFFFF0000
        xor $t7, $t5, $t6      #  9: 01AE7826  0x0F0F0F0F xor 0xFFFF0000
        and $t8, $t5, $t2      # 10: 01AAC024  and com zero = 0
        or $t9, $t5, $t2       # 11: 01AAC825  or com zero = t5
        xor $a0, $t5, $t5      # 12: 01AD2026  xor de operandos iguais = 0
        and $a1, $t1, $t0      # 13: 01282824  and com negativo
        or $a2, $t1, $t0       # 14: 01283025  or com negativo
        xor $a3, $t1, $t0      # 15: 01283826  xor com negativo
        add $v0, $t0, $t0      # 16: 01081020  5 + 5 = 10
        add $v1, $v0, $t0      # 17: 00481820  usa o resultado da instrucao anterior: 10 + 5 = 15
        sub $t4, $t4, $t0      # 18: 01886022  0x80000000 - 5: OVERFLOW (t4 nao pode mudar)
        add $t3, $t3, $t0      # 19: 01685820  0x7FFFFFFF + 5: OVERFLOW (t3 nao pode mudar)
