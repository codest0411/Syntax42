class IntNode {
    head : Int;
    tail : IntNode;
    init(h : Int, t : IntNode) : IntNode { { head <- h; tail <- t; self; } };
    getHead() : Int { head };
    getTail() : IntNode { tail };
};

class Main inherits IO {
    answer() : Int { 6 * 7 };

    fib(n : Int) : Int {
        let a : Int <- 0, b : Int <- 1, i : Int <- 0 in {
            while i < n loop {
                let t : Int <- a + b in { a <- b; b <- t; };
                i <- i + 1;
            } pool;
            a;
        }
    };

    mod(a : Int, b : Int) : Int { a - (a / b) * b };

    isPrime(n : Int) : Bool {
        if n < 2 then false else
        let d : Int <- 2, ok : Bool <- true in {
            while d * d <= n loop {
                if mod(n, d) = 0 then ok <- false else 0 fi;
                d <- d + 1;
            } pool;
            ok;
        } fi
    };

    reverseStr(s : String) : String {
        let out : String <- "", i : Int <- s.length() - 1 in {
            while 0 <= i loop { out <- out.concat(s.substr(i, 1)); i <- i - 1; } pool;
            out;
        }
    };

    isPalindrome(s : String) : Bool { s = reverseStr(s) };

    factorial(n : Int) : Int {
        let acc : Int <- 1, i : Int <- 2 in {
            while i <= n loop { acc <- acc * i; i <- i + 1; } pool;
            acc;
        }
    };

    binToDec(bits : String) : Int {
        let v : Int <- 0, i : Int <- 0 in {
            while i < bits.length() loop {
                v <- v * 2 + (if bits.substr(i, 1) = "1" then 1 else 0 fi);
                i <- i + 1;
            } pool;
            v;
        }
    };

    insertSorted(x : Int, xs : IntNode) : IntNode {
        if isvoid xs then (new IntNode).init(x, xs)
        else if x <= xs.getHead() then (new IntNode).init(x, xs)
        else (new IntNode).init(xs.getHead(), insertSorted(x, xs.getTail())) fi fi
    };

    sortList(xs : IntNode) : IntNode {
        if isvoid xs then xs else insertSorted(xs.getHead(), sortList(xs.getTail())) fi
    };

    gcd(a : Int, b : Int) : Int { if b = 0 then a else gcd(b, mod(a, b)) fi };

    guessCheck(target : Int, g : Int) : String {
        if g < target then "higher" else if target < g then "lower" else "correct" fi fi
    };

    cToF(c : Int) : Int { c * 9 / 5 + 32 };
    fToC(f : Int) : Int { (f - 32) * 5 / 9 };
    evenOrOdd(n : Int) : String { if mod(n, 2) = 0 then "even" else "odd" fi };

    calc(op : String, a : Int, b : Int) : Int {
        if op = "+" then a + b else if op = "-" then a - b
        else if op = "*" then a * b else if op = "/" then a / b else 0 fi fi fi fi
    };

    main() : Object {
        let nil : IntNode,
            nums : IntNode <- (new IntNode).init(9, (new IntNode).init(2, (new IntNode).init(7, (new IntNode).init(4, (new IntNode).init(1, nil))))),
            sorted : IntNode <- sortList(nums) in {
            out_string("ans=").out_int(answer()).out_string(" fib=").out_int(fib(10));
            out_string(" fact=").out_int(factorial(6)).out_string(" bin=").out_int(binToDec("101010"));
            out_string(" gcd=").out_int(gcd(84, 30)).out_string(" min=").out_int(sorted.getHead());
            out_string(" guess=").out_string(guessCheck(42, 42)).out_string("\n");
        }
    };
};
