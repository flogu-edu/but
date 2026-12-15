#include <cstdio>
#include <iostream>
#include <cstddef>
#include <cstdlib>
#include <ctime>

void randomFill(int table[], int size, int maxValue = 50) {
    for(int i = 0; i < size; i++) {
        table[i] = rand() % maxValue;
    }
    return;
}

void displayTable(int table[], int size) {
    for(int i = 0; i < size; i++) {
        std::cout << table[i] << " , ";
    }
    std::cout<<std::endl;
    return;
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

int partitionner(int table[], int size, int premier, int dernier, int pivot) {

    int temp = table[pivot];
    table[pivot] = table[dernier];
    table[dernier] = temp;

    int j = premier;

    for(int i = premier; i < dernier; i++) {

        if(table[i] <= table[dernier]) {

            int temp2 = table[i];
            table[i] = table[j];
            table[j] = temp2;

            j++;
        }
    }

    int temp3 = table[dernier];
    table[dernier] = table[j];
    table[j] = temp3;

    return j;
}

void triRapide(int table[], int size, int premier, int dernier) {

    if(premier < dernier) {

        int pivot = (premier + dernier) / 2;

        pivot = partitionner(table, size, premier, dernier, pivot);

        triRapide(table, size, premier, pivot - 1);
        triRapide(table, size, pivot + 1, dernier);
    }
}

void callTriRapide(int table[], int size) {
    if(size > 1) {
        triRapide(table, size, 0, size - 1);
    }
}

void fusion(int res[], const int tab1[],int t1,  const  int tab2[], int t2){
    int i = 0, j = 0, k = 0;
    while (i < t1 || j < t2){
        if (i == t1){
            res[k] = tab2[j];
            j++;
        }
        else if (j == t2){
            res[k] = tab1[i];
            i++;
        }
        else if (tab1[i] <= tab2[j]){
            res[k] = tab1[i];
            i++;
        }
        else{
            res[k] = tab2[j];
            j++;
        }
        k++;
    }
}

void triFusion(int tab[], int tailleTab){
	int taille1 = tailleTab / 2;
	int taille2 = tailleTab - taille1;
	if (tailleTab <= 0){
		std::cout<<"Tableau vide : rien trier !! " ;
		return;
	}
	if (tailleTab  == 1)return;
	int* tab1 = new int[taille1];
	int* tab2 = new int[taille2];
	for(int i = 0 ; i < taille1 ; i++ ){
		tab1[i] = tab[i] ;
	}
	for(int i = 0 ; i < taille2 ; i++ ){
		tab2[i] = tab[i + taille1] ;
	}
	triFusion(tab1,taille1);
	triFusion(tab2,taille2);
	fusion(tab ,tab1, taille1,tab2, taille2);
	delete[] tab1;
	delete[] tab2;
}

int main() {
    srand(time(NULL));

    void (*algos[])(int*, int) = {
        bulle,
        insertion,
        selection,
        callTriRapide,
        triFusion
    };

    int algoNb = sizeof(algos) / sizeof(algos[0]);

    int table[100000];
    int size = sizeof(table) / sizeof(table[0]);
    
    for(int i = 0; i < algoNb; i++) {
        randomFill(table, size);
        // displayTable(table, size);

        clock_t t = clock();

        algos[i](table, size);

        t = clock() - t;
        float totalTime = float(t) / CLOCKS_PER_SEC;
        
        // displayTable(table, size);
        std::cout << "Algo " << i+1 << " : "<< totalTime << "s" << std::endl;
    }
}