jsoniq version "1.0";

declare function local:multiply($a as xs:integer, $b as xs:integer) as xs:integer {
  $a * $b
};

declare function local:fib-step($seq as xs:integer*, $rem as xs:integer) as xs:integer* {
  if ($rem le 0) then $seq
  else
    let $n := count($seq)
    let $next := if ($n eq 0) then 0 else if ($n eq 1) then 1 else $seq[$n] + $seq[$n - 1]
    return local:fib-step(($seq, $next), $rem - 1)
};

declare function local:is-prime($n as xs:integer) as xs:boolean {
  if ($n lt 2) then false()
  else empty(for $d in 2 to xs:integer(math:sqrt($n)) where $n mod $d eq 0 return $d)
};

declare function local:rev-str($s as xs:string) as xs:string {
  codepoints-to-string(reverse(string-to-codepoints($s)))
};

declare function local:is-palindrome($s as xs:string) as xs:boolean {
  lower-case($s) eq local:rev-str(lower-case($s))
};

declare function local:factorial($n as xs:integer) as xs:integer {
  if ($n le 1) then 1 else $n * local:factorial($n - 1)
};

declare function local:bin-to-dec($bits as xs:string) as xs:integer {
  fold-left(string-to-codepoints($bits), 0, function($acc, $cp) { $acc * 2 + ($cp - 48) })
};

declare function local:sort-nums($xs as xs:integer*) as xs:integer* {
  for $x in $xs order by $x ascending return $x
};

declare function local:gcd($a as xs:integer, $b as xs:integer) as xs:integer {
  if ($b eq 0) then $a else local:gcd($b, $a mod $b)
};

declare function local:guess-check($target as xs:integer, $guess as xs:integer) as xs:string {
  if ($guess lt $target) then "higher"
  else if ($guess gt $target) then "lower"
  else "correct"
};

declare function local:min-max($xs as xs:integer*) as object {
  { "min": min($xs), "max": max($xs) }
};

declare function local:char-freq($s as xs:string) as object {
  {|
    let $chars := for $cp in string-to-codepoints($s) return codepoints-to-string($cp)
    for $c in distinct-values($chars)
    return { $c: count($chars[. eq $c]) }
  |}
};

declare function local:c-to-f($c as xs:decimal) as xs:decimal { $c * 9 div 5 + 32 };
declare function local:f-to-c($f as xs:decimal) as xs:decimal { ($f - 32) * 5 div 9 };
declare function local:even-or-odd($n as xs:integer) as xs:string { if ($n mod 2 eq 0) then "even" else "odd" };

declare function local:calc($a as xs:decimal, $op as xs:string, $b as xs:decimal) as xs:decimal? {
  switch ($op)
    case "+" return $a + $b
    case "-" return $a - $b
    case "*" return $a * $b
    case "/" return if ($b eq 0) then () else $a div $b
    default return ()
};

{
  "mul": local:multiply(6, 7),
  "fib": [local:fib-step((), 7)],
  "prime17": local:is-prime(17),
  "palindrome": local:is-palindrome("racecar"),
  "factorial6": local:factorial(6),
  "reverse": local:rev-str("syntax"),
  "binToDec": local:bin-to-dec("101010"),
  "sorted": [local:sort-nums((5, 1, 4, 2, 8))],
  "gcd": local:gcd(42, 18),
  "guess": local:guess-check(42, 30),
  "minMax": local:min-max((9, 2, 7, 4)),
  "charFreq": local:char-freq("banana"),
  "temp": { "cToF": local:c-to-f(100), "fToC": local:f-to-c(212) },
  "parity": local:even-or-odd(42),
  "calc": local:calc(6, "*", 7)
}
