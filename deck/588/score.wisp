(ns syntax42.score)

(def answer (* 6 7))

(defn fibonacci [n]
  (loop [i 0 seq []]
    (if (>= i n)
      seq
      (recur (+ i 1)
             (conj seq (if (< i 2) i (+ (get seq (- i 1)) (get seq (- i 2)))))))))

(defn prime? [n]
  (and (>= n 2)
       (loop [d 2]
         (cond
           (> (* d d) n) true
           (zero? (rem n d)) false
           :else (recur (+ d 1))))))

(defn reverse-str [s] (.join (.reverse (.split s "")) ""))
(defn palindrome? [s] (= (.toLowerCase s) (.toLowerCase (reverse-str s))))
(defn factorial [n] (reduce * 1 (range 2 (+ n 1))))

(defn bin-to-dec [bits]
  (reduce (fn [acc ch] (+ (* acc 2) (if (= ch "1") 1 0))) 0 (.split bits "")))

(defn sort-nums [nums] (sort nums))
(defn gcd [a b] (if (zero? b) (Math/abs a) (gcd b (rem a b))))

(defn guess-check [secret guess]
  (cond (< guess secret) "higher" (> guess secret) "lower" :else "correct"))

(defn min-max [nums] [(apply min nums) (apply max nums)])

(defn char-freq [s]
  (reduce (fn [acc ch] (assoc acc ch (+ (get acc ch 0) 1))) {} (.split s "")))

(defn c-to-f [c] (+ (/ (* c 9) 5) 32))
(defn f-to-c [f] (/ (* (- f 32) 5) 9))
(defn even-or-odd [n] (if (zero? (rem n 2)) "even" "odd"))

(defn calc [a b op]
  (cond (= op "+") (+ a b)
        (= op "-") (- a b)
        (= op "*") (* a b)
        (and (= op "/") (not (zero? b))) (/ a b)
        :else 0))

(println answer (fibonacci 7) (prime? 29) (palindrome? "radar") (factorial 5)
         (bin-to-dec "101010") (sort-nums [9 2 7 4]) (gcd 42 30) (guess-check 42 30)
         (min-max [9 2 7 4]) (char-freq "syntax") (c-to-f 100) (even-or-odd 42) (calc 6 7 "*"))
