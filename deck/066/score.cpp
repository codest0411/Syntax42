#include <algorithm>
#include <cctype>
#include <iostream>
#include <map>
#include <numeric>
#include <stdexcept>
#include <string>
#include <utility>
#include <vector>

constexpr int answer42() { return 6 * 7; }

std::vector<int> fibonacci(int count) {
    std::vector<int> seq;
    int a = 0, b = 1;
    for (int i = 0; i < count; ++i) {
        seq.push_back(a);
        a = std::exchange(b, a + b);
    }
    return seq;
}

bool is_prime(int n) {
    if (n < 2) return false;
    for (int d = 2; d * d <= n; ++d)
        if (n % d == 0) return false;
    return true;
}

std::string reverse_str(std::string s) {
    std::reverse(s.begin(), s.end());
    return s;
}

bool is_palindrome(const std::string& s) {
    std::string norm;
    for (unsigned char c : s) norm.push_back(static_cast<char>(std::tolower(c)));
    return norm == reverse_str(norm);
}

long long factorial(int n) {
    long long acc = 1;
    for (int i = 2; i <= n; ++i) acc *= i;
    return acc;
}

int bin_to_dec(const std::string& bits) {
    return std::stoi(bits, nullptr, 2);
}

std::vector<int> sort_nums(std::vector<int> nums) {
    std::sort(nums.begin(), nums.end());
    return nums;
}

std::string guess_check(int guess, int target) {
    if (guess < target) return "higher";
    if (guess > target) return "lower";
    return "correct";
}

std::pair<int, int> min_max(const std::vector<int>& nums) {
    auto [lo, hi] = std::minmax_element(nums.begin(), nums.end());
    return {*lo, *hi};
}

std::map<char, int> char_frequency(const std::string& s) {
    std::map<char, int> counts;
    for (char c : s) ++counts[c];
    return counts;
}

double c_to_f(double c) { return (c * 9.0 / 5.0) + 32.0; }
std::string even_or_odd(int n) { return (n % 2 == 0) ? "even" : "odd"; }

double calculate(double a, double b, char op) {
    switch (op) {
        case '+': return a + b;
        case '-': return a - b;
        case '*': return a * b;
        case '/': return b != 0.0 ? a / b : throw std::invalid_argument("div by zero");
        default: throw std::invalid_argument("unknown op");
    }
}

int main() {
    std::vector<int> nums{42, 7, 19, 3, 25};
    auto [lo, hi] = min_max(nums);
    auto sorted = sort_nums(nums);
    auto freq = char_frequency("banana");
    std::cout << "42=" << answer42() << " prime=" << is_prime(17)
              << " pal=" << is_palindrome("Racecar") << " fact=" << factorial(6)
              << " rev=" << reverse_str("syntax") << " bin=" << bin_to_dec("101010")
              << " gcd=" << std::gcd(42, 30) << " guess=" << guess_check(30, 42)
              << " min=" << lo << " max=" << hi << " freq(a)=" << freq['a']
              << " 25C=" << c_to_f(25.0) << " " << even_or_odd(42)
              << " calc=" << calculate(6.0, 7.0, '*') << " sorted0=" << sorted[0] << '\n';
}
