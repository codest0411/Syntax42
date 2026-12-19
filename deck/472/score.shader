Shader "Syntax42/ChallengeKernel"
{
    Properties
    {
        _Secret ("Secret Number", Int) = 42
        _Guess ("Player Guess", Int) = 35
        _Celsius ("Temperature C", Float) = 100.0
    }

    SubShader
    {
        Tags { "RenderType"="Opaque" }
        Pass
        {
            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag

            int _Secret;
            int _Guess;
            float _Celsius;

            int fib(int n)
            {
                int a = 0, b = 1;
                for (int i = 0; i < n; i++) {
                    int nxt = a + b;
                    a = b;
                    b = nxt;
                }
                return a;
            }

            bool isPrime(int n)
            {
                if (n < 2) return false;
                for (int d = 2; d * d <= n; d++) {
                    if (n % d == 0) return false;
                }
                return true;
            }

            int factorial(int n)
            {
                int acc = 1;
                for (int i = 2; i <= n; i++) acc *= i;
                return acc;
            }

            int gcd(int a, int b)
            {
                while (b != 0) {
                    int t = a % b;
                    a = b;
                    b = t;
                }
                return a;
            }

            int guessCompare(int guess, int secret)
            {
                return (guess < secret) ? -1 : ((guess > secret) ? 1 : 0);
            }

            float calcOp(float a, int op, float b)
            {
                if (op == 0) return a + b;
                if (op == 1) return a - b;
                if (op == 2) return a * b;
                return (b != 0.0) ? (a / b) : 0.0;
            }

            float4 vert(float4 pos : POSITION) : SV_POSITION { return pos; }

            float4 frag() : SV_Target
            {
                int score = 6 * 7;
                float tempF = _Celsius * 9.0 / 5.0 + 32.0;
                float evenFlag = (score % 2 == 0) ? 1.0 : 0.0;
                float r = (float)(fib(7) + gcd(42, 30) + factorial(4)) / 100.0;
                float g = isPrime(29) ? (tempF / 212.0) : 0.0;
                float b = calcOp(84.0, 3, 2.0) == (float)score ? evenFlag : 0.0;
                float a = guessCompare(_Guess, _Secret) < 0 ? 1.0 : 0.5;
                return float4(r, g, b, a);
            }
            ENDHLSL
        }
    }
}
