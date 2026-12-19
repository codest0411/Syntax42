cbuffer ChallengeParams : register(b0)
{
    int uSecret;
    int uGuess;
    float uCelsius;
    int uOp;
};

struct PSInput
{
    float4 pos : SV_POSITION;
    float2 uv  : TEXCOORD0;
};

int Answer42() { return 6 * 7; }

int Fib(int n)
{
    int a = 0, b = 1;
    for (int i = 0; i < n; i++) { int nxt = a + b; a = b; b = nxt; }
    return a;
}

bool IsPrime(int n)
{
    if (n < 2) return false;
    for (int d = 2; d * d <= n; d++) if (n % d == 0) return false;
    return true;
}

int Factorial(int n)
{
    int acc = 1;
    for (int i = 2; i <= n; i++) acc *= i;
    return acc;
}

int Gcd(int a, int b)
{
    while (b != 0) { int t = a % b; a = b; b = t; }
    return a;
}

int GuessCheck(int secret, int guess)
{
    return (guess < secret) ? -1 : ((guess > secret) ? 1 : 0);
}

int2 ArrayMinMax(int arr[5])
{
    int lo = arr[0], hi = arr[0];
    [unroll]
    for (int i = 1; i < 5; i++) { lo = min(lo, arr[i]); hi = max(hi, arr[i]); }
    return int2(lo, hi);
}

float CToF(float c) { return c * 9.0f / 5.0f + 32.0f; }
float FToC(float f) { return (f - 32.0f) * 5.0f / 9.0f; }
bool IsEven(int n) { return (n & 1) == 0; }

float Calc(int op, float a, float b)
{
    switch (op)
    {
        case 0: return a + b;
        case 1: return a - b;
        case 2: return a * b;
        case 3: return b != 0.0f ? a / b : 0.0f;
        default: return 0.0f;
    }
}

float4 PSMain(PSInput input) : SV_TARGET
{
    int nums[5] = { 42, 7, 19, 3, 25 };
    int2 mm = ArrayMinMax(nums);
    float r = saturate((float)Answer42() / (float)(mm.y + 1));
    float g = saturate(CToF(uCelsius) / 100.0f);
    float b = (IsPrime(29) && IsEven((int)Calc(uOp, 6.0f, 7.0f))) ? (float)Gcd(84, 30) / 10.0f : 0.1f;
    return float4(r * input.uv.x, g * input.uv.y, saturate(b + GuessCheck(uSecret, uGuess) * 0.2f), 1.0f);
}
