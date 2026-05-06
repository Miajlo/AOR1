.386
.model flat, c
.stack 4096

.data
  N dd 7
  SUM dq 0

.code
main proc
    mov ecx, 5 
    mov edi, [ N ]
    petlja:
    cmp ecx, edi
    ja kraj
        xor edx, edx ; ocistiti edx da bi ostale operacije radile
        mov eax, edi
        add eax, ecx
        adc edx, 0 ; ukoliko dodje do prenosa
        mov ebx, ecx
        dec ebx
        div ebx ; rezultat u edx:eax
        mov esi, eax
        xor edx, edx ; pocisitit
        mov ebx, edi
        sub ebx, ecx
        mov eax, ebx
        mul ebx ; rezultat u edx:eax
        add eax, esi
        adc edx, 0 ; kraj dela iteracije, racunanja

        add DWORD PTR [SUM], eax        
        adc DWORD PTR [SUM+4], edx ; ubacivanje rezultata


        inc ecx
    jmp petlja
    kraj:
    xor edx, edx
    xor ecx, ecx
    xor eax, eax
    xor edi, edi
    xor esi, esi


    ret
main endp

end main