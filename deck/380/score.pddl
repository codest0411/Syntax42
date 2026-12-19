(define (domain syntax42)
  (:requirements :strips :typing :fluents :conditional-effects)
  (:types player operand)
  (:predicates
    (scored ?p - player)
    (even-value)
    (guess-correct)
    (guess-higher)
    (guess-lower)
  )
  (:functions
    (score)
    (target)
    (guess)
    (fib-prev)
    (fib-curr)
    (fact-n)
    (fact-acc)
    (temp-c)
    (temp-f)
    (calc-a ?x - operand)
    (calc-b ?x - operand)
    (calc-res)
  )

  (:action compute-score
    :parameters (?p - player)
    :effect (and (assign (score) (* 6 7)) (scored ?p))
  )

  (:action fib-step
    :precondition (>= (fib-curr) 0)
    :effect (and
      (assign (fib-curr) (+ (fib-prev) (fib-curr)))
      (assign (fib-prev) (fib-curr))
    )
  )

  (:action fact-step
    :precondition (> (fact-n) 1)
    :effect (and
      (assign (fact-acc) (* (fact-acc) (fact-n)))
      (decrease (fact-n) 1)
    )
  )

  (:action evaluate-guess
    :effect (and
      (when (< (guess) (target)) (guess-higher))
      (when (> (guess) (target)) (guess-lower))
      (when (= (guess) (target)) (guess-correct))
    )
  )

  (:action convert-c-to-f
    :effect (assign (temp-f) (+ (/ (* (temp-c) 9) 5) 32))
  )

  (:action calc-multiply
    :parameters (?x - operand)
    :effect (assign (calc-res) (* (calc-a ?x) (calc-b ?x)))
  )
)
