.386
.model flat, C
.stack 4096

public to_lower
.data

.code

to_lower proc
	push ebp
	mov ebp, esp

	push ebx
	push edx
	push edi	

	mov esi, [ebp + 8]
	mov edi, [ebp + 8]
	xor eax, eax

	_loop:
		lodsb ;LOAD NOT STORE!!!
		cmp al, 0
		je loop_end

		cmp al, 'A'
		jl if_end
		cmp al, 'Z'
		jg if_end
		add al, 'a' - 'A' 
		if_end:

		stosb

		jmp _loop
	loop_end:

	pop edi
	pop ebx
	pop edx
	pop ebp

	ret
to_lower endp

trim proc
	push ebp
	mov ebp, esp

	push ebx
	push edi
	push esi


	mov esi, [ebp + 8]
	mov edi, [ebp + 8]
	xor eax, eax
	
	mov ecx, -1
	mov al, ' '
	repe scasb ; remove leading spaces
	dec edi 
	xchg esi, edi ; move to source what needs to be at source

	petlja:
		lodsb ; curr char in eax
		cmp al, 0
		je petlja_end

		cmp al, ' ' 
		je else_block
			stosb  ; if al is not ' ' write it to output
		jmp if_end
		else_block:
			stosb ; store 1, 01(JEDAN blanko znak)
			xchg esi, edi
			mov ecx, -1 ; max iterations FFFFFFFF
			repe scasb ; while it is ' ' repeat
			dec edi ;dec one time so it is at correct spot for next load			
			xchg esi, edi ; edi is now at first space so if we switch and inc edi we mvoe where we need to be!
		if_end:

		jmp petlja
	petlja_end:

	mov al, 0
	stosb 

	pop esi
	pop edi
	pop ebx

	pop ebp

	ret
trim endp

jebanje_u_mozak proc
	push ebp

	pop ebp
	ret
jebanje_u_mozak endp


end