using System;

public class Problem_6
{
    public static void Main(string[] args)
    {
        int number = 100;
        int difference = Square_of_Sum(number) - Sum_of_Squares(number);
        Console.WriteLine(difference);
    }

    private static int Sum_of_Squares(int n)
    {
        int sum = 0;
        for (int i = 1; i <= n; i++)
        {
            sum += i * i;
        }
        return sum;
    }

    private static int Square_of_Sum(int n)
    {
        int sum = 0;
        for (int i = 1; i <= n; i++)
        {
            sum += i;
        }
        return sum * sum;
    }
}