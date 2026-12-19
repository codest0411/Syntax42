(namespace "free")

(module syntax42 GOVERNANCE
  (defcap GOVERNANCE () true)
  (defconst SCORE:integer (* 6 7))

  (defun fib:integer (n:integer)
    (let ((step (lambda (acc _:integer) [(at 1 acc) (+ (at 0 acc) (at 1 acc))])))
      (at 0 (fold (step) [0 1] (enumerate 1 n)))))

  (defun is-prime:bool (n:integer)
    (if (< n 2) false
      (= 0 (length (filter (lambda (d:integer) (= 0 (mod n d)))
                           (if (< n 4) [] (enumerate 2 (- n 1))))))))

  (defun reverse-str:string (s:string) (concat (reverse (str-to-list s))))
  (defun is-palindrome:bool (s:string) (= s (reverse-str s)))
  (defun factorial:integer (n:integer) (fold (*) 1 (enumerate 1 n)))

  (defun bin-to-dec:integer (b:string)
    (fold (lambda (acc:integer ch:string) (+ (* acc 2) (if (= ch "1") 1 0))) 0 (str-to-list b)))

  (defun sort-ints:[integer] (xs:[integer]) (sort xs))

  (defun gcd-step:[integer] (pair:[integer] _:integer)
    (let ((a (at 0 pair)) (b (at 1 pair)))
      (if (= b 0) [a 0] [b (mod a b)])))

  (defun gcd:integer (a:integer b:integer)
    (at 0 (fold (gcd-step) [a b] (enumerate 1 (+ a b)))))

  (defun guess-check:string (g:integer target:integer)
    (if (< g target) "higher" (if (> g target) "lower" "correct")))

  (defun min-max:[integer] (xs:[integer])
    (let ((s (sort xs))) [(at 0 s) (at (- (length s) 1) s)]))

  (defun c-to-f:decimal (c:decimal) (+ (* c 1.8) 32.0))
  (defun even-or-odd:string (n:integer) (if (= 0 (mod n 2)) "even" "odd"))

  (defun calc:decimal (a:decimal b:decimal op:string)
    (if (= op "+") (+ a b) (if (= op "-") (- a b) (if (= op "*") (* a b) (/ a b)))))
)
