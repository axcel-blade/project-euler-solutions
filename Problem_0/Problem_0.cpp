#include <iostream>

int main() {
    long SumSqaureOfNumbers = 0;
    for (long i = 1; i <= 891000; i++) {
        long SquareNumber = i * i;

        // Check if the square number is odd
        if ( SquareNumber % 2 == 1) {
            SumSqaureOfNumbers += SquareNumber;
        }
    }
    std::cout << SumSqaureOfNumbers << std::endl;
    return 0;
}