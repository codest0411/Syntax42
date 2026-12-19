{
  function fib(n) {
    let a = 0, b = 1;
    for (let i = 0; i < n; i++) { const t = a + b; a = b; b = t; }
    return a;
  }
  function isPrime(n) {
    if (n < 2) return false;
    for (let d = 2; d * d <= n; d++) if (n % d === 0) return false;
    return true;
  }
  function factorial(n) { return n <= 1 ? 1 : n * factorial(n - 1); }
  function gcd(a, b) { return b === 0 ? a : gcd(b, a % b); }
  function guessCheck(g, t) { return g < t ? "higher" : g > t ? "lower" : "correct"; }
  function charFreq(s) {
    const m = {};
    for (const c of s) m[c] = (m[c] || 0) + 1;
    return m;
  }
  function cToF(c) { return c * 9 / 5 + 32; }
  function evenOrOdd(n) { return n % 2 === 0 ? "even" : "odd"; }
}

start
  = _ cmd:command _ { return cmd; }

command
  = "score"     { return 6 * 7; }
  / "fib" _ n:int { return fib(n); }
  / "prime" _ n:int { return isPrime(n); }
  / "pal" _ s:word  { return s === s.split("").reverse().join(""); }
  / "fact" _ n:int  { return factorial(n); }
  / "rev" _ s:word  { return s.split("").reverse().join(""); }
  / "bin" _ b:bits  { return b; }
  / "sort" _ xs:list { return xs.slice().sort((a, b) => a - b); }
  / "gcd" _ a:int _ b:int { return gcd(a, b); }
  / "guess" _ g:int _ t:int { return guessCheck(g, t); }
  / "minmax" _ xs:list { return { min: Math.min(...xs), max: Math.max(...xs) }; }
  / "freq" _ s:word { return charFreq(s); }
  / "c2f" _ c:int   { return cToF(c); }
  / "parity" _ n:int { return evenOrOdd(n); }
  / expr

expr
  = head:term tail:(_ ("+" / "-") _ term)* {
      return tail.reduce((acc, el) => el[1] === "+" ? acc + el[3] : acc - el[3], head);
    }

term
  = head:factor tail:(_ ("*" / "/") _ factor)* {
      return tail.reduce((acc, el) => el[1] === "*" ? acc * el[3] : acc / el[3], head);
    }

factor = "(" _ e:expr _ ")" { return e; } / int
list   = h:int t:("," _ int)* { return [h, ...t.map(x => x[2])]; }
bits   = b:$[01]+ { return parseInt(b, 2); }
int    = d:$[0-9]+ { return parseInt(d, 10); }
word   = $[a-zA-Z0-9]+
_      = [ \t\r\n]*
