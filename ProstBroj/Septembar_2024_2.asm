.386
.model flat, C
.stack 4096

.data
	text db "hello   world  fooooool    bar  baz   qux", 0
	rec db "bar", 0
	MAX dd ?
.code

;ret by eax, ebx

find_kth_word proc
	push ebp
	mov ebp, esp
	
	push esi
	push ecx
	push edi
	push edx

	mov esi, [ebp + 12] ; this is *text
	mov edi, [ebp + 8] ; this is k
	mov ecx, 0
	
	spoljna_petlja:
		cmp BYTE PTR [esi], 0
		je spoljna_petlja_end

		cmp edi, 0 ; it is 1 indexed tho....
		jbe spoljna_petlja_end ; if k is 1 or 0 but will be at least one we foudn Kth word

		cmp BYTE PTR [esi], ' ' ; if curr is space increment only and move on
		jne if_false			
			inc ecx
			inc esi
			jmp if_end
		if_false:
			mov eax, ecx ; move i to wstart index
			mov ebx, ecx ; well do we actually do this?? hmmm

			rec_petlja:
				cmp BYTE PTR [esi], 0 ; if \0 end
				je rec_petlja_end
				cmp BYTE PTR [esi], ' '
				je rec_petlja_end

				mov eax, ecx ; move end to current index, so prev version of i meaning cant be \0
				inc esi ; move the pointer
				inc ecx ; mov index

				jmp rec_petlja
			rec_petlja_end:

			dec edi ; decrement value of k

		if_end:


		jmp spoljna_petlja
	spoljna_petlja_end:

	test edi, edi ; if zero we found it!
	je final_if_end
	cmp BYTE PTR [esi], 0 ; if we reached the end and k is not one we woudl exceed len of string
	jne final_if_end
		xor eax, eax
		xor ebx, ebx
	final_if_end:

	pop edx
	pop edi
	pop ecx ; counter for i
	pop esi
	pop ebp

	ret
find_kth_word endp


main proc
	mov esi, OFFSET text ;move address

	xor eax, eax
	xor ebx, ebx	

	mov ecx, 1 ;this is K counter
	mov edx, -1

	do_while:
		
		push esi
		push ecx

		call find_kth_word

		add esp, 8 ; we used 2 variables on stack

		;result in ebx:eax for start:end of word
		mov edi, eax; save old eax
		sub edi, ebx ; sub them to get length
		inc edi ; add 1 to make sense for len, since it is still 0 indexed

		cmp edi, edx
		jle new_max_skip
			mov edx, edi ; max becomes new value from eax now from edi
		new_max_skip:
		
		inc ecx ; k++
		test eax, eax ; test to see if both are 0 we exit, now we correctly comapre this!
		jnz do_while
		test ebx, ebx
		jnz do_while

	;end of loop....

	mov DWORD PTR [MAX], edx

	nop

	ret
main endp

end main