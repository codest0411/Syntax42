// Syntax42 - JavaScript

function multiply(a, b) {
  return a * b;
}

function fibonacci(n) {
  const out = [];
  let a = 0, b = 1;
  for (let i = 0; i < n; i++) {
    out.push(a);
    [a, b] = [b, a + b];
  }
  return out;
}

function isPrime(n) {
  if (n < 2) return false;
  for (let d = 2; d * d <= n; d++) {
    if (n % d === 0) return false;
  }
  return true;
}

function reverseString(s) {
  return [...s].reverse().join("");
}

function isPalindrome(s) {
  const lower = s.toLowerCase();
  return lower === reverseString(lower);
}

function factorial(n) {
  let res = 1;
  for (let i = 2; i <= n; i++) res *= i;
  return res;
}

function binToDec(bits) {
  let acc = 0;
  for (const ch of bits) {
    acc = acc * 2 + (ch === "1" ? 1 : 0);
  }
  return acc;
}

function sortNums(xs) {
  const arr = [...xs];
  for (let i = 1; i < arr.length; i++) {
    const key = arr[i];
    let j = i - 1;
    while (j >= 0 && arr[j] > key) {
      arr[j + 1] = arr[j];
      j--;
    }
    arr[j + 1] = key;
  }
  return arr;
}

function gcd(a, b) {
  while (b !== 0) {
    [a, b] = [b, a % b];
  }
  return a;
}

function guessCheck(target, guess) {
  if (guess < target) return "higher";
  if (guess > target) return "lower";
  return "correct";
}

function minMax(xs) {
  return [Math.min(...xs), Math.max(...xs)];
}

function charFreq(s) {
  const counts = {};
  for (const ch of s) {
    counts[ch] = (counts[ch] ?? 0) + 1;
  }
  return counts;
}

const cToF = (c) => (c * 9) / 5 + 32;
const fToC = (f) => ((f - 32) * 5) / 9;
const evenOrOdd = (n) => (n % 2 === 0 ? "even" : "odd");

function calc(a, op, b) {
  switch (op) {
    case "+": return a + b;
    case "-": return a - b;
    case "*": return a * b;
    case "/": return b === 0 ? NaN : a / b;
    default: throw new Error(`Unsupported operator: ${op}`);
  }
}

console.log({
  mul: multiply(6, 7),
  fib: fibonacci(7),
  prime17: isPrime(17),
  palin: isPalindrome("racecar"),
  fact6: factorial(6),
  rev: reverseString("syntax"),
  bin: binToDec("101010"),
  sorted: sortNums([5, 1, 4, 2, 8]),
  gcd: gcd(42, 18),
  guess: guessCheck(42, 30),
  minMax: minMax([9, 2, 7, 4]),
  freq: charFreq("banana"),
  temp: [cToF(100), fToC(212)],
  parity: evenOrOdd(42),
  calc: calc(6, "*", 7),
});
