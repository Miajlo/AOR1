.586
.model flat, c
.stack 4096

.data
	mat_input dd 1, 2, 3, 4
			  dd 5, 6, 7, 8
			  dd 9, 10, 11, 12
			  dd 13, 14, 15, 16
	rows dd 4
	cols dd 4
	mat_output dd 16 dup(?)
.code

transpose proc
	

	ret
transpose endp

main proc
	lea esi, mat_input
	lea edi, mat_output

	mov edx, [cols]
	imul edx, TYPE mat_output ; SIZE TO SKIP

	push edx

	xor ebx, ebx
	xor ecx, ecx
	mov edx, [cols]
	push edx
	mov eax, [rows]
	push eax ; total count	
	

	spoljna_start:
		cmp ecx, [esp] ; size of rows
		jge spoljna_end

		mov ebx, 0

		unutrasnja_start:
			cmp ebx, [esp + 4]
			jge unutrasnja_end

			mov eax, [esi + ebx * TYPE mat_input]
			
			mov edx, [esp + 8]
			imul edx, ebx
			
			mov [edi + edx], eax

			inc ebx
			jmp unutrasnja_start
		unutrasnja_end:
		
		imul ebx, TYPE mat_input
		add esi, ebx
		add edi, TYPE mat_output

		inc ecx
		jmp spoljna_start
	spoljna_end:

	pop edx
	pop eax
	pop edx

	nop

	ret
main endp
end main