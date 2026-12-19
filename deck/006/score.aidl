package com.syntax42.ipc;

parcelable ScoreBounds {
    int min;
    int max;
}

parcelable CharCount {
    String symbol;
    int count;
}

interface ISyntax42Listener {
    oneway void onChallengeCompleted(String challengeName, String summary);
}

interface ISyntax42Service {
    int answer42();
    int[] fibonacciSequence(int count);
    boolean isPrime(int value);
    boolean isPalindrome(String text);
    long factorial(int n);
    String reverseText(String text);
    int binaryToDecimal(String bits);
    void sortInPlace(inout int[] values);
    int gcd(int a, int b);
    String checkGuess(int guess, int target);
    ScoreBounds findMinMax(in int[] values);
    CharCount[] countCharacters(String text);
    double celsiusToFahrenheit(double celsius);
    double fahrenheitToCelsius(double fahrenheit);
    boolean isEven(int value);
    double calculate(double lhs, double rhs, String operatorSymbol);
    void registerListener(ISyntax42Listener listener);
}
