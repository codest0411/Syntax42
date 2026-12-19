(defmodule score
  (export all))

(defun multiply (a b) (* a b))

(defun fibonacci (n)
  (fib-loop n 0 1 '()))

(defun fib-loop (rem a b acc)
  (if (=< rem 0)
    (lists:reverse acc)
    (fib-loop (- rem 1) b (+ a b) (cons a acc))))

(defun prime? (n)
  (cond
    ((< n 2) 'false)
    ('true (prime-loop n 2))))

(defun prime-loop (n d)
  (cond
    ((> (* d d) n) 'true)
    ((=:= (rem n d) 0) 'false)
    ('true (prime-loop n (+ d 1)))))

(defun rev-str (s) (lists:reverse s))

(defun palindrome? (s)
  (let ((lower (string:lowercase s)))
    (=:= lower (lists:reverse lower))))

(defun factorial (n)
  (if (=< n 1) 1 (* n (factorial (- n 1)))))

(defun bin-to-dec (bits)
  (lists:foldl (lambda (ch acc) (+ (* acc 2) (- ch #\0))) 0 bits))

(defun sort-nums (xs) (lists:sort xs))

(defun gcd (a b)
  (if (=:= b 0) a (gcd b (rem a b))))

(defun guess-check (target guess)
  (cond
    ((< guess target) 'higher)
    ((> guess target) 'lower)
    ('true 'correct)))

(defun min-max (xs)
  (tuple (lists:min xs) (lists:max xs)))

(defun char-freq (s)
  (lists:foldl
    (lambda (ch m)
      (maps:update_with ch (lambda (v) (+ v 1)) 1 m))
    #m()
    s))

(defun c-to-f (c) (+ (/ (* c 9) 5) 32))
(defun f-to-c (f) (/ (* (- f 32) 5) 9))
(defun even-or-odd (n) (if (=:= (rem n 2) 0) 'even 'odd))

(defun calc (a op b)
  (case op
    ("+" (+ a b))
    ("-" (- a b))
    ("*" (* a b))
    ("/" (if (=:= b 0) 'undefined (/ a b)))))

(defun run ()
  (io:format "mul=~p fib=~p prime=~p palin=~p~n"
    (list (multiply 6 7) (fibonacci 7) (prime? 17) (palindrome? "racecar")))
  (io:format "fact=~p rev=~s bin=~p sort=~p~n"
    (list (factorial 6) (rev-str "syntax") (bin-to-dec "101010") (sort-nums '(5 1 4 2 8))))
  (io:format "gcd=~p guess=~p minmax=~p freq=~p~n"
    (list (gcd 42 18) (guess-check 42 30) (min-max '(9 2 7 4)) (char-freq "banana")))
  (io:format "temp=~p/~p parity=~p calc=~p~n"
    (list (c-to-f 100) (f-to-c 212) (even-or-odd 42) (calc 6 "*" 7))))
