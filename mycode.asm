                                                          data segment
    ; Define two 8-bit numbers
    num1 db 10h   ; First number (example value 10h)
    num2 db 20h   ; Second number (example value 20h)
    ; Reserve memory for the 8-bit sum and 8-bit carry (dw means define word, 16-bit)
    sum  db ?     ; To store the 8-bit sum
    carry_out db ? ; To store the carry flag (will be 00 or 01)
data ends

code segment
    assume cs:code, ds:data
start:
    ; Initialize data segment register
    mov ax, data
    mov ds, ax

    ; Load the first number into the AL register
    mov al, num1

    ; Add the second number (from memory) to AL, result in AL
    add al, num2
    ; The ADD instruction automatically updates the carry flag (CF)

    ; Store the 8-bit sum from AL to the 'sum' memory location
    mov [sum], al

    ; Handle the carry:
    ; 1. Clear a temporary register (e.g., AH) to store the carry
    mov ah, 00h

    ; 2. Add the carry flag to the temporary register
    ; ADC (Add with Carry) adds the source operand and the carry flag to the destination
    adc ah, 00h
    ; If a carry occurred during the ADD operation, ah will become 01h, otherwise it stays 00h

    ; 3. Store the carry result to the 'carry_out' memory location
    mov [carry_out], ah

    ; Terminate the program
    mov ah, 4ch ; DOS exit function
    int 21h     ; Call DOS interrupt

code ends
end start
