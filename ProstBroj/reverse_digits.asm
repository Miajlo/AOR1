.386
.model flat, c
.stack 4096

.data
  

.code
main proc
    mov eax, 1234
    xor ecx, ecx
    mov ebx, 10
    
    petlja:
        xor edx, edx
        div bx
        movzx esi, ax ; ostatak broja bez cifre najmanje tezine
        mov ax, cx ; rezultat
        movzx edi, dx ; cifra najmanje tezine
        mul bx
        mov edx, edi
        and edx, 0ffffh ; izbaciti vise bitove koji su nepotrebni

        add ax, dx
        mov cx, ax
        mov eax, esi
        and eax, 0ffffh
        cmp ax, 0
    jnz petlja

    xor edi, edi

    ret
main endp

end main

; aaaaaaaa