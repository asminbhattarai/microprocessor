set 0x0000  ; Program start address

; Initialize 8-bit data
DB 0x56     ; 0x00: Number 1 (86 decimal)
DB 0xE9     ; 0x01: Number 2 (233 decimal)

; Initialize 16-bit data
DW 0x3F91   ; 0x02-0x03: Number 1 (16273 decimal)
DW 0xF108   ; 0x04-0x05: Number 2 (61704 decimal)

start:      ; Program start

; Task (i): Subtract two 8-bit numbers (with borrow)
    MOV AL, byte [0x00]     ; Load first number into AL
    SUB AL, byte [0x01]     ; Subtract second number, updates CF
    MOV byte [0x07], AL     ; Store result at 0x07

    MOV BL, 0x00            ; Clear BL
    SBB BL, 0x00            ; Subtract 0 + borrow from 0
    MOV byte [0x06], BL     ; Store borrow at 0x06

    XOR AL, AL              ; Clear AL
    MOV BL, AL              ; Clear BL

; Task (ii): Subtract two 16-bit numbers (with borrow)
    MOV AX, word [0x02]     ; Load first number into AX
    SUB AX, word [0x04]     ; Subtract second number, updates CF
    MOV word [0x09], AX     ; Store result at 0x09-0x0A

    MOV BL, 0x00            ; Clear BL
    SBB BL, 0x00            ; Subtract 0 + borrow from 0
    MOV byte [0x08], BL     ; Store borrow at 0x08

    XOR AX, AX              ; Clear AX
    MOV BX, AX              ; Clear BX

; Task (iii): Multiply two 8-bit numbers
    MOV AL, byte [0x00]     ; Load first number (0x56 = 86)
    MOV BL, byte [0x01]     ; Load second number (0xE9 = 233)
    MUL BL                  ; AX = AL × BL = 86 × 233 = 20038 (0x4E46)
    
    ; Store high byte then low byte
    MOV byte [0x0B], AH     ; Store high byte at 0x0B
    MOV byte [0x0C], AL     ; Store low byte at 0x0C

    ; Clear all registers and flags
    XOR AX, AX              ; Clear AX and flags
    MOV BX, AX              ; Clear BX
    MOV CX, AX              ; Clear CX
    MOV DX, AX              ; Clear DX
    PUSH AX                 ; Push 0 to stack
    POPF                    ; Pop into flags register (clears all flags)

    HLT                     ; End of program
