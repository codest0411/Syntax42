Red [Title: "Syntax42"]

fib: function [n [integer!] return: [integer!]] [
    a: 0 b: 1
    loop n [set [a b] reduce [b a + b]]
    a
]

is-prime?: function [n [integer!] return: [logic!]] [
    if n < 2 [return false]
    d: 2
    while [d * d <= n] [
        if zero? (n % d) [return false]
        d: d + 1
    ]
    true
]

reverse-str: function [s [string!] return: [string!]] [reverse copy s]
is-palindrome?: function [s [string!] return: [logic!]] [s == reverse-str s]

factorial: function [n [integer!] return: [integer!]] [
    r: 1 i: 2
    while [i <= n] [r: r * i i: i + 1]
    r
]

bin-to-dec: function [b [string!] return: [integer!]] [
    v: 0
    foreach ch b [v: v * 2 + either ch = #"1" [1] [0]]
    v
]

gcd: function [a [integer!] b [integer!] return: [integer!]] [
    while [b <> 0] [set [a b] reduce [b a % b]]
    a
]

guess-check: function [g [integer!] target [integer!] return: [string!]] [
    case [g < target ["higher"] g > target ["lower"] true ["correct"]]
]

min-max: function [xs [block!] return: [block!]] [
    s: sort copy xs
    reduce [first s last s]
]

char-freq: function [s [string!] return: [map!]] [
    m: make map! []
    foreach ch s [m/:ch: (any [m/:ch 0]) + 1]
    m
]

c-to-f: func [c [number!]] [c * 9.0 / 5.0 + 32.0]
f-to-c: func [f [number!]] [(f - 32.0) * 5.0 / 9.0]
even-or-odd: func [n [integer!]] [either even? n ["even"] ["odd"]]

calc: function [a [number!] b [number!] op [string!]] [
    switch op ["+" [a + b] "-" [a - b] "*" [a * b] "/" [a / b]]
]

nums: [9 2 7 4 1]
mm: min-max nums
freq: char-freq "syntax42"
print ["score=" 6 * 7 "fib=" fib 10 "prime=" is-prime? 29 "pal=" is-palindrome? "radar"]
print ["fact=" factorial 6 "rev=" reverse-str "red42" "bin=" bin-to-dec "101010" "sorted=" mold sort copy nums]
print ["gcd=" gcd 48 18 "guess=" guess-check 40 42 "min=" mm/1 "max=" mm/2 "freq4=" freq/(#"4")]
print ["c2f=" c-to-f 100 "f2c=" f-to-c 212 "parity=" even-or-odd 42 "calc=" calc 21 2 "*"]
