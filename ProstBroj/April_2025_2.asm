.386
.model flat, C

.data
	N equ 3
	M equ 4
	mat dd 3, 1, 7, 2
		dd 5, 8, 0, 4
		dd 1, 9, 6, 3
	mat_res dd N*2 dup(?)
.code

main proc
	lea esi, [mat]
	lea edi, [mat_res]
	mov ebx, 0
	mov edx, M
	shr edx, 1

	spoljna_petlja_start:
		cmp ebx, N
		jge spoljna_petlja_end		
				
		mov ecx, 0 ; j in diagram
		mov eax, 0 ; sum
		
		petlja1_start:
			cmp ecx, edx
			jge petlja1_end

			add eax, [esi]

			add esi, TYPE mat
			inc ecx

			jmp petlja1_start
		petlja1_end:
		
		mov [edi], eax
		add edi, TYPE mat_res

		xor eax, eax		

		petlja2_start:
			cmp ecx, M
			jge petlja2_end

			add eax, [esi]
			
			add esi, TYPE mat
			inc ecx

			jmp petlja2_start
		petlja2_end:
		
		mov [edi], eax
		add edi, TYPE mat_res

		inc ebx

		jmp spoljna_petlja_start
	spoljna_petlja_end:

	nop

	ret
main endp
end main