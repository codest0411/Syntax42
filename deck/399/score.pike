int fib(int n) {
    int a = 0, b = 1;
    for (int i = 0; i < n; i++) { int t = a + b; a = b; b = t; }
    return a;
}

int is_prime(int n) {
    if (n < 2) return 0;
    for (int d = 2; d * d <= n; d++) if (n % d == 0) return 0;
    return 1;
}

string reverse_str(string s) { return reverse(s); }
int is_palindrome(string s) { return s == reverse(s); }
int factorial(int n) { int r = 1; for (int i = 2; i <= n; i++) r *= i; return r; }
int bin_to_dec(string b) { int v; sscanf(b, "%b", v); return v; }
array(int) sort_nums(array(int) a) { return sort(copy_value(a)); }
int gcd(int a, int b) { return b == 0 ? a : gcd(b, a % b); }
string guess_check(int g, int t) { return g < t ? "higher" : (g > t ? "lower" : "correct"); }
array(int) min_max(array(int) a) { return ({ min(@a), max(@a) }); }

mapping(string:int) char_freq(string s) {
    mapping(string:int) m = ([]);
    foreach (s / "", string ch) m[ch] += 1;
    return m;
}

float c_to_f(float c) { return c * 9.0 / 5.0 + 32.0; }
float f_to_c(float f) { return (f - 32.0) * 5.0 / 9.0; }
string even_or_odd(int n) { return n % 2 == 0 ? "even" : "odd"; }

float calc(float a, float b, string op) {
    switch (op) {
        case "+": return a + b;
        case "-": return a - b;
        case "*": return a * b;
        case "/": return b != 0.0 ? a / b : 0.0;
    }
    return 0.0;
}

int main() {
    array(int) nums = ({ 9, 2, 7, 4, 1 });
    auto [lo, hi] = min_max(nums);
    mapping(string:int) freq = char_freq("syntax42");
    write("score=%d fib=%d prime=%d pal=%d fact=%d\n", 6 * 7, fib(10), is_prime(29), is_palindrome("radar"), factorial(6));
    write("rev=%s bin=%d sorted0=%d gcd=%d guess=%s\n", reverse_str("pike42"), bin_to_dec("101010"), sort_nums(nums)[0], gcd(48, 18), guess_check(40, 42));
    write("min=%d max=%d freq4=%d c2f=%.1f parity=%s calc=%.1f\n", lo, hi, freq["4"], c_to_f(100.0), even_or_odd(42), calc(21.0, 2.0, "*"));
    return 0;
}
