START:     NOP                         ; Placeholder for program start

; Task (i): Store 8-bit data in memory
           MVI     A, 07H              ; A = 07H
           STA     0000H               ; Memory[0000H] = 07H
           XRA     A                   ; Clear A

; Initialize data for Task (ii)
           MVI     A, 15H              ; A = 15H
           STA     0001H               ; Memory[0001H] = 15H
           MVI     A, 25H              ; A = 25H
           STA     0002H               ; Memory[0002H] = 25H
           XRA     A                   ; Clear A

; Task (ii): Exchange two memory locations (0002H ↔ 0003H)
           LDA     0001H               ; A = Memory[0001H]
           MOV     B, A                ; B = A (backup)
           LDA     0002H               ; A = Memory[0002H]
           STA     0001H               ; Memory[0001H] = old 0002H value
           MOV     A, B                ; A = old 0001H value
           STA     0002H               ; Memory[0002H] = old 0001H value
           XRA     A                   ; Clear A
           MOV     B, A                ; Clear B

           HLT                         ; End of program
