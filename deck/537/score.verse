using { /Verse.org/Simulation }

Score : int = 6 * 7

Fibonacci(N : int) : []int =
    var Seq : []int = array{}
    for (I := 0..N - 1):
        if (I < 2):
            set Seq += array{I}
        else if (A := Seq[I - 1], B := Seq[I - 2]):
            set Seq += array{A + B}
    return Seq

IsPrime(N : int) : logic =
    if (N < 2) { return false }
    var D : int = 2
    loop:
        if (D * D > N) { break }
        if (Mod[N, D] = 0) { return false }
        set D += 1
    return true

ReverseString(S : string) : string =
    var Out : string = ""
    for (I := 0..S.Length - 1):
        if (Ch := S[S.Length - 1 - I]):
            set Out += array{Ch}
    return Out

IsPalindrome(S : string) : logic =
    if (S = ReverseString(S)) { return true }
    return false

Factorial(N : int) : int =
    var Acc : int = 1
    for (I := 2..N):
        set Acc *= I
    return Acc

BinaryToDecimal(Bits : string) : int =
    var Val : int = 0
    for (Ch : Bits):
        set Val = Val * 2 + if (Ch = '1') { 1 } else { 0 }
    return Val

SortArray(Nums : []int) : []int =
    var Arr : []int = Nums
    for (I := 0..Arr.Length - 1):
        for (J := I + 1..Arr.Length - 1):
            if (A := Arr[I], B := Arr[J], B < A):
                if (set Arr[I] = B, set Arr[J] = A) {}
    return Arr

Gcd(A : int, B : int) : int =
    var X : int = Abs(A)
    var Y : int = Abs(B)
    loop:
        if (Y = 0) { break }
        if (R := Mod[X, Y]):
            set X = Y
            set Y = R
    return X

GuessCheck(Secret : int, Guess : int) : string =
    if (Guess < Secret) { return "higher" }
    if (Guess > Secret) { return "lower" }
    return "correct"

MinMax(Nums : []int) : tuple(int, int) =
    var Lo : int = if (First := Nums[0]) { First } else { 0 }
    var Hi : int = Lo
    for (V : Nums):
        if (V < Lo) { set Lo = V }
        if (V > Hi) { set Hi = V }
    return (Lo, Hi)

CharFrequency(S : string) : [char]int =
    var Freq : [char]int = map{}
    for (Ch : S):
        if (Count := Freq[Ch]):
            if (set Freq[Ch] = Count + 1) {}
        else if (set Freq[Ch] = 1) {}
    return Freq

CToF(C : float) : float = C * 9.0 / 5.0 + 32.0
FToC(F : float) : float = (F - 32.0) * 5.0 / 9.0
EvenOrOdd(N : int) : string = if (Mod[N, 2] = 0) { "even" } else { "odd" }

Calc(A : float, B : float, Op : string) : float =
    if (Op = "+") { return A + B }
    if (Op = "-") { return A - B }
    if (Op = "*") { return A * B }
    if (Op = "/" and B <> 0.0) { return A / B }
    return 0.0
