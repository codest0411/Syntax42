; Syntax42 in NewLisp
(define (answer) (* 6 7))

(define (fib n)
  (let ((a 0) (b 1) (t 0))
    (dotimes (i n) (setq t (+ a b) a b b t))
    a))

(define (prime? n)
  (if (< n 2) nil
    (let ((ok true) (d 2))
      (while (and ok (<= (* d d) n))
        (if (= (% n d) 0) (setq ok nil))
        (inc d))
      ok)))

(define (reverse-str s) (join (reverse (explode s))))
(define (palindrome? s) (= s (reverse-str s)))

(define (factorial n)
  (let ((r 1))
    (for (i 2 n) (setq r (* r i)))
    r))

(define (bin-to-dec bits) (int bits 0 2))
(define (sort-list xs) (sort (copy xs)))

(define (gcd-val a b)
  (let ((x (abs a)) (y (abs b)) (t 0))
    (while (!= y 0) (setq t (% x y) x y y t))
    x))

(define (guess-check secret guess)
  (cond ((< guess secret) "higher")
        ((> guess secret) "lower")
        (true "correct")))

(define (min-max xs) (list (apply min xs) (apply max xs)))

(define (char-freq s)
  (let ((counts '()))
    (dolist (c (explode s))
      (let ((pair (assoc c counts)))
        (if pair (setf (counts (find pair counts) 1) (+ (pair 1) 1))
                 (push (list c 1) counts -1))))
    counts))

(define (c-to-f c) (add (div (mul c 9) 5) 32))
(define (f-to-c f) (div (mul (sub f 32) 5) 9))
(define (even-num? n) (= (% n 2) 0))

(define (calc a b op)
  (case op
    ("+" (add a b)) ("-" (sub a b)) ("*" (mul a b))
    ("/" (if (!= b 0) (div a b) nil))))

(set 'nums '(9 3 7 1 5))
(println (answer) " " (fib 10) " " (prime? 17) " " (palindrome? "radar") " " (factorial 6))
(println (reverse-str "newLISP") " " (bin-to-dec "101010") " " (sort-list nums) " " (gcd-val 84 30))
(println (guess-check 42 40) " " (min-max nums) " " (char-freq "newlisp") " " (c-to-f 25) " " (even-num? 42) " " (calc 6 7 "*"))
(exit)
