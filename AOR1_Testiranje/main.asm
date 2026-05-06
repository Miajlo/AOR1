.386
.model flat, c
.data
	n dd 18
.code
	main proc
		xor eax, eax
		xor ebx, ebx
		mov ax, 0ffffh
		mov bx, 0ffffh
		add ax, bx
		jnc lbl_end 
		or eax, 10000h
	lbl_end:
		
		ret
	main endp
	end main
