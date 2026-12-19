%module syntax42

%{
#include <algorithm>
#include <cctype>
#include <map>
#include <stdexcept>
#include <string>
#include <vector>
%}

%include "std_string.i"
%include "std_vector.i"
%include "std_map.i"

namespace std {
    %template(IntVector) vector<int>;
    %template(CharIntMap) map<char, int>;
}

%inline %{
int score() { return 6 * 7; }

std::vector<int> fibonacci(int n) {
    std::vector<int> out;
    int a = 0, b = 1;
    for (int i = 0; i < n; ++i) {
        out.push_back(a);
        int next = a + b;
        a = b;
        b = next;
    }
    return out;
}

bool is_prime(int n) {
    if (n < 2) return false;
    for (int d = 2; d * d <= n; ++d) {
        if (n % d == 0) return false;
    }
    return true;
}

std::string reverse_string(std::string s) {
    std::reverse(s.begin(), s.end());
    return s;
}

bool is_palindrome(const std::string& s) {
    std::string clean;
    for (unsigned char c : s) clean.push_back(static_cast<char>(std::tolower(c)));
    return clean == reverse_string(clean);
}

long long factorial(int n) {
    long long acc = 1;
    for (int i = 2; i <= n; ++i) acc *= i;
    return acc;
}

long long bin_to_dec(const std::string& bits) {
    long long acc = 0;
    for (char c : bits) acc = acc * 2 + (c == '1' ? 1 : 0);
    return acc;
}

std::vector<int> sort_nums(std::vector<int> xs) {
    std::sort(xs.begin(), xs.end());
    return xs;
}

int gcd(int a, int b) {
    while (b != 0) { int t = a % b; a = b; b = t; }
    return a;
}

std::string guess_check(int guess, int secret = 42) {
    return guess < secret ? "higher" : (guess > secret ? "lower" : "correct");
}

std::vector<int> min_max(const std::vector<int>& xs) {
    auto [lo, hi] = std::minmax_element(xs.begin(), xs.end());
    return {*lo, *hi};
}

std::map<char, int> char_freq(const std::string& s) {
    std::map<char, int> freq;
    for (char c : s) ++freq[c];
    return freq;
}

double c_to_f(double c) { return c * 9.0 / 5.0 + 32.0; }
double f_to_c(double f) { return (f - 32.0) * 5.0 / 9.0; }
std::string even_or_odd(int n) { return n % 2 == 0 ? "even" : "odd"; }

double calc(double a, char op, double b) {
    switch (op) {
        case '+': return a + b;
        case '-': return a - b;
        case '*': return a * b;
        case '/': if (b == 0.0) throw std::runtime_error("div by zero"); return a / b;
        default: throw std::invalid_argument("bad op");
    }
}
%}
