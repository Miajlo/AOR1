.386
.model flat, c
.stack 4096

.data
  

.code
main proc
    mov eax, 768
    mov ebx, 10
    mov ecx, 0
    
    cmp eax, ebx
    jb second_max
    mov edx, eax
    jmp if_end
    second_max:
    mov edx, ebx
    if_end:
    cmp ecx, edx
    jb second_still_max
    mov edx, ecx
    second_still_max:    

    xor esi, esi
    ret
main endp

end main
