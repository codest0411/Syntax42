import React from 'react';

const SCORE = 6 * 7;

const fibonacci = (n: number): number[] => {
  const seq: number[] = [];
  let [a, b] = [0, 1];
  for (let i = 0; i < n; i++) {
    seq.push(a);
    [a, b] = [b, a + b];
  }
  return seq;
};

const isPrime = (n: number): boolean => {
  if (n < 2) return false;
  for (let d = 2; d * d <= n; d++) {
    if (n % d === 0) return false;
  }
  return true;
};

const reverseStr = (s: string): string => [...s].reverse().join('');
const isPalindrome = (s: string): boolean => s.toLowerCase() === reverseStr(s.toLowerCase());
const factorial = (n: number): number => (n <= 1 ? 1 : n * factorial(n - 1));
const binToDec = (bits: string): number => [...bits].reduce((acc, c) => acc * 2 + (c === '1' ? 1 : 0), 0);
const sortNums = (xs: number[]): number[] => [...xs].sort((a, b) => a - b);
const gcd = (a: number, b: number): number => (b === 0 ? Math.abs(a) : gcd(b, a % b));
const guessCheck = (g: number, s = SCORE): string => (g < s ? 'higher' : g > s ? 'lower' : 'correct');
const minMax = (xs: number[]): [number, number] => [Math.min(...xs), Math.max(...xs)];
const charFreq = (s: string): Record<string, number> =>
  [...s].reduce<Record<string, number>>((acc, c) => ({ ...acc, [c]: (acc[c] ?? 0) + 1 }), {});
const cToF = (c: number): number => (c * 9) / 5 + 32;
const fToC = (f: number): number => ((f - 32) * 5) / 9;
const evenOrOdd = (n: number): 'even' | 'odd' => (n % 2 === 0 ? 'even' : 'odd');

const calc = (a: number, op: '+' | '-' | '*' | '/', b: number): number | null =>
  op === '+' ? a + b : op === '-' ? a - b : op === '*' ? a * b : b === 0 ? null : a / b;

export const Syntax42View: React.FC = () => {
  const nums = [5, 1, 9, 3, 7, 2];
  const [lo, hi] = minMax(nums);
  const items = [
    ['Score', SCORE],
    ['Fibonacci(8)', fibonacci(8).join(', ')],
    ['Prime(29)', String(isPrime(29))],
    ['Palindrome', String(isPalindrome('RaceCar'))],
    ['Factorial(6)', factorial(6)],
    ['Reverse', reverseStr('syntax42')],
    ['Bin(101010)', binToDec('101010')],
    ['Sorted', sortNums(nums).join(', ')],
    ['GCD(42,30)', gcd(42, 30)],
    ['Guess(35)', guessCheck(35)],
    ['Min/Max', `${lo} / ${hi}`],
    ['Freq', JSON.stringify(charFreq('syntax42'))],
    ['Temp', `${cToF(100)}F / ${fToC(212)}C`],
    ['Parity(42)', evenOrOdd(42)],
    ['Calc(84/2)', String(calc(84, '/', 2))],
  ];
  return (
    <main>
      <h1>Syntax42</h1>
      <ul>{items.map(([k, v]) => <li key={String(k)}><b>{k}:</b> {v}</li>)}</ul>
    </main>
  );
};
