.586
.model flat, c

.data
	arr dd 100 dup(5)
	sum dq ?
.code
main proc

	mov ecx, SIZEOF arr
	mov ebx, 0
	xor eax, eax
	xor edx, edx

	petlja_start:
		cmp ebx, ecx
		jge petlja_end

		add eax, arr[ebx]
		adc edx, 0

		add ebx, TYPE arr
		jmp petlja_start
	petlja_end:
	mov DWORD PTR [sum], eax
	mov DWORD PTR [sum + 4], edx

	nop
main endp
end main