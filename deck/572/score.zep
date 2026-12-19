namespace Syntax42;

class Challenges
{
    public static function score() -> int
    {
        return 6 * 7;
    }

    public static function fibonacci(int n) -> array
    {
        var seq = [], i = 0;
        while i < n {
            let seq[] = i < 2 ? i : (int) seq[i - 1] + (int) seq[i - 2];
            let i++;
        }
        return seq;
    }

    public static function isPrime(int n) -> bool
    {
        var d = 2;
        if n < 2 { return false; }
        while d * d <= n {
            if n % d == 0 { return false; }
            let d++;
        }
        return true;
    }

    public static function reverseStr(string s) -> string
    {
        return strrev(s);
    }

    public static function isPalindrome(string s) -> bool
    {
        return strtolower(s) == strtolower(strrev(s));
    }

    public static function factorial(int n) -> int
    {
        var acc = 1, i = 2;
        while i <= n { let acc *= i; let i++; }
        return acc;
    }

    public static function binToDec(string bits) -> int
    {
        int val = 0;
        char ch;
        for ch in bits { let val = val * 2 + (ch == '1' ? 1 : 0); }
        return val;
    }

    public static function sortArray(array nums) -> array
    {
        sort(nums);
        return nums;
    }

    public static function gcd(int a, int b) -> int
    {
        int t;
        let a = abs(a), b = abs(b);
        while b != 0 { let t = a % b, a = b, b = t; }
        return a;
    }

    public static function guessCheck(int secret, int guess) -> string
    {
        if guess < secret { return "higher"; }
        if guess > secret { return "lower"; }
        return "correct";
    }

    public static function minMax(array nums) -> array
    {
        return [min(nums), max(nums)];
    }

    public static function charFreq(string s) -> array
    {
        var freq = [];
        char ch;
        for ch in s {
            let freq[ch] = isset freq[ch] ? (int) freq[ch] + 1 : 1;
        }
        return freq;
    }

    public static function cToF(double c) -> double { return c * 9.0 / 5.0 + 32.0; }
    public static function fToC(double f) -> double { return (f - 32.0) * 5.0 / 9.0; }
    public static function evenOrOdd(int n) -> string { return (n % 2 == 0) ? "even" : "odd"; }

    public static function calc(double a, double b, char op) -> double
    {
        switch op {
            case '+': return a + b;
            case '-': return a - b;
            case '*': return a * b;
            case '/': return b != 0.0 ? a / b : 0.0;
        }
        return 0.0;
    }
}
