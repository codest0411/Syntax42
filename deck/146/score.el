;;; score.el --- Syntax42 challenges in Emacs Lisp -*- lexical-binding: t; -*-

(require 'cl-lib)

(defun syntax42-answer () (* 6 7))

(defun syntax42-fib (n)
  (cl-loop repeat n
           for a = 0 then b
           and b = 1 then (+ a b)
           collect a))

(defun syntax42-prime-p (n)
  (and (>= n 2)
       (cl-loop for d from 2 to (isqrt n)
                never (zerop (mod n d)))))

(defun syntax42-reverse-str (s) (reverse s))
(defun syntax42-palindrome-p (s) (string= s (reverse s)))

(defun syntax42-factorial (n)
  (cl-loop for i from 2 to n with acc = 1 do (setq acc (* acc i)) finally return acc))

(defun syntax42-bin-to-dec (bits) (string-to-number bits 2))
(defun syntax42-sort-nums (xs) (sort (copy-sequence xs) #'<))

(defun syntax42-gcd (a b)
  (if (zerop b) a (syntax42-gcd b (mod a b))))

(defun syntax42-guess-check (target g)
  (cond ((< g target) "higher") ((> g target) "lower") (t "correct")))

(defun syntax42-min-max (xs)
  (list (apply #'min xs) (apply #'max xs)))

(defun syntax42-char-freq (s)
  (let ((tbl (make-hash-table :test 'eql)) (out nil))
    (cl-loop for ch across s do (cl-incf (gethash ch tbl 0)))
    (maphash (lambda (k v) (push (cons (char-to-string k) v) out)) tbl)
    out))

(defun syntax42-c-to-f (c) (+ (* c (/ 9.0 5.0)) 32.0))
(defun syntax42-f-to-c (f) (* (- f 32.0) (/ 5.0 9.0)))
(defun syntax42-even-or-odd (n) (if (cl-evenp n) "even" "odd"))

(defun syntax42-calc (op a b)
  (cl-case op
    (?+ (+ a b)) (?- (- a b)) (?* (* a b))
    (?/ (unless (zerop b) (/ (float a) b)))))

(provide 'score)
