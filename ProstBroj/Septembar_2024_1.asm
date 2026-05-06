.386
.model flat, C
.stack 4096



.data
	B dw 16
	C1 dw 32
	A dd 64
	RESULT dd ?

.code

main proc	
	xor eax, eax
	mov ecx, 2	
	xor esi, esi
	xor ebx, ebx

	petlja:
		cmp cx, [B]
		ja petlja_end

		mov ax, cx
		xor ax, 00ffh ; the ~ oeprator for m
		movzx eax, ax ; now it is MAX 16 bits in theory  so x3 can only give 18 bits
		imul eax, 3 ; safe to do in this case, not generaly
		sub eax, [A]

		movzx edi, cx
		shl edi, 1 ; the *2 optimsied
		add edi, [A]

		xor edx, edx ;clear all before div

		cmp edi, 0
		jz div_zero_err
		;skip division by zero.... should not happen but assume that is error break the loop

		div edi ; edx:eax / edi => edx:eax result, remainder, division res(forgor name skull emojy)

		add ebx, eax
		adc esi, 0

		inc cx ; shoudl nto overflow if B is trully 2^16 max, or 16b in width
		jmp petlja
	petlja_end:


	;now sum in esi:ebx

	movzx eax, WORD PTR [B]
	movzx ecx, WORD PTR [C1]
	add eax, ecx ; the B + C ; simpler for later purpuses if overflow happens....

	cmp eax, 0
	jz div_zero_err

	mov eax, ebx
	mov edx, esi ; setup div so that it is edx:eax

	div eax ; must be ecx, casue if it were 16 bit register it would well use dx:ax which is wrong....

	;if we were to be correct 100% we should assume this can be 64 bits if belwo thing is 1
	; but that shoudl not really happen with normal values

	mov [RESULT], eax
	jmp kraj

	div_zero_err:
		mov [RESULT], '0div'

	kraj:

	nop

	ret
main endp

end main