OPENQASM 3.0;
include "stdgates.inc";

const int[32] ANSWER = 6 * 7;

def fib(int[32] n) -> int[32] {
    int[32] a = 0;
    int[32] b = 1;
    for int i in [0:n - 1] {
        int[32] t = a + b;
        a = b;
        b = t;
    }
    return a;
}

def factorial(int[32] n) -> int[32] {
    int[32] r = 1;
    for int i in [2:n] {
        r = r * i;
    }
    return r;
}

def gcd(int[32] a0, int[32] b0) -> int[32] {
    int[32] a = a0;
    int[32] b = b0;
    while (b != 0) {
        int[32] t = a % b;
        a = b;
        b = t;
    }
    return a;
}

def is_even(int[32] n) -> bool {
    return (n % 2) == 0;
}

def c_to_f(float[64] c) -> float[64] {
    return c * 9.0 / 5.0 + 32.0;
}

// Quantum register encoding 42 (0b101010) and Bell entanglement check
qubit[6] q;
bit[6] c;

x q[1];
x q[3];
x q[5];
c = measure q;

int[32] fib10 = fib(10);
int[32] fact6 = factorial(6);
int[32] g = gcd(84, 30);
bool even_flag = is_even(ANSWER);
float[64] temp_f = c_to_f(25.0);
