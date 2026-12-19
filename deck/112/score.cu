#include <cuda_runtime.h>
#include <stdio.h>
#include <string.h>

__host__ __device__ int answer() { return 6 * 7; }

__host__ __device__ int fib(int n) {
    int a = 0, b = 1;
    for (int i = 0; i < n; i++) { int t = a + b; a = b; b = t; }
    return a;
}

__host__ __device__ int is_prime(int n) {
    if (n < 2) return 0;
    for (int d = 2; d * d <= n; d++) if (n % d == 0) return 0;
    return 1;
}

__host__ __device__ long long factorial(int n) {
    long long acc = 1;
    for (int i = 2; i <= n; i++) acc *= i;
    return acc;
}

__host__ __device__ int gcd(int a, int b) {
    while (b != 0) { int t = a % b; a = b; b = t; }
    return a;
}

__host__ __device__ double c_to_f(double c) { return c * 9.0 / 5.0 + 32.0; }
__host__ __device__ double f_to_c(double f) { return (f - 32.0) * 5.0 / 9.0; }

__host__ __device__ double calc(char op, double a, double b) {
    switch (op) {
        case '+': return a + b; case '-': return a - b;
        case '*': return a * b; case '/': return b != 0.0 ? a / b : 0.0;
        default: return 0.0;
    }
}

__global__ void syntax42_kernel(int *out) {
    if (threadIdx.x == 0 && blockIdx.x == 0) {
        out[0] = answer();
        out[1] = fib(10);
        out[2] = is_prime(29);
        out[3] = (int)factorial(6);
        out[4] = gcd(84, 30);
        out[5] = (answer() % 2 == 0) ? 1 : 0;
    }
}

int bin_to_dec(const char *b) {
    int v = 0;
    for (; *b; b++) v = v * 2 + (*b - '0');
    return v;
}

void sort_arr(int *a, int n) {
    for (int i = 1; i < n; i++) {
        int k = a[i], j = i - 1;
        while (j >= 0 && a[j] > k) { a[j + 1] = a[j]; j--; }
        a[j + 1] = k;
    }
}

int main() {
    int *d_out, h_out[6] = {0}, arr[5] = {9, 2, 7, 4, 1}, freq[256] = {0};
    cudaMalloc(&d_out, sizeof(h_out));
    syntax42_kernel<<<1, 1>>>(d_out);
    cudaMemcpy(h_out, d_out, sizeof(h_out), cudaMemcpyDeviceToHost);
    cudaFree(d_out);
    for (const char *p = "syntax42"; *p; p++) freq[(unsigned char)*p]++;
    sort_arr(arr, 5);
    printf("ans=%d fib=%d prime=%d fact=%d gcd=%d even=%d\n",
           h_out[0], h_out[1], h_out[2], h_out[3], h_out[4], h_out[5]);
    printf("bin=%d min=%d max=%d f=%.1f calc=%.1f\n",
           bin_to_dec("101010"), arr[0], arr[4], c_to_f(100.0), calc('*', 6.0, 7.0));
    return 0;
}
