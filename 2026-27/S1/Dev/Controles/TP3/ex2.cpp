#include <iostream>

void createTable(int * table[], int n) {
	for(int i = 0; i < n; i++) {
		for(int j = 0; j < i; j++) {
			table[i] = new int[j];
		}
	}
}

void displayTable(int * table[], int size) {
	for(int i = 0; i < size; i++) {
		std::cout<<table[i]<<"hop"<<std::endl;
		for(int j = 0; j < i; i++) {
			std::cout<<table[i][j]<<std::endl;
		}
	}
}

void ex2() {
	const int n = 10;
	int * table[n];
	
	createTable(table, n);
	displayTable(table, n);
}