(define score (* 6 7))

(define (fibonacci n)
  (let loop ((i 0) (a 0) (b 1) (acc '()))
    (if (= i n)
        (reverse acc)
        (loop (+ i 1) b (+ a b) (cons a acc)))))

(define (prime? n)
  (and (>= n 2)
       (let loop ((d 2))
         (cond ((> (* d d) n) #t)
               ((zero? (modulo n d)) #f)
               (else (loop (+ d 1)))))))

(define (reverse-str s)
  (list->string (reverse (string->list s))))

(define (palindrome? s)
  (let ((chars (map char-downcase (string->list s))))
    (equal? chars (reverse chars))))

(define (factorial n)
  (let loop ((i n) (acc 1))
    (if (<= i 1) acc (loop (- i 1) (* acc i)))))

(define (bin->dec bits)
  (let loop ((cs (string->list bits)) (acc 0))
    (if (null? cs)
        acc
        (loop (cdr cs) (+ (* acc 2) (if (char=? (car cs) #\1) 1 0))))))

(define (insert-num x xs)
  (cond ((null? xs) (list x))
        ((<= x (car xs)) (cons x xs))
        (else (cons (car xs) (insert-num x (cdr xs))))))

(define (sort-nums xs)
  (if (null? xs) '() (insert-num (car xs) (sort-nums (cdr xs)))))

(define (gcd-num a b)
  (if (zero? b) (abs a) (gcd-num b (modulo a b))))

(define (guess-check guess secret)
  (cond ((< guess secret) "higher")
        ((> guess secret) "lower")
        (else "correct")))

(define (min-max xs)
  (let loop ((rest (cdr xs)) (lo (car xs)) (hi (car xs)))
    (if (null? rest)
        (list lo hi)
        (loop (cdr rest) (min lo (car rest)) (max hi (car rest))))))

(define (char-freq s)
  (let loop ((cs (string->list s)) (alist '()))
    (if (null? cs)
        alist
        (let* ((c (car cs))
               (entry (assoc c alist)))
          (if entry
              (begin (set-cdr! entry (+ (cdr entry) 1)) (loop (cdr cs) alist))
              (loop (cdr cs) (cons (cons c 1) alist)))))))

(define (c->f c) (+ (* c (/ 9.0 5.0)) 32.0))
(define (f->c f) (* (- f 32.0) (/ 5.0 9.0)))
(define (even-or-odd n) (if (even? n) "even" "odd"))

(define (calc a op b)
  (cond ((eq? op '+) (+ a b))
        ((eq? op '-) (- a b))
        ((eq? op '*) (* a b))
        ((eq? op '/) (if (zero? b) #f (/ a b)))
        (else #f)))

(for-each (lambda (x) (display x) (newline))
  (list score (fibonacci 8) (prime? 29) (palindrome? "RaceCar")
        (factorial 6) (reverse-str "syntax42") (bin->dec "101010")
        (sort-nums '(5 1 9 3 7 2)) (gcd-num 42 30) (guess-check 35 score)
        (min-max '(5 1 9 3 7 2)) (char-freq "syntax42")
        (list (c->f 100) (f->c 212)) (even-or-odd 42) (calc 84 '/ 2)))
