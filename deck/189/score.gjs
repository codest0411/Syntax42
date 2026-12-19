import Component from '@glimmer/component';

const answer = () => 6 * 7;
const fib = (n) => {
  const seq = [];
  let [a, b] = [0, 1];
  for (let i = 0; i < n; i++) { seq.push(a); [a, b] = [b, a + b]; }
  return seq;
};
const isPrime = (n) => n >= 2 && Array.from({ length: Math.floor(Math.sqrt(n)) - 1 }, (_, i) => i + 2).every((d) => n % d !== 0);
const reverseStr = (s) => [...s].reverse().join('');
const isPalindrome = (s) => s === reverseStr(s);
const factorial = (n) => (n <= 1 ? 1 : n * factorial(n - 1));
const binToDec = (bits) => [...bits].reduce((acc, ch) => acc * 2 + (ch === '1' ? 1 : 0), 0);
const sortNums = (xs) => [...xs].sort((a, b) => a - b);
const gcd = (a, b) => (b === 0 ? a : gcd(b, a % b));
const guessCheck = (secret, guess) => (guess < secret ? 'higher' : guess > secret ? 'lower' : 'correct');
const minMax = (xs) => ({ min: Math.min(...xs), max: Math.max(...xs) });
const charFreq = (s) => [...s].reduce((acc, ch) => ((acc[ch] = (acc[ch] ?? 0) + 1), acc), {});
const cToF = (c) => (c * 9) / 5 + 32;
const fToC = (f) => ((f - 32) * 5) / 9;
const evenOrOdd = (n) => (n % 2 === 0 ? 'even' : 'odd');
const calc = (op, a, b) => ({ '+': a + b, '-': a - b, '*': a * b, '/': b !== 0 ? a / b : NaN }[op]);

export default class Syntax42Card extends Component {
  ans = answer();
  sorted = sortNums([42, 7, 19, 3, 25]);
  bounds = minMax(this.sorted);
  items = [
    ['Fib(8)', fib(8).join(', ')],
    ['Prime(29)', isPrime(29)],
    ['Palindrome(racecar)', isPalindrome('racecar')],
    ['Factorial(6)', factorial(6)],
    ['Bin2Dec(101010)', binToDec('101010')],
    ['GCD(84,30)', gcd(84, 30)],
    ['Guess(30)', guessCheck(this.ans, 30)],
    ['20C->F / 68F->C', `${cToF(20)} / ${fToC(68)}`],
    ['Parity(42)', evenOrOdd(this.ans)],
    ['Calc(6*7)', calc('*', 6, 7)],
    ['Freq(4)', charFreq('syntax42')['4']]
  ];

  <template>
    <section class="syntax42">
      <h2>Syntax42: {{this.ans}} (min {{this.bounds.min}}, max {{this.bounds.max}})</h2>
      <ul>
        {{#each this.items as |row|}}
          <li>{{row.[0]}}: {{row.[1]}}</li>
        {{/each}}
      </ul>
    </section>
  </template>
}
