#include <iostream>

int main() {
    int largestPalindrome = 0;
    for (int i = 100; i < 1000; i++) {
        for (int j = 100; j < 1000; j++) {
            int product = i * j;
            // Check if the product is a palindrome
            int temp = product;
            int reversed = 0;
            while (temp != 0) {
                reversed = reversed * 10 + temp % 10;
                temp /= 10;
            }
            if (reversed == product && product > largestPalindrome) {
                largestPalindrome = product;
            }
        }
    }
    std::cout << largestPalindrome << std::endl;
    return 0;
}