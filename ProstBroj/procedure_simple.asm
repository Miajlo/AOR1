.586
.model flat, c

.data
	mat dw 1, 2, 3, 4,
		  -1, -2, -5, 0,
		   1, 2, 3, -10

	;mat_end label word
	
	M dd 4
	N dd 3

	niz_capacity equ LENGTHOF mat; pretpostavimo da imaju istu velicinu	
	niz2 dw niz_capacity +1 dup(?)
.code

multiply_reg_reg proc ;expect in edx and ebx thing to multiply, res in eax

	mov eax, ebx
	imul eax, edx

	ret

multiply_reg_reg endp

multiply_stack_reg proc
	push ebp
	
	mov ebp, esp

	mov eax, [ebp + 8]
	imul eax, [ebp + 12]

	pop ebp

	ret

multiply_stack_reg endp

multiply_stack_stack proc
	push ebp
	mov ebp, esp

	mov eax, [ebp + 8]
	imul eax, [ebp + 12]

	mov [ebp + 16], eax

	xor eax, eax

	pop ebp

	ret

multiply_stack_stack endp

factorial_reccursive proc
	push ebp
	mov ebp, esp

	mov edx, [ebp + 8]
	cmp edx, 0
	jbe base_case
		dec edx
		push edx

		call factorial_reccursive ; res in eax

		add esp, 4 ; remove param

		mov edx, [ebp + 8]

		imul eax, edx

		pop ebp

		ret
	base_case:
		mov eax, 1
		pop ebp
		ret


factorial_reccursive endp

take_negative proc
	push ebp
	mov ebp, esp
	
	push edx
	push ecx
	push esi
	push edi
	
	xor edx, edx
	mov ecx, 0
	mov eax, 0
	mov esi, [ebp + 12]
	mov edi, [ebp + 8]

	petlja:
		cmp ecx, [ebp + 16]
		jae petlja_end

		mov dx, WORD PTR [esi]
		cmp dx, 0
		jge if_end
			mov [edi], dx
			add edi, 2
			inc eax
		if_end:

		add esi, 2 ; next 16 bit element

		inc ecx
		jmp petlja
	petlja_end:

	pop edi
	pop esi
	pop ecx
	pop edx
	pop ebp

	ret
take_negative endp


main proc
	mov esi, OFFSET mat
	mov edi, OFFSET niz2
	mov ebx, niz_capacity
	push niz_capacity
	push esi
	push edi

	call take_negative
	
	add esp, 12
	
	mov BYTE PTR [edi + eax*2], 1

	nop
	
	ret
main endp

end main

