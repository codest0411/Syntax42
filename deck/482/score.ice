#pragma once

module Syntax42 {
    const int TARGET_SCORE = 42;

    sequence<int> IntSeq;
    sequence<long> LongSeq;
    dictionary<string, int> CharFreqMap;

    enum GuessHint {
        Higher,
        Lower,
        Correct
    };

    struct MinMaxPair {
        int minVal;
        int maxVal;
    };

    exception DivisionByZero {
        string message;
    };

    exception InvalidOperator {
        string op;
    };

    interface ChallengeService {
        idempotent int computeScore();
        idempotent LongSeq fibonacci(int count);
        idempotent bool isPrime(long n);
        idempotent bool isPalindrome(string text);
        idempotent long factorial(int n);
        idempotent string reverseString(string text);
        idempotent long binToDec(string bits);
        idempotent IntSeq sortNumbers(IntSeq numbers);
        idempotent long gcd(long a, long b);
        idempotent GuessHint guessCheck(int guess, int secret);
        idempotent MinMaxPair arrayMinMax(IntSeq numbers);
        idempotent CharFreqMap charFrequency(string text);
        idempotent double celsiusToFahrenheit(double celsius);
        idempotent double fahrenheitToCelsius(double fahrenheit);
        idempotent string evenOrOdd(long n);
        idempotent double calculate(double a, string op, double b)
            throws DivisionByZero, InvalidOperator;
    };
};
