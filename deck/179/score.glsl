#version 450 core

layout(location = 0) in vec2 v_uv;
layout(location = 0) out vec4 fragColor;

uniform int u_secret = 42;
uniform int u_guess = 42;
uniform float u_celsius = 20.0;
uniform int u_op = 2;

int answer42() {
    return 6 * 7;
}

int fib(int n) {
    int a = 0;
    int b = 1;
    for (int i = 0; i < n; i++) {
        int nxt = a + b;
        a = b;
        b = nxt;
    }
    return a;
}

bool isPrime(int n) {
    if (n < 2) return false;
    for (int d = 2; d * d <= n; d++) {
        if (n % d == 0) return false;
    }
    return true;
}

int factorial(int n) {
    int acc = 1;
    for (int i = 2; i <= n; i++) acc *= i;
    return acc;
}

int gcd(int a, int b) {
    while (b != 0) {
        int t = a % b;
        a = b;
        b = t;
    }
    return a;
}

int guessCheck(int secret, int guess) {
    return (guess < secret) ? -1 : ((guess > secret) ? 1 : 0);
}

ivec2 arrayMinMax(int arr[5]) {
    int lo = arr[0];
    int hi = arr[0];
    for (int i = 1; i < 5; i++) {
        lo = min(lo, arr[i]);
        hi = max(hi, arr[i]);
    }
    return ivec2(lo, hi);
}

float cToF(float c) { return c * 9.0 / 5.0 + 32.0; }
float fToC(float f) { return (f - 32.0) * 5.0 / 9.0; }
bool isEven(int n) { return (n & 1) == 0; }

float calc(int op, float a, float b) {
    switch (op) {
        case 0: return a + b;
        case 1: return a - b;
        case 2: return a * b;
        case 3: return b != 0.0 ? a / b : 0.0;
        default: return 0.0;
    }
}

void main() {
    int sampleArr[5] = int[5](42, 7, 19, 3, 25);
    ivec2 mm = arrayMinMax(sampleArr);
    float r = float(answer42()) / float(mm.y + 1);
    float g = clamp(cToF(u_celsius) / 100.0, 0.0, 1.0);
    float b = isPrime(29) && isEven(int(calc(u_op, 6.0, 7.0))) ? float(gcd(84, 30)) / 10.0 : 0.2;
    fragColor = vec4(r * v_uv.x, g * v_uv.y, clamp(b + float(guessCheck(u_secret, u_guess)) * 0.2, 0.0, 1.0), 1.0);
}
