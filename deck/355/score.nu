def answer [] { 6 * 7 }

def fib [n: int] {
    mut a = 0
    mut b = 1
    for _ in 0..<$n {
        let t = $a + $b
        $a = $b
        $b = $t
    }
    $a
}

def is-prime [n: int] {
    if $n < 2 { return false }
    mut d = 2
    while $d * $d <= $n {
        if ($n mod $d) == 0 { return false }
        $d += 1
    }
    true
}

def reverse-str [s: string] { $s | split chars | reverse | str join }
def is-palindrome [s: string] { $s == (reverse-str $s) }

def factorial [n: int] {
    if $n <= 1 { 1 } else { 2..$n | reduce {|it, acc| $acc * $it } }
}

def bin-to-dec [bits: string] {
    $bits | split chars | reduce -f 0 {|c, acc| $acc * 2 + ($c | into int) }
}

def sort-nums [xs: list<int>] { $xs | sort }

def gcd-val [a0: int, b0: int] {
    mut a = ($a0 | math abs)
    mut b = ($b0 | math abs)
    while $b != 0 {
        let t = $a mod $b
        $a = $b
        $b = $t
    }
    $a
}

def guess-check [secret: int, guess: int] {
    if $guess < $secret { "higher" } else if $guess > $secret { "lower" } else { "correct" }
}

def min-max [xs: list<int>] { { min: ($xs | math min), max: ($xs | math max) } }
def char-freq [s: string] { $s | split chars | uniq --count }
def c-to-f [c: float] { $c * 9.0 / 5.0 + 32.0 }
def f-to-c [f: float] { ($f - 32.0) * 5.0 / 9.0 }
def is-even [n: int] { ($n mod 2) == 0 }

def calc [a: float, b: float, op: string] {
    match $op {
        "+" => ($a + $b)
        "-" => ($a - $b)
        "*" => ($a * $b)
        "/" => (if $b != 0.0 { $a / $b } else { null })
    }
}

let nums = [9 3 7 1 5]
print (answer) (fib 10) (is-prime 17) (is-palindrome "radar") (factorial 6)
print (reverse-str "Nushell") (bin-to-dec "101010") (sort-nums $nums) (gcd-val 84 30)
print (guess-check 42 40) (min-max $nums) (char-freq "nushell") (c-to-f 25.0) (is-even 42) (calc 6.0 7.0 "*")
