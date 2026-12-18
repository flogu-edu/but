#include <iostream>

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
		
		table[position % 10] = value;
		return;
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

int main() {
	file * f = new file;
	
	f->enfile(f->table, f->size, f->position, 10);
	f->enfile(f->table, f->size,f->position, 5);
	f->enfile(f->table, f->size,f->position, 7);
	f->enfile(f->table, f->size,f->position, 7);
	f->enfile(f->table, f->size,f->position, 7);
	f->enfile(f->table, f->size,f->position, 7);
	f->enfile(f->table, f->size,f->position, 7);
	
	displayTable(f->table, f->size);
	
	return 1;
}