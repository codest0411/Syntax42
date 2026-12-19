(define score -> (* 6 7))

(define fib-loop
  0 A B Acc -> (reverse Acc)
  N A B Acc -> (fib-loop (- N 1) B (+ A B) [A | Acc]))

(define fibonacci
  N -> (fib-loop N 0 1 []))

(define mod
  A B -> (- A (* B (floor (/ A B)))))

(define prime-loop
  N D -> true where (> (* D D) N)
  N D -> false where (= 0 (mod N D))
  N D -> (prime-loop N (+ D 1)))

(define prime?
  N -> false where (< N 2)
  N -> (prime-loop N 2))

(define reverse-str
  S -> (implode (reverse (explode S))))

(define palindrome?
  S -> (= S (reverse-str S)))

(define factorial
  0 -> 1
  N -> (* N (factorial (- N 1))))

(define bin-loop
  [] Acc -> Acc
  ["1" | Rest] Acc -> (bin-loop Rest (+ (* Acc 2) 1))
  [_ | Rest] Acc -> (bin-loop Rest (* Acc 2)))

(define bin->dec
  S -> (bin-loop (explode S) 0))

(define insert-num
  X [] -> [X]
  X [H | T] -> [X H | T] where (<= X H)
  X [H | T] -> [H | (insert-num X T)])

(define sort-nums
  [] -> []
  [H | T] -> (insert-num H (sort-nums T)))

(define gcd
  A 0 -> A
  A B -> (gcd B (mod A B)))

(define guess-check
  G S -> "higher" where (< G S)
  G S -> "lower" where (> G S)
  _ _ -> "correct")

(define min-max-loop
  [] Lo Hi -> [Lo Hi]
  [H | T] Lo Hi -> (min-max-loop T (if (< H Lo) H Lo) (if (> H Hi) H Hi)))

(define min-max
  [H | T] -> (min-max-loop T H H))

(define c->f C -> (+ (* C (/ 9 5)) 32))
(define f->c F -> (* (- F 32) (/ 5 9)))
(define even-or-odd N -> (if (= 0 (mod N 2)) "even" "odd"))

(define calc
  A "+" B -> (+ A B)
  A "-" B -> (- A B)
  A "*" B -> (* A B)
  A "/" 0 -> error
  A "/" B -> (/ A B))

(output "~A ~A ~A ~A ~A ~A ~A ~A ~A ~A ~A ~A ~A~%"
  (score) (fibonacci 8) (prime? 29) (palindrome? "racecar")
  (factorial 6) (reverse-str "syntax42") (bin->dec "101010")
  (sort-nums [5 1 9 3 7 2]) (gcd 42 30) (guess-check 35 42)
  (min-max [5 1 9 3 7 2]) (even-or-odd 42) (calc 84 "/" 2))
