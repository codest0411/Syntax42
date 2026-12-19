module syntax42

open util/integer

one sig Answer {
    val: one Int
} {
    val = mul[6, 7]
}

sig Slot {
    idx: one Int,
    value: one Int
}

pred isEven[n: Int] {
    rem[n, 2] = 0
}

pred isPrime[n: Int] {
    n >= 2
    all d: Int | (d >= 2 and mul[d, d] <= n) implies rem[n, d] != 0
}

fun cToF[c: Int]: Int {
    add[div[mul[c, 9], 5], 32]
}

pred guessHint[guess, target: Int, hint: Int] {
    (guess < target implies hint = -1)
    and (guess > target implies hint = 1)
    and (guess = target implies hint = 0)
}

pred sorted[s: set Slot] {
    all a, b: s | a.idx < b.idx implies a.value <= b.value
}

pred minMax[s: set Slot, lo, hi: Int] {
    some x: s | x.value = lo
    some y: s | y.value = hi
    all z: s | lo <= z.value and z.value <= hi
}

pred isPalindrome[s: set Slot, len: Int] {
    all a, b: s | add[a.idx, b.idx] = sub[len, 1] implies a.value = b.value
}

assert AnswerIs42 {
    Answer.val = 42 and isEven[Answer.val]
}

check AnswerIs42 for 7 Int
run sorted for 4 Slot, 7 Int
