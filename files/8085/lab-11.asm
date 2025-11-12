START:     NOP                         ; Placeholder for program start

; Initialize array
           MVI     A, 45H              ; A = 45H
           STA     0013H               ; Memory[0013H] = 45H
           MVI     A, 12H              ; A = 12H
           STA     0014H               ; Memory[0014H] = 12H
           MVI     A, 89H              ; A = 89H
           STA     0015H               ; Memory[0015H] = 89H
           MVI     A, 23H              ; A = 23H
           STA     0016H               ; Memory[0016H] = 23H
           MVI     A, 67H              ; A = 67H
           STA     0017H               ; Memory[0017H] = 67H
           XRA     A                   ; Clear A

; Task: Find largest in array (0013H-0017H)
           LXI     H, 0013H            ; HL = array start address
           MOV     A, M                ; A = first element (max so far)
           MVI     B, 04H              ; B = remaining elements (5-1)
MAX_LOOP:  INX     H                   ; HL = next element
           CMP     M                   ; Compare A with M
           JNC     MAX_SKIP            ; If A ≥ M, skip
           MOV     A, M                ; Else A = M (new max)
MAX_SKIP:  DCR     B                   ; B = B - 1
           JNZ     MAX_LOOP            ; Repeat if B ≠ 0
           STA     0018H               ; Memory[0018H] = largest
           XRA     A                   ; Clear A
           MOV     B, A                ; Clear B
           MOV     H, A                ; Clear H
           MOV     L, A                ; Clear L

           HLT                         ; End of program

