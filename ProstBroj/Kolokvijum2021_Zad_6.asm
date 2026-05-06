.386
.model flat, c
.stack 4096

.data
	k dd 4
	N dd 0
	M dd 10
.code
main proc
	xor ebx, ebx
	xor ecx, ecx
	mov bl, BYTE PTR [k]
	mov cl, 32
	sub ecx, ebx

	mov esi, [N]
	mov edi, [M]
	xor ebx, ebx

	petlja_start:
		mov eax, esi
		mov edx, esi

		shr eax, cl

		and eax, 7
		and edx, 7

		cmp eax, edx
		jne if_false

		inc ebx

		if_false:

		inc esi
		cmp esi, edi
		jle petlja_start

		; rezultat u ebx :)
		nop

	ret
	main endp
end main