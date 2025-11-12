START:     NOP                         ; Placeholder for program start

; Initialize data
           MVI     A, 15H              ; A = 15H
           STA     0001H               ; Memory[0001H] = 15H
           MVI     A, 25H              ; A = 25H
           STA     0002H               ; Memory[0002H] = 25H
           XRA     A                   ; Clear A

; Task: Divide two 8-bit numbers (0001H ÷ 0002H = Q, R)
           LDA     0001H               ; A = dividend
           MOV     C, A                ; C = dividend (backup)
           LDA     0002H               ; A = divisor
           MOV     B, A                ; B = divisor
           MOV     A, C                ; A = dividend
           MVI     D, 00H              ; D = quotient counter
DIV_LOOP:  CMP     B                   ; Compare A with B
           JC      DIV_DONE            ; If A < B, done
           SUB     B                   ; A = A - B
           INR     D                   ; D = D + 1 (increment quotient)
           JMP     DIV_LOOP            ; Repeat
DIV_DONE:  MOV     E, A                ; E = remainder
           MOV     A, D                ; A = quotient
           STA     0011H               ; Memory[0011H] = quotient
           MOV     A, E                ; A = remainder
           STA     0012H               ; Memory[0012H] = remainder
           XRA     A                   ; Clear A
           MOV     B, A                ; Clear B
           MOV     C, A                ; Clear C
           MOV     D, A                ; Clear D
           MOV     E, A                ; Clear E

           HLT                         ; End of program
