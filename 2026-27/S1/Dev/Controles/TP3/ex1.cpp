#include <iostream>

bool dichotomie(int table[], int size, int value) {
	int start = 0;
	int end = size - 1;
	
	while(true) {	
		std::cout<<"Hello"<<std::endl;
		if(table[size/2 + start] < value) {
			start = size/2;
			size = size/2;
			
			std::cout<<"Start : "<<start<<std::endl;
			std::cout<<"Size : "<<size<<std::endl;
		} else if(table[size/2 + start] > value) {
			end = size/2;
			size = size/2;
			
			std::cout<<"End : "<<end<<std::endl;
			std::cout<<"Size : "<<size<<std::endl;
		} else if(table[size/2 + start] == value) {
			return true;
		}
		
		if(start == end && table[start] != value) {
			return false;
		}
	}
	
	return false;
}

void ex1() {
	int table[10] = {1,2,3,4,5,6,7,8,9,10};
	
	bool test = dichotomie(table, 10, 12);
	std::cout<<test<<std::endl;
}