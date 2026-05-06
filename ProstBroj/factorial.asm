.386
.model flat, c
.stack 4096

.data
  

.code
main proc
    mov ecx, 5
    mov eax, 1

    petlja:
        mul ecx
        dec ecx
    jnz petlja

    xor ebx, ebx
    ret
main endp

end main