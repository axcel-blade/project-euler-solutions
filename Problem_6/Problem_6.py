class Problem_Template:
    def main(self):
        number = 100
        sum_of_squares = sum(i**2 for i in range(1, number + 1))
        square_of_sum = sum(range(1, number + 1)) ** 2
        difference = square_of_sum - sum_of_squares
        return difference

if __name__ == "__main__":
    Problem_Template = Problem_Template()
    print(Problem_Template.main())