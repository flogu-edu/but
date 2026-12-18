#include <iostream>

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
