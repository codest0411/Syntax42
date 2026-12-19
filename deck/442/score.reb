REBOL [Title: "Syntax42"]

fib: func [n /local a b t] [
    a: 0 b: 1
    loop n [t: a + b a: b b: t]
    a
]

is-prime?: func [n /local d] [
    if n < 2 [return false]
    d: 2
    while [d * d <= n] [
        if (n // d) = 0 [return false]
        d: d + 1
    ]
    true
]

rev-str: func [s] [reverse copy s]
palindrome?: func [s] [s = rev-str s]
factorial: func [n /local r i] [r: 1 repeat i n [r: r * i] r]

bin-to-dec: func [b /local v c] [
    v: 0
    foreach c b [v: v * 2 + either c = #"1" [1] [0]]
    v
]

gcd: func [a b /local t] [
    while [b <> 0] [t: a // b a: b b: t]
    a
]

guess-check: func [g tgt] [
    either g < tgt ["higher"] [either g > tgt ["lower"] ["correct"]]
]

min-max: func [xs /local s] [s: sort copy xs reduce [first s last s]]

char-freq: func [s /local m c cur] [
    m: copy []
    foreach c s [
        cur: select m c
        either cur [change next find m c cur + 1] [repend m [c 1]]
    ]
    m
]

c-to-f: func [c] [c * 9.0 / 5.0 + 32.0]
f-to-c: func [f] [(f - 32.0) * 5.0 / 9.0]
even-or-odd: func [n] [either (n // 2) = 0 ["even"] ["odd"]]

calc: func [a b op] [
    switch op ["+" [a + b] "-" [a - b] "*" [a * b] "/" [a / b]]
]

nums: [9 2 7 4 1]
print ["score=" 6 * 7 "fib=" fib 10 "prime=" is-prime? 29 "pal=" palindrome? "radar"]
print ["fact=" factorial 6 "rev=" rev-str "rebol" "bin=" bin-to-dec "101010" "sorted=" mold sort copy nums]
print ["gcd=" gcd 48 18 "guess=" guess-check 40 42 "minmax=" mold min-max nums]
print ["freq=" mold char-freq "syntax42" "c2f=" c-to-f 100 "f2c=" f-to-c 212 "parity=" even-or-odd 42 "calc=" calc 21 2 "*"]
