#include <iostream>

// Function to calculate the nth Fibonacci number
int fibonacciNumber(int n) {
    if (n <= 0) {
        return 0;
    } else if (n == 1) {
        return 1;
    } else {
        return fibonacciNumber(n - 1) + fibonacciNumber(n - 2);
    }
}

int main() {
    int sum = 0, fibNum = 0, i = 0;
    while (fibNum < 4000000) {
        fibNum = fibonacciNumber(i);
        if (fibNum % 2 == 0) {
            sum += fibNum;
        }
        i++;
    }
    std::cout << sum << std::endl;
    return 0;
}