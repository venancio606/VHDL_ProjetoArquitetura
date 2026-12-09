       .ktext 0x80000180
        mfc0  $k0, $14        # EPC = endereco da instrucao que causou a excecao
        addiu $k0, $k0, 4     # pula a instrucao
        mtc0  $k0, $14
        eret
