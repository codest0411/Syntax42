using GLib;

int[] fibonacci(int n) {
    var seq = new int[n];
    for (int i = 0; i < n; i++)
        seq[i] = i < 2 ? i : seq[i - 1] + seq[i - 2];
    return seq;
}

bool is_prime(int n) {
    if (n < 2) return false;
    for (int d = 2; d * d <= n; d++)
        if (n % d == 0) return false;
    return true;
}

string reverse_string(string s) {
    var sb = new StringBuilder();
    for (int i = s.length - 1; i >= 0; i--)
        sb.append_c((char) s[i]);
    return sb.str;
}

bool is_palindrome(string s) { return s == reverse_string(s); }
int64 factorial(int n) { return n <= 1 ? 1 : n * factorial(n - 1); }

int bin_to_dec(string bits) {
    int val = 0;
    for (int i = 0; i < bits.length; i++)
        val = val * 2 + (bits[i] == '1' ? 1 : 0);
    return val;
}

int[] sort_array(int[] nums) {
    var arr = nums;
    for (int i = 0; i < arr.length; i++)
        for (int j = i + 1; j < arr.length; j++)
            if (arr[j] < arr[i]) { int t = arr[i]; arr[i] = arr[j]; arr[j] = t; }
    return arr;
}

int gcd(int a, int b) { return b == 0 ? a.abs() : gcd(b, a % b); }

string guess_check(int secret, int guess) {
    if (guess < secret) return "higher";
    if (guess > secret) return "lower";
    return "correct";
}

void min_max(int[] nums, out int lo, out int hi) {
    lo = nums[0]; hi = nums[0];
    foreach (int v in nums) {
        if (v < lo) lo = v;
        if (v > hi) hi = v;
    }
}

HashTable<string, int> char_freq(string s) {
    var map = new HashTable<string, int>(str_hash, str_equal);
    for (int i = 0; i < s.length; i++) {
        string ch = s.substring(i, 1);
        map.insert(ch, map.lookup(ch) + 1);
    }
    return map;
}

double c_to_f(double c) { return c * 9.0 / 5.0 + 32.0; }
double f_to_c(double f) { return (f - 32.0) * 5.0 / 9.0; }
string even_or_odd(int n) { return (n % 2 == 0) ? "even" : "odd"; }

double calc(double a, double b, char op) {
    switch (op) {
        case '+': return a + b;
        case '-': return a - b;
        case '*': return a * b;
        case '/': return b != 0.0 ? a / b : 0.0;
        default: return 0.0;
    }
}

void main() {
    int lo, hi;
    min_max({ 9, 2, 7, 4 }, out lo, out hi);
    var freq = char_freq("syntax");
    stdout.printf("%d prime=%s pal=%s bin=%d gcd=%d %s [%d,%d] c2f=%.1f %s calc=%.0f s=%d\n",
        6 * 7, is_prime(29).to_string(), is_palindrome("radar").to_string(),
        bin_to_dec("101010"), gcd(42, 30), guess_check(42, 30),
        lo, hi, c_to_f(100), even_or_odd(42), calc(6, 7, '*'), freq.lookup("s"));
}
