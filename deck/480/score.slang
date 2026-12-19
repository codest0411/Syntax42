static const int SCORE = 6 * 7;

RWStructuredBuffer<int> outBuf;

int fibonacci(int n) {
    int a = 0, b = 1;
    for (int i = 0; i < n; ++i) {
        int next = a + b;
        a = b;
        b = next;
    }
    return a;
}

bool isPrime(int n) {
    if (n < 2) return false;
    for (int d = 2; d * d <= n; ++d) {
        if (n % d == 0) return false;
    }
    return true;
}

int factorial(int n) {
    int acc = 1;
    for (int i = 2; i <= n; ++i) acc *= i;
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

int guessCheck(int guess, int secret) {
    return (guess < secret) ? -1 : ((guess > secret) ? 1 : 0);
}

void sort6(inout int arr[6]) {
    for (int i = 1; i < 6; ++i) {
        int key = arr[i];
        int j = i - 1;
        while (j >= 0 && arr[j] > key) {
            arr[j + 1] = arr[j];
            j--;
        }
        arr[j + 1] = key;
    }
}

float cToF(float c) { return c * 9.0 / 5.0 + 32.0; }
float fToC(float f) { return (f - 32.0) * 5.0 / 9.0; }
bool isEven(int n) { return (n % 2) == 0; }

float calc(float a, int op, float b) {
    switch (op) {
    case 0: return a + b;
    case 1: return a - b;
    case 2: return a * b;
    case 3: return (b != 0.0) ? (a / b) : 0.0;
    default: return 0.0;
    }
}

[shader("compute")]
[numthreads(1, 1, 1)]
void computeMain(uint3 tid : SV_DispatchThreadID) {
    int nums[6] = { 5, 1, 9, 3, 7, 2 };
    sort6(nums);
    outBuf[0] = SCORE;
    outBuf[1] = fibonacci(7);
    outBuf[2] = isPrime(29) ? 1 : 0;
    outBuf[3] = factorial(6);
    outBuf[4] = gcd(42, 30);
    outBuf[5] = guessCheck(35, SCORE);
    outBuf[6] = nums[0];
    outBuf[7] = nums[5];
    outBuf[8] = int(cToF(100.0));
    outBuf[9] = isEven(SCORE) ? 1 : 0;
    outBuf[10] = int(calc(84.0, 3, 2.0));
}
