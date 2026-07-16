public class Problem_5 {
    public static void main(String[] args) {
        long smallestMultiple = 1;
        for (int i = 2; i <= 20; i++) {
            smallestMultiple = LCM(smallestMultiple, i);
        }
        System.out.println(smallestMultiple);
    }

    // Calculate the least common multiple (LCM) of two numbers using the formula: LCM(a, b) = (a * b) / GCD(a, b)
    private static long LCM(long a, long b) {
        return (a / GCD(a, b)) * b;
    }

    // Calculate the greatest common divisor (GCD) of two numbers using the Euclidean algorithm
    private static long GCD(long a, long b) {
        while (b != 0) {
            long temp = b;
            b = a % b;
            a = temp;
        }
        return a;
    }
}