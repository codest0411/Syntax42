; Syntax42 in MeTTa (Hyperon Atomese)
(: answer (-> Number))
(= (answer) (* 6 7))

(: fib (-> Number Number))
(= (fib $n)
   (if (< $n 2) $n (+ (fib (- $n 1)) (fib (- $n 2)))))

(: has-divisor (-> Number Number Bool))
(= (has-divisor $n $d)
   (if (> (* $d $d) $n) False
       (if (== (% $n $d) 0) True (has-divisor $n (+ $d 1)))))

(: is-prime (-> Number Bool))
(= (is-prime $n)
   (if (< $n 2) False (not (has-divisor $n 2))))

(: factorial (-> Number Number))
(= (factorial $n)
   (if (<= $n 1) 1 (* $n (factorial (- $n 1)))))

(: gcd (-> Number Number Number))
(= (gcd $a $b)
   (if (== $b 0) $a (gcd $b (% $a $b))))

(: guess-check (-> Number Number String))
(= (guess-check $secret $guess)
   (if (< $guess $secret) "higher"
       (if (> $guess $secret) "lower" "correct")))

(: c-to-f (-> Number Number))
(= (c-to-f $c) (+ (/ (* $c 9) 5) 32))

(: f-to-c (-> Number Number))
(= (f-to-c $f) (/ (* (- $f 32) 5) 9))

(: is-even (-> Number Bool))
(= (is-even $n) (== (% $n 2) 0))

(: calc (-> Number Number String Number))
(= (calc $a $b +) (+ $a $b))
(= (calc $a $b -) (- $a $b))
(= (calc $a $b *) (* $a $b))
(= (calc $a $b /) (/ $a $b))

!(answer)
!(fib 10)
!(is-prime 17)
!(factorial 6)
!(gcd 84 30)
!(guess-check 42 40)
!(c-to-f 25)
!(is-even 42)
!(calc 6 7 *)
