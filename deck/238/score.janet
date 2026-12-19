# Syntax42 - Janet

(defn multiply [a b] (* a b))

(defn fibonacci [n]
  (var a 0)
  (var b 1)
  (def out @[])
  (for _ 0 n
    (array/push out a)
    (def nxt (+ a b))
    (set a b)
    (set b nxt))
  out)

(defn prime? [n]
  (if (< n 2)
    false
    (do
      (var ok true)
      (var d 2)
      (while (and ok (<= (* d d) n))
        (when (= (% n d) 0) (set ok false))
        (++ d))
      ok)))

(defn rev-str [s] (string/reverse s))

(defn palindrome? [s]
  (def lower (string/ascii-lower s))
  (= lower (string/reverse lower)))

(defn factorial [n]
  (var res 1)
  (for i 2 (+ n 1) (*= res i))
  res)

(defn bin-to-dec [bits]
  (reduce (fn [acc ch] (+ (* acc 2) (- ch 48))) 0 bits))

(defn sort-nums [xs]
  (def arr (array ;xs))
  (for i 1 (length arr)
    (def key (arr i))
    (var j (- i 1))
    (while (and (>= j 0) (> (arr j) key))
      (put arr (+ j 1) (arr j))
      (-- j))
    (put arr (+ j 1) key))
  arr)

(defn gcd [a b]
  (var x a)
  (var y b)
  (while (not= y 0)
    (def t (% x y))
    (set x y)
    (set y t))
  x)

(defn guess-check [target guess]
  (cond
    (< guess target) "higher"
    (> guess target) "lower"
    "correct"))

(defn min-max [xs] [(min ;xs) (max ;xs)])

(defn char-freq [s]
  (def counts @{})
  (each b s
    (def k (string/from-bytes b))
    (put counts k (+ (get counts k 0) 1)))
  counts)

(defn c-to-f [c] (+ (* c (/ 9 5)) 32))
(defn f-to-c [f] (* (- f 32) (/ 5 9)))
(defn even-or-odd [n] (if (= (% n 2) 0) "even" "odd"))

(defn calc [a op b]
  (case op
    "+" (+ a b)
    "-" (- a b)
    "*" (* a b)
    "/" (if (= b 0) nil (/ a b))))

(printf "mul=%j fib=%j prime=%j palin=%j" (multiply 6 7) (fibonacci 7) (prime? 17) (palindrome? "racecar"))
(printf "fact=%j rev=%j bin=%j sort=%j" (factorial 6) (rev-str "syntax") (bin-to-dec "101010") (sort-nums [5 1 4 2 8]))
(printf "gcd=%j guess=%j minmax=%j freq=%j" (gcd 42 18) (guess-check 42 30) (min-max [9 2 7 4]) (char-freq "banana"))
(printf "temp=%j/%j parity=%j calc=%j" (c-to-f 100) (f-to-c 212) (even-or-odd 42) (calc 6 "*" 7))
