#pragma version(1)
#pragma rs java_package_name(com.syntax42.filter)
#pragma rs_fp_relaxed

int32_t gAnswer = 6 * 7;
int32_t gSecret = 42;
float gCelsius = 20.0f;

static int32_t gcd_i32(int32_t a, int32_t b) {
    while (b != 0) {
        int32_t t = a % b;
        a = b;
        b = t;
    }
    return a;
}

static int32_t fib_i32(int32_t n) {
    int32_t a = 0, b = 1;
    for (int32_t i = 0; i < n; i++) {
        int32_t next = a + b;
        a = b;
        b = next;
    }
    return a;
}

static bool is_prime_i32(int32_t n) {
    if (n < 2) return false;
    for (int32_t d = 2; d * d <= n; d++) {
        if (n % d == 0) return false;
    }
    return true;
}

static float c_to_f(float c) {
    return c * 1.8f + 32.0f;
}

static int32_t calc_op(int32_t op, int32_t a, int32_t b) {
    if (op == 0) return a + b;
    if (op == 1) return a - b;
    if (op == 2) return a * b;
    return b != 0 ? a / b : 0;
}

uchar4 __attribute__((kernel)) syntax42_filter(uchar4 in, uint32_t x, uint32_t y) {
    uchar4 out = in;
    int32_t hint = (in.r < gSecret) ? 1 : ((in.r > gSecret) ? 2 : 0);
    int32_t parity = (in.g & 1) == 0 ? 255 : 64;
    int32_t g = gcd_i32((int32_t)x + 1, (int32_t)y + 1);
    float f = c_to_f(gCelsius);
    out.r = (uchar)clamp((int32_t)in.r + (is_prime_i32(g) ? 16 : 0) + hint, 0, 255);
    out.g = (uchar)clamp((parity + fib_i32(6)) / 2, 0, 255);
    out.b = (uchar)clamp(calc_op(2, 6, 7) + (int32_t)f - gAnswer, 0, 255);
    return out;
}
