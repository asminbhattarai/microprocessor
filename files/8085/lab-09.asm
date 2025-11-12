START:     NOP                         ; Placeholder for program start

; Initialize data
           MVI     A, 15H              ; A = 15H
           STA     0001H               ; Memory[0001H] = 15H
           MVI     A, 25H              ; A = 25H
           STA     0002H               ; Memory[0002H] = 25H
           XRA     A                   ; Clear A

; Task: Multiply two 8-bit numbers (0001H × 0002H = 16-bit)
           LDA     0001H               ; A = Memory[0001H]
           MOV     C, A                ; C = multiplicand
           LDA     0002H               ; A = Memory[0002H]
           MOV     B, A                ; B = multiplier (counter)
           LXI     H, 0000H            ; HL = 0 (16-bit result)
MULT_LOOP: MOV     A, L                ; A = L (low byte)
           ADD     C                   ; A = A + C
           MOV     L, A                ; L = low byte result
           MOV     A, H                ; A = H (high byte)
           ACI     00H                 ; A = A + Carry
           MOV     H, A                ; H = high byte result
           DCR     B                   ; B = B - 1
           JNZ     MULT_LOOP           ; Repeat if B ≠ 0
           MOV     A, H                ; A = high byte (03H)
           STA     000FH               ; Memory[000FH] = 03H
           MOV     A, L                ; A = low byte (09H)
           STA     0010H               ; Memory[0010H] = 09H
           XRA     A                   ; Clear A
           MOV     B, A                ; Clear B
           MOV     C, A                ; Clear C
           MOV     H, A                ; Clear H
           MOV     L, A                ; Clear L

           HLT                         ; End of program
