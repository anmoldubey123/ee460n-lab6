; t1: stores, byte/word loads, XOR/NOT, shifts, not-taken BR, JSR/JSRR/RET
        .ORIG x3000
        LEA R0, DATA       ; R0 = x3030
        AND R1, R1, #0
        ADD R1, R1, #-3    ; R1 = xFFFD
        STB R1, R0, #1     ; mem[x3031] = xFD (dep on R1)
        STW R1, R0, #1     ; MEM[x3032] = xFFFD
        LDB R2, R0, #1     ; R2 = SEXT(xFD) = xFFFD
        LDB R3, R0, #0     ; R3 = x0034
        LDW R4, R0, #1     ; R4 = xFFFD
        XOR R5, R2, R3     ; xFFC9 (load-use dep)
        NOT R5, R5         ; x0036
        RSHFA R6, R1, #1   ; xFFFE
        RSHFL R6, R6, #4   ; x0FFF
        LSHF R6, R6, #2    ; x3FFC
        AND R1, R1, #0     ; Z
        BRnp SKIP          ; not taken
        ADD R1, R1, #1     ; R1 = 1
SKIP    JSR SUB1           ; R7 = x3022, R1 = 3
        LEA R3, SUB2       ; R3 = x302C
        JSRR R3            ; R7 = x3026, R1 = 7
        HALT
SUB1    ADD R1, R1, #2
        RET
SUB2    ADD R1, R1, #4
        RET
DATA    .FILL x1234
        .FILL x0000
        .END
