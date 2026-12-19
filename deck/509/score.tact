contract Syntax42 {
    const Score: Int = 6 * 7;

    get fun score(): Int {
        return self.Score;
    }

    get fun fibonacci(n: Int): Int {
        let a: Int = 0;
        let b: Int = 1;
        let i: Int = 0;
        while (i < n) {
            let nxt: Int = a + b;
            a = b;
            b = nxt;
            i += 1;
        }
        return a;
    }

    get fun isPrime(n: Int): Bool {
        if (n < 2) { return false; }
        let d: Int = 2;
        while (d * d <= n) {
            if (n % d == 0) { return false; }
            d += 1;
        }
        return true;
    }

    get fun factorial(n: Int): Int {
        let acc: Int = 1;
        let i: Int = 2;
        while (i <= n) {
            acc *= i;
            i += 1;
        }
        return acc;
    }

    get fun gcd(a: Int, b: Int): Int {
        while (b != 0) {
            let t: Int = a % b;
            a = b;
            b = t;
        }
        return a;
    }

    get fun guessCheck(guess: Int): String {
        if (guess < self.Score) { return "higher"; }
        if (guess > self.Score) { return "lower"; }
        return "correct";
    }

    get fun cToF(c: Int): Int {
        return (c * 9) / 5 + 32;
    }

    get fun evenOrOdd(n: Int): String {
        return n % 2 == 0 ? "even" : "odd";
    }

    get fun calc(a: Int, op: String, b: Int): Int? {
        if (op == "+") { return a + b; }
        if (op == "-") { return a - b; }
        if (op == "*") { return a * b; }
        if (op == "/" && b != 0) { return a / b; }
        return null;
    }
}
