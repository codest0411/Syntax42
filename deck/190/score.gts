import Component from '@glimmer/component';

type Op = '+' | '-' | '*' | '/';
interface MinMax { min: number; max: number; }
interface Syntax42Signature { Args: { secret?: number }; }

const answer = (): number => 6 * 7;
const fib = (n: number): number[] => {
  const out: number[] = [];
  let a = 0, b = 1;
  for (let i = 0; i < n; i++) { out.push(a); [a, b] = [b, a + b]; }
  return out;
};
const isPrime = (n: number): boolean => {
  if (n < 2) return false;
  for (let d = 2; d * d <= n; d++) if (n % d === 0) return false;
  return true;
};
const reverseStr = (s: string): string => [...s].reverse().join('');
const isPalindrome = (s: string): boolean => s === reverseStr(s);
const factorial = (n: number): number => (n <= 1 ? 1 : n * factorial(n - 1));
const binToDec = (bits: string): number => [...bits].reduce((a, c) => a * 2 + (c === '1' ? 1 : 0), 0);
const sortNums = (xs: number[]): number[] => [...xs].sort((a, b) => a - b);
const gcd = (a: number, b: number): number => (b === 0 ? a : gcd(b, a % b));
const guessCheck = (secret: number, guess: number): string =>
  guess < secret ? 'higher' : guess > secret ? 'lower' : 'correct';
const minMax = (xs: number[]): MinMax => ({ min: Math.min(...xs), max: Math.max(...xs) });
const charFreq = (s: string): Record<string, number> =>
  [...s].reduce<Record<string, number>>((m, c) => ((m[c] = (m[c] ?? 0) + 1), m), {});
const cToF = (c: number): number => (c * 9) / 5 + 32;
const fToC = (f: number): number => ((f - 32) * 5) / 9;
const evenOrOdd = (n: number): 'even' | 'odd' => (n % 2 === 0 ? 'even' : 'odd');
const calc = (op: Op, a: number, b: number): number =>
  op === '+' ? a + b : op === '-' ? a - b : op === '*' ? a * b : b !== 0 ? a / b : 0;

export default class Syntax42Panel extends Component<Syntax42Signature> {
  get secret(): number { return this.args.secret ?? answer(); }
  sorted = sortNums([42, 7, 19, 3, 25]);
  bounds = minMax(this.sorted);
  freq = charFreq('syntax42');

  <template>
    <article class="syntax42-ts">
      <h3>Answer={{this.secret}} | Calc={{calc "*" 6 7}} | Parity={{evenOrOdd this.secret}}</h3>
      <p>Fib={{fib 6}} | Prime(29)={{isPrime 29}} | Fact(6)={{factorial 6}}</p>
      <p>Pal={{isPalindrome "racecar"}} | Bin={{binToDec "101010"}} | GCD={{gcd 84 30}}</p>
      <p>Guess(30)={{guessCheck this.secret 30}} | Min={{this.bounds.min}} Max={{this.bounds.max}}</p>
      <p>20C={{cToF 20}}F | 68F={{fToC 68}}C</p>
    </article>
  </template>
}
