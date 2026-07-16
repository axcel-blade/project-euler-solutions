class Problem_5:
    def main(self):
        smallest_multiple = 1
        for i in range(2, 21):
            smallest_multiple = self.LCM(smallest_multiple, i)
        return smallest_multiple

    # Function to calculate the Least Common Multiple (LCM) of two numbers
    def LCM(self, a, b):
        return (a // self.GCD(a, b)) * b

    # Function to calculate the Greatest Common Divisor (GCD) of two numbers
    def GCD(self, a, b):
        while b:
            a, b = b, a % b
        return a

if __name__ == "__main__":
    Problem_5 = Problem_5()
    print(Problem_5.main())