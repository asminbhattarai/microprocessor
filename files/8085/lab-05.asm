START:     NOP                         ; Placeholder for program start

; Task: Subtract two 16-bit numbers (HL - BC with borrow)
           LXI     H, 2222H            ; HL = 2222H (minuend)
           LXI     B, 1111H            ; BC = 1111H (subtrahend)
           MOV     A, L                ; A = L (low byte)
           SUB     C                   ; A = A - C
           MOV     L, A                ; L = result of low byte
           MOV     A, H                ; A = H (high byte)
           SBB     B                   ; A = A - B - Carry
           MOV     H, A                ; H = result of high byte
           SHLD    000BH               ; Memory[000BH-000CH] = 1111H
           MVI     A, 00H              ; A = 00H
           SBB     A                   ; A = 0 - 0 - Carry (FFH if borrow)
           STA     000AH               ; Memory[000AH] = borrow flag
           XRA     A                   ; Clear A
           MOV     B, A                ; Clear B
           MOV     C, A                ; Clear C
           MOV     H, A                ; Clear H
           MOV     L, A                ; Clear L

           HLT                         ; End of program
