#!/usr/bin/env nextflow
nextflow.enable.dsl = 2

params.n = 10
params.secret = 42
params.guess = 40

def answer() { 6 * 7 }
def fib(int n) {
    def a = 0; def b = 1
    (0..<n).each { def t = a + b; a = b; b = t }
    a
}
def isPrime(int n) { n > 1 && !(2..Math.sqrt(n)).any { n % it == 0 } }
def isPalindrome(String s) { s == s.reverse() }
def factorial(int n) { (1..n).inject(1L) { acc, v -> acc * v } }
def binToDec(String b) { Integer.parseInt(b, 2) }
def gcd(int a, int b) { b == 0 ? Math.abs(a) : gcd(b, a % b) }
def guessCheck(int s, int g) { g < s ? 'higher' : (g > s ? 'lower' : 'correct') }
def cToF(double c) { c * 9.0 / 5.0 + 32.0 }
def fToC(double f) { (f - 32.0) * 5.0 / 9.0 }
def isEven(int n) { n % 2 == 0 }
def calc(double a, double b, String op) {
    switch(op) { case '+': return a+b; case '-': return a-b; case '*': return a*b; case '/': return b != 0 ? a/b : null }
}

process REPORT_SCORE {
    input:
    val summary
    output:
    stdout
    script:
    """
    printf '%s\n' '${summary}'
    """
}

workflow {
    def nums = [9, 3, 7, 1, 5]
    def freq = 'nextflow'.toList().countBy { it }
    def summary = "42=${answer()} fib=${fib(params.n)} prime=${isPrime(17)} pal=${isPalindrome('radar')} " +
                  "fact=${factorial(6)} rev=${'Nextflow'.reverse()} bin=${binToDec('101010')} " +
                  "sorted=${nums.toSorted()} gcd=${gcd(84, 30)} guess=${guessCheck(params.secret, params.guess)} " +
                  "minmax=${nums.min()}/${nums.max()} freq=${freq} 25C=${cToF(25)}F even=${isEven(42)} calc=${calc(6, 7, '*')}"
    Channel.of(summary) | REPORT_SCORE | view
}
