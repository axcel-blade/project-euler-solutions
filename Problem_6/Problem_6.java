public class Problem_6 {
    public static void main(String[] args) {
        int n = 100;
        int difference = squareOfSum(n) - sumOfSquares(n);
        System.out.println(difference);
    }

    // Returns the sum of the squares of the first n natural numbers
    public static int sumOfSquares(int n) {
        int sum = 0;
        for (int i = 1; i <= n; i++) {
            sum += i * i;
        }
        return sum;
    }

    // Returns the square of the sum of the first n natural numbers
    public static int squareOfSum(int n) {
        int sum = 0;
        for (int i = 1; i <= n; i++) {
            sum += i;
        }
        return sum * sum;
    }
}