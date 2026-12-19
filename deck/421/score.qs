namespace Syntax42 {
    open Microsoft.Quantum.Intrinsic;
    open Microsoft.Quantum.Measurement;
    open Microsoft.Quantum.Convert;

    function Fib(n : Int) : Int {
        mutable (a, b) = (0, 1);
        for _ in 1..n {
            let t = a + b;
            set a = b;
            set b = t;
        }
        return a;
    }

    function IsPrime(n : Int) : Bool {
        if n < 2 { return false; }
        mutable d = 2;
        while d * d <= n {
            if n % d == 0 { return false; }
            set d += 1;
        }
        return true;
    }

    function Factorial(n : Int) : Int {
        mutable r = 1;
        for i in 2..n { set r *= i; }
        return r;
    }

    function BinToDec(bits : Bool[]) : Int {
        mutable v = 0;
        for b in bits { set v = v * 2 + (b ? 1 | 0); }
        return v;
    }

    function Gcd(a : Int, b : Int) : Int {
        mutable (x, y) = (a, b);
        while y != 0 {
            let t = x % y;
            set x = y;
            set y = t;
        }
        return x;
    }

    function GuessCheck(g : Int, target : Int) : String {
        return g < target ? "higher" | (g > target ? "lower" | "correct");
    }

    function MinMax(xs : Int[]) : (Int, Int) {
        mutable (lo, hi) = (xs[0], xs[0]);
        for x in xs {
            if x < lo { set lo = x; }
            if x > hi { set hi = x; }
        }
        return (lo, hi);
    }

    function CtoF(c : Double) : Double { return c * 9.0 / 5.0 + 32.0; }
    function EvenOrOdd(n : Int) : String { return n % 2 == 0 ? "even" | "odd"; }

    function Calc(a : Double, b : Double, op : String) : Double {
        if op == "+" { return a + b; }
        elif op == "-" { return a - b; }
        elif op == "*" { return a * b; }
        return b != 0.0 ? a / b | 0.0;
    }

    operation QuantumScoreBit(targetEven : Bool) : Result {
        use q = Qubit();
        if not targetEven { X(q); }
        return MResetZ(q);
    }

    @EntryPoint()
    operation Main() : Unit {
        let score = 6 * 7;
        let (lo, hi) = MinMax([9, 2, 7, 4, 1]);
        let bits = [true, false, true, false, true, false];
        let qres = QuantumScoreBit(score % 2 == 0);
        Message($"score={score} fib={Fib(10)} prime={IsPrime(29)} fact={Factorial(6)}");
        Message($"bin={BinToDec(bits)} gcd={Gcd(48, 18)} guess={GuessCheck(40, score)} min={lo} max={hi}");
        Message($"c2f={CtoF(100.0)} parity={EvenOrOdd(score)} calc={Calc(21.0, 2.0, "*")} qbit={qres}");
    }
}
