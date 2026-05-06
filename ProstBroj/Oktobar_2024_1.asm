.386
.model flat, C
.stack 4096

.data
	S dw 0
	M dd ?
	N dd ?
	P dd ?
.code

main proc
	movzx ebx, [S]
	mov edx, ebx
	add ebx, 7 ; to take upper bound!
	shr ebx, 3; to avoid recalcualtion 
	xor esi, esi; this is P
	mov edi, 1 ; this is M
	mov ecx, 1
	xor eax, eax

	petlja:
		cmp edi, edx ; M > S ?
		ja petlja_end

		push edx

		mov eax, edi
		imul eax, 5 ; M * 5
		mov edx, ecx
		imul edx, edx

		sub eax, edx ; this is M*5 - i^2 part

		pop edx



		add edi, ebx ; M = M + (S >> 3)		

		mov esi, edi
		add esi, eax
		inc esi

		inc ecx ; i++
		jmp petlja
	petlja_end:

	mov [M], edi
	mov [P], esi
	mov [N], eax

	ret
main endp

end main