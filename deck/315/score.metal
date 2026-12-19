#include <metal_stdlib>
using namespace metal;

struct ChallengeParams {
    int secret;
    int guess;
    float celsius;
    int op;
};

inline int answer() { return 6 * 7; }

inline int fibonacci(int n) {
    int a = 0, b = 1;
    for (int i = 0; i < n; ++i) { int t = a + b; a = b; b = t; }
    return a;
}

inline bool is_prime(int n) {
    if (n < 2) return false;
    for (int i = 2; i * i <= n; ++i) if (n % i == 0) return false;
    return true;
}

inline int factorial(int n) {
    int acc = 1;
    for (int i = 2; i <= n; ++i) acc *= i;
    return acc;
}

inline int gcd_val(int a, int b) {
    while (b != 0) { int t = a % b; a = b; b = t; }
    return abs(a);
}

inline int guess_check(int secret, int guess) {
    return (guess < secret) ? 1 : ((guess > secret) ? -1 : 0);
}

inline float c_to_f(float c) { return c * 9.0f / 5.0f + 32.0f; }
inline bool is_even(int n) { return (n & 1) == 0; }

inline int calc(int a, int b, int op) {
    if (op == 0) return a + b;
    if (op == 1) return a - b;
    if (op == 2) return a * b;
    return (b != 0) ? (a / b) : 0;
}

kernel void syntax42_eval(
    device const int* inputs [[buffer(0)]],
    device int* results [[buffer(1)]],
    constant ChallengeParams& params [[buffer(2)]],
    uint tid [[thread_position_in_grid]])
{
    if (tid == 0) {
        results[0] = answer();
        results[1] = fibonacci(10);
        results[2] = is_prime(17) ? 1 : 0;
        results[3] = factorial(6);
        results[4] = gcd_val(84, 30);
        results[5] = guess_check(params.secret, params.guess);
        results[6] = int(round(c_to_f(params.celsius)));
        results[7] = is_even(inputs[0]) ? 1 : 0;
        results[8] = calc(6, 7, params.op);
    }
}

fragment float4 syntax42_frag(float4 pos [[position]]) {
    float v = is_even(int(pos.x)) ? 0.42f : 0.24f;
    return float4(v, 0.6f, 0.8f, 1.0f);
}
