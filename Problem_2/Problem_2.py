class Problem_2:
    def main(self):
        sum = 0
        n = 0
        fibNum = 0
        while fibNum < 4000000:
            fibNum = self._FibonacciNumber(n)
            if fibNum % 2 == 0:
                sum += fibNum
            n += 1
        return sum

    def _FibonacciNumber(self, n):
        if n <= 1:
            return n
        else:
            return self._FibonacciNumber(n-1) + self._FibonacciNumber(n-2)

if __name__ == "__main__":
    Problem_2 = Problem_2()
    print(Problem_2.main())