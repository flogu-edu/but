#include <iostream>
#include "listes.hpp"

struct pile {
    liste content;
    int size = 0;
};

void empiler(pile & maPile, int value) {
    ajouterTete(maPile.content, value);
    maPile.size++;
    return;
}

int depiler(pile & maPile) {
    int value = valeurTete(maPile.content);
    retirerTete(maPile.content);
    maPile.size--;
    return value;
}

int regardPile(pile & maPile) {
    return valeurTete(maPile.content);
}

int taillePile(pile & maPile) {
    return maPile.size;
}

struct file {
    liste content;
    int size;
};

void enfiler(file & maFile, int value) {
    ajouterTete(maFile.content, value);
    maFile.size++;
    return;
}

int defiler(file & maFile) {
    int value = valeurQueue(maFile.content);
    retirerQueue(maFile.content);
    maFile.size--;
    return value;
}

int regardFile(file & maFile) {
    return valeurQueue(maFile.content);
}

int tailleFile(file & maFile) {
    return maFile.size;
}

void ex2(pile & p1, pile & p2, pile & p3, int x) {
    while(!estVide(p1.content)) {
        int value = regardPile(p1);

        if(value > x) {
            empiler(p2, depiler(p1));
        } else {
            empiler(p3, depiler(p1));
        }
    }
    return;
}

pile inversePile(pile & p1) {
    pile pInverse;
    while(!estVide(p1.content)) {
        empiler(pInverse, depiler(p1));
    }
    return pInverse;
}

file inverseFile(file & f1) {
    pile pTemp;
    file fInverse;

    while(!estVide(f1.content)) {
        empiler(pTemp, defiler(f1));
    }

    while (!estVide(pTemp.content)) {
        enfiler(fInverse, depiler(pTemp));
    }

    return fInverse;
}

void insererPile(pile & p1, int value) {
    pile pTemp;

    while(regardPile(p1) < value) {
        empiler(pTemp, depiler(p1));
    }

    empiler(p1, depiler(pTemp));
    empiler(p1, value);
    pTemp.size++;

    while(!estVide(pTemp.content)) {
        empiler(p1, depiler(pTemp));
    }

    return;
}

void insererFile(file & f1, int value) {
    file fTemp;
    
    while(regardFile(f1) < value) {
        enfiler(fTemp, defiler(f1));
    }
    
    enfiler(fTemp, value);
    fTemp.size++;
    
    while(!estVide(f1.content)) {
        enfiler(fTemp, defiler(f1));
    }

    while(!estVide(fTemp.content)) {
        enfiler(f1, defiler(fTemp));
    }

    return;
}

int countFile(file & f1) {
    file fTemp;
    int count = 0;

    while(!estVide(f1.content)) {
        enfiler(fTemp, defiler(f1));
        count++;
    }

    while (!estVide(fTemp.content)) {
        enfiler(f1, defiler(fTemp));
    }

    f1.size = count;
    return count;
}

int countPile(pile & p1) {
    pile pTemp;
    int count = 0;

    while(!estVide(p1.content)) {
        empiler(pTemp, depiler(p1));
        count++;
    }

    while (!estVide(pTemp.content)) {
        empiler(p1, depiler(pTemp));
    }

    p1.size = count;
    return count;
}

void permutationFile(file & f) {
    enfiler(f, defiler(f));
}

void permutationPile(pile & p) {
    int temp = depiler(p);

    pile tempPile;
    for(int i = 0; i < p.size; i++) {
        empiler(tempPile, depiler(p));
    }

    empiler(p, temp);

    for(int i = 0; i < tempPile.size; i++) {
        empiler(p, depiler(tempPile));
    }

    return;
}

int fibonnacci(pile & p, int n) {
    if(p.size < 2) {
        empiler(p, 0);
        empiler(p, 1);
    }

    if(p.size >= n) {
        return regardPile(p);
    }

    int temp = depiler(p);
    int value = temp + regardPile(p);
    empiler(p, temp);
    empiler(p, value);
    return fibonnacci(p, n);
}

int main() {
}