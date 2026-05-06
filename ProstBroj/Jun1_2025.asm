.586
.model flat, c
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
	
	mov eax, [edi]
	cmp eax, [esi]
	jle if_end
		mov eax, [esi]
	if_end:
	
	mov [ebp + 8], eax

	pop eax
	pop ebp

	ret

min endp

main proc
	mov esi, OFFSET mat
	mov edi, OFFSET _min

	mov eax, [esi]	
	mov [edi], eax
	xor eax, eax ;not needed but whatever
	movzx ebx, N
	imul ebx, ebx
	dec ebx
	mov ecx, 1

	petlja:
		cmp ecx, ebx
		jge petlja_end
		
		sub esp, 4 ;reserve space for ret value		

		call min

		pop [edi]

		add esi, 4 ;XDDDD whatever idc

		inc ecx
		jmp petlja
	petlja_end:

	nop

main endp
end main