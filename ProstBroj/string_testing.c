#include<stdio.h>


extern void to_lower(char* text);
extern void trim(char* text);

extern void jebanje_u_mozak(int** mat, int N, int M);

int main() {

	//char recenica[] = "Nije Lako Biti Lav!!!!";
	char trim_test[] = "     The quick brown    fox jumps over the  lazy   dog   ";
	////to_lower(recenica);
	trim(trim_test);

	int i = 0;
	while (trim_test[i] != '\0')
		printf("%c", trim_test[i++]);


	return 0;
}