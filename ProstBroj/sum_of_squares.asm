.386
.model flat, c
.stack 4096

.data
  

.code
main proc
    mov ecx, 10
    xor eax, eax
    xor ebx, ebx

    petlja:
        mov eax, ecx
        mul ecx
        add ebx, eax
        dec ecx
    jnz petlja

    xor edx, edx
    ret
main endp

end main