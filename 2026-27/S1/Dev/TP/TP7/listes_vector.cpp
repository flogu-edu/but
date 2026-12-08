#include <iostream>
#include <vector>

struct liste {
    std::vector<std::string> pileFile;
};

void empiler(liste & p, std::string value) {
    p.pileFile.push_back(value);
}

std::string depiler(liste & p) {
    std::string value = p.pileFile.back();
    p.pileFile.pop_back();
    return value;
}