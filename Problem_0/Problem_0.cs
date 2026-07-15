using System;

public class Problem_Zero
{
    public static void Main(string[] args)
    {
        long SumOfSqaureNumbers = 0;
        for (int i = 1; i <= 891000; i++)
        {
            long SquareNumber = (long)Math.Pow(i, 2);

            // Check if the square number is odd
            if (SquareNumber % 2 != 0)
            {
                SumOfSqaureNumbers += SquareNumber;
            }
        }
        Console.WriteLine(SumOfSqaureNumbers);
    }
}