.386
.model flat, c
.stack 4096

.data
	input dd 1000
	base dd 10

.code
main proc
	mov eax, [input]
	mov ebx, [base]
	xor ecx, ecx

	petlja:
		cmp eax, ebx
		jl petlja_end

		xor edx, edx
		div ebx
		inc ecx

	jmp petlja
	petlja_end:

	nop

main endp
end main