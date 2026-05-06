.386
.model flat, C
.stack 4096

.data
	N dd 5
	RESULT dd ?
.code

factorial proc
	push ebp
	mov ebp, esp

	mov ebx, [ebp + 8]
	cmp ebx, 0
	jbe base_case
		dec ebx
		push ebx

		call factorial

		add esp, 4

		mov ebx, [ebp + 8]

		imul eax, ebx

		pop ebp

		ret

	base_case:
		mov eax, 1
		pop ebp
		ret

factorial endp


main proc
	mov esi, OFFSET N
	mov edi, OFFSET RESULT

	push [esi]

	call factorial

	add esp, 4

	mov [edi], eax

	nop
	ret
main endp
end main