(defun answer () (* 6 7))

(defun fib (n)
  (loop repeat n
        for a = 0 then b
        and b = 1 then (+ a b)
        collect a))

(defun prime-p (n)
  (and (>= n 2)
       (loop for d from 2 to (isqrt n)
             never (zerop (mod n d)))))

(defun reverse-str (s) (reverse s))
(defun palindrome-p (s) (string= s (reverse s)))

(defun factorial (n)
  (loop for i from 2 to n for acc = 1 then (* acc i) finally (return acc)))

(defun bin-to-dec (bits)
  (reduce (lambda (acc ch) (+ (* acc 2) (if (char= ch #\1) 1 0))) bits :initial-value 0))

(defun sort-nums (xs) (sort (copy-list xs) #'<))

(defun my-gcd (a b)
  (if (zerop b) a (my-gcd b (mod a b))))

(defun guess-check (target g)
  (cond ((< g target) "higher") ((> g target) "lower") (t "correct")))

(defun min-max (xs)
  (list (reduce #'min xs) (reduce #'max xs)))

(defun char-freq (s)
  (let ((tbl (make-hash-table :test #'eql))
        (out nil))
    (loop for ch across s do (incf (gethash ch tbl 0)))
    (maphash (lambda (k v) (push (cons k v) out)) tbl)
    out))

(defun c-to-f (c) (+ (* c 9/5) 32))
(defun f-to-c (f) (* (- f 32) 5/9))
(defun even-or-odd (n) (if (evenp n) "even" "odd"))

(defun calc (op a b)
  (case op
    (#\+ (+ a b)) (#\- (- a b)) (#\* (* a b))
    (#\/ (if (zerop b) nil (/ a b)))))

(let ((nums '(9 2 7 4 1)))
  (format t "42=~D fib=~A prime=~A pal=~A fact=~D rev=~A bin=~D~%"
          (answer) (fib 8) (prime-p 29) (palindrome-p "radar")
          (factorial 6) (reverse-str "hello") (bin-to-dec "101010"))
  (format t "sort=~A gcd=~D guess=~A minmax=~A freq=~A f=~,1F parity=~A calc=~D~%"
          (sort-nums nums) (my-gcd 84 30) (guess-check 42 42) (min-max nums)
          (char-freq "syntax42") (float (c-to-f 100)) (even-or-odd 42) (calc #\* 6 7)))
