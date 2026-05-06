.386
.model flat, c
.stack 4096

.data
  niz DWORD 3 DUP(42), 5 DUP(17), 2 DUP(93), 4 DUP(8), 3 DUP(56), \
                2 DUP(31), 6 DUP(74), 3 DUP(22), 4 DUP(65), 2 DUP(11), \
                3 DUP(88), 5 DUP(3), 2 DUP(51), 4 DUP(99), 2 DUP(27)

.code
main proc
   mov edi, LENGTHOF niz
   dec edi
   mov ecx, LENGTHOF niz
   mov edx, 1 ; zbog prve iteracije >:(

   spoljna_petlja:
    cmp ecx, 0
    jbe spoljna_petlja_end


    xor ebx, ebx
    xor edx, edx
    unutrasnja_petlja:
        cmp ebx, ecx
        jae unutrasnja_end

        mov eax, niz[ebx * TYPE niz]
        mov esi, niz[ebx * TYPE niz + TYPE niz]
        cmp esi, eax
        jae if_false

            mov edx, 1 ; set flag for swap
            mov esi, eax 
            mov eax, niz[ebx * TYPE niz + TYPE niz]
            mov niz[ebx * TYPE niz + TYPE niz], esi
            mov niz[ebx * TYPE niz], eax
        if_false:

        inc ebx
    jmp unutrasnja_petlja
    unutrasnja_end:

    test edx, edx
    jz spoljna_petlja_end ; nije bilo zamene u nizu sortirano
    dec ecx
    jmp spoljna_petlja
   spoljna_petlja_end:

   nop

    ret
main endp

end main