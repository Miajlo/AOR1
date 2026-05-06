.586
.model flat, c
public selection_sort_asm
.code

selection_sort_asm proc
	push ebp
	mov ebp, esp
	pushfd

	push ebx
	push esi
	push edi
	push ecx

	mov ebx, [ebp + 12] 
	dec ebx
	mov esi, [ebp + 8]
	xor ecx, ecx

	outer_loop:
		cmp ecx, ebx
		jge spoljna_end
		mov edx, ecx
		inc edx
		mov edi, ecx

		inner_loop:
			cmp edx, ebx
			jae inner_end

			mov eax, [esi +  edx * 4]
			cmp eax, [esi + edi * 4]
			jge if_false
				mov edi, edx

            if_false:

            inc edx
			jmp inner_loop			
		inner_end:

		cmp ecx, edi
		je swap_skip
			mov edx, [esi +ecx * 4]
			mov eax, [esi + edi * 4]
			mov [esi + ecx * 4], eax
			mov [esi + edi * 4], edx

		swap_skip:

		inc ecx
		jmp outer_loop
	spoljna_end:

	pop ecx
	pop edi
	pop esi
	pop ebx

	popfd

	pop ebp

	ret
	selection_sort_asm endp
end