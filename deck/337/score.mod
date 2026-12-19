TITLE Syntax42 Hodgkin-Huxley Style Score Mechanism

NEURON {
    SUFFIX syntax42
    NONSPECIFIC_CURRENT i
    RANGE gmax, e, answer, fib10, prime17
}

UNITS {
    (mV) = (millivolt)
    (mA) = (milliamp)
    (S)  = (siemens)
}

PARAMETER {
    gmax = 0.042 (S/cm2)
    e = -54.3 (mV)
    celsius = 25 (degC)
}

ASSIGNED {
    v (mV)
    i (mA/cm2)
    answer
    fib10
    prime17
    tempF
}

STATE { m }

INITIAL {
    answer = 6 * 7
    fib10 = fib(10)
    prime17 = is_prime(17)
    tempF = c_to_f(celsius)
    m = 0.5
}

BREAKPOINT {
    SOLVE states METHOD cnexp
    i = gmax * m * (v - e)
}

DERIVATIVE states {
    m' = (0.8 - m) / 2.0
}

FUNCTION fib(n) {
    LOCAL a, b, t, k
    a = 0
    b = 1
    FROM k = 1 TO n {
        t = a + b
        a = b
        b = t
    }
    fib = a
}

FUNCTION is_prime(n) {
    LOCAL d
    is_prime = 1
    if (n < 2) { is_prime = 0 }
    d = 2
    while (d * d <= n && is_prime == 1) {
        if (n - d * floor(n / d) == 0) { is_prime = 0 }
        d = d + 1
    }
}

FUNCTION c_to_f(c) { c_to_f = c * 9.0 / 5.0 + 32.0 }
FUNCTION f_to_c(f) { f_to_c = (f - 32.0) * 5.0 / 9.0 }
