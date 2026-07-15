using System;

public class Problem_3
{
    public static void Main(string[] args)
    {
        long number = 600851475143;
        long largestPrimeFactor = GetLargestPrimeFactor(number);
        Console.WriteLine(largestPrimeFactor);
    }

    private static long GetLargestPrimeFactor(long number)
    {
        long largestPrimeFactor = 0;
        for (long i = 2; i <= number; i++)
        {
            while (number % i == 0)
            {
                largestPrimeFactor = i;
                number /= i;
            }
        }
        return largestPrimeFactor;
    }
}