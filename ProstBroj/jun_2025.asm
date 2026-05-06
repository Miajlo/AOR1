.386
.model flat, c
.stack 4096

.data
	k dd 07fffffffh ; XDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDD ako se postavi 1 na najvosu poziciju postaje negativan....
	s dd 0
	SUM dq 0
	tmp dd 0
.code
main proc

	mov ecx, 3 ; start petlje

	petlja:
		mov esi, [s]
		mov edi, [k]
		cmp ecx, edi
		jg petlja_end
		xor edx, edx

		mov eax, esi
		sub eax, ecx		
		imul eax ; rezultat u edx:eax
		;esi is free to use now
		mov ebx, eax
		mov esi, edx ; now edx:eax in esi:ebx
		
		mov eax, ecx
		cdq
		mov edi, -2
		imul edi ; edx:eax ; ignore edx

		jo mul_overflow

		mov [tmp], eax ; donja u eax sad u tmp

		mov eax, ecx		
		cdq  ; clear for mul
		mov edi, 3
		idiv edi ; now in edx:eax ignoire edx
		xor edx, edx
		add eax, [k]
		adc edx, 0 ; edx:eax gornja

		mov edi, [tmp]

		idiv edi
		
		add eax, ebx
		adc esi, 0

		add DWORD PTR [SUM], eax
		adc esi, 0
		add DWORD PTR [SUM + 4], esi

		inc ecx
	jmp petlja

	mul_overflow:
		mov DWORD PTR [SUM], 'Olum'
		mov DWORD PTR [SUM + 4], 'wolf'
	petlja_end:


	nop

	ret
main endp

end main
