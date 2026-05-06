.386
.model flat,c
.stack 4096

.data

.code

main proc
	mov eax, 100
	mov ebx, 16
	xor edx, edx

	petlja:
		mov ecx, ebx
		xor edx, edx
		div ebx
		mov eax, ecx
		mov ebx, edx		

		cmp ebx, 0
	jne petlja

	xor esi, esi

	ret
main endp

end main