; Syntax42 in Nu
(function answer () (* 6 7))

(function fib (n)
  (set a 0) (set b 1) (set i 0)
  (while (< i n)
    (set t (+ a b)) (set a b) (set b t) (set i (+ i 1)))
  a)

(function prime? (n)
  (if (< n 2) (then NO)
    (else
      (set ok YES) (set d 2)
      (while (and ok (<= (* d d) n))
        (if (== (% n d) 0) (then (set ok NO)))
        (set d (+ d 1)))
      ok)))

(function reverse-str (s)
  (set out "") (set i (- (s length) 1))
  (while (>= i 0)
    (set out (+ out (s substringWithRange:(list i 1))))
    (set i (- i 1)))
  out)

(function palindrome? (s) (== s (reverse-str s)))

(function factorial (n)
  (set r 1) (set i 2)
  (while (<= i n) (set r (* r i)) (set i (+ i 1)))
  r)

(function bin-to-dec (bits)
  (set acc 0) (set i 0)
  (while (< i (bits length))
    (set ch (bits characterAtIndex:i))
    (set acc (+ (* acc 2) (if (== ch '1') (then 1) (else 0))))
    (set i (+ i 1)))
  acc)

(function sort-nums (arr)
  ((arr sortedArrayUsingSelector:"compare:") array))

(function gcd (a0 b0)
  (set a (if (< a0 0) (then (- 0 a0)) (else a0)))
  (set b (if (< b0 0) (then (- 0 b0)) (else b0)))
  (while (!= b 0) (set t (% a b)) (set a b) (set b t))
  a)

(function guess-check (secret guess)
  (cond ((< guess secret) "higher") ((> guess secret) "lower") (else "correct")))

(function min-max (arr)
  (set s (sort-nums arr))
  (list (s objectAtIndex:0) (s lastObject)))

(function char-freq (s)
  (set dict (NSMutableDictionary dictionary))
  (set i 0)
  (while (< i (s length))
    (set ch (s substringWithRange:(list i 1)))
    (set cur (dict objectForKey:ch))
    (dict setObject:(+ (if cur (then cur) (else 0)) 1) forKey:ch)
    (set i (+ i 1)))
  dict)

(function c-to-f (c) (+ (/ (* c 9.0) 5.0) 32.0))
(function f-to-c (f) (/ (* (- f 32.0) 5.0) 9.0))
(function even-num? (n) (== (% n 2) 0))

(function calc (a b op)
  (case op
    ("+" (+ a b)) ("-" (- a b)) ("*" (* a b))
    ("/" (if (!= b 0) (then (/ a b)) (else nil)))))

(set nums (array 9 3 7 1 5))
(puts "#{(answer)} #{(fib 10)} #{(prime? 17)} #{(palindrome? \"radar\")} #{(factorial 6)}")
(puts "#{(reverse-str \"Nu\")} #{(bin-to-dec \"101010\")} #{(sort-nums nums)} #{(gcd 84 30)}")
(puts "#{(guess-check 42 40)} #{(min-max nums)} #{(char-freq \"nulang\")} #{(c-to-f 25.0)} #{(even-num? 42)} #{(calc 6 7 \"*\")}")
