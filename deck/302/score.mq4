#property strict
#property version "1.00"

input int InpMaPeriod = 14;
input double InpLotSize = 0.10;

int Answer() { return 6 * 7; }

int Fibonacci(int n) {
   int a = 0, b = 1;
   for(int i = 0; i < n; i++) { int t = a + b; a = b; b = t; }
   return a;
}

bool IsPrime(int n) {
   if(n < 2) return false;
   for(int i = 2; i * i <= n; i++) if(n % i == 0) return false;
   return true;
}

bool IsPalindrome(string s) {
   int len = StringLen(s);
   for(int i = 0; i < len / 2; i++)
      if(StringGetCharacter(s, i) != StringGetCharacter(s, len - 1 - i)) return false;
   return true;
}

long Factorial(int n) {
   long r = 1;
   for(int i = 2; i <= n; i++) r *= i;
   return r;
}

string ReverseString(string s) {
   string out = "";
   for(int i = StringLen(s) - 1; i >= 0; i--) out += ShortToString(StringGetCharacter(s, i));
   return out;
}

int BinToDec(string bits) {
   int val = 0;
   for(int i = 0; i < StringLen(bits); i++)
      val = val * 2 + (StringGetCharacter(bits, i) - '0');
   return val;
}

void SortArray(int &arr[]) {
   int n = ArraySize(arr);
   for(int i = 0; i < n - 1; i++)
      for(int j = 0; j < n - 1 - i; j++)
         if(arr[j] > arr[j + 1]) { int tmp = arr[j]; arr[j] = arr[j + 1]; arr[j + 1] = tmp; }
}

int Gcd(int a, int b) { while(b != 0) { int t = a % b; a = b; b = t; } return MathAbs(a); }

string GuessCheck(int secret, int guess) {
   if(guess < secret) return "higher";
   if(guess > secret) return "lower";
   return "correct";
}

void ArrayMinMax(const int &arr[], int &mn, int &mx) {
   mn = arr[0]; mx = arr[0];
   for(int i = 1; i < ArraySize(arr); i++) {
      if(arr[i] < mn) mn = arr[i];
      if(arr[i] > mx) mx = arr[i];
   }
}

void CharFreq(string s, int &counts[]) {
   ArrayResize(counts, 256); ArrayInitialize(counts, 0);
   for(int i = 0; i < StringLen(s); i++) counts[StringGetCharacter(s, i) & 0xFF]++;
}

double CtoF(double c) { return c * 9.0 / 5.0 + 32.0; }
double FtoC(double f) { return (f - 32.0) * 5.0 / 9.0; }
bool IsEven(int n) { return (n % 2) == 0; }

double Calc(double a, double b, string op) {
   if(op == "+") return a + b;
   if(op == "-") return a - b;
   if(op == "*") return a * b;
   return (b != 0.0) ? a / b : 0.0;
}

int OnInit() {
   int nums[] = {9, 3, 7, 1, 5};
   SortArray(nums);
   int mn = 0, mx = 0, freq[];
   ArrayMinMax(nums, mn, mx);
   CharFreq("syntax42", freq);
   Print("Answer=", Answer(), " Fib10=", Fibonacci(10), " Prime17=", IsPrime(17),
         " Pal=", IsPalindrome("radar"), " Fact6=", Factorial(6), " Rev=", ReverseString("MQL4"),
         " Bin=", BinToDec("101010"), " Gcd=", Gcd(84, 30), " Guess=", GuessCheck(42, 40),
         " MinMax=", mn, "/", mx, " CtoF=", CtoF(25.0), " Even=", IsEven(42), " Calc=", Calc(6, 7, "*"));
   return INIT_SUCCEEDED;
}

void OnTick() {
   double ma = iMA(Symbol(), Period(), InpMaPeriod, 0, MODE_SMA, PRICE_CLOSE, 0);
   if(Bid > ma && Answer() == 42) Comment("Trend bullish; lot=", DoubleToString(InpLotSize, 2));
}
