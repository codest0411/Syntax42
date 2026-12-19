meta:
  id: syntax42_packet
  title: Syntax42 Telemetry Frame
  endian: le
seq:
  - id: factor_a
    type: u1
  - id: factor_b
    type: u1
  - id: fib_count
    type: u1
  - id: prime_candidate
    type: u2
  - id: fact_n
    type: u1
  - id: gcd_a
    type: u2
  - id: gcd_b
    type: u2
  - id: target_guess
    type: u1
  - id: user_guess
    type: u1
  - id: celsius_x10
    type: s2
  - id: word_len
    type: u1
  - id: word
    type: str
    size: word_len
    encoding: UTF-8
  - id: scores
    type: u2
    repeat: expr
    repeat-expr: 5
instances:
  product:
    value: factor_a * factor_b
  is_even:
    value: (product % 2) == 0
  parity_label:
    value: 'is_even ? "even" : "odd"'
  fahrenheit_x10:
    value: (celsius_x10 * 9) / 5 + 320
  guess_hint:
    value: 'user_guess < target_guess ? "higher" : (user_guess > target_guess ? "lower" : "correct")'
  first_last_diff:
    value: scores.last - scores.first
types:
  challenge_tag:
    seq:
      - id: id
        type: u1
      - id: passed
        type: u1
