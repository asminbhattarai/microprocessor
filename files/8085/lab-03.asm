START:     NOP                         ; Placeholder for program start

; Task (i): Add two 8-bit numbers (with carry)
           MVI     A, 11H              ; A = 11H
           MVI     B, 13H              ; B = 13H
           ADD     B                   ; A = A + B = 24H, Carry flag set if overflow
           STA     0004H               ; Memory[0004H] = sum (low byte)
           MVI     A, 00H              ; A = 00H
           ADC     A                   ; A = A + Carry (store carry bit)
           STA     0003H               ; Memory[0003H] = carry
           XRA     A                   ; Clear A
           MOV     B, A                ; Clear B

; Task (ii): Subtract two 8-bit numbers (with borrow)
           MVI     A, 17H              ; A = 17H
           MVI     B, 02H              ; B = 02H
           SUB     B                   ; A = A - B = 15H, Carry flag set if borrow
           STA     0006H               ; Memory[0006H] = result (low byte)
           MVI     A, 00H              ; A = 00H
           SBB     A                   ; A = 0 - 0 - Carry (FFH if borrow occurred)
           STA     0005H               ; Memory[0005H] = borrow flag
           XRA     A                   ; Clear A
           MOV     B, A                ; Clear B

           HLT                         ; End of program
