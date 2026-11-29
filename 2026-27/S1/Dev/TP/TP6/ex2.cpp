#include <iostream>

struct maillon {
    maillon * next;
    maillon * prev;
    bool value;
};

struct list {
    maillon * current;
};

int main() {

}