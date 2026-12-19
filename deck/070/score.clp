(deffunction answer42 ()
  (* 6 7))

(deffunction fibonacci (?n)
  (bind ?seq (create$))
  (bind ?a 0)
  (bind ?b 1)
  (loop-for-count (?i 1 ?n)
    (bind ?seq (create$ ?seq ?a))
    (bind ?nxt (+ ?a ?b))
    (bind ?a ?b)
    (bind ?b ?nxt))
  ?seq)

(deffunction is-prime (?n)
  (if (< ?n 2) then (return FALSE))
  (bind ?d 2)
  (while (<= (* ?d ?d) ?n)
    (if (= (mod ?n ?d) 0) then (return FALSE))
    (bind ?d (+ ?d 1)))
  TRUE)

(deffunction reverse-str (?s)
  (bind ?out "")
  (bind ?i (str-length ?s))
  (while (>= ?i 1)
    (bind ?out (str-cat ?out (sub-string ?i ?i ?s)))
    (bind ?i (- ?i 1)))
  ?out)

(deffunction is-palindrome (?s)
  (bind ?low (lowcase ?s))
  (eq ?low (reverse-str ?low)))

(deffunction factorial (?n)
  (bind ?acc 1)
  (loop-for-count (?i 2 ?n)
    (bind ?acc (* ?acc ?i)))
  ?acc)

(deffunction bin-to-dec (?bits)
  (bind ?val 0)
  (loop-for-count (?i 1 (str-length ?bits))
    (bind ?b (if (eq (sub-string ?i ?i ?bits) "1") then 1 else 0))
    (bind ?val (+ (* ?val 2) ?b)))
  ?val)

(deffunction sort-nums ($?nums)
  (sort > ?nums))

(deffunction gcd (?a ?b)
  (while (<> ?b 0)
    (bind ?t (mod ?a ?b))
    (bind ?a ?b)
    (bind ?b ?t))
  ?a)

(deffunction guess-check (?guess ?target)
  (if (< ?guess ?target) then "higher"
  else (if (> ?guess ?target) then "lower" else "correct")))

(deffunction min-max ($?nums)
  (create$ (min (expand$ ?nums)) (max (expand$ ?nums))))

(deffunction c-to-f (?c)
  (+ (/ (* ?c 9.0) 5.0) 32.0))

(deffunction even-or-odd (?n)
  (if (= (mod ?n 2) 0) then "even" else "odd"))

(deffunction calc (?a ?b ?op)
  (switch ?op
    (case "+" then (+ ?a ?b))
    (case "-" then (- ?a ?b))
    (case "*" then (* ?a ?b))
    (case "/" then (if (<> ?b 0) then (/ ?a ?b) else 0))))

(deftemplate challenge (slot id) (slot result))

(defrule run-syntax42
  =>
  (printout t "42=" (answer42) " fib=" (fibonacci 8) " prime=" (is-prime 17) crlf)
  (printout t "pal=" (is-palindrome "Racecar") " fact=" (factorial 6) " bin=" (bin-to-dec "101010") crlf)
  (printout t "gcd=" (gcd 42 30) " guess=" (guess-check 30 42) " minmax=" (min-max 42 7 19 3 25) crlf)
  (printout t "25C=" (c-to-f 25) " parity=" (even-or-odd 42) " calc=" (calc 6 7 "*") crlf))
