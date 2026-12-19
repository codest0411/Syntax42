%Module(name=syntax42)

%TypeHeaderCode
#include <string>
#include <vector>
#include <map>
%End

enum GuessResult {
    Higher,
    Lower,
    Correct
};

struct MinMax {
    int minVal;
    int maxVal;
};

class Syntax42 {
%TypeHeaderCode
#include "syntax42.hpp"
%End

public:
    static int score();
    static std::vector<long> fibonacci(int n);
    static bool isPrime(long n);
    static bool isPalindrome(const std::string &text);
    static long factorial(int n);
    static std::string reverseString(const std::string &text);
    static long binToDec(const std::string &bits);
    static std::vector<int> sortNumbers(const std::vector<int> &nums);
    static long gcd(long a, long b);
    static GuessResult guessCheck(int guess, int secret = 42);
    static MinMax minMax(const std::vector<int> &nums);
    static std::map<char, int> charFrequency(const std::string &text);
    static double celsiusToFahrenheit(double c);
    static double fahrenheitToCelsius(double f);
    static std::string evenOrOdd(long n);
    static double calculate(double a, char op, double b);
};
