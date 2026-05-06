#include<stdio.h>
#include<time.h>
#include <stdint.h>
#include <stdlib.h>

#define COUNT 100000
#define MIN 0
#define MAX 10000

//extern void selection_sort_asm(int* arr, int size);
//
int* gen_random_array(int count, int min, int max) {
	int* array = (int*)malloc(count * sizeof(int));
	int moduo = (max - min);
	for (int i = 0; i < count; ++i) 
		array[i] = min + rand() % moduo;
	

	return array;
}
//
//
//void selection_sort(int* arr, int size) {
//	for (int i = 0; i < size - 1; ++i) {
//		int min_index = i;
//		for (int j = i + 1; j < size; ++j) 
//			if (arr[min_index] > arr[j])
//				min_index = j;
//			
//		if (min_index != i) {
//			int tmp = arr[min_index];
//			arr[min_index] = arr[i];
//			arr[i] = tmp;
//		}
//
//	}
//}


void print_arr(int* arr, int size) {
	for (int i = 0; i < size; ++i)
		printf("%d ", arr[i]);
}

int main() {
	srand(time(NULL));

	int* arr = gen_random_array(COUNT, MIN, MAX);



	
	return 0;
}