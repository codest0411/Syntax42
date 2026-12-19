using System;
using System.Collections.Generic;
using System.Linq;

namespace Syntax42
{
    public static class Score
    {
        public static int Answer42() => 6 * 7;

        public static List<int> Fibonacci(int count)
        {
            var seq = new List<int>(count);
            int a = 0, b = 1;
            for (int i = 0; i < count; i++)
            {
                seq.Add(a);
                (a, b) = (b, a + b);
            }
            return seq;
        }

        public static bool IsPrime(int n)
        {
            if (n < 2) return false;
            for (int d = 2; d * d <= n; d++)
                if (n % d == 0) return false;
            return true;
        }

        public static string ReverseStr(string text) => new string(text.Reverse().ToArray());

        public static bool IsPalindrome(string text)
        {
            string low = text.ToLowerInvariant();
            return low == ReverseStr(low);
        }

        public static long Factorial(int n)
        {
            long acc = 1;
            for (int i = 2; i <= n; i++) acc *= i;
            return acc;
        }

        public static int BinToDec(string bits) => Convert.ToInt32(bits, 2);

        public static int[] SortArray(int[] items) => items.OrderBy(x => x).ToArray();

        public static int Gcd(int a, int b)
        {
            while (b != 0) (a, b) = (b, a % b);
            return a;
        }

        public static string GuessCheck(int guess, int target) =>
            guess < target ? "higher" : guess > target ? "lower" : "correct";

        public static (int Min, int Max) MinMax(int[] items) => (items.Min(), items.Max());

        public static Dictionary<char, int> CharFrequency(string text)
        {
            var counts = new Dictionary<char, int>();
            foreach (char ch in text)
                counts[ch] = counts.TryGetValue(ch, out int cur) ? cur + 1 : 1;
            return counts;
        }

        public static double CToF(double c) => (c * 9.0 / 5.0) + 32.0;
        public static string EvenOrOdd(int n) => n % 2 == 0 ? "even" : "odd";

        public static double Calculate(double a, double b, char op) => op switch
        {
            '+' => a + b,
            '-' => a - b,
            '*' => a * b,
            '/' when b != 0 => a / b,
            _ => throw new ArgumentException($"Invalid operator: {op}")
        };

        public static void Main()
        {
            int[] nums = { 42, 7, 19, 3, 25 };
            var (lo, hi) = MinMax(nums);
            var sorted = SortArray(nums);
            var freq = CharFrequency("banana");
            Console.WriteLine($"42={Answer42()} fib=[{string.Join(",", Fibonacci(8))}] prime={IsPrime(17)}");
            Console.WriteLine($"pal={IsPalindrome("Racecar")} fact={Factorial(6)} rev={ReverseStr("syntax")} bin={BinToDec("101010")}");
            Console.WriteLine($"sorted=[{string.Join(",", sorted)}] gcd={Gcd(42, 30)} guess={GuessCheck(30, 42)}");
            Console.WriteLine($"min={lo} max={hi} freq(a)={freq['a']} 25C={CToF(25)}F parity={EvenOrOdd(42)} calc={Calculate(6, 7, '*')}");
        }
    }
}
