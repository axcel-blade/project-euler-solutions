#include <stdio.h>

int main() {
    long number = 600851475143L;
    long largestPrimeFactor = 0;
    for (long i = 2; i <= number; i++) {
        while (number % i == 0) {
            largestPrimeFactor = i;
            number /= i;
        }
    }
    printf("%ld\n", largestPrimeFactor);
    return 0;
}