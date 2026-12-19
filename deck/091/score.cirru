ns syntax42.core

defn answer ()
  * 6 7

defn fib (n)
  if (<= n 1) n
    + (fib (- n 1)) (fib (- n 2))

defn is-prime? (n)
  if (< n 2) false
    let
        check $ fn (d)
          if (> (* d d) n) true
            if (= 0 (mod n d)) false
              recur (+ d 1)
      check 2

defn palindrome? (s)
  = s (reverse-str s)

defn factorial (n)
  if (<= n 1) 1
    * n (factorial (- n 1))

defn bin->dec (bits)
  foldl bits 0
    fn (acc ch)
      + (* acc 2) (if (= ch "|1") 1 0)

defn gcd (a b)
  if (= b 0) a
    recur b (mod a b)

defn guess-check (target g)
  cond
    (< g target) "|higher"
    (> g target) "|lower"
    true "|correct"

defn min-max (xs)
  []
    foldl xs (first xs) min
    foldl xs (first xs) max

defn c->f (c)
  + (* c (/ 9 5)) 32

defn f->c (f)
  * (- f 32) (/ 5 9)

defn even-odd (n)
  if (= 0 (mod n 2)) "|even" "|odd"

defn calc (op a b)
  case op
    "|+" (+ a b)
    "|-" (- a b)
    "|*" (* a b)
    "|/" (if (= b 0) 0 (/ a b))

defn main! ()
  println "|Answer:" (answer)
  println "|Fib(10):" (fib 10)
  println "|Prime(29):" (is-prime? 29)
  println "|Fact(6):" (factorial 6)
  println "|Bin(101010):" (bin->dec "|101010")
  println "|GCD(84,30):" (gcd 84 30)
  println "|Guess:" (guess-check 42 42)
  println "|Calc:" (calc "|*" 6 7)
