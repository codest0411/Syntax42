export function Syntax42Board() @{
  const score = 6 * 7;
  const nums = [5, 1, 9, 3, 7, 2];

  const fibonacci = (n: number): number[] => {
    const seq: number[] = [];
    for (let i = 0, a = 0, b = 1; i < n; i++) {
      seq.push(a);
      [a, b] = [b, a + b];
    }
    return seq;
  };

  const isPrime = (n: number): boolean => {
    if (n < 2) return false;
    for (let d = 2; d * d <= n; d++) if (n % d === 0) return false;
    return true;
  };

  const reverseStr = (s: string): string => [...s].reverse().join('');
  const isPalindrome = (s: string): boolean => s.toLowerCase() === reverseStr(s.toLowerCase());
  const factorial = (n: number): number => Array.from({ length: n }, (_, i) => i + 1).reduce((a, b) => a * b, 1);
  const binToDec = (bits: string): number => [...bits].reduce((acc, c) => acc * 2 + (c === '1' ? 1 : 0), 0);
  const sorted = [...nums].sort((a, b) => a - b);
  const gcd = (a: number, b: number): number => (b === 0 ? a : gcd(b, a % b));
  const guessHint = (g: number, s: number): string => (g < s ? 'higher' : g > s ? 'lower' : 'correct');
  const charFreq = (s: string): Record<string, number> =>
    [...s].reduce<Record<string, number>>((m, c) => ({ ...m, [c]: (m[c] ?? 0) + 1 }), {});
  const cToF = (c: number): number => (c * 9) / 5 + 32;
  const parity = score % 2 === 0 ? 'even' : 'odd';

  const rows = [
    { label: 'Score', value: String(score) },
    { label: 'Fibonacci', value: fibonacci(8).join(', ') },
    { label: 'Prime(29)', value: String(isPrime(29)) },
    { label: 'Palindrome', value: String(isPalindrome('RaceCar')) },
    { label: 'Factorial(6)', value: String(factorial(6)) },
    { label: 'Bin(101010)', value: String(binToDec('101010')) },
    { label: 'Sorted', value: sorted.join(', ') },
    { label: 'GCD(42,30)', value: String(gcd(42, 30)) },
    { label: 'Guess(35)', value: guessHint(35, score) },
    { label: 'Min/Max', value: `${Math.min(...nums)} / ${Math.max(...nums)}` },
    { label: 'Freq', value: JSON.stringify(charFreq('syntax42')) },
    { label: 'Temp / Parity', value: `${cToF(100)}F / ${parity}` },
  ];

  return <>
    <section className="board">
      <h1>Syntax42</h1>
      <ul>
        @for (const row of rows; key row.label) {
          <li>
            <strong>{row.label}</strong>
            @if (row.value === '42') {
              <span className="hit">{row.value}</span>
            } @else {
              <span>{row.value}</span>
            }
          </li>
        }
      </ul>
    </section>
    <style>
      .board { font-family: system-ui, sans-serif; padding: 1rem; }
      .hit { color: #6f00ff; font-weight: 700; }
    </style>
  </>;
}
