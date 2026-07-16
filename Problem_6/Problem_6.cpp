#include <iostream>

// Function to calculate the sum of squares of the first n natural numbers
int sum_of_squares(int n) {
    int sum = 0;
    for (int i = 1; i <= n; i++) {
        sum += i * i;
    }
    return sum;
}

// Function to calculate the square of the sum of the first n natural numbers
int square_of_sum(int n) {
    int sum = 0;
    for (int i = 1; i <= n; i++) {
        sum += i;
    }
    return sum * sum;
}

int main() {
    int n = 100; // You can change this value to calculate for a different n
    int result = square_of_sum(n) - sum_of_squares(n);
    std::cout << result << std::endl;
    return 0;
}