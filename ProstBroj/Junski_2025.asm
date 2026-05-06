.386
.model flat, C
.stack 4096

.data

SUM dq ?
K dd 5
S dd 10

.code

main proc
	mov ecx, 3 ;as per task request
	xor edi, edi
	xor ebx, ebx
	petlja_start:
		cmp ecx, [K]
		jg petlja_end
		
		mov esi, 3
		xor edx, edx
		mov eax, ecx
		div esi; res in eax

		xor edx, edx
		add eax, [K]
		adc edx, 0 ;catch carry
		
		mov esi, ecx
		shl esi, 1
		neg esi

		;cdq
		idiv esi

		add ebx, eax
		adc edi, 0

		mov eax, [S]
		sub eax, ecx
		imul eax

		add ebx, eax
		adc edi, edx

		inc ecx
		jmp petlja_start
	petlja_end:

	mov DWORD PTR [SUM], ebx
	mov DWORD PTR [SUM + 4], edi

	nop

main endp
end main