(local answer (* 6 7))

(fn fibonacci [n]
  (let [seq []]
    (var (a b) (values 0 1))
    (for [_ 1 n]
      (table.insert seq a)
      (set (a b) (values b (+ a b))))
    seq))

(fn prime? [n]
  (if (< n 2) false
      (do
        (var ok true)
        (for [d 2 (math.floor (math.sqrt n)) &until (not ok)]
          (when (= (% n d) 0) (set ok false)))
        ok)))

(fn reverse-str [s]
  (string.reverse s))

(fn palindrome? [s]
  (= s (reverse-str s)))

(fn factorial [n]
  (accumulate [acc 1 i 2 n] (* acc i)))

(fn bin->dec [bits]
  (var acc 0)
  (for [i 1 (# bits)]
    (set acc (+ (* acc 2) (if (= (bits:sub i i) "1") 1 0))))
  acc)

(fn sort-nums [xs]
  (let [copy [(table.unpack xs)]]
    (table.sort copy)
    copy))

(fn gcd [a b]
  (if (= b 0) a (gcd b (% a b))))

(fn guess-check [secret guess]
  (if (< guess secret) "higher"
      (> guess secret) "lower"
      "correct"))

(fn min-max [xs]
  (accumulate [(lo hi) (values (. xs 1) (. xs 1)) _ v (ipairs xs)]
    (values (math.min lo v) (math.max hi v))))

(fn char-freq [s]
  (let [freq {}]
    (for [i 1 (# s)]
      (let [ch (s:sub i i)]
        (tset freq ch (+ (or (. freq ch) 0) 1))))
    freq))

(fn c->f [c] (+ (* c (/ 9 5)) 32))
(fn f->c [f] (* (- f 32) (/ 5 9)))
(fn even-or-odd [n] (if (= (% n 2) 0) "even" "odd"))

(fn calc [op a b]
  (match op
    "+" (+ a b)
    "-" (- a b)
    "*" (* a b)
    "/" (/ a b)))

(print answer (bin->dec "101010") (even-or-odd answer))
