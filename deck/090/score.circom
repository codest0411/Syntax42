pragma circom 2.1.6;

template Answer42() {
    signal input a;
    signal input b;
    signal output score;
    score <== a * b;
    score === 42;
}

template IsZero() {
    signal input in;
    signal output out;
    signal inv;
    inv <-- in != 0 ? 1 / in : 0;
    out <== -in * inv + 1;
    in * out === 0;
}

template BinToDec(n) {
    signal input bits[n];
    signal output out;
    var acc = 0;
    var pow2 = 1;
    for (var i = n - 1; i >= 0; i--) {
        bits[i] * (bits[i] - 1) === 0;
        acc += bits[i] * pow2;
        pow2 = pow2 * 2;
    }
    out <== acc;
}

template Fibonacci(n) {
    signal output seq[n];
    seq[0] <== 0;
    if (n > 1) {
        seq[1] <== 1;
        for (var i = 2; i < n; i++) {
            seq[i] <== seq[i - 1] + seq[i - 2];
        }
    }
}

template Factorial(n) {
    signal output out;
    var acc = 1;
    for (var i = 2; i <= n; i++) {
        acc *= i;
    }
    out <== acc;
}

template TempCtoF() {
    signal input celsius;
    signal output fahrenheitX5;
    fahrenheitX5 <== celsius * 9 + 160;
}

template CalcSelect() {
    signal input a;
    signal input b;
    signal input sel[3]; // [add, sub, mul]
    signal output out;
    out <== sel[0] * (a + b) + sel[1] * (a - b) + sel[2] * (a * b);
}

component main {public [a, b]} = Answer42();
