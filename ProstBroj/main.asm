.386
.model flat, c
.data
	N dd 101
.code
	main proc
		
		mov eax, N
		mov ebx, 2
		mov esi, eax
		xor ecx, ecx
		xor edx, edx
		cmp eax, 1
		jbe kraj

		petlja_pocetak:
			cmp ebx, eax
			jge prost_je

			div ebx
			test edx, edx
			jz kraj
			mov eax, esi
			inc ebx
			xor edx, edx
			jmp petlja_pocetak
			prost_je:
			mov ecx, 0ffffffffh
		kraj:
		xor eax, eax

		ret
	main endp
	end main