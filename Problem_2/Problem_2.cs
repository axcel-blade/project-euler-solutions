using System;

public class Problem_2
{
    public static void Main(string[] args)
    {
        int sum = 0, n = 0, fibNum = 0;
        while (fibNum <= 4000000)
        {
            fibNum = FibonacciNumber(n);
            if (fibNum % 2 == 0)
            {
                sum += fibNum;
            }
            n++;
        }
        Console.WriteLine(sum);
    }

    // Calculates the nth Fibonacci number
    private static int FibonacciNumber(int n)
    {
        if (n <= 1)
        {
            return n;
        }
        else
        {
            return FibonacciNumber(n - 1) + FibonacciNumber(n - 2);
        }
    }
}