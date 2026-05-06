.386
.model flat, c
.stack 4096
.safeseh
.data
  niz DWORD 3 DUP(42), 5 DUP(17), 2 DUP(93), 4 DUP(8), 3 DUP(56), \
                2 DUP(31), 6 DUP(74), 3 DUP(22), 4 DUP(65), 2 DUP(11), \
                3 DUP(88), 5 DUP(3), 2 DUP(51), 4 DUP(99), 2 DUP(27)

.code
main proc
    xor ecx, ecx
    mov ebx, LENGTHOF niz
    dec ebx ; to make it 49    

    spoljna_petlja_start:
        cmp ecx, ebx
        jae spoljna_end
        mov edx, ecx ; brojac unutrasnje
        mov edi, edx ; ovo je min

        unutrasnja_petlja_start:
            cmp edx, ebx
            ja unutrasnja_end
            
            mov eax, niz[edx * TYPE niz]
            cmp eax, niz[edi*TYPE niz]
            jae if_false
            mov edi, edx

            if_false:

            inc edx
            jmp unutrasnja_petlja_start
        unutrasnja_end:

        cmp edi, ecx
        je swap_skip

        mov esi, niz[edi*TYPE niz]
        mov eax, niz[ecx*TYPE niz]
        mov niz[edi*TYPE niz], eax
        mov niz[ecx*TYPE niz], esi        

        swap_skip:

        inc ecx
        jmp spoljna_petlja_start
    spoljna_end:
    xor ebx, ebx

    ret
main endp

end main