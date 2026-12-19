module syntax42;
import std::io;

fn int answer42() => 6 * 7;

fn int fibonacci(int n)
{
    int a = 0;
    int b = 1;
    for (int i = 0; i < n; i++)
    {
        int nxt = a + b;
        a = b;
        b = nxt;
    }
    return a;
}

fn bool is_prime(int n)
{
    if (n < 2) return false;
    for (int d = 2; d * d <= n; d++)
    {
        if (n % d == 0) return false;
    }
    return true;
}

fn void reverse_bytes(char[] buf)
{
    usz l = 0;
    usz r = buf.len - 1;
    while (l < r)
    {
        char tmp = buf[l];
        buf[l] = buf[r];
        buf[r] = tmp;
        l++;
        r--;
    }
}

fn bool is_palindrome(String s)
{
    usz l = 0;
    usz r = s.len - 1;
    while (l < r)
    {
        if (s[l] != s[r]) return false;
        l++;
        r--;
    }
    return true;
}

fn long factorial(int n)
{
    long acc = 1;
    for (int i = 2; i <= n; i++) acc *= i;
    return acc;
}

fn int bin_to_dec(String bits)
{
    int val = 0;
    foreach (c : bits) val = val * 2 + (c == '1' ? 1 : 0);
    return val;
}

fn void sort_ints(int[] arr)
{
    for (usz i = 0; i < arr.len; i++)
    {
        for (usz j = 0; j + 1 < arr.len - i; j++)
        {
            if (arr[j] > arr[j + 1])
            {
                int tmp = arr[j];
                arr[j] = arr[j + 1];
                arr[j + 1] = tmp;
            }
        }
    }
}

fn int gcd(int a, int b)
{
    while (b != 0)
    {
        int t = a % b;
        a = b;
        b = t;
    }
    return a;
}

fn String guess_check(int guess, int target)
{
    if (guess < target) return "higher";
    if (guess > target) return "lower";
    return "correct";
}

fn void min_max(int[] arr, int* lo, int* hi)
{
    *lo = arr[0];
    *hi = arr[0];
    foreach (v : arr)
    {
        if (v < *lo) *lo = v;
        if (v > *hi) *hi = v;
    }
}

fn int char_count(String s, char target)
{
    int count = 0;
    foreach (c : s) if (c == target) count++;
    return count;
}

fn double c_to_f(double c) => (c * 9.0 / 5.0) + 32.0;
fn String even_or_odd(int n) => (n % 2 == 0) ? "even" : "odd";

fn double calc(double a, double b, char op)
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

fn void main()
{
    int[5] nums = { 42, 7, 19, 3, 25 };
    int lo, hi;
    min_max(&nums, &lo, &hi);
    sort_ints(&nums);
    io::printfn("42=%d fib=%d prime=%s fact=%d bin=%d gcd=%d min=%d max=%d",
        answer42(), fibonacci(8), is_prime(17), factorial(6),
        bin_to_dec("101010"), gcd(42, 30), lo, hi);
}
