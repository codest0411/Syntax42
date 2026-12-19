#lang racket

(define (fib n)
  (for/fold ([a 0] [b 1] #:result a) ([_ (in-range n)])
    (values b (+ a b))))

(define (prime? n)
  (and (>= n 2)
       (for/and ([d (in-range 2 (add1 (exact-floor (sqrt n))))])
         (not (zero? (remainder n d))))))

(define (reverse-str s) (list->string (reverse (string->list s))))
(define (palindrome? s) (string=? s (reverse-str s)))
(define (factorial n) (for/product ([i (in-range 1 (add1 n))]) i))
(define (bin->dec b) (string->number b 2))
(define (sort-nums xs) (sort xs <))
(define (gcd-euclid a b) (if (zero? b) a (gcd-euclid b (remainder a b))))

(define (guess-check g target)
  (cond [(< g target) "higher"] [(> g target) "lower"] [else "correct"]))

(define (min-max xs) (values (apply min xs) (apply max xs)))

(define (char-freq s)
  (for/fold ([h (hash)]) ([ch (in-string s)])
    (hash-update h ch add1 0)))

(define (c->f c) (+ (* c 9/5) 32))
(define (f->c f) (* (- f 32) 5/9))
(define (even-or-odd n) (if (even? n) "even" "odd"))

(define (calc a b op)
  (match op ["+" (+ a b)] ["-" (- a b)] ["*" (* a b)] ["/" (/ a b)]))

(define nums '(9 2 7 4 1))
(define-values (lo hi) (min-max nums))
(printf "score=~a fib=~a prime=~a pal=~a fact=~a\n"
        (* 6 7) (fib 10) (prime? 29) (palindrome? "radar") (factorial 6))
(printf "rev=~a bin=~a sorted=~a gcd=~a guess=~a\n"
        (reverse-str "racket") (bin->dec "101010") (sort-nums nums) (gcd-euclid 48 18) (guess-check 40 42))
(printf "min=~a max=~a freq=~a c2f=~a f2c=~a parity=~a calc=~a\n"
        lo hi (char-freq "syntax42") (c->f 100) (f->c 212) (even-or-odd 42) (calc 21 2 "*"))
