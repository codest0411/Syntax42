(define-constant answer (* u6 u7))

(define-private (fib-step (idx uint) (state { a: uint, b: uint }))
  { a: (get b state), b: (+ (get a state) (get b state)) })

(define-read-only (fib-10)
  (get a (fold fib-step (list u1 u2 u3 u4 u5 u6 u7 u8 u9 u10) { a: u0, b: u1 })))

(define-private (prime-step (d uint) (st { n: uint, ok: bool }))
  (if (or (not (get ok st)) (>= (* d d) (+ (get n st) u1)))
    st
    { n: (get n st), ok: (not (is-eq (mod (get n st) d) u0)) }))

(define-read-only (is-prime (n uint))
  (if (< n u2)
    false
    (get ok (fold prime-step (list u2 u3 u4 u5 u6 u7 u8 u9 u10 u11 u12 u13) { n: n, ok: true }))))

(define-private (rev-step (c (string-ascii 1)) (acc (string-ascii 16)))
  (unwrap-panic (as-max-len? (concat c acc) u16)))

(define-read-only (reverse-str (s (string-ascii 16)))
  (fold rev-step s ""))

(define-read-only (is-palindrome (s (string-ascii 16)))
  (is-eq s (reverse-str s)))

(define-private (mul-step (x uint) (acc uint)) (* x acc))

(define-read-only (factorial-6)
  (fold mul-step (list u2 u3 u4 u5 u6) u1))

(define-private (bin-step (b (string-ascii 1)) (acc uint))
  (+ (* acc u2) (if (is-eq b "1") u1 u0)))

(define-read-only (bin-to-dec (bits (string-ascii 16)))
  (fold bin-step bits u0))

(define-read-only (guess-check (target int) (guess int))
  (if (< guess target) "higher" (if (> guess target) "lower" "correct")))

(define-private (minmax-step (x int) (st { mn: int, mx: int }))
  { mn: (if (< x (get mn st)) x (get mn st)),
    mx: (if (> x (get mx st)) x (get mx st)) })

(define-read-only (min-max (xs (list 8 int)))
  (let ((first (unwrap-panic (element-at? xs u0))))
    (fold minmax-step xs { mn: first, mx: first })))

(define-private (count-step (c (string-ascii 1)) (st { target: (string-ascii 1), n: uint }))
  { target: (get target st),
    n: (+ (get n st) (if (is-eq c (get target st)) u1 u0)) })

(define-read-only (char-count (s (string-ascii 16)) (ch (string-ascii 1)))
  (get n (fold count-step s { target: ch, n: u0 })))

(define-read-only (c-to-f (c int)) (+ (/ (* c 9) 5) 32))
(define-read-only (f-to-c (f int)) (/ (* (- f 32) 5) 9))
(define-read-only (even-or-odd (n uint)) (if (is-eq (mod n u2) u0) "even" "odd"))

(define-read-only (calc (op (string-ascii 1)) (a int) (b int))
  (if (is-eq op "+") (ok (+ a b))
  (if (is-eq op "-") (ok (- a b))
  (if (is-eq op "*") (ok (* a b))
  (if (and (is-eq op "/") (not (is-eq b 0))) (ok (/ a b)) (err u1))))))
