using System;
using System.Collections;

namespace Syntax42
{
    class Program
    {
        public static int Answer42() => 6 * 7;

        public static void Fibonacci(int count, List<int> outSeq)
        {
            int a = 0, b = 1;
            for (int i = 0; i < count; i++)
            {
                outSeq.Add(a);
                int nxt = a + b;
                a = b;
                b = nxt;
            }
        }

        public static bool IsPrime(int n)
        {
            if (n < 2) return false;
            for (int d = 2; d * d <= n; d++)
                if (n % d == 0) return false;
            return true;
        }

        public static void ReverseString(StringView text, String outStr)
        {
            for (int i = text.Length - 1; i >= 0; i--)
                outStr.Append(text[i]);
        }

        public static bool IsPalindrome(StringView text)
        {
            int l = 0, r = text.Length - 1;
            while (l < r)
            {
                if (text[l].ToLower != text[r].ToLower) return false;
                l++; r--;
            }
            return true;
        }

        public static int64 Factorial(int n)
        {
            int64 acc = 1;
            for (int i = 2; i <= n; i++) acc *= i;
            return acc;
        }

        public static int BinToDec(StringView bits)
        {
            int val = 0;
            for (let ch in bits.RawChars)
                val = val * 2 + (ch == '1' ? 1 : 0);
            return val;
        }

        public static void SortSpan(Span<int> arr) => arr.Sort();

        public static int Gcd(int a, int b)
        {
            var x = a;
            var y = b;
            while (y != 0)
            {
                int t = x % y;
                x = y;
                y = t;
            }
            return x;
        }

        public static StringView GuessCheck(int guess, int target)
        {
            if (guess < target) return "higher";
            if (guess > target) return "lower";
            return "correct";
        }

        public static (int min, int max) MinMax(Span<int> arr)
        {
            int lo = arr[0], hi = arr[0];
            for (let v in arr)
            {
                if (v < lo) lo = v;
                if (v > hi) hi = v;
            }
            return (lo, hi);
        }

        public static void CharFrequency(StringView text, Dictionary<char8, int> counts)
        {
            for (let ch in text.RawChars)
            {
                if (counts.TryGetValue(ch, var cur))
                    counts[ch] = cur + 1;
                else
                    counts[ch] = 1;
            }
        }

        public static double CToF(double c) => (c * 9.0 / 5.0) + 32.0;
        public static StringView EvenOrOdd(int n) => (n % 2 == 0) ? "even" : "odd";

        public static double Calculate(double a, double b, char8 op)
        {
            switch (op)
            {
                case '+': return a + b;
                case '-': return a - b;
                case '*': return a * b;
                case '/': return b != 0 ? a / b : 0;
                default: return 0;
            }
        }

        public static void Main()
        {
            int[5] nums = .(42, 7, 19, 3, 25);
            let mm = MinMax(nums);
            SortSpan(nums);
            Console.WriteLine($"42={Answer42()} prime={IsPrime(17)} fact={Factorial(6)} min={mm.min} max={mm.max}");
        }
    }
}
