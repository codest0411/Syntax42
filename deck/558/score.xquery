xquery version "3.1";

declare namespace s42 = "urn:syntax42";

declare function s42:score() as xs:integer { 6 * 7 };

declare function s42:fibonacci($n as xs:integer) as xs:integer* {
  if ($n <= 0) then ()
  else if ($n = 1) then 0
  else
    fold-left(2 to $n - 1, (0, 1), function($acc, $i) {
      ($acc, $acc[last() - 1] + $acc[last()])
    })
};

declare function s42:is-prime($n as xs:integer) as xs:boolean {
  $n >= 2 and empty((2 to xs:integer(math:sqrt($n)))[$n mod . = 0])
};

declare function s42:reverse-str($s as xs:string) as xs:string {
  codepoints-to-string(reverse(string-to-codepoints($s)))
};

declare function s42:is-palindrome($s as xs:string) as xs:boolean {
  lower-case($s) = lower-case(s42:reverse-str($s))
};

declare function s42:factorial($n as xs:integer) as xs:integer {
  if ($n <= 1) then 1 else $n * s42:factorial($n - 1)
};

declare function s42:bin-to-dec($bits as xs:string) as xs:integer {
  fold-left(string-to-codepoints($bits), 0, function($acc, $cp) {
    $acc * 2 + ($cp - 48)
  })
};

declare function s42:sort-nums($nums as xs:integer*) as xs:integer* {
  for $x in $nums order by $x return $x
};

declare function s42:gcd($a as xs:integer, $b as xs:integer) as xs:integer {
  if ($b = 0) then abs($a) else s42:gcd($b, $a mod $b)
};

declare function s42:guess-check($secret as xs:integer, $guess as xs:integer) as xs:string {
  if ($guess < $secret) then "higher"
  else if ($guess > $secret) then "lower"
  else "correct"
};

declare function s42:min-max($nums as xs:integer*) as map(xs:string, xs:integer) {
  map { "min": min($nums), "max": max($nums) }
};

declare function s42:char-freq($s as xs:string) as element(char)* {
  for $ch in distinct-values(for $cp in string-to-codepoints($s) return codepoints-to-string($cp))
  let $count := count(for $cp in string-to-codepoints($s) where codepoints-to-string($cp) = $ch return 1)
  return <char value="{$ch}" count="{$count}"/>
};

declare function s42:c-to-f($c as xs:double) as xs:double { $c * 9 div 5 + 32 };
declare function s42:f-to-c($f as xs:double) as xs:double { ($f - 32) * 5 div 9 };
declare function s42:even-or-odd($n as xs:integer) as xs:string {
  if ($n mod 2 = 0) then "even" else "odd"
};

declare function s42:calc($a as xs:double, $b as xs:double, $op as xs:string) as xs:double {
  switch ($op)
    case "+" return $a + $b
    case "-" return $a - $b
    case "*" return $a * $b
    case "/" return if ($b != 0) then $a div $b else 0
    default return 0
};

<syntax42 score="{s42:score()}" prime29="{s42:is-prime(29)}" palindrome="{s42:is-palindrome('radar')}"
          fact5="{s42:factorial(5)}" bin="{s42:bin-to-dec('101010')}" gcd="{s42:gcd(42, 30)}"
          guess="{s42:guess-check(42, 30)}" c2f="{s42:c-to-f(100)}" parity="{s42:even-or-odd(42)}"
          calc="{s42:calc(6, 7, '*')}">
  <fib>{string-join(for $x in s42:fibonacci(7) return string($x), ',')}</fib>
  <sorted>{string-join(for $x in s42:sort-nums((5, 1, 4, 2)) return string($x), ',')}</sorted>
  <freq>{s42:char-freq("syntax")}</freq>
</syntax42>
