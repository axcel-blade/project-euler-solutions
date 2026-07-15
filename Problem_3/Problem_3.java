public class Problem_3 {
    public static void main(String[] args) {
        long number = 600851475143L;
        long largestPrimeFactor = 0;
        for (long i = 2; i <= number; i++) {
            while (number % i == 0) {
                largestPrimeFactor = i;
                number /= i;
            }
        }
        System.out.println(largestPrimeFactor);
    }
}