.386
.model flat, c
.stack 4096

.data
 
.code
main proc
    mov eax, 1212
    movzx esi, ax
    mov ebx, 10
    xor edx, edx
    xor ecx, ecx

    petlja:
    xor edx, edx ; zato sto se deli dx:ax !!!!
    div bx
    xchg ax, cx ; dx:ax
    movzx edi, dx ; save dx before mult to not reset it
    mul bx ; pomnoziti trenutnu vrednost da bi se dodala nova cifra
    mov edx, edi
    and edx, 0ffffh
    add ax, dx
    xchg ax, cx
    cmp ax, 0
    jnz petlja   

    cmp ecx, esi
    je palindrom_je
    xor eax, eax ; set to 0
    jmp if_end
    palindrom_je:
    mov eax, -1 ; isti su, odnosno broj je palindrom 
    if_end:

    xor edi, edi
    ret
main endp

end main