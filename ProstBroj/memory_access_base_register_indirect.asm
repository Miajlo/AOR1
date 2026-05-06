.386
.model flat, c
.stack 4096
.data
	arr dd 100 dup(5)
	sum dq ?
.code
main proc
	mov esi, OFFSET arr
	mov edi, OFFSET sum
	mov ecx, SIZEOF arr
	mov ebx, 0
	xor eax, eax
	xor edx, edx

	loop_start:
		cmp ebx, ecx
		jge loop_end

		add eax, [esi][ebx]
		adc edx, 0

		add ebx, TYPE arr

	jmp loop_start
	loop_end:

	mov [edi], eax
	mov [edi + 4], edx

	nop

ret
main endp
end main