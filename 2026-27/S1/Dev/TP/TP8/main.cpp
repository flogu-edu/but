#include <iostream>
#include <time.h>

void fillTable(int table[], int size) {
    for(int i = 0; i < size; i++) {
        table[i] = rand() % 30;
    }

    return;
}

void displayTable(int table[], int size) {
    for(int i = 0; i < size; i++) {
        std::cout<< table[i] <<std::endl;
    }

    return;
}

void triABulles(int table[], int size) {
    bool isSorted = false;

    while(!isSorted) {
        isSorted = true;

        for(int i = 0; i < size; i++) {
            if(i+1 >= size) {
                break;
            }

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

void triSelection(int table[], int size) {
    int position = 0;
    while (position < size) {
        int minIndex = position + 1;

        for(int i = position; i < size; i++) {
            if(table[i] < table[minIndex]) {
                minIndex = i;
            }
        }

        int temp = table[position];
        table[position] = table[minIndex];
        table[minIndex] = temp;

        position++;
    }
    

    return;
}

void triInsertion(int table[], int size) {
    for(int i = 0; i < size; i++) {
        int temp = table[i];

        int j = i;
        while (j > 0 && table[j - 1] > temp) {
            table[j] = table[j - 1];
            j = j - 1;
        }        

        table[j] = temp;
    }
}

void triRapide(int table[], int size) {


    for(int i = 0; i < size; i++) {
        int pivot = 0;
    }
}

int main() {
    srand(123456789);

    const int size = 50;
    int table[size];

    fillTable(table, size);
    clock_t t = clock();

    // triABulles(table, size);
    triInsertion(table, size);
    
    t = clock() - t;
    float totalTime = float(t) / CLOCKS_PER_SEC;
    
    displayTable(table, size);
    std::cout<< "Temps : " << totalTime <<std::endl;
}