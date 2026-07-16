class Problem_3:
    def main(self):
        number = 600851475143
        largest_prime_factor = self._get_largest_prime_factor(number)
        return largest_prime_factor

    def _get_largest_prime_factor(self, number):
        largest_prime_factor = 0
        i = 2
        while i <= number:
            while number % i == 0:
                largest_prime_factor = i
                number //= i
            i += 1
        return largest_prime_factor

if __name__ == "__main__":
    Problem_3 = Problem_3()
    print(Problem_3.main())