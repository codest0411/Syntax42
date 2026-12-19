; Syntax42 in NetLogo
globals [answer]
turtles-own [energy]

to setup
  clear-all
  set answer 6 * 7
  crt 5 [ set energy random 100 ]
  reset-ticks
end

to go
  ask turtles [ fd 1 ]
  tick
end

to-report fib [n]
  let a 0
  let b 1
  repeat n [
    let t a + b
    set a b
    set b t
  ]
  report a
end

to-report is-prime? [n]
  if n < 2 [ report false ]
  let d 2
  while [d * d <= n] [
    if n mod d = 0 [ report false ]
    set d d + 1
  ]
  report true
end

to-report reverse-str [s]
  let out ""
  let i (length s) - 1
  while [i >= 0] [
    set out (word out (item i s))
    set i i - 1
  ]
  report out
end

to-report is-palindrome? [s] report s = reverse-str s end

to-report factorial [n]
  let r 1
  foreach (range 2 (n + 1)) [ i -> set r r * i ]
  report r
end

to-report bin-to-dec [bits]
  let acc 0
  foreach (range 0 (length bits)) [ i ->
    set acc acc * 2 + (ifelse-value (item i bits = "1") [1] [0])
  ]
  report acc
end

to-report gcd-val [a0 b0]
  let a abs a0
  let b abs b0
  while [b != 0] [ let t a mod b set a b set b t ]
  report a
end

to-report guess-check [secret guess]
  if guess < secret [ report "higher" ]
  if guess > secret [ report "lower" ]
  report "correct"
end

to-report min-max [xs] report (list (min xs) (max xs)) end
to-report c-to-f [c] report c * 9 / 5 + 32 end
to-report f-to-c [f] report (f - 32) * 5 / 9 end
to-report even-num? [n] report (n mod 2) = 0 end

to-report calc [a b op]
  if op = "+" [ report a + b ]
  if op = "-" [ report a - b ]
  if op = "*" [ report a * b ]
  if op = "/" and b != 0 [ report a / b ]
  report 0
end
