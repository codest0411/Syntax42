object "Syntax42" {
    code {
        let score := mul(6, 7)
        mstore(0x00, score)
        mstore(0x20, fib(7))
        mstore(0x40, isPrime(29))
        mstore(0x60, factorial(5))
        mstore(0x80, gcd(42, 30))
        mstore(0xa0, guessCheck(42, 30))
        mstore(0xc0, cToF(100))
        mstore(0xe0, isEven(42))
        mstore(0x100, calc(6, 7, 2))
        return(0x00, 0x120)

        function fib(n) -> b {
            if iszero(n) { b := 0 leave }
            let a := 0
            b := 1
            for { let i := 2 } iszero(gt(i, n)) { i := add(i, 1) } {
                let t := add(a, b)
                a := b
                b := t
            }
        }

        function isPrime(n) -> ok {
            if lt(n, 2) { ok := 0 leave }
            ok := 1
            for { let d := 2 } iszero(gt(mul(d, d), n)) { d := add(d, 1) } {
                if iszero(mod(n, d)) { ok := 0 leave }
            }
        }

        function factorial(n) -> acc {
            acc := 1
            for { let i := 2 } iszero(gt(i, n)) { i := add(i, 1) } {
                acc := mul(acc, i)
            }
        }

        function gcd(a, b) -> res {
            for {} gt(b, 0) {} {
                let t := mod(a, b)
                a := b
                b := t
            }
            res := a
        }

        function guessCheck(secret, guess) -> hint {
            if lt(guess, secret) { hint := 1 leave }
            if gt(guess, secret) { hint := 2 leave }
            hint := 0
        }

        function cToF(c) -> f {
            f := add(div(mul(c, 9), 5), 32)
        }

        function isEven(n) -> ok {
            ok := iszero(mod(n, 2))
        }

        function calc(a, b, op) -> res {
            switch op
            case 0 { res := add(a, b) }
            case 1 { res := sub(a, b) }
            case 2 { res := mul(a, b) }
            case 3 { if gt(b, 0) { res := div(a, b) } }
            default { res := 0 }
        }
    }
}
