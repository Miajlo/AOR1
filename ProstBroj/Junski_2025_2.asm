.386
.model flat, C
.stack 4096

.data
	mat dd 1,2,3,4,5,6,7
		dd -4,-7,-8,0,0,0,-100
		dd -4,-7,-8,0,0,0,-1000
		dd -4,-7,-8,0,0,0,-1000
		dd -4,-7,-8,0,1,0,100
		dd -4,-7,-8,0,0,0,-100000
		dd -4,-7,-8,0,0,0,-1000000
	N dw 7
	_min dd ?
.code

min proc
	push ebp
	mov ebp, esp

	push eax
	
	mov eax, [esi]
	cmp eax, [edi]
	jle if_end
		mov eax, [edi]	
	if_end:
	
	mov [ebp + 8], eax; eax has MIN

	pop eax

	pop ebp

	ret

min endp


main proc
	movzx ebx, [N]
	imul ebx, ebx ; total dimensions

	mov ecx, 1 ; skip first element
	lea esi, [mat]
	mov eax, [mat]
	mov [_min], eax
	xor eax, eax
	lea edi, [_min]

	petlja_start:
		cmp ecx, ebx
		jge petlja_end

		sub esp, 4

		call min

		pop [edi]

		;add esp, 4

		add esi, TYPE mat


		inc ecx
		jmp petlja_start
	petlja_end:

	nop

	ret

main endp

end main