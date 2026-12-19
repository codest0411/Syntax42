#pragma version(1)
#pragma rs java_package_name(com.syntax42)
#pragma rs_fp_relaxed

int score = 6 * 7;

static int fib(int n) {
    int a = 0, b = 1;
    for (int i = 0; i < n; i++) { int t = a + b; a = b; b = t; }
    return a;
}

static bool is_prime(int n) {
    if (n < 2) return false;
    for (int d = 2; d * d <= n; d++) if (n % d == 0) return false;
    return true;
}

static int factorial(int n) {
    int r = 1;
    for (int i = 2; i <= n; i++) r *= i;
    return r;
}

static int gcd(int a, int b) {
    while (b != 0) { int t = a % b; a = b; b = t; }
    return a;
}

static float c_to_f(float c) { return c * 9.0f / 5.0f + 32.0f; }

static float calc(float a, float b, int op) {
    if (op == 0) return a + b;
    if (op == 1) return a - b;
    if (op == 2) return a * b;
    return b != 0.0f ? a / b : 0.0f;
}

int RS_KERNEL double_or_fib(int in, uint32_t x) {
    return (in % 2 == 0) ? fib(in) : in * 2;
}

void run_checks(void) {
    int nums[5] = {9, 2, 7, 4, 1};
    int lo = nums[0], hi = nums[0];
    for (int i = 1; i < 5; i++) {
        if (nums[i] < lo) lo = nums[i];
        if (nums[i] > hi) hi = nums[i];
    }
    rsDebug("score=", score);
    rsDebug("fib10=", fib(10));
    rsDebug("prime29=", is_prime(29));
    rsDebug("fact6=", factorial(6));
    rsDebug("gcd=", gcd(48, 18));
    rsDebug("min=", lo);
    rsDebug("max=", hi);
    rsDebug("c2f=", c_to_f(100.0f));
    rsDebug("calc=", calc(21.0f, 2.0f, 2));
}
