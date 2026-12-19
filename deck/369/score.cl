inline int answer(void) { return 6 * 7; }

inline int fibonacci(int n) {
    int a = 0, b = 1;
    for (int i = 0; i < n; ++i) { int t = a + b; a = b; b = t; }
    return a;
}

inline int is_prime(int n) {
    if (n < 2) return 0;
    for (int d = 2; d * d <= n; ++d) if (n % d == 0) return 0;
    return 1;
}

inline long factorial(int n) {
    long r = 1;
    for (int i = 2; i <= n; ++i) r *= i;
    return r;
}

inline int gcd_val(int a, int b) {
    while (b != 0) { int t = a % b; a = b; b = t; }
    return a < 0 ? -a : a;
}

inline int guess_check(int secret, int guess) {
    return (guess < secret) ? 1 : ((guess > secret) ? -1 : 0);
}

inline float c_to_f(float c) { return c * 9.0f / 5.0f + 32.0f; }
inline float f_to_c(float f) { return (f - 32.0f) * 5.0f / 9.0f; }
inline int is_even(int n) { return (n & 1) == 0; }

inline int calc(int a, int b, int op) {
    if (op == 0) return a + b;
    if (op == 1) return a - b;
    if (op == 2) return a * b;
    return (b != 0) ? (a / b) : 0;
}

__kernel void syntax42_eval(
    __global const int* data,
    __global int* results,
    __local int* scratch,
    const int n)
{
    uint gid = get_global_id(0);
    uint lid = get_local_id(0);

    if (gid == 0) {
        results[0] = answer();
        results[1] = fibonacci(10);
        results[2] = is_prime(17);
        results[3] = (int)factorial(6);
        results[4] = gcd_val(84, 30);
        results[5] = guess_check(42, 40);
        results[6] = (int)c_to_f(25.0f);
        results[7] = is_even(42);
        results[8] = calc(6, 7, 2);
    }

    int v = (gid < (uint)n) ? data[gid] : data[0];
    scratch[lid] = v;
    barrier(CLK_LOCAL_MEM_FENCE);
    if (lid == 0) {
        int mn = scratch[0], mx = scratch[0];
        uint lsize = min((uint)get_local_size(0), (uint)n);
        for (uint i = 1; i < lsize; ++i) {
            mn = min(mn, scratch[i]);
            mx = max(mx, scratch[i]);
        }
        results[9] = mn;
        results[10] = mx;
    }
}
