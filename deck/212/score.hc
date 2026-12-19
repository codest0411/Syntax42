I64 Answer42() { return 6 * 7; }

U0 Fibonacci(I64 n, I64 *out) {
  I64 a = 0, b = 1, i, nxt;
  for (i = 0; i < n; i++) {
    out[i] = a; nxt = a + b; a = b; b = nxt;
  }
}

Bool IsPrime(I64 n) {
  I64 d;
  if (n < 2) return FALSE;
  for (d = 2; d * d <= n; d++)
    if (n % d == 0) return FALSE;
  return TRUE;
}

U0 ReverseStr(U8 *s, U8 *out) {
  I64 n = StrLen(s), i;
  for (i = 0; i < n; i++) out[i] = s[n - 1 - i];
  out[n] = 0;
}

Bool IsPalindrome(U8 *s) {
  I64 n = StrLen(s), i;
  for (i = 0; i < n / 2; i++)
    if (s[i] != s[n - 1 - i]) return FALSE;
  return TRUE;
}

I64 Factorial(I64 n) {
  I64 acc = 1, i;
  for (i = 2; i <= n; i++) acc *= i;
  return acc;
}

I64 BinToDec(U8 *bits) {
  I64 acc = 0, i;
  for (i = 0; bits[i]; i++) acc = acc * 2 + (bits[i] == '1');
  return acc;
}

U0 SortNums(I64 *arr, I64 n) {
  I64 i, j, t;
  for (i = 0; i < n - 1; i++)
    for (j = i + 1; j < n; j++)
      if (arr[j] < arr[i]) { t = arr[i]; arr[i] = arr[j]; arr[j] = t; }
}

I64 Gcd(I64 a, I64 b) {
  while (b != 0) { I64 t = a % b; a = b; b = t; }
  return a;
}

U8 *GuessCheck(I64 secret, I64 guess) {
  if (guess < secret) return "higher";
  if (guess > secret) return "lower";
  return "correct";
}

U0 MinMax(I64 *arr, I64 n, I64 *lo, I64 *hi) {
  I64 i;
  *lo = arr[0]; *hi = arr[0];
  for (i = 1; i < n; i++) {
    if (arr[i] < *lo) *lo = arr[i];
    if (arr[i] > *hi) *hi = arr[i];
  }
}

U0 CharFreq(U8 *s, I64 *counts) {
  I64 i;
  MemSet(counts, 0, 256 * sizeof(I64));
  for (i = 0; s[i]; i++) counts[s[i]]++;
}

F64 CToF(F64 c) { return c * 9.0 / 5.0 + 32.0; }
F64 FToC(F64 f) { return (f - 32.0) * 5.0 / 9.0; }
U8 *EvenOrOdd(I64 n) { if (n % 2 == 0) return "even"; return "odd"; }

F64 Calc(U8 op, F64 a, F64 b) {
  switch (op) {
    case '+': return a + b;
    case '-': return a - b;
    case '*': return a * b;
    case '/': if (b != 0.0) return a / b;
  }
  return 0.0;
}

U0 Main() {
  I64 arr[5] = {42, 7, 19, 3, 25}, lo, hi;
  SortNums(arr, 5);
  MinMax(arr, 5, &lo, &hi);
  "Answer=%d Fact6=%d Bin=%d GCD=%d Min=%d Max=%d Parity=%s\n",
    Answer42(), Factorial(6), BinToDec("101010"), Gcd(84, 30), lo, hi, EvenOrOdd(42);
}
Main;
