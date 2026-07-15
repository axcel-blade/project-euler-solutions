public class Problem_2 {
    public static void main(String[] args) {
        int sum = 0, n = 0, fibNum;
        while ((fibNum = FibonacciNumber(n++)) < 4000000) {
            if (fibNum % 2 == 0) {
                sum += fibNum;
            }
        }
        System.out.println(sum);
    }

    // Calculates the nth Fibonacci number
    private static int FibonacciNumber(int n) {
        if (n <= 1) {
            return n;
        }
        return FibonacciNumber(n - 1) + FibonacciNumber(n - 2);
    }
}