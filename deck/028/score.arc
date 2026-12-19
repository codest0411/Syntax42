(def answer42 ()
  (* 6 7))

(def fibonacci (n)
  (let (a 0 b 1 out nil)
    (repeat n
      (= out (cons a out))
      (let nxt (+ a b)
        (= a b)
        (= b nxt)))
    (rev out)))

(def prime? (n)
  (if (< n 2)
      nil
      (let d 2
        (while (and (<= (* d d) n) (isnt (mod n d) 0))
          (++ d))
        (> (* d d) n))))

(def rev-str (s)
  (coerce (rev (coerce s 'cons)) 'string))

(def palindrome? (s)
  (let low (downcase s)
    (is low (rev-str low))))

(def factorial (n)
  (let acc 1
    (for i 2 n
      (= acc (* acc i)))
    acc))

(def bin-to-dec (bits)
  (let val 0
    (each ch (coerce bits 'cons)
      (= val (+ (* val 2) (if (is ch #\1) 1 0))))
    val))

(def sort-nums (xs)
  (sort < xs))

(def gcd (a b)
  (if (is b 0) a (gcd b (mod a b))))

(def guess-check (guess target)
  (if (< guess target) "higher"
      (> guess target) "lower"
      "correct"))

(def min-max (xs)
  (list (apply min xs) (apply max xs)))

(def char-freq (s)
  (let tbl (table)
    (each ch (coerce s 'cons)
      (++ (tbl ch 0)))
    tbl))

(def c-to-f (c)
  (+ (* c (/ 9.0 5.0)) 32.0))

(def even-or-odd (n)
  (if (even n) "even" "odd"))

(def calc (a b op)
  (case op
    #\+ (+ a b)
    #\- (- a b)
    #\* (* a b)
    #\/ (if (isnt b 0) (/ a b) (err "div by zero"))
    (err "unknown op")))

(prn (answer42) " " (fibonacci 8) " " (prime? 17) " " (factorial 6) " " (bin-to-dec "101010"))
