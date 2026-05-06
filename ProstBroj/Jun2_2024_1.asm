.386
.model flat, C
.stack 4096

.data
	N db 10
	A dd ?
	B dd ?
.code

main proc
	movzx esi, [N]
	mov eax, esi
	mul esi
	mul eax ; now we have N^4 and it must fit in 32b since N is 8 bit
	mov esi, eax
	movzx edi, [N]
	shr edi, 1
	movzx eax, [N]
	shr eax, 1
	inc eax
	mul edi
	shr eax, 1 ;/4 to get sum of first N/2 integers icnorrect
	mov edi, eax
	xor eax, eax
	xor ebx, ebx
	xor edx, edx
	movzx ecx, [N]

	petlja_start:
		xor edx, edx

		cmp ebx, 0
		jz zero_div_skip
		mov eax, [A]
		div ebx
		cmp edx, ecx
		je petlja_end
		zero_div_skip:
		mov eax, ebx
		xor edx, edx
		add eax, edi ; which is S
		adc edx, 0

		div esi; now eax is cool and good

		mov [A], eax
		inc ebx ; inc Bi

		jmp petlja_start
	petlja_end:

	mov [B], ebx 

	nop

	ret

	main endp
end main