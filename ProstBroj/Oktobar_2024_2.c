#include<stdio.h>




int main(int argc, char** argv) {

	int N=-1, M=-1;
	printf("Uneti broj vrsta: ");
	scanf_s("%d", &N);
	printf("\nUneti broj kolona: ");
	scanf_s("%d", &M);

	if (N < 1 || M < 1)
		return -1;

	short** matrica = (short**)malloc(N * sizeof(short*));

	for (int i = 0; i < N; ++i)
		matrica[i] = (short*)malloc(M * sizeof(short));

	printf("Uneti elemente matrice: ");
	for (int i = 0; i < N; ++i)
		for (int j = 0; j < M; ++j)
			scanf_s("%hd", &matrica[i][j]);

	short* niz = (short*)malloc((N * M + 3) * sizeof(short)); //for 3 zeros to singal end of array....
	
	_asm {
		xor ecx, ecx //our counter						
		xor eax, eax
		mov esi, matrica
		mov edi, niz

		spoljna_petlja:
			cmp ecx, M
			jae spoljna_petlja_end
			
			xor ebx, ebx
			unutrasnja_petlja:
				cmp ebx, N
				jae unutrasnja_petlja_end
				
				mov eax, [esi + ebx*4]
				mov ax, [eax + ecx*2]
											
				mov WORD PTR [edi], ax
				add edi, 2
				inc ebx

				jmp unutrasnja_petlja
			unutrasnja_petlja_end:

			inc ecx

			jmp spoljna_petlja
		spoljna_petlja_end:
			mov WORD PTR [edi], 0
			mov WORD PTR [edi + 2], 0
			mov WORD PTR [edi + 4], 0
	}

	int zero_counter = 0;
	int j = 0;
	printf("\nNiz: ");
	while (zero_counter < 3) {
		if (niz[j] == 0)
			++zero_counter;
		else
			zero_counter = 0;
		printf("%hd ", niz[j]);
		++j;
	}

	for (int i = 0; i < N; ++i)
		free(matrica[i]);
	
	free(matrica);

	return 0;
}