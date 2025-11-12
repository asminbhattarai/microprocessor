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

; Task: Sort array in ascending order (0013H-0017H)
           MVI     C, 04H              ; C = outer loop counter (n-1 passes)
ASC_OUTER: LXI     H, 0013H            ; HL = array start
           MOV     B, C                ; B = inner loop counter
ASC_INNER: MOV     A, M                ; A = current element
           INX     H                   ; HL = next element
           CMP     M                   ; Compare A with next
           JC      ASC_SKIP            ; If A < next, skip swap
           MOV     D, M                ; D = next element
           MOV     M, A                ; Next = current
           DCX     H                   ; HL = current
           MOV     M, D                ; Current = next (swap done)
           INX     H                   ; HL = next again
ASC_SKIP:  DCR     B                   ; B = B - 1
           JNZ     ASC_INNER           ; Repeat inner loop
           DCR     C                   ; C = C - 1
           JNZ     ASC_OUTER           ; Repeat outer loop
           XRA     A                   ; Clear A
           MOV     B, A                ; Clear B
           MOV     C, A                ; Clear C
           MOV     D, A                ; Clear D
           MOV     H, A                ; Clear H
           MOV     L, A                ; Clear L

           HLT                         ; End of program
