.586
.model flat, C
.stack 4096

.data
	TEKST db "  Hello   world  this    is   a    test  ", 0
	max_length dd ?
.code

find_kth_word proc
	push ebp
	mov ebp, esp

	push esi
	push ebx
	push edi

	mov edi, [ebp + 8]; K param, kth word 
	mov esi, [ebp + 12] ; 
	
	mov ecx, 0
	mov eax, 0 ;eax ret val
	mov edx, 0 ; ebx ret val
	xor ebx, ebx

	petlja:
		mov bl, BYTE PTR [esi + ecx]

		cmp bl, 0
		je petlja_end

		cmp edi, 0
		jbe petlja_end

		cmp bl, ' '
		je else_block
			mov eax, ecx ;curr value
			inc ecx
			word_petlja:
				mov bl, BYTE PTR [esi + ecx]
				cmp bl, ' '
				je word_petlja_end
				cmp bl, 0
				je word_petlja_end

				inc ecx
				jmp word_petlja
			word_petlja_end:

			mov edx, ecx
			dec edx ; so we point to last char in word
			dec edi ; --k

		jmp if_end
		else_block:
			inc ecx
		if_end:

		jmp petlja
	petlja_end:
	

	cmp edi, 0
	je nadjen
		mov eax, -1
		mov edx, -1

	nadjen:

	pop edi
	pop  ebx
	pop esi
	pop ebp

	ret

find_kth_word endp

main proc
	mov esi, OFFSET TEKST
	mov ebx, -1 ; max element

	petlja:
		push esi
		push 1

		call find_kth_word

		add esp, 8 ; for our params

		cmp edx, -1
		je petlja_end

		mov edi, edx
		sub edi, eax
		inc edi

		cmp edi, ebx
		jle if_end
			mov ebx, edi
		if_end:

		add esi, edx
		inc esi ;next character 

	petlja_end:

	mov [max_length], ebx


	nop

	ret

main endp
end main