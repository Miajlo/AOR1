.386
.model flat, c
public is_even
.data
	

.code


is_even proc
	push ebp
	mov ebp, esp
	
	movzx eax, WORD PTR [ebp + 8]
	and eax, 1
	xor eax, 1

	pop ebp

	ret
is_even endp

end