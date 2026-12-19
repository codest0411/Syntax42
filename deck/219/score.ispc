export uniform int answer42() {
    return 6 * 7;
}

export uniform int fib(uniform int n) {
    uniform int a = 0, b = 1;
    for (uniform int i = 0; i < n; i++) {
        uniform int nxt = a + b;
        a = b;
        b = nxt;
    }
    return a;
}

inline bool is_prime_v(int n) {
    if (n < 2) return false;
    for (int d = 2; d * d <= n; d++) {
        if (n % d == 0) return false;
    }
    return true;
}

export uniform int factorial(uniform int n) {
    uniform int acc = 1;
    for (uniform int i = 2; i <= n; i++) acc *= i;
    return acc;
}

export uniform int gcd(uniform int a, uniform int b) {
    while (b != 0) { uniform int t = a % b; a = b; b = t; }
    return a;
}

export uniform int guess_check(uniform int secret, uniform int guess) {
    return guess < secret ? -1 : (guess > secret ? 1 : 0);
}

export void array_min_max(uniform const int arr[], uniform int count, uniform int &out_min, uniform int &out_max) {
    int vmin = arr[0], vmax = arr[0];
    foreach (i = 0 ... count) {
        vmin = min(vmin, arr[i]);
        vmax = max(vmax, arr[i]);
    }
    out_min = reduce_min(vmin);
    out_max = reduce_max(vmax);
}

export void batch_challenges(uniform const int inputs[], uniform int prime_out[], uniform int parity_out[],
                             uniform const float celsius[], uniform float fahr[], uniform int count) {
    foreach (i = 0 ... count) {
        int v = inputs[i];
        prime_out[i] = is_prime_v(v) ? 1 : 0;
        parity_out[i] = (v & 1) == 0 ? 1 : 0;
        fahr[i] = celsius[i] * 9.0f / 5.0f + 32.0f;
    }
}

export uniform float calc(uniform int8 op, uniform float a, uniform float b) {
    if (op == '+') return a + b;
    if (op == '-') return a - b;
    if (op == '*') return a * b;
    return b != 0.0f ? a / b : 0.0f;
}
