class Syntax42 extends Object;

const SCORE = 42;

static function int Answer() { return 6 * 7; }

static function array<int> Fibonacci(int n)
{
    local array<int> seq;
    local int i;
    for (i = 0; i < n; i++)
    {
        if (i < 2) seq.AddItem(i);
        else seq.AddItem(seq[i - 1] + seq[i - 2]);
    }
    return seq;
}

static function bool IsPrime(int n)
{
    local int d;
    if (n < 2) return false;
    for (d = 2; d * d <= n; d++)
        if (n % d == 0) return false;
    return true;
}

static function string ReverseString(string s)
{
    local string outStr;
    local int i;
    for (i = Len(s) - 1; i >= 0; i--)
        outStr $= Mid(s, i, 1);
    return outStr;
}

static function bool IsPalindrome(string s) { return Locs(s) == Locs(ReverseString(s)); }

static function int Factorial(int n)
{
    local int i, acc;
    acc = 1;
    for (i = 2; i <= n; i++) acc *= i;
    return acc;
}

static function int BinaryToDecimal(string bits)
{
    local int i, val;
    val = 0;
    for (i = 0; i < Len(bits); i++)
        val = val * 2 + (Mid(bits, i, 1) == "1" ? 1 : 0);
    return val;
}

static function array<int> SortArray(array<int> arr)
{
    local int i, j, tmp;
    for (i = 0; i < arr.Length; i++)
        for (j = i + 1; j < arr.Length; j++)
            if (arr[j] < arr[i]) { tmp = arr[i]; arr[i] = arr[j]; arr[j] = tmp; }
    return arr;
}

static function int Gcd(int a, int b)
{
    local int t;
    a = Abs(a); b = Abs(b);
    while (b != 0) { t = a % b; a = b; b = t; }
    return a;
}

static function string GuessCheck(int secret, int guess)
{
    if (guess < secret) return "higher";
    if (guess > secret) return "lower";
    return "correct";
}

static function void MinMax(array<int> arr, out int minVal, out int maxVal)
{
    local int i;
    minVal = arr[0]; maxVal = arr[0];
    for (i = 1; i < arr.Length; i++)
    {
        if (arr[i] < minVal) minVal = arr[i];
        if (arr[i] > maxVal) maxVal = arr[i];
    }
}

static function int CharCount(string s, string target)
{
    local int i, hits;
    hits = 0;
    for (i = 0; i < Len(s); i++)
        if (Mid(s, i, 1) == target) hits++;
    return hits;
}

static function float CToF(float c) { return c * 9.0 / 5.0 + 32.0; }
static function float FToC(float f) { return (f - 32.0) * 5.0 / 9.0; }
static function string EvenOrOdd(int n) { return (n % 2 == 0) ? "even" : "odd"; }

static function float Calc(float a, float b, string op)
{
    if (op == "+") return a + b;
    if (op == "-") return a - b;
    if (op == "*") return a * b;
    if (op == "/" && b != 0.0) return a / b;
    return 0.0;
}
