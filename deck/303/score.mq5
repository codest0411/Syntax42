#property copyright "Syntax42"
#property version   "1.00"
#property script_show_inputs

input int InpPeriod = 20;

int Answer() { return 6 * 7; }

int Fibonacci(const int n) {
   int a = 0, b = 1;
   for(int i = 0; i < n; i++) { int nxt = a + b; a = b; b = nxt; }
   return a;
}

bool IsPrime(const int n) {
   if(n < 2) return false;
   for(int i = 2; i * i <= n; i++) if(n % i == 0) return false;
   return true;
}

bool IsPalindrome(const string text) {
   int len = StringLen(text);
   for(int i = 0; i < len / 2; i++)
      if(StringGetCharacter(text, i) != StringGetCharacter(text, len - 1 - i)) return false;
   return true;
}

ulong Factorial(const int n) {
   ulong acc = 1;
   for(int i = 2; i <= n; i++) acc *= (ulong)i;
   return acc;
}

string ReverseString(const string text) {
   string res = "";
   for(int i = StringLen(text) - 1; i >= 0; i--) res += ShortToString(StringGetCharacter(text, i));
   return res;
}

int BinToDec(const string bits) {
   int acc = 0;
   for(int i = 0; i < StringLen(bits); i++) acc = (acc << 1) | (StringGetCharacter(bits, i) - '0');
   return acc;
}

void SortInts(int &arr[]) {
   int n = ArraySize(arr);
   for(int i = 0; i < n - 1; i++)
      for(int j = 0; j < n - 1 - i; j++)
         if(arr[j] > arr[j + 1]) { int t = arr[j]; arr[j] = arr[j + 1]; arr[j + 1] = t; }
}

int Gcd(int a, int b) { while(b != 0) { int t = a % b; a = b; b = t; } return MathAbs(a); }

string GuessCheck(const int secret, const int guess) {
   return (guess < secret) ? "higher" : ((guess > secret) ? "lower" : "correct");
}

void MinMax(const int &arr[], int &mn, int &mx) {
   mn = arr[ArrayMinimum(arr)];
   mx = arr[ArrayMaximum(arr)];
}

void CharFreq(const string text, int &freq[]) {
   ArrayResize(freq, 256); ArrayInitialize(freq, 0);
   for(int i = 0; i < StringLen(text); i++) freq[StringGetCharacter(text, i) & 0xFF]++;
}

double CtoF(const double c) { return c * 9.0 / 5.0 + 32.0; }
double FtoC(const double f) { return (f - 32.0) * 5.0 / 9.0; }
bool IsEven(const int n) { return (n & 1) == 0; }

double Calc(const double a, const double b, const ushort op) {
   switch(op) {
      case '+': return a + b;
      case '-': return a - b;
      case '*': return a * b;
      case '/': return b != 0.0 ? a / b : 0.0;
   }
   return 0.0;
}

void OnStart() {
   int maHandle = iMA(_Symbol, _Period, InpPeriod, 0, MODE_EMA, PRICE_CLOSE);
   double maBuf[1];
   if(maHandle != INVALID_HANDLE && CopyBuffer(maHandle, 0, 0, 1, maBuf) > 0)
      PrintFormat("EMA(%d)=%.5f", InpPeriod, maBuf[0]);
   if(maHandle != INVALID_HANDLE) IndicatorRelease(maHandle);
   int data[] = {42, 7, 19, 3, 25};
   SortInts(data);
   int mn = 0, mx = 0, freq[];
   MinMax(data, mn, mx); CharFreq("MQL5", freq);
   PrintFormat("42=%d fib=%d prime=%d pal=%d fact=%I64u rev=%s bin=%d gcd=%d %s %d..%d %.1f %d %.1f",
               Answer(), Fibonacci(10), IsPrime(17), IsPalindrome("level"), Factorial(6),
               ReverseString("MQL5"), BinToDec("101010"), Gcd(84, 30), GuessCheck(42, 42),
               mn, mx, CtoF(20.0), IsEven(42), Calc(6, 7, '*'));
}
