.386
.model flat, c
.data
	N dd 10
.code
	main proc
	mov ecx, N
	mov eax, 0
	mov ebx, 1
	test ecx, ecx
	jz kraj			
	
	petlja:
		mov edx, eax
		add eax, ebx
		mov ebx, edx
		
		dec ecx
	jnz petlja

	kraj:

	xor esi, esi
	xor edx, edx
	ret
	main endp
	end main



	;xor edx, edx
	;xor eax, eax
	;mov ecx, N
	;mov eax, 1
	;mov ebx, 1
	;petlja:
	;	mov edx, ebx
	;	add ebx, eax
	;	xchg eax, edx
	;loop petlja