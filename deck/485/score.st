Object subclass: Syntax42 [
    Syntax42 class >> score [ ^ 6 * 7 ]

    Syntax42 class >> fibonacci: n [
        | seq a b next |
        seq := OrderedCollection new.
        a := 0. b := 1.
        1 to: n do: [ :i |
            seq add: a.
            next := a + b. a := b. b := next
        ].
        ^ seq
    ]

    Syntax42 class >> isPrime: n [
        n < 2 ifTrue: [ ^ false ].
        2 to: n sqrt truncated do: [ :d |
            (n \\ d = 0) ifTrue: [ ^ false ]
        ].
        ^ true
    ]

    Syntax42 class >> reverseString: aString [ ^ aString reverse ]

    Syntax42 class >> isPalindrome: aString [
        | clean |
        clean := aString asLowercase.
        ^ clean = clean reverse
    ]

    Syntax42 class >> factorial: n [
        | acc |
        acc := 1.
        2 to: n do: [ :i | acc := acc * i ].
        ^ acc
    ]

    Syntax42 class >> binToDec: bits [
        ^ bits inject: 0 into: [ :acc :ch | (acc * 2) + (ch = $1 ifTrue: [ 1 ] ifFalse: [ 0 ]) ]
    ]

    Syntax42 class >> sortNumbers: aCollection [ ^ aCollection asSortedCollection asArray ]

    Syntax42 class >> gcd: a with: b [
        | x y t |
        x := a. y := b.
        [ y ~= 0 ] whileTrue: [ t := x \\ y. x := y. y := t ].
        ^ x
    ]

    Syntax42 class >> guess: guess secret: secret [
        guess < secret ifTrue: [ ^ 'higher' ].
        guess > secret ifTrue: [ ^ 'lower' ].
        ^ 'correct'
    ]

    Syntax42 class >> minMax: aCollection [
        ^ Array with: (aCollection inject: aCollection first into: [ :m :x | m min: x ])
                with: (aCollection inject: aCollection first into: [ :m :x | m max: x ])
    ]

    Syntax42 class >> charFreq: aString [
        | freq |
        freq := Dictionary new.
        aString do: [ :ch | freq at: ch put: (freq at: ch ifAbsent: [ 0 ]) + 1 ].
        ^ freq
    ]

    Syntax42 class >> cToF: c [ ^ (c * 9.0 / 5.0) + 32.0 ]
    Syntax42 class >> fToC: f [ ^ (f - 32.0) * 5.0 / 9.0 ]
    Syntax42 class >> evenOrOdd: n [ ^ n even ifTrue: [ 'even' ] ifFalse: [ 'odd' ] ]

    Syntax42 class >> calc: a op: op with: b [
        op = '+' ifTrue: [ ^ a + b ].
        op = '-' ifTrue: [ ^ a - b ].
        op = '*' ifTrue: [ ^ a * b ].
        op = '/' ifTrue: [ ^ b = 0 ifTrue: [ nil ] ifFalse: [ a / b ] ].
        ^ nil
    ]
]

| nums |
nums := #(5 1 9 3 7 2).
Transcript show: Syntax42 score printString; cr;
    show: (Syntax42 fibonacci: 8) printString; cr;
    show: (Syntax42 isPrime: 29) printString; cr;
    show: (Syntax42 isPalindrome: 'RaceCar') printString; cr;
    show: (Syntax42 factorial: 6) printString; cr;
    show: (Syntax42 reverseString: 'syntax42'); cr;
    show: (Syntax42 binToDec: '101010') printString; cr;
    show: (Syntax42 sortNumbers: nums) printString; cr;
    show: (Syntax42 gcd: 42 with: 30) printString; cr;
    show: (Syntax42 guess: 35 secret: 42); cr;
    show: (Syntax42 minMax: nums) printString; cr;
    show: (Syntax42 charFreq: 'syntax42') printString; cr;
    show: (Syntax42 cToF: 100) printString; cr;
    show: (Syntax42 evenOrOdd: 42); cr;
    show: (Syntax42 calc: 84 op: '/' with: 2) printString; cr.
