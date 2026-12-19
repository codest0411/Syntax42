using Uno;
using Uno.Collections;

public class Syntax42
{
    public const int Score = 6 * 7;

    public static int[] Fibonacci(int n)
    {
        var seq = new int[n];
        for (int i = 0; i < n; i++)
            seq[i] = i < 2 ? i : seq[i - 1] + seq[i - 2];
        return seq;
    }

    public static bool IsPrime(int n)
    {
        if (n < 2) return false;
        for (int d = 2; d * d <= n; d++)
            if (n % d == 0) return false;
        return true;
    }

    public static string ReverseString(string s)
    {
        var chars = new char[s.Length];
        for (int i = 0; i < s.Length; i++)
            chars[i] = s[s.Length - 1 - i];
        return new string(chars);
    }

    public static bool IsPalindrome(string s) => s == ReverseString(s);

    public static long Factorial(int n) => n <= 1 ? 1 : n * Factorial(n - 1);

    public static int BinaryToDecimal(string bits)
    {
        int val = 0;
        for (int i = 0; i < bits.Length; i++)
            val = val * 2 + (bits[i] == '1' ? 1 : 0);
        return val;
    }

    public static int[] SortArray(int[] nums)
    {
        var arr = new int[nums.Length];
        for (int i = 0; i < nums.Length; i++) arr[i] = nums[i];
        for (int i = 0; i < arr.Length; i++)
            for (int j = i + 1; j < arr.Length; j++)
                if (arr[j] < arr[i]) { int t = arr[i]; arr[i] = arr[j]; arr[j] = t; }
        return arr;
    }

    public static int Gcd(int a, int b) => b == 0 ? Math.Abs(a) : Gcd(b, a % b);

    public static string GuessCheck(int secret, int guess)
    {
        if (guess < secret) return "higher";
        if (guess > secret) return "lower";
        return "correct";
    }

    public static int[] MinMax(int[] nums)
    {
        int lo = nums[0], hi = nums[0];
        for (int i = 1; i < nums.Length; i++)
        {
            if (nums[i] < lo) lo = nums[i];
            if (nums[i] > hi) hi = nums[i];
        }
        return new[] { lo, hi };
    }

    public static Dictionary<char, int> CharFrequency(string s)
    {
        var freq = new Dictionary<char, int>();
        for (int i = 0; i < s.Length; i++)
        {
            char ch = s[i];
            freq[ch] = freq.ContainsKey(ch) ? freq[ch] + 1 : 1;
        }
        return freq;
    }

    public static double CelsiusToFahrenheit(double c) => c * 9.0 / 5.0 + 32.0;
    public static double FahrenheitToCelsius(double f) => (f - 32.0) * 5.0 / 9.0;
    public static string EvenOrOdd(int n) => (n % 2 == 0) ? "even" : "odd";

    public static double Calculate(double a, double b, char op)
    {
        switch (op)
        {
            case '+': return a + b;
            case '-': return a - b;
            case '*': return a * b;
            case '/': return b != 0 ? a / b : 0.0;
            default: return 0.0;
        }
    }
}
