START:     NOP                         ; Placeholder for program start

; Task (i): Find greater of two 8-bit numbers
           LDA     0001H               ; A = Memory[0001H]
           MOV     B, A                ; B = A (backup first number)
           LDA     0002H               ; A = Memory[0002H]
           CMP     B                   ; Compare A with B
           JNC     A_GREATER           ; If A ≥ B, jump
           MOV     A, B                ; Else B is greater
A_GREATER: STA     000DH               ; Store greater number
           XRA     A                   ; Clear A
           MOV     B, A                ; Clear B

; Task (ii): Find lesser of two 8-bit numbers
           LDA     0001H               ; A = Memory[0001H]
           MOV     B, A                ; B = A (backup first number)
           LDA     0002H               ; A = Memory[0002H]
           CMP     B                   ; Compare A with B
           JC      A_LESSER            ; If A < B, jump
           MOV     A, B                ; Else B is lesser
A_LESSER:  STA     000EH               ; Store lesser number
           XRA     A                   ; Clear A
           MOV     B, A                ; Clear B

           HLT                         ; End of program
