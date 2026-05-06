.386
.model c, flat
.stack 4096

.data

.code
main proc
	xor edx, edx
	mov al, 0ffh
	mov bx, 0ffffh
	mov cx, 0ffffh ; X lower 16 bits
	mov dl, 0ffh ; X higher 8 bits

	movzx dx, dl
	movzx ax, al
	add bx, ax
	adc dx, 0 ; prenos	
	add cx, bx
	adc dx, 0

	; rezultat u dx:cx

	nop

	ret
main endp
end main

;xor eax, eax
;	xor ebx, ebx
;	mov al, 081h
;	mov bl, 7ah
;	
;	add al, bl
;	movsx ax, al ; byte to word
	; cwd word to doubleword | cdq doubleword to quadrupel word
;	adc ah, 0