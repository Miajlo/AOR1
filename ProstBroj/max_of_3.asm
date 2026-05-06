.386
.model flat, c
.stack 4096

.data
  

.code
main proc
    mov eax, 50
    mov ebx, 768
    mov ecx, 10

    cmp eax, ebx
    jb drugi_veci
;
    cmp eax, ecx
    jb treci_veci
        mov edx, eax
    jmp if_block_end
;
    drugi_veci:
;
    cmp ebx, ecx
    jb treci_veci
    mov edx, ebx
    jmp if_block_end
;
    treci_veci:
;
    mov edx, ecx
;
    if_block_end:

    xor esi, esi

    ret
main endp

end main
