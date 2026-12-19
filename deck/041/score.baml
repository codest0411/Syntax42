enum GuessHint {
  Higher @description("Guess is below target")
  Lower @description("Guess is above target")
  Correct @description("Guess matches target")
}

enum Parity {
  Even
  Odd
}

class CharFrequency {
  character string
  count int
}

class Bounds {
  min_value int
  max_value int
}

class Syntax42Report {
  answer_42 int @description("Product of 6 * 7")
  fibonacci_seq int[]
  is_prime bool
  is_palindrome bool
  factorial int
  reversed_text string
  binary_decimal int
  sorted_numbers int[]
  gcd_value int
  guess_hint GuessHint
  bounds Bounds
  char_frequencies CharFrequency[]
  fahrenheit float
  parity Parity
  calc_result float
}

client<llm> Syntax42Model {
  provider openai
  options {
    model "gpt-4o-mini"
    temperature 0
  }
}

function SolveSyntax42(
  fib_n: int,
  prime_candidate: int,
  word: string,
  fact_n: int,
  bits: string,
  numbers: int[],
  guess: int,
  target: int,
  celsius: float,
  expr: string
) -> Syntax42Report {
  client Syntax42Model
  prompt #"
    Compute every Syntax42 challenge result deterministically:
    - 6 * 7
    - Fibonacci sequence of length {{ fib_n }}
    - Primality of {{ prime_candidate }}
    - Palindrome check and reversal of "{{ word }}"
    - Factorial of {{ fact_n }}
    - Binary "{{ bits }}" to decimal
    - Sorted {{ numbers }} plus min/max bounds
    - GCD of {{ guess }} and {{ target }}, and guess hint for {{ guess }} vs {{ target }}
    - Character frequencies of "{{ word }}"
    - Convert {{ celsius }} C to Fahrenheit
    - Parity of 42 and evaluate {{ expr }}
    {{ ctx.output_format }}
  "#
}

test Syntax42Smoke {
  functions [SolveSyntax42]
  args {
    fib_n 8
    prime_candidate 17
    word "racecar"
    fact_n 6
    bits "101010"
    numbers [42, 7, 19, 3, 25]
    guess 30
    target 42
    celsius 25.0
    expr "6 * 7"
  }
}
