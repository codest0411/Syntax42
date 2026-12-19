(de fib (N)
   (let (A 0 B 1)
      (do N (psetq A B B (+ A B)))
      A ) )

(de prime? (N)
   (and (>= N 2)
      (not (find '((D) (=0 (% N D))) (range 2 (sqrt N)))) ) )

(de revStr (S) (pack (reverse (chop S))))
(de palindrome? (S) (= S (revStr S)))

(de fact (N)
   (apply * (range 1 N)) )

(de bin2dec (B)
   (let V 0
      (for C (chop B)
         (setq V (+ (* V 2) (if (= C "1") 1 0))) )
      V ) )

(de gcd (A B)
   (while (n0 B)
      (let R (% A B) (setq A B B R)) )
   A )

(de guessCheck (G Tgt)
   (cond ((< G Tgt) "higher") ((> G Tgt) "lower") (T "correct")) )

(de minMax (L) (cons (apply min L) (apply max L)))

(de charFreq (S)
   (let F NIL
      (for C (chop S) (accu 'F C 1))
      F ) )

(de c2f (C) (+ (/ (* C 9) 5) 32))
(de f2c (F) (/ (* (- F 32) 5) 9))
(de evenOdd (N) (if (=0 (% N 2)) "even" "odd"))

(de calc (A B Op)
   (case Op ("+" (+ A B)) ("-" (- A B)) ("*" (* A B)) ("/" (/ A B))) )

(let Nums (9 2 7 4 1)
   (prinl "score=" (* 6 7) " fib=" (fib 10) " prime=" (prime? 29))
   (prinl "pal=" (palindrome? "radar") " fact=" (fact 6) " rev=" (revStr "picolisp"))
   (prinl "bin=" (bin2dec "101010") " sorted=" (sort (copy Nums)) " gcd=" (gcd 48 18))
   (prinl "guess=" (guessCheck 40 42) " minmax=" (minMax Nums) " freq=" (charFreq "syntax42"))
   (prinl "c2f=" (c2f 100) " f2c=" (f2c 212) " parity=" (evenOdd 42) " calc=" (calc 21 2 "*")) )
(bye)
