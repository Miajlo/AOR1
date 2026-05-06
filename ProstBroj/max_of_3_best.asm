.386
.model flat, c
.stack 4096

.data
  

.code
main proc
    mov eax,  10; assume eax is max
    mov ebx, 50
    mov ecx, 768

    mov edx, eax

    cmp ebx, edx
    jb false_second
    mov edx, ebx
    false_second:
    cmp ecx, edx
    jb false_third
    mov edx, ecx
    false_third:

    xor esi, esi
    

    ret
main endp

end main
