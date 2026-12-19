@builtin "whitespace.ne"
@builtin "number.ne"

@{%
const fib = (n) => { let [a, b] = [0, 1]; for (let i = 0; i < n; i++) [a, b] = [b, a + b]; return a; };
const gcd = (a, b) => (b === 0 ? Math.abs(a) : gcd(b, a % b));
const isPrime = (n) => { if (n < 2) return false; for (let d = 2; d * d <= n; d++) if (n % d === 0) return false; return true; };
%}

main -> _ (expr | command) _ {% d => d[1] %}

command ->
    "fib" __ int       {% d => fib(d[2]) %}
  | "prime" __ int     {% d => isPrime(d[2]) %}
  | "gcd" __ int __ int {% d => gcd(d[2], d[4]) %}
  | "c2f" __ decimal   {% d => d[2] * 9 / 5 + 32 %}
  | "even" __ int      {% d => d[2] % 2 === 0 %}
  | "bin" __ binary    {% d => d[2] %}

expr -> add_sub {% id %}

add_sub ->
    add_sub _ "+" _ mul_div {% d => d[0] + d[4] %}
  | add_sub _ "-" _ mul_div {% d => d[0] - d[4] %}
  | mul_div                 {% id %}

mul_div ->
    mul_div _ "*" _ atom {% d => d[0] * d[4] %}
  | mul_div _ "/" _ atom {% d => d[0] / d[4] %}
  | atom                 {% id %}

atom ->
    "(" _ expr _ ")" {% d => d[2] %}
  | decimal          {% id %}

binary -> "0b" [01]:+ {% d => parseInt(d[1].join(""), 2) %}
