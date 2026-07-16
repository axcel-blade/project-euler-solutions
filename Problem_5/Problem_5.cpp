#include <iostream>

int main() {
    long smallestMultiple = 1;
    while (true) {
        bool divisibleByAll = true;
        for (int i = 1; i <= 20; i++) {
            if (smallestMultiple % i != 0) {
                divisibleByAll = false;
                break;
            }
        }
        if (divisibleByAll) {
            break;
        }
        smallestMultiple++;
    }
    std::cout << smallestMultiple << std::endl;
    return 0;
}