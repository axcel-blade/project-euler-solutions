public class Problem_0 {
    public static void main(String[] args) {
        long SumOfOddSquareNumbers = 0;
        for (long i = 1; i <= 891000; i++) {
            long SquareNumber =  i * i;
            // Check if the square number is odd
            if (SquareNumber % 2 == 1) {
                SumOfOddSquareNumbers += SquareNumber;
            }
        }
        System.out.println(SumOfOddSquareNumbers);
    }
}