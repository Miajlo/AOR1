.386
.model flat, C
.stack 4096

.data
    N equ 5
    M equ 4
	MAT dd  3, -1,  7,  2, -5
        dd -4,  8, -2,  6,  1
        dd  5, -7,  0, -3,  9
        dd -6,  2,  4, -8,  3
    NIZ dd N*M+1 dup(?)
.code

filter_positive proc
    push ebp
    mov ebp, esp

    push ecx    
    push ebx
    push esi
    push edi
    push edx

    xor ecx, ecx    
    mov edi, [ebp + 12]
    mov esi, [ebp + 16]
    mov edx, [ebp + 8]

    petlja_start:
        cmp ecx, edx
        jge petlja_end
        
        mov ebx, [esi] ; load one time to hmmm well not strictly needed, perhaps complciates it and if it is
        ; 50-50 postiive-negative it does not matter it will miss 50% of the time, but ehhh

        cmp ebx, 0
        jl if_end
            
            mov [edi], ebx
            add edi, 4
        if_end:
        add esi, 4
        inc ecx
        jmp petlja_start
    petlja_end:

    mov DWORD PTR [edi], -1 ; to mark end of array

    pop edx
    pop edi
    pop esi 
    pop ebx
    pop ecx


    pop ebp
    ret
filter_positive endp

main proc
    mov eax, N
    imul eax, M

    push OFFSET MAT
    push OFFSET NIZ
    push eax

    call filter_positive

    add esp, 12 ; to free stack after method call in C standard

    xor eax, eax

    nop

    ret
main endp

end main