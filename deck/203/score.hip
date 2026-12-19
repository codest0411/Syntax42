#include <hip/hip_runtime.h>
#include <cstdio>

__host__ __device__ int answer42() { return 6 * 7; }

__host__ __device__ int fib(int n) {
    int a = 0, b = 1;
    for (int i = 0; i < n; i++) { int nxt = a + b; a = b; b = nxt; }
    return a;
}

__host__ __device__ bool is_prime(int n) {
    if (n < 2) return false;
    for (int d = 2; d * d <= n; d++) if (n % d == 0) return false;
    return true;
}

__host__ __device__ int factorial(int n) {
    int acc = 1;
    for (int i = 2; i <= n; i++) acc *= i;
    return acc;
}

__host__ __device__ int gcd(int a, int b) {
    while (b != 0) { int t = a % b; a = b; b = t; }
    return a;
}

__host__ __device__ int guess_check(int secret, int guess) {
    return guess < secret ? -1 : (guess > secret ? 1 : 0);
}

__host__ __device__ float c_to_f(float c) { return c * 9.0f / 5.0f + 32.0f; }
__host__ __device__ float f_to_c(float f) { return (f - 32.0f) * 5.0f / 9.0f; }
__host__ __device__ bool is_even(int n) { return (n % 2) == 0; }

__host__ __device__ float calc(char op, float a, float b) {
    switch (op) {
        case '+': return a + b;
        case '-': return a - b;
        case '*': return a * b;
        case '/': return b != 0.0f ? a / b : 0.0f;
        default: return 0.0f;
    }
}

__global__ void syntax42_kernel(const int* inputs, int* results, int count) {
    int idx = blockIdx.x * blockDim.x + threadIdx.x;
    if (idx < count) {
        int v = inputs[idx];
        results[idx] = is_prime(v) ? fib(v % 12) : gcd(v, answer42());
    }
}

int main() {
    std::printf("Answer=%d Fact6=%d TempF=%.1f Even=%d Calc=%.0f\n",
                answer42(), factorial(6), c_to_f(20.0f), is_even(42), calc('*', 6.0f, 7.0f));
    return 0;
}
