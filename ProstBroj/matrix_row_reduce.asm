.386
.model flat, c
.stack 4096
.data
	mat dd 2, 3, 5,
		   5, 3, 2,
		   5, 7, 7,
		   0, 2, 6
	rows dd 4
	cols dd 3
	res dd 4 dup(?)
.code
main proc
	imul eax, ebx

	mov esi, OFFSET mat
	mov edi, OFFSET res

	mov eax, cols
	mov edx, TYPE mat
	mul edx
	mov edx, eax
	mov ecx, rows	
	
spoljna_petlja_start:
	cmp ecx, 0
	jbe spoljna_petlja_end

	dec ecx
	mov eax, [esi]
	add esi, TYPE mat
	push edx
	mov edx, cols
	dec edx
	unutrasnja_petlja_start:
		cmp edx, 0
		jbe unutrasnja_petlja_end
		
		cmp eax, [esi]
		jge if_false
			mov eax, [esi]
		if_false:
		add esi, TYPE mat
		dec edx
		jmp unutrasnja_petlja_start
		
	unutrasnja_petlja_end:
		pop edx
		mov [edi], eax
		add edi, TYPE res
		;add esi, edx
	
	jmp spoljna_petlja_start
	
spoljna_petlja_end:
	nop
	ret
main endp
end main