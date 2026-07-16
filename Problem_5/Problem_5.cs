using System;

public class Problem_5
{
    public static void Main(string[] args)
    {
        long smallestMultiple = 1;
        for (int i = 2; i <= 20; i++)
        {
            smallestMultiple = LCM(smallestMultiple, i);
        }
        System.Console.WriteLine(smallestMultiple);
    }

    // Calculate the least common multiple (LCM) of two numbers
    private static long LCM(long a, long b)
    {
        return (a / GCD(a, b)) * b;
    }

    // Calculate the greatest common divisor (GCD) of two numbers
    private static long GCD(long a, long b)
    {
        while (b != 0)
        {
            long temp = b;
            b = a % b;
            a = temp;
        }
        return a;
    }
}