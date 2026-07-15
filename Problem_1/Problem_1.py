class ProblemZero:
    def main(self):
        sum = 0
        for i in range(1, 1000):
            if i % 3 == 0 or i % 5 == 0:
                sum += i
        return sum

if __name__ == "__main__":
    ProblemZero = ProblemZero()
    print(ProblemZero.main())