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

struct file {
	int table[10] = {NULL};
	int size = 0;
	int position = 0;
	
	void enfile(int table[], int & size, int & position, int value) {
		if(size == 0) {
			table[0] = value;
			size++;
			return;
		}
		
		if(size >= 10) {
			std::cout<<"La file est pleine"<<std::endl;
			return;
		}
		
		int lastPosition = 0;
		for(int i = 0; i < size; i++) {
			if(table[i] != NULL) {
				lastPosition = i;
			}
		}
		
		if(lastPosition >= 9) {
			for(int i = 0; i < 10; i++) {
				if(table[i] == NULL) {
					table[i] = value;
					size++;
					position = i + 1;
					return;
				}
			}
		}
		
		for(int i = 1; i < 10; i++) {
			if(table[i] == NULL && table[i - 1] != NULL) {
				table[i] = value;
				size++;
				return;
			}
		}
	}
	
	int defile(int table[], int & size) {
		if(size == 0) {
			std::cout<<"La file est vide"<<std::endl;
			return NULL;
		}
		
		int position = 0;
	}
};

void displayTable(int table[], int size) {
	for(int i = 0; i < 10; i++) {
		std::cout<<table[i]<< " , ";
	}
	std::cout<<std::endl;
}

void ex3() {
	file * f = new file;
	
	f->enfile(f->table, f->size, f->position, 10);
	f->enfile(f->table, f->size,f->position, 5);
	f->enfile(f->table, f->size,f->position, 7);
	f->enfile(f->table, f->size,f->position, 7);
	f->enfile(f->table, f->size,f->position, 7);
	f->enfile(f->table, f->size,f->position, 7);
	f->enfile(f->table, f->size,f->position, 7);
	
	displayTable(f->table, f->size);
}

void bulle(int table[], int size) {
    bool isSorted = false;

    while (!isSorted) {

        isSorted = true;
        for(int i = 0; i < size - 1; i++) {

            if(table[i] > table[i + 1]) {
                int temp = table[i];
                table[i] = table[i + 1];
                table[i + 1] = temp;

                isSorted = false;
            }
        }
    }

    return;
}

void insertion(int table[], int size) {
    for(int i = 1; i < size; i++) {
        int x = table[i];

        int j = i;
        while(j > 0 && table[j - 1] > x) {
            table[j] = table[j - 1];
            j = j - 1;
        }
        table[j] = x;
    }

    return;
}

void selection(int table[], int size) {
    for(int i = 0; i < size; i++) {
        int minIndex = i;
        for(int j = i; j < size; j++) {
            if(table[j] < table[minIndex]) {
                minIndex = j;
            }
        }

        int temp = table[i];
        table[i] = table[minIndex];
        table[minIndex] = temp;
    }

    return;
}

int main() {
	ex1();
	ex2();
	ex3();
}