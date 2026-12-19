(set-logic ALL)

(define-fun score () Int (* 6 7))

(define-fun-rec fib ((n Int)) Int
  (ite (<= n 0) 0 (ite (= n 1) 1 (+ (fib (- n 1)) (fib (- n 2))))))

(define-fun-rec has-divisor ((n Int) (d Int)) Bool
  (ite (> (* d d) n) false
    (ite (= (mod n d) 0) true (has-divisor n (+ d 1)))))

(define-fun is-prime ((n Int)) Bool
  (and (>= n 2) (not (has-divisor n 2))))

(define-fun-rec fact ((n Int)) Int
  (ite (<= n 1) 1 (* n (fact (- n 1)))))

(define-fun-rec gcd ((a Int) (b Int)) Int
  (ite (= b 0) a (gcd b (mod a b))))

(define-fun guess-check ((guess Int) (secret Int)) String
  (ite (< guess secret) "higher" (ite (> guess secret) "lower" "correct")))

(define-fun min2 ((a Int) (b Int)) Int (ite (<= a b) a b))
(define-fun max2 ((a Int) (b Int)) Int (ite (>= a b) a b))
(define-fun c-to-f ((c Real)) Real (+ (/ (* c 9.0) 5.0) 32.0))
(define-fun f-to-c ((f Real)) Real (/ (* (- f 32.0) 5.0) 9.0))
(define-fun is-even ((n Int)) Bool (= (mod n 2) 0))

(define-fun calc ((a Real) (op String) (b Real)) Real
  (ite (= op "+") (+ a b)
    (ite (= op "-") (- a b)
      (ite (= op "*") (* a b)
        (ite (and (= op "/") (not (= b 0.0))) (/ a b) 0.0)))))

(declare-const x Int)
(assert (= x score))
(assert (= (fib 7) 13))
(assert (is-prime 29))
(assert (= (fact 6) 720))
(assert (= (gcd 42 30) 6))
(assert (= (guess-check 35 x) "higher"))
(assert (= (min2 5 1) 1))
(assert (= (max2 5 9) 9))
(assert (= (c-to-f 100.0) 212.0))
(assert (is-even x))
(assert (= (calc 84.0 "/" 2.0) 42.0))

(check-sat)
(get-value (x))
