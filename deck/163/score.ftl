-app-name = Syntax42

challenge-answer = 6 * 7 equals { $answer }.
    .hint = The universal constant

challenge-fibonacci = Fibonacci ({ $count } terms): { $sequence }

challenge-prime = { $num } is { $isPrime ->
    [true] prime
   *[false] composite
}.

challenge-palindrome = "{ $text }" is { $match ->
    [true] a palindrome
   *[false] not a palindrome
}.

challenge-factorial = { $n }! = { $result }

challenge-reverse = Reversed "{ $input }" -> "{ $output }"

challenge-bin-to-dec = Binary { $bits } in decimal is { $value }.

challenge-sort = Sorted numbers: { $sorted }

challenge-gcd = gcd({ $a }, { $b }) = { $result }

challenge-guess = Guess { $guess }: { $status ->
    [higher] Go higher
    [lower] Go lower
   *[correct] Correct! You found { $secret }
}.

challenge-min-max = Range min={ $min }, max={ $max }

challenge-char-freq = Frequency of '{ $char }': { $count ->
    [one] { $count } occurrence
   *[other] { $count } occurrences
}

challenge-temperature = { $celsius } C = { $fahrenheit } F

challenge-parity = { $value } is { $parity ->
    [even] an even number
   *[odd] an odd number
}.

challenge-calculator = { $a } { $op } { $b } = { $result }
