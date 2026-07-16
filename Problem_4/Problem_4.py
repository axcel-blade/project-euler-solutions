class Problem_4:
    def main(self):
        largestPalindrome = 0
        for i in range(100, 1000):
            for j in range(100, 1000):
                product = i * j
                if str(product) == str(product)[::-1]:
                    largestPalindrome = max(largestPalindrome, product)
        return largestPalindrome

if __name__ == "__main__":
    Problem_4 = Problem_4()
    print(Problem_4.main())