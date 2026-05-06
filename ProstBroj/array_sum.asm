.386
.model flat, c
.stack 4096

.data
  niz dd 10 dup(100h)
  
.code
main proc
    
    mov edx, sizeof niz
    xor ecx, ecx
    xor eax, eax

    petlja:
        mov ebx, [niz + ecx]               
        add eax, ebx

        add ecx, type niz
        cmp ecx, edx
    jb petlja

    xor edx, edx


    ret
main endp

end main