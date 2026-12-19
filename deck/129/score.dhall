let answer : Natural = 6 * 7

let Pair = { a : Natural, b : Natural }

let fib : Natural -> Natural =
      \(n : Natural) ->
        ( Natural/fold
            n
            Pair
            (\(p : Pair) -> { a = p.b, b = p.a + p.b })
            { a = 0, b = 1 }
        ).a

let FactState = { i : Natural, acc : Natural }

let factorial : Natural -> Natural =
      \(n : Natural) ->
        ( Natural/fold
            n
            FactState
            (\(s : FactState) ->
              let next = s.i + 1 in { i = next, acc = s.acc * next })
            { i = 0, acc = 1 }
        ).acc

let binToDec : List Natural -> Natural =
      \(bits : List Natural) ->
        List/fold
          Natural
          bits
          Natural
          (\(bit : Natural) -> \(acc : Natural) -> acc * 2 + bit)
          0

let reverseNats : List Natural -> List Natural =
      \(xs : List Natural) ->
        List/fold
          Natural
          xs
          (List Natural)
          (\(x : Natural) -> \(acc : List Natural) -> acc # [ x ])
          ([] : List Natural)

let evenOrOdd : Natural -> Text =
      \(n : Natural) -> if Natural/even n then "even" else "odd"

let cToF : Natural -> Natural =
      \(c : Natural) -> c * 9 / 5 + 32

let guessCheck : Natural -> Natural -> Text =
      \(target : Natural) -> \(g : Natural) ->
        if Natural/isZero (Natural/subtract g target)
        then (if Natural/isZero (Natural/subtract target g) then "correct" else "lower")
        else "higher"

in  { answer
    , fib10 = fib 10
    , factorial6 = factorial 6
    , bin101010 = binToDec [ 1, 0, 1, 0, 1, 0 ]
    , reversed = reverseNats [ 1, 2, 3, 4 ]
    , parity42 = evenOrOdd answer
    , tempF = cToF 100
    , guess = guessCheck 42 42
    }
