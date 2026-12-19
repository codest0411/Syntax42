const SCORE: number = 6 * 7;

function fibonacci(n: number): number[] {
  const seq: number[] = [];
  let [a, b] = [0, 1];
  for (let i = 0; i < n; i++) {
    seq.push(a);
    [a, b] = [b, a + b];
  }
  return seq;
}

function isPrime(n: number): boolean {
  if (n < 2) return false;
  for (let d = 2; d * d <= n; d++) {
    if (n % d === 0) return false;
  }
  return true;
}

const reverseString = (s: string): string => [...s].reverse().join('');

function isPalindrome(s: string): boolean {
  const clean = s.toLowerCase();
  return clean === reverseString(clean);
}

function factorial(n: number): number {
  let acc = 1;
  for (let i = 2; i <= n; i++) acc *= i;
  return acc;
}

function binToDec(bits: string): number {
  return [...bits].reduce((acc, ch) => acc * 2 + (ch === '1' ? 1 : 0), 0);
}

function sortNumbers(xs: readonly number[]): number[] {
  return [...xs].sort((a, b) => a - b);
}

function gcd(a: number, b: number): number {
  let [x, y] = [Math.abs(a), Math.abs(b)];
  while (y !== 0) [x, y] = [y, x % y];
  return x;
}

function guessCheck(guess: number, secret: number = SCORE): 'higher' | 'lower' | 'correct' {
  if (guess < secret) return 'higher';
  if (guess > secret) return 'lower';
  return 'correct';
}

function minMax(xs: readonly number[]): [number, number] {
  return [Math.min(...xs), Math.max(...xs)];
}

function charFrequency(s: string): Record<string, number> {
  const freq: Record<string, number> = {};
  for (const ch of s) freq[ch] = (freq[ch] ?? 0) + 1;
  return freq;
}

const cToF = (c: number): number => (c * 9) / 5 + 32;
const fToC = (f: number): number => ((f - 32) * 5) / 9;
const evenOrOdd = (n: number): 'even' | 'odd' => (n % 2 === 0 ? 'even' : 'odd');

function calc(a: number, op: '+' | '-' | '*' | '/', b: number): number | null {
  switch (op) {
    case '+': return a + b;
    case '-': return a - b;
    case '*': return a * b;
    case '/': return b === 0 ? null : a / b;
  }
}

const nums = [5, 1, 9, 3, 7, 2];
console.log({
  score: SCORE,
  fib: fibonacci(8),
  prime: isPrime(29),
  palindrome: isPalindrome('RaceCar'),
  factorial: factorial(6),
  reversed: reverseString('syntax42'),
  decimal: binToDec('101010'),
  sorted: sortNumbers(nums),
  gcd: gcd(42, 30),
  guess: guessCheck(35),
  minMax: minMax(nums),
  freq: charFrequency('syntax42'),
  tempF: cToF(100),
  tempC: fToC(212),
  parity: evenOrOdd(42),
  calc: calc(84, '/', 2),
});
