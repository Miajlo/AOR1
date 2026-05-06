.386
.model flat, c

.data
	arr dd 100 dup(5)
	sum dq ?
.code
main proc
	mov esi, OFFSET arr
	mov edi, OFFSET sum
	mov ecx, LENGTHOF arr	
	xor eax, eax
	xor edx, edx

	loop_start:
		cmp ecx, 0
		je loop_end

		add eax, [esi]
		adc edx, 0

		add esi, TYPE arr

		dec ecx
		jmp loop_start
	loop_end:

	mov [edi], eax
	mov [edi + 4], edx


	nop

ret
main endp
end main