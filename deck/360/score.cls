Class Syntax42.Score Extends %RegisteredObject
{

ClassMethod Answer() As %Integer
{
    Quit 6 * 7
}

ClassMethod Fib(n As %Integer) As %Integer
{
    Set a = 0, b = 1
    For i=1:1:n { Set t = a + b, a = b, b = t }
    Quit a
}

ClassMethod IsPrime(n As %Integer) As %Boolean
{
    If n < 2 Quit 0
    Set d = 2
    While (d * d) <= n {
        If (n # d) = 0 Quit 0
        Set d = d + 1
    }
    Quit 1
}

ClassMethod ReverseStr(s As %String) As %String
{
    Quit $Reverse(s)
}

ClassMethod IsPalindrome(s As %String) As %Boolean
{
    Quit (s = $Reverse(s))
}

ClassMethod Factorial(n As %Integer) As %Integer
{
    Set r = 1
    For i=2:1:n { Set r = r * i }
    Quit r
}

ClassMethod BinToDec(bits As %String) As %Integer
{
    Set acc = 0
    For i=1:1:$Length(bits) { Set acc = acc * 2 + $Extract(bits, i) }
    Quit acc
}

ClassMethod SortList(ByRef arr)
{
    Set n = $Order(arr(""), -1)
    For i=1:1:(n-1) {
        For j=1:1:(n-i) {
            If arr(j) > arr(j+1) { Set t = arr(j), arr(j) = arr(j+1), arr(j+1) = t }
        }
    }
}

ClassMethod Gcd(a As %Integer, b As %Integer) As %Integer
{
    While b '= 0 { Set t = a # b, a = b, b = t }
    Quit $ZAbs(a)
}

ClassMethod GuessCheck(secret As %Integer, guess As %Integer) As %String
{
    If guess < secret Quit "higher"
    If guess > secret Quit "lower"
    Quit "correct"
}

ClassMethod MinMax(ByRef arr, Output mn As %Integer, Output mx As %Integer)
{
    Set idx = $Order(arr("")), mn = arr(idx), mx = arr(idx)
    For  {
        Set idx = $Order(arr(idx)) Quit:idx=""
        If arr(idx) < mn Set mn = arr(idx)
        If arr(idx) > mx Set mx = arr(idx)
    }
}

ClassMethod CharFreq(s As %String, Output freq)
{
    Kill freq
    For i=1:1:$Length(s) {
        Set ch = $Extract(s, i), freq(ch) = $Get(freq(ch), 0) + 1
    }
}

ClassMethod CtoF(c As %Numeric) As %Numeric { Quit c * 9 / 5 + 32 }
ClassMethod FtoC(f As %Numeric) As %Numeric { Quit (f - 32) * 5 / 9 }
ClassMethod IsEven(n As %Integer) As %Boolean { Quit ((n # 2) = 0) }

ClassMethod Calc(a As %Numeric, b As %Numeric, op As %String) As %Numeric
{
    If op = "+" Quit a + b
    If op = "-" Quit a - b
    If op = "*" Quit a * b
    If (op = "/") && (b '= 0) Quit a / b
    Quit 0
}

ClassMethod RunAll()
{
    Set nums(1)=9, nums(2)=3, nums(3)=7, nums(4)=1, nums(5)=5
    Do ..SortList(.nums), ..MinMax(.nums, .mn, .mx), ..CharFreq("iris", .cf)
    Write ..Answer(), " ", ..Fib(10), " ", ..IsPrime(17), " ", ..IsPalindrome("radar"), " ", ..Factorial(6), !
    Write ..ReverseStr("ObjectScript"), " ", ..BinToDec("101010"), " ", ..Gcd(84, 30), " ", ..GuessCheck(42, 40), !
    Write mn, "/", mx, " ", ..CtoF(25), " ", ..IsEven(42), " ", ..Calc(6, 7, "*"), !
}

}
