(ns syntax42.core)

(defn answer [] (* 6 7))

(defn fib [n]
  (take n (map first (iterate (fn [[a b]] [b (+ a b)]) [0 1]))))

(defn prime? [n]
  (and (>= n 2)
       (not-any? #(zero? (mod n %))
                 (range 2 (inc (long (Math/sqrt n)))))))

(defn reverse-str [s] (apply str (reverse s)))
(defn palindrome? [s] (= s (reverse-str s)))
(defn factorial [n] (reduce *' 1 (range 2 (inc n))))

(defn bin->dec [bits]
  (reduce (fn [acc ch] (+ (* acc 2) (if (= ch \1) 1 0))) 0 bits))

(defn sort-nums [xs] (vec (sort xs)))

(defn gcd [a b]
  (if (zero? b) a (recur b (mod a b))))

(defn guess-check [target g]
  (cond (< g target) "higher" (> g target) "lower" :else "correct"))

(defn min-max [xs] [(apply min xs) (apply max xs)])
(defn char-freq [s] (frequencies s))
(defn c->f [c] (+ (* c 9/5) 32))
(defn f->c [f] (* (- f 32) 5/9))
(defn even-or-odd [n] (if (even? n) "even" "odd"))

(defn calc [op a b]
  (case op
    :+ (+ a b)
    :- (- a b)
    :* (* a b)
    :/ (when-not (zero? b) (/ a b))))

(defn -main []
  (let [nums [9 2 7 4 1]]
    (println {:answer (answer) :fib (vec (fib 8)) :prime (prime? 29)
              :pal (palindrome? "radar") :fact (factorial 6)
              :rev (reverse-str "hello") :bin (bin->dec "101010")
              :sorted (sort-nums nums) :gcd (gcd 84 30)
              :guess (guess-check 42 42) :minmax (min-max nums)
              :freq (char-freq "syntax42") :f (double (c->f 100))
              :c (double (f->c 212)) :parity (even-or-odd 42)
              :calc (calc :* 6 7)})))
