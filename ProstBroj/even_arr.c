#include<stdio.h>


extern int is_even(int num);

int main() {
	int arrSize = 10;
	short mat[10][10];
	for (int i = 0; i < arrSize; ++i)
		for(int j = 0; j < arrSize; ++j)
			mat[i][j] = i + j;
	int count = 0;

	for (int i = 0; i < arrSize; ++i)
		for (int j = 0; j < arrSize; ++j)
			if (is_even(mat[i][j]))
				++count;

	printf("Broj parnih elemenata: %d", count);


	return 0;
}