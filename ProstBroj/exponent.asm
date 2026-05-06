.386
.model flat, c
.stack 4096

.data
  

.code
main proc
    mov ecx, 8 ; exponent
    mov eax, 1 ; base    
    mov esi, 2

    petlja:
        imul esi

        dec ecx
    jnz petlja

    xor ebx, ebx

    ret
main endp

end main
