class ProblemZero:
    def main(self):
        SumOfOddNumbers = 0
        for i in range(1, 891000):
            SquareNumber = i * i

            # Check if the square number is odd
            if SquareNumber % 2 != 0:
                SumOfOddNumbers += SquareNumber
        return SumOfOddNumbers

if __name__ == "__main__":
    ProblemZero = ProblemZero()
    print(ProblemZero.main())