struct SMinMax {
    var min : int;
    var max : int;
}

function Score() : int { return 6 * 7; }

function Fibonacci(n : int) : array<int> {
    var seq : array<int>;
    var i : int;
    for (i = 0; i < n; i += 1) {
        if (i < 2) seq.PushBack(i);
        else seq.PushBack(seq[i - 1] + seq[i - 2]);
    }
    return seq;
}

function IsPrime(n : int) : bool {
    var d : int;
    if (n < 2) return false;
    for (d = 2; d * d <= n; d += 1) {
        if (n % d == 0) return false;
    }
    return true;
}

function ReverseString(s : string) : string {
    var res : string = "";
    var i : int;
    for (i = StrLen(s) - 1; i >= 0; i -= 1) {
        res += StrMid(s, i, 1);
    }
    return res;
}

function IsPalindrome(s : string) : bool {
    return StrLower(s) == StrLower(ReverseString(s));
}

function Factorial(n : int) : int {
    var i, acc : int;
    acc = 1;
    for (i = 2; i <= n; i += 1) acc *= i;
    return acc;
}

function BinToDec(bits : string) : int {
    var i, val : int;
    val = 0;
    for (i = 0; i < StrLen(bits); i += 1) {
        val = val * 2 + (StrMid(bits, i, 1) == "1" ? 1 : 0);
    }
    return val;
}

function SortInts(arr : array<int>) : array<int> {
    var i, j, tmp : int;
    for (i = 0; i < arr.Size(); i += 1) {
        for (j = i + 1; j < arr.Size(); j += 1) {
            if (arr[j] < arr[i]) { tmp = arr[i]; arr[i] = arr[j]; arr[j] = tmp; }
        }
    }
    return arr;
}

function Gcd(a : int, b : int) : int {
    var t : int;
    a = Abs(a); b = Abs(b);
    while (b != 0) { t = a % b; a = b; b = t; }
    return a;
}

function GuessCheck(secret : int, guess : int) : string {
    if (guess < secret) return "higher";
    if (guess > secret) return "lower";
    return "correct";
}

function MinMax(arr : array<int>) : SMinMax {
    var res : SMinMax;
    var i : int;
    res.min = arr[0]; res.max = arr[0];
    for (i = 1; i < arr.Size(); i += 1) {
        if (arr[i] < res.min) res.min = arr[i];
        if (arr[i] > res.max) res.max = arr[i];
    }
    return res;
}

function CharCount(s : string, target : string) : int {
    var i, hits : int;
    hits = 0;
    for (i = 0; i < StrLen(s); i += 1) {
        if (StrMid(s, i, 1) == target) hits += 1;
    }
    return hits;
}

function CToF(c : float) : float { return c * 9.0f / 5.0f + 32.0f; }
function FToC(f : float) : float { return (f - 32.0f) * 5.0f / 9.0f; }
function EvenOrOdd(n : int) : string { return n % 2 == 0 ? "even" : "odd"; }

function Calc(a : float, b : float, op : string) : float {
    switch (op) {
        case "+": return a + b;
        case "-": return a - b;
        case "*": return a * b;
        case "/": return b != 0.0f ? a / b : 0.0f;
        default: return 0.0f;
    }
}
