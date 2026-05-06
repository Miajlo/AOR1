.586
.model flat, C
.stack 4096

.data
	m1 dd 1, 2, 3, 4, 5, 6
	   dd 4, 5, 6,1, 2, 3
	   dd 1, 2, 3, 4, 5, 6
	N equ 3
	M equ 6
	;X dd 2
	m2 dd N*2 dup(?)
.code
main proc
	mov ecx, 0
	mov edx, M
	shr edx, 1 ; now hold half!

	lea esi, m1
	lea edi, m1[edx * type m1]

	spoljna_start:
		cmp ecx, N
		jge spoljna_end
		push ecx ; sacuvaj

		xor ecx, ecx
		xor eax, eax
		xor ebx, ebx	

		unutrasnja_start:
			cmp ecx, edx
			jge unutrasnja_end

			add eax, [esi]
			add ebx, [edi]

			add esi, 4
			add edi, 4

			inc ecx
			jmp unutrasnja_start
		unutrasnja_end:

		;now edi has start of next row so we swap it with esi
		xchg esi, edi ;value of address swap
		lea edi, [esi + edx * TYPE m1]		

		pop ecx

		mov m2[ecx * type m2], eax
		mov m2[ecx * type m2 + type m2], ebx

		inc ecx
		jmp spoljna_start
	spoljna_end:

	nop

main endp
end main


;mov eax, 0
;xor edx, edx