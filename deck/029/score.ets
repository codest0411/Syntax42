export function answer42(): number {
  return 6 * 7;
}

export function fibonacci(count: number): number[] {
  const seq: number[] = [];
  let a: number = 0;
  let b: number = 1;
  for (let i = 0; i < count; i++) {
    seq.push(a);
    const next: number = a + b;
    a = b;
    b = next;
  }
  return seq;
}

export function isPrime(n: number): boolean {
  if (n < 2) return false;
  for (let d = 2; d * d <= n; d++) {
    if (n % d === 0) return false;
  }
  return true;
}

export function reverseStr(text: string): string {
  let out: string = '';
  for (let i = text.length - 1; i >= 0; i--) {
    out += text.charAt(i);
  }
  return out;
}

export function isPalindrome(text: string): boolean {
  const norm: string = text.toLowerCase();
  return norm === reverseStr(norm);
}

export function factorial(n: number): number {
  let acc: number = 1;
  for (let i = 2; i <= n; i++) acc *= i;
  return acc;
}

export function binToDec(bits: string): number {
  let val: number = 0;
  for (let i = 0; i < bits.length; i++) {
    val = val * 2 + (bits.charAt(i) === '1' ? 1 : 0);
  }
  return val;
}

export function sortNums(items: number[]): number[] {
  return [...items].sort((x: number, y: number): number => x - y);
}

export function gcd(a: number, b: number): number {
  while (b !== 0) {
    const t: number = a % b;
    a = b;
    b = t;
  }
  return a;
}

export function guessCheck(guess: number, target: number): string {
  if (guess < target) return 'higher';
  if (guess > target) return 'lower';
  return 'correct';
}

export function minMax(items: number[]): [number, number] {
  let lo: number = items[0];
  let hi: number = items[0];
  for (const x of items) {
    if (x < lo) lo = x;
    if (x > hi) hi = x;
  }
  return [lo, hi];
}

export function charFrequency(text: string): Map<string, number> {
  const counts: Map<string, number> = new Map<string, number>();
  for (let i = 0; i < text.length; i++) {
    const ch: string = text.charAt(i);
    counts.set(ch, (counts.get(ch) ?? 0) + 1);
  }
  return counts;
}

export function cToF(c: number): number { return (c * 9) / 5 + 32; }
export function evenOrOdd(n: number): string { return n % 2 === 0 ? 'even' : 'odd'; }

export function calc(a: number, b: number, op: string): number {
  switch (op) {
    case '+': return a + b;
    case '-': return a - b;
    case '*': return a * b;
    case '/': return b !== 0 ? a / b : 0;
    default: throw new Error('Invalid operator');
  }
}

@Entry
@Component
struct ScoreCard {
  @State score: number = answer42();
  @State hint: string = guessCheck(30, 42);

  build() {
    Column({ space: 8 }) {
      Text(`Answer: ${this.score} (${evenOrOdd(this.score)})`).fontSize(20)
      Text(`Hint: ${this.hint}, 25C=${cToF(25)}F`).fontSize(16)
    }
    .padding(16)
  }
}
