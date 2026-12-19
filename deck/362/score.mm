#import <Foundation/Foundation.h>
#include <algorithm>
#include <cmath>
#include <map>
#include <numeric>
#include <string>
#include <utility>
#include <vector>

namespace syntax42 {
    constexpr int answer() { return 6 * 7; }

    int fib(int n) {
        int a = 0, b = 1;
        for (int i = 0; i < n; ++i) { std::tie(a, b) = std::pair<int, int>{b, a + b}; }
        return a;
    }

    bool isPrime(int n) {
        if (n < 2) return false;
        for (int d = 2; d * d <= n; ++d) if (n % d == 0) return false;
        return true;
    }

    std::string reverseStr(std::string s) { std::reverse(s.begin(), s.end()); return s; }
    bool isPalindrome(const std::string& s) { return s == reverseStr(s); }

    long long factorial(int n) {
        long long r = 1; for (int i = 2; i <= n; ++i) r *= i; return r;
    }

    int binToDec(const std::string& bits) { return std::stoi(bits, nullptr, 2); }

    std::vector<int> sortVec(std::vector<int> xs) { std::sort(xs.begin(), xs.end()); return xs; }
    int gcdVal(int a, int b) { return std::gcd(a, b); }

    NSString* guessCheck(int secret, int guess) {
        return guess < secret ? @"higher" : (guess > secret ? @"lower" : @"correct");
    }

    std::pair<int, int> minMax(const std::vector<int>& xs) {
        auto [mn, mx] = std::minmax_element(xs.begin(), xs.end());
        return {*mn, *mx};
    }

    std::map<char, int> charFreq(const std::string& s) {
        std::map<char, int> m;
        for (char c : s) ++m[c];
        return m;
    }

    double cToF(double c) { return c * 9.0 / 5.0 + 32.0; }
    double fToC(double f) { return (f - 32.0) * 5.0 / 9.0; }
    bool isEven(int n) { return (n % 2) == 0; }

    double calc(double a, double b, char op) {
        if (op == '+') return a + b;
        if (op == '-') return a - b;
        if (op == '*') return a * b;
        return (op == '/' && b != 0.0) ? a / b : 0.0;
    }
}

int main() {
    @autoreleasepool {
        std::vector<int> nums = {9, 3, 7, 1, 5};
        auto sorted = syntax42::sortVec(nums);
        auto [mn, mx] = syntax42::minMax(nums);
        auto freq = syntax42::charFreq("objcpp");
        NSLog(@"%d %d %d %d %lld %s %d %d %d %@ %d/%d %d %.1f %.1f %d %.1f",
              syntax42::answer(), syntax42::fib(10), syntax42::isPrime(17),
              syntax42::isPalindrome("radar"), syntax42::factorial(6),
              syntax42::reverseStr("ObjC++").c_str(), syntax42::binToDec("101010"),
              sorted.front(), syntax42::gcdVal(84, 30), syntax42::guessCheck(42, 40),
              mn, mx, freq['p'], syntax42::cToF(25.0), syntax42::fToC(77.0),
              syntax42::isEven(42), syntax42::calc(6.0, 7.0, '*'));
    }
    return 0;
}
