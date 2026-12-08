; t2: backward-taken loop, STW in a loop, JMP,
; and D-cache misses on a store and on the HALT's vector read
        .ORIG x3000
        LEA R0, ARR        ; R0 = ARR (x3030)
        AND R1, R1, #0     ; R1 = value to store
        ADD R2, R1, #5     ; R2 = loop count 5
        LEA R4, DONE       ; R4 = x3022
        ADD R5, R5, #0     ; padding (sets miss timing)
        ADD R6, R6, #0
        ADD R7, R7, #0
        ADD R5, R5, #0
        ADD R6, R6, #0
LOOP    STW R1, R0, #0     ; ARR[k] = R1
        ADD R1, R1, #3
        ADD R0, R0, #2
        ADD R2, R2, #-1
        BRp LOOP           ; taken 4 times, then falls through
        JMP R4             ; jumps over the next ADD
        ADD R5, R5, #1     ; skipped: R5 stays 0
        ADD R6, R6, #0
DONE    LEA R0, ARR        ; R0 = x3030
        LDW R3, R0, #4     ; R3 = ARR[4] = x000C
        ADD R5, R5, #0     ; padding (sets miss timing)
        ADD R6, R6, #0
        ADD R7, R7, #0
        HALT
        ADD R6, R6, #0
ARR     .FILL x0000
        .FILL x0000
        .FILL x0000
        .FILL x0000
        .FILL x0000
        .END
