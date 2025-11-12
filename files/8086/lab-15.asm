set 0x0000  ; Program start address

; Initialize 8-bit data
DB 0x56     ; 0x00: Number 1 (86 decimal)
DB 0xE9     ; 0x01: Number 2 (233 decimal)

; Initialize 16-bit data
DW 0x3F91   ; 0x02-0x03: Number 1 (16273 decimal)
DW 0xF108   ; 0x04-0x05: Number 2 (61704 decimal)

start:      ; Program start

; Task (i): Add two 8-bit numbers (with carry)
    MOV AL, byte [0x00]     ; Load first number into AL
    ADD AL, byte [0x01]     ; Add second number, updates CF
    MOV byte [0x07], AL     ; Store sum at 0x07

    MOV BL, 0x00            ; Clear BL
    ADC BL, 0x00            ; Add carry flag to BL
    MOV byte [0x06], BL     ; Store carry at 0x06

    XOR AL, AL              ; Clear AL
    MOV BL, AL              ; Clear BL

; Task (ii): Add two 16-bit numbers (with carry)
    MOV AX, word [0x02]     ; Load first number into AX
    ADD AX, word [0x04]     ; Add second number, updates CF
    MOV word [0x09], AX     ; Store sum at 0x09-0x0A

    MOV BL, 0x00            ; Clear BL
    ADC BL, 0x00            ; Add carry flag to BL
    MOV byte [0x08], BL     ; Store carry at 0x08

    ; Clear all registers and flags
    XOR AX, AX              ; Clear AX and flags
    MOV BX, AX              ; Clear BX
    MOV CX, AX              ; Clear CX
    MOV DX, AX              ; Clear DX
    PUSH AX                 ; Push 0 to stack
    POPF                    ; Pop into flags register (clears all flags)

    HLT                     ; End of program
