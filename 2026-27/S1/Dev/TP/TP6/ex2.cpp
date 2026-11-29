#include <cstdlib>
#include <ctime>
#include <iostream>

struct maillon {
    maillon * next;
    maillon * prev;
    bool value;
};

struct list {
    maillon * current;
};

void push(list & roulette, bool value) {
    maillon * newMaillon = new maillon;
    newMaillon->value = value;

    if(roulette.current != nullptr) {
        newMaillon->next = roulette.current->next;
        newMaillon->prev = roulette.current;

        roulette.current->next->prev = newMaillon;
        roulette.current->next = newMaillon;
        return;
    }

    if(roulette.current == nullptr) {
        roulette.current = newMaillon;
        newMaillon->next = newMaillon;
        newMaillon->prev = newMaillon;
        return;
    }
}

void init(list & roulette, int size) {
    int trueElement = rand() % size;

    for(int i = 0; i < size; i++) {
        push(roulette, i == trueElement);
    }
    return;
}

void deleteList(list & roulette) {
    maillon * currentMaillon = roulette.current;
    currentMaillon->prev->next = nullptr;

    while (currentMaillon != nullptr) {
        maillon * tempMaillon = currentMaillon;
        currentMaillon = currentMaillon->next;
        delete tempMaillon;
    }

    roulette.current = nullptr;
    return;
}

void addresses(list & roulette) {
    maillon * startMaillon = roulette.current;
    maillon * currentMaillon = roulette.current;
    
    if(currentMaillon == nullptr) {
        return;
    }

    do {
        std::cout<<"Prev maillon : "<<currentMaillon->prev<<std::endl;  
        std::cout<<"Current maillon : "<<currentMaillon<<std::endl;  
        std::cout<<"Value : "<<currentMaillon->value<<std::endl;  
        std::cout<<"Next maillon : "<<currentMaillon->next<<std::endl;  
        std::cout<< "-----------------" <<std::endl;

        currentMaillon = currentMaillon->next;
    } while (currentMaillon != startMaillon);

    return;
}

void next(list & roulette, int decalage) {
    maillon * currentMaillon = roulette.current;
    for(int i = 0; i < abs(decalage); i++) {
        if(decalage < 0) {
            currentMaillon = currentMaillon->prev;
        } else {
            currentMaillon = currentMaillon->next;
        }
    }

    roulette.current = currentMaillon;
    return;
}

bool isBang(list & roulette) {
    if(roulette.current->value) {
        return true;
    }
    return false;
}

void russianRoulette(list & roulette) {
    int decalage = 0;
    while (!isBang(roulette)) {
        std::cout<< "Next player, enter the decalage : ";
        std::cin>>decalage;

        next(roulette, decalage);
    }

    std::cout<<"BANG ! You are dead..."<<std::endl;
}

int main() {
    srand(time(0));
    list roulette = { nullptr };

    int size = 5;
    std::cout<<"Please enter the size of the charger : ";
    std::cin>>size;

    init(roulette, size);

    russianRoulette(roulette);
    
    deleteList(roulette);
}