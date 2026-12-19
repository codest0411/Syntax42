(import math)

(defn answer [] (* 6 7))

(defn fibonacci [n]
  (setv seq [] a 0 b 1)
  (for [_ (range n)]
    (.append seq a)
    (setv #(a b) #(b (+ a b))))
  seq)

(defn prime? [n]
  (and (>= n 2) (all (lfor d (range 2 (+ (math.isqrt n) 1)) (!= (% n d) 0)))))

(defn reverse-str [s] (cut s None None -1))
(defn palindrome? [s] (= s (reverse-str s)))
(defn factorial [n] (math.prod (range 1 (+ n 1))))
(defn bin->dec [bits] (int bits 2))
(defn sort-nums [xs] (sorted xs))
(defn gcd [a b] (if (= b 0) a (gcd b (% a b))))

(defn guess-check [secret guess]
  (cond (< guess secret) "higher"
        (> guess secret) "lower"
        True "correct"))

(defn min-max [xs] #((min xs) (max xs)))

(defn char-freq [s]
  (setv counts {})
  (for [ch s] (assoc counts ch (+ (.get counts ch 0) 1)))
  counts)

(defn c->f [c] (+ (* c (/ 9 5)) 32))
(defn f->c [f] (* (- f 32) (/ 5 9)))
(defn even-or-odd [n] (if (= (% n 2) 0) "even" "odd"))

(defn calc [op a b]
  (match op
    "+" (+ a b)
    "-" (- a b)
    "*" (* a b)
    "/" (if (!= b 0) (/ a b) None)))

(when (= __name__ "__main__")
  (setv nums (sort-nums [42 7 19 3 25]))
  (print (answer) (fibonacci 8) (prime? 29) (palindrome? "racecar")
         (factorial 6) (reverse-str "Syntax42") (bin->dec "101010")
         nums (gcd 84 30) (guess-check 42 30) (min-max nums)
         (char-freq "syntax42") (c->f 20) (f->c 68) (even-or-odd 42) (calc "*" 6 7)))
