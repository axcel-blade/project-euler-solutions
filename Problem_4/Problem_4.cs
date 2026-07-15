using System;

public class Problem_3
{
    public static void Main(string[] args)
    {
        int largestPalindrome = 0;
        for (int i = 100; i < 1000; i++)
        {
            for (int j = 100; j < 1000; j++)
            {
                int product = i * j;
                if (IsPalindrome(product) && product > largestPalindrome)
                {
                    largestPalindrome = product;
                }
            }
        }
        System.Console.WriteLine(largestPalindrome);
    }

    // Check if a number is a palindrome
    private static bool IsPalindrome(int n)
    {
        string s = n.ToString();
        int left = 0;
        int right = s.Length - 1;
        while (left < right)
        {
            if (s[left] != s[right])
            {
                return false;
            }
            left++;
            right--;
        }
        return true;
    }
}