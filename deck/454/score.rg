(def score (* 6 7))

(defn fib [n]
  (loop [i 0 a 0 b 1 acc []]
    (if (= i n)
      acc
      (recur (+ i 1) b (+ a b) (conj acc a)))))

(defn prime? [n]
  (if (< n 2)
    false
    (loop [d 2]
      (cond
        (> (* d d) n) true
        (= (rem n d) 0) false
        :else (recur (+ d 1))))))

(defn reverse-str [s]
  (apply str (reverse s)))

(defn palindrome? [s]
  (let [clean (clojure.string/lower-case s)]
    (= clean (reverse-str clean))))

(defn factorial [n]
  (reduce * 1 (range 1 (+ n 1))))

(defn bin->dec [bits]
  (reduce (fn [acc ch] (+ (* acc 2) (if (= ch \1) 1 0))) 0 bits))

(defn sort-nums [xs]
  (sort xs))

(defn gcd [a b]
  (if (= b 0) a (recur b (rem a b))))

(defn guess-check [guess secret]
  (cond
    (< guess secret) "higher"
    (> guess secret) "lower"
    :else "correct"))

(defn min-max [xs]
  [(apply min xs) (apply max xs)])

(defn char-freq [s]
  (reduce (fn [m ch] (assoc m ch (+ 1 (get m ch 0)))) {} s))

(defn c->f [c] (+ (* c (/ 9.0 5.0)) 32.0))
(defn f->c [f] (* (- f 32.0) (/ 5.0 9.0)))
(defn even-or-odd [n] (if (= (rem n 2) 0) "even" "odd"))

(defn calc [a op b]
  (cond
    (= op "+") (+ a b)
    (= op "-") (- a b)
    (= op "*") (* a b)
    (= op "/") (if (= b 0) nil (/ a b))
    :else nil))

(println "score:" score
         "fib:" (fib 8)
         "prime:" (prime? 29)
         "pal:" (palindrome? "RaceCar")
         "fact:" (factorial 6)
         "rev:" (reverse-str "syntax42")
         "bin:" (bin->dec "101010")
         "sort:" (sort-nums [5 1 9 3 7])
         "gcd:" (gcd 42 30)
         "guess:" (guess-check 35 42)
         "minmax:" (min-max [5 1 9 3 7])
         "freq:" (char-freq "syntax42")
         "temp:" [(c->f 100) (f->c 212)]
         "parity:" (even-or-odd 42)
         "calc:" (calc 84 "/" 2))
