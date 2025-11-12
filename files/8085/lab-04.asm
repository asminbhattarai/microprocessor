START:     NOP                         ; Placeholder for program start

; Task: Add two 16-bit numbers (with carry)
           LXI     H, 1111H            ; HL = 1111H
           LXI     B, 2222H            ; BC = 2222H
           DAD     B                   ; HL = HL + BC = 3333H, Carry flag if overflow
           SHLD    0008H               ; Memory[0008H-0009H] = 3333H
           MVI     A, 00H              ; A = 00H
           ADC     A                   ; A = Carry bit
           STA     0007H               ; Memory[0007H] = carry
           XRA     A                   ; Clear A
           MOV     B, A                ; Clear B
           MOV     C, A                ; Clear C
           MOV     H, A                ; Clear H
           MOV     L, A                ; Clear L

           HLT                         ; End of program
