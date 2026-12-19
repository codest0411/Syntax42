// Syntax42 - KoLmafia ASH

int multiply(int a, int b) {
    return a * b;
}

int[int] fibonacci(int n) {
    int[int] out;
    int a = 0;
    int b = 1;
    for i from 0 to n - 1 {
        out[i] = a;
        int nxt = a + b;
        a = b;
        b = nxt;
    }
    return out;
}

boolean is_prime(int n) {
    if (n < 2) return false;
    int d = 2;
    while (d * d <= n) {
        if (n % d == 0) return false;
        d += 1;
    }
    return true;
}

string rev_str(string s) {
    string out = "";
    for i from length(s) - 1 downto 0 {
        out += char_at(s, i);
    }
    return out;
}

boolean is_palindrome(string s) {
    string lower = to_lower_case(s);
    return lower == rev_str(lower);
}

int factorial(int n) {
    int res = 1;
    for i from 2 to n {
        res *= i;
    }
    return res;
}

int bin_to_dec(string bits) {
    int acc = 0;
    for i from 0 to length(bits) - 1 {
        acc = acc * 2 + (char_at(bits, i) == "1" ? 1 : 0);
    }
    return acc;
}

int[int] sort_nums(int[int] xs) {
    int[int] arr;
    foreach i, v in xs arr[i] = v;
    for i from 1 to count(arr) - 1 {
        int key = arr[i];
        int j = i - 1;
        while (j >= 0 && arr[j] > key) {
            arr[j + 1] = arr[j];
            j -= 1;
        }
        arr[j + 1] = key;
    }
    return arr;
}

int gcd(int a, int b) {
    while (b != 0) {
        int t = a % b;
        a = b;
        b = t;
    }
    return a;
}

string guess_check(int target, int guess) {
    if (guess < target) return "higher";
    if (guess > target) return "lower";
    return "correct";
}

string min_max(int[int] xs) {
    int mn = xs[0];
    int mx = xs[0];
    foreach _, v in xs {
        if (v < mn) mn = v;
        if (v > mx) mx = v;
    }
    return mn + "," + mx;
}

int[string] char_freq(string s) {
    int[string] counts;
    for i from 0 to length(s) - 1 {
        string ch = char_at(s, i);
        counts[ch] = counts[ch] + 1;
    }
    return counts;
}

float c_to_f(float c) { return c * 9.0 / 5.0 + 32.0; }
float f_to_c(float f) { return (f - 32.0) * 5.0 / 9.0; }
string even_or_odd(int n) { return (n % 2 == 0) ? "even" : "odd"; }

float calc(float a, string op, float b) {
    switch (op) {
        case "+": return a + b;
        case "-": return a - b;
        case "*": return a * b;
        case "/": return b == 0.0 ? 0.0 : a / b;
    }
    return 0.0;
}

void main() {
    int[int] nums = {5, 1, 4, 2, 8};
    int[int] sorted = sort_nums(nums);
    print("mul=" + multiply(6, 7) + " prime=" + is_prime(17) + " pal=" + is_palindrome("racecar"));
    print("fact=" + factorial(6) + " rev=" + rev_str("syntax") + " bin=" + bin_to_dec("101010"));
    print("gcd=" + gcd(42, 18) + " guess=" + guess_check(42, 30) + " minmax=" + min_max(sorted));
    print("temp=" + c_to_f(100.0) + " parity=" + even_or_odd(42) + " calc=" + calc(6.0, "*", 7.0));
}
