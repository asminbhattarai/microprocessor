START:     NOP                         ; Placeholder for program start

; Initialize array
           MVI     A, 34H              ; A = 34H
           STA     001AH               ; Memory[001AH] = 34H
           MVI     A, 78H              ; A = 78H
           STA     001BH               ; Memory[001BH] = 78H
           MVI     A, 12H              ; A = 12H
           STA     001CH               ; Memory[001CH] = 12H
           MVI     A, 90H              ; A = 90H
           STA     001DH               ; Memory[001DH] = 90H
           MVI     A, 56H              ; A = 56H
           STA     001EH               ; Memory[001EH] = 56H
           XRA     A                   ; Clear A

; Task: Sort array in descending order (001AH-001EH)
           MVI     C, 04H              ; C = outer loop counter (n-1 passes)
DESC_OUTER:
           LXI     H, 001AH            ; HL = array start
           MOV     B, C                ; B = inner loop counter
DESC_INNER:
           MOV     A, M                ; A = current element
           INX     H                   ; HL = next element
           CMP     M                   ; Compare A with next
           JNC     DESC_SKIP           ; If A ≥ next, skip swap
           MOV     D, M                ; D = next element
           MOV     M, A                ; Next = current
           DCX     H                   ; HL = current
           MOV     M, D                ; Current = next (swap done)
           INX     H                   ; HL = next again
DESC_SKIP: DCR     B                   ; B = B - 1
           JNZ     DESC_INNER          ; Repeat inner loop
           DCR     C                   ; C = C - 1
           JNZ     DESC_OUTER          ; Repeat outer loop
           XRA     A                   ; Clear A
           MOV     B, A                ; Clear B
           MOV     C, A                ; Clear C
           MOV     D, A                ; Clear D
           MOV     H, A                ; Clear H
           MOV     L, A                ; Clear L

           HLT                         ; End of program
