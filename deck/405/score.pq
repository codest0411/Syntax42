let
    Score = 6 * 7,
    Fib = (n as number) => List.Accumulate({1..n}, {0, 1}, (st, _) => {st{1}, st{0} + st{1}}){0},
    IsPrime = (n as number) => n >= 2 and List.MatchesAll({2..Number.IntegerDivide(n, 2)}, each Number.Mod(n, _) <> 0),
    IsPalindrome = (s as text) => s = Text.Reverse(s),
    Factorial = (n as number) => List.Product({1..n}),
    ReverseStr = (s as text) => Text.Reverse(s),
    BinToDec = (b as text) => List.Accumulate(Text.ToList(b), 0, (acc, ch) => acc * 2 + (if ch = "1" then 1 else 0)),
    Nums = {9, 2, 7, 4, 1},
    Sorted = List.Sort(Nums),
    Gcd = (a as number, b as number) => if b = 0 then a else @Gcd(b, Number.Mod(a, b)),
    GuessCheck = (g as number, target as number) => if g < target then "higher" else if g > target then "lower" else "correct",
    MinMax = [Min = List.Min(Nums), Max = List.Max(Nums)],
    CharFreq = List.Accumulate(Text.ToList("syntax42"), [], (acc, ch) => Record.AddField(Record.RemoveFields(acc, {ch}, MissingField.Ignore), ch, (Record.FieldOrDefault(acc, ch, 0) + 1))),
    CtoF = (c as number) => c * 9 / 5 + 32,
    FtoC = (f as number) => (f - 32) * 5 / 9,
    EvenOrOdd = (n as number) => if Number.Mod(n, 2) = 0 then "even" else "odd",
    Calc = (a as number, b as number, op as text) =>
        if op = "+" then a + b else if op = "-" then a - b else if op = "*" then a * b else a / b,
    Result = [
        Score = Score, Fib10 = Fib(10), Prime29 = IsPrime(29), Palindrome = IsPalindrome("radar"),
        Fact6 = Factorial(6), Reversed = ReverseStr("powerquery"), Bin42 = BinToDec("101010"),
        Sorted = Sorted, Gcd = Gcd(48, 18), Guess = GuessCheck(40, Score), MinMax = MinMax,
        CharFreq = CharFreq, TempF = CtoF(100), TempC = FtoC(212), Parity = EvenOrOdd(Score),
        Calc = Calc(21, 2, "*")
    ]
in
    Result
