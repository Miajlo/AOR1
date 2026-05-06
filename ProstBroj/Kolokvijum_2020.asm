.586
.model flat, C
.stack 4096


.data
	matrix  dw  1, 2, 3,
                4, 5, 6,  
                7, 8, 9
	rows equ 3
    cols  equ 3
    esize equ 2 
.code

sum_strided proc
	push ebp
	mov ebp, esp

	pushfd
	pushad
	
	movsx edi, WORD PTR[ebp + 10] ; this is K acutally?? at + 6 so it needs to be + 8
	xor ebx, ebx
	mov bx, [ebp + 8] ; K that we need to use
	shl ebx, 1 ; mul by 2
	sub ebx, 2 ; now correct

	xor cx, cx
	mov esi, [ebp + 12] ;start address
	xor edx, edx ; res

	petlja:
		cmp ecx, edi
		jge kraj
		
		lodsw		
		add dx, ax
		add esi, ebx ; offset
		add cx, WORD PTR [ebp + 8]
		jmp petlja
	kraj:
	
	mov [ebp + 12], dx

	popad
	popfd
	pop ebp

	ret

sum_strided endp


main proc		
	xor ecx, ecx
	xor ebx, ebx
	xor edx, edx
	mov bx, rows * cols ;rows, cols 8bit
	mov dx, cols ; K
	mov edi, rows - 1
	imul edi, cols * esize
	lea edi, matrix[edi] ;must be this it is a address

	petlja:
		cmp ecx, cols
		jge petlja_end
		lea esi, matrix[ecx*esize] ; load current element

		push esi
		push bx
		push dx ; push K

		call sum_strided

		add esp, 4 ; izlazni paramtar preko stack-a

		mov ax, WORD PTR [esp]
		add esp, 4
		
		stosw ; store res

		add esp, 4

		inc ecx	
	jmp petlja
	petlja_end:

	nop

main endp

end main