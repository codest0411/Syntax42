(program 1.0.0
  [(lam z
    [(lam score
      [(lam evenOrOdd
        [(lam cToF
          [(lam guessCheck
            [(lam min2
              [(lam max2
                [(lam factorial
                  [(lam gcd
                    [(lam fib
                      [(lam calc
                        [score (con integer 6) (con integer 7)]
                      )
                      (lam op (lam a (lam b
                        (force [
                          [(force (builtin ifThenElse)) [(builtin equalsString) op (con string "+")]]
                          (delay [(builtin addInteger) a b])
                          (delay (force [
                            [(force (builtin ifThenElse)) [(builtin equalsString) op (con string "-")]]
                            (delay [(builtin subtractInteger) a b])
                            (delay (force [
                              [(force (builtin ifThenElse)) [(builtin equalsString) op (con string "*")]]
                              (delay [(builtin multiplyInteger) a b])
                              (delay [(builtin divideInteger) a b])
                            ]))
                          ]))
                        ])
                      )))])
                    [z (lam f (lam n
                      (force [
                        [(force (builtin ifThenElse)) [(builtin lessThanInteger) n (con integer 2)]]
                        (delay n)
                        (delay [(builtin addInteger)
                          [f [(builtin subtractInteger) n (con integer 1)]]
                          [f [(builtin subtractInteger) n (con integer 2)]]
                        ])
                      ])
                    ))])])
                  [z (lam f (lam a (lam b
                    (force [
                      [(force (builtin ifThenElse)) [(builtin equalsInteger) b (con integer 0)]]
                      (delay a)
                      (delay [f b [(builtin modInteger) a b]])
                    ])
                  )))]) ])
                [z (lam f (lam n
                  (force [
                    [(force (builtin ifThenElse)) [(builtin lessThanEqualsInteger) n (con integer 1)]]
                    (delay (con integer 1))
                    (delay [(builtin multiplyInteger) n [f [(builtin subtractInteger) n (con integer 1)]]])
                  ])
                ))])])
              (lam a (lam b
                (force [[(force (builtin ifThenElse)) [(builtin lessThanInteger) a b]] (delay b) (delay a)])
              ))])
            (lam a (lam b
              (force [[(force (builtin ifThenElse)) [(builtin lessThanInteger) a b]] (delay a) (delay b)])
            ))])
          (lam secret (lam guess
            (force [
              [(force (builtin ifThenElse)) [(builtin lessThanInteger) guess secret]]
              (delay (con string "higher"))
              (delay (force [
                [(force (builtin ifThenElse)) [(builtin lessThanInteger) secret guess]]
                (delay (con string "lower"))
                (delay (con string "correct"))
              ]))
            ])
          ))])
        (lam c [(builtin addInteger) [(builtin divideInteger) [(builtin multiplyInteger) c (con integer 9)] (con integer 5)] (con integer 32)])])
      (lam n
        (force [
          [(force (builtin ifThenElse)) [(builtin equalsInteger) [(builtin modInteger) n (con integer 2)] (con integer 0)]]
          (delay (con string "even"))
          (delay (con string "odd"))
        ])
      )])
    (lam a (lam b [(builtin multiplyInteger) a b])))])
  (lam f [(lam x [f (lam v [[x x] v])]) (lam x [f (lam v [[x x] v])])]))
)
