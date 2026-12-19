import "ecere"

class Syntax42App : Application
{
    int Answer() { return 6 * 7; }

    Array<int> Fibonacci(int n)
    {
        Array<int> seq { size = n };
        int i;
        for(i = 0; i < n; i++)
            seq[i] = i < 2 ? i : seq[i - 1] + seq[i - 2];
        return seq;
    }

    bool IsPrime(int n)
    {
        int d;
        if(n < 2) return false;
        for(d = 2; d * d <= n; d++)
            if(n % d == 0) return false;
        return true;
    }

    String ReverseString(const String s)
    {
        int len = strlen(s), i;
        char *buf = new char[len + 1];
        for(i = 0; i < len; i++) buf[i] = s[len - 1 - i];
        buf[len] = 0;
        return buf;
    }

    bool IsPalindrome(const String s)
    {
        String rev = ReverseString(s);
        bool ok = !strcmpi(s, rev);
        delete rev;
        return ok;
    }

    int64 Factorial(int n)
    {
        int64 acc = 1;
        int i;
        for(i = 2; i <= n; i++) acc *= i;
        return acc;
    }

    int BinToDec(const String bits)
    {
        int val = 0, i;
        for(i = 0; bits[i]; i++) val = val * 2 + (bits[i] == '1' ? 1 : 0);
        return val;
    }

    void SortArray(Array<int> arr) { arr.Sort(true); }

    int Gcd(int a, int b)
    {
        a = Abs(a); b = Abs(b);
        while(b != 0) { int t = a % b; a = b; b = t; }
        return a;
    }

    const String GuessCheck(int secret, int guess)
    {
        if(guess < secret) return "higher";
        if(guess > secret) return "lower";
        return "correct";
    }

    void MinMax(Array<int> arr, int *lo, int *hi)
    {
        *lo = arr[0]; *hi = arr[0];
        for(v : arr) { if(v < *lo) *lo = v; if(v > *hi) *hi = v; }
    }

    double CToF(double c) { return c * 9.0 / 5.0 + 32.0; }
    double FToC(double f) { return (f - 32.0) * 5.0 / 9.0; }
    const String EvenOrOdd(int n) { return (n % 2 == 0) ? "even" : "odd"; }

    double Calc(double a, double b, char op)
    {
        switch(op)
        {
            case '+': return a + b;
            case '-': return a - b;
            case '*': return a * b;
            case '/': return b != 0.0 ? a / b : 0.0;
        }
        return 0.0;
    }

    void Main()
    {
        PrintLn(Answer(), " prime=", IsPrime(29), " pal=", IsPalindrome("radar"),
                " fact=", Factorial(5), " bin=", BinToDec("101010"),
                " gcd=", Gcd(42, 30), " ", GuessCheck(42, 30), " ", EvenOrOdd(42));
    }
}
