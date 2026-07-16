#include <stdio.h>

int main() {
    long smallestMultiple = 1;
    while (1) {
        int divisibleByAll = 1;
        for (int i = 1; i <= 20; i++) {
            if (smallestMultiple % i != 0) {
                divisibleByAll = 0;
                break;
            }
        }
        if (divisibleByAll) {
            break;
        }
        smallestMultiple++;
    }
    printf("%ld\n", smallestMultiple);
    return 0;
}