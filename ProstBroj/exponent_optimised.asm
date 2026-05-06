.386
.model flat, c
.stack 4096

.data
  

.code
main proc
    mov eax, 1
    mov ecx, 31
    mov esi, 2    
    mov edi, 0

    petlja:
       test ecx, 1
       jz paran_stepen       
       mul esi
       paran_stepen:
       mov ebx, eax
       mov eax, esi ;esi exponent, b ima rezultat
       mul esi 
       mov esi, eax ; novi eksponent, eax ima eksponent
       mov eax, ebx
       inc edi
       shr ecx, 1
    jnz petlja
    xor edx, edx
    ret
main endp

end main
