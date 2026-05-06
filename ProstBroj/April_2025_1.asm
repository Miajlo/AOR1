.386
.model flat, C
.stack 4096

.data
	SUM dq 0
	N dd 5
.code

main proc
	mov esi, [N]
	mov ebx, 1 ; this is counter -> i
	xor ecx, ecx
	xor edi, edi
	xor edx, edx

	petlja:
		cmp ebx, esi
		jg petlja_end

		cmp ebx, 32 ;after 32 bits makes no sense to iterate so we skip trivial iterations.....
		jge petlja_end

		mov ecx, ebx ; only cl will be used
		dec ecx

		mov eax, esi
		sub eax, ecx
		imul eax, ebx ; mul these 2
		shr eax, cl

		add edi, eax
		adc edx, 0

		inc ebx
		jmp petlja
	petlja_end:

	mov DWORD PTR [SUM], edi
	mov DWORD PTR [SUM + 4], edx

	nop

	ret
main endp

end main